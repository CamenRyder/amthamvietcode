import 'package:chatview/chatview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msvn/model/chat_with_ai.dart';
import 'package:msvn/src/config/theme_chat.dart';
import 'package:msvn/src/utils/data_chat_sample.dart';
import 'package:shared/modules/chat_with_ai/bloc/chat_with_ai_state.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:uuid/uuid.dart';
import 'package:shared/modules/chat_with_ai/bloc/chat_with_ai_bloc.dart';

class ChatScreenAPIMode extends StatefulWidget {
  final String? userID;
  final String? sessionKey;
  const ChatScreenAPIMode({Key? key, this.userID, this.sessionKey}) : super(key: key);

  @override
  State<ChatScreenAPIMode> createState() => _ChatScreenAPIModeState();
}
class _ChatScreenAPIModeState extends State<ChatScreenAPIMode> {
  AppTheme theme = LightTheme();
  var wsChannel = WebSocketChannel.connect(
      Uri.parse('wss://think-uat.innotech.vn/api/ws/bot_agent'),
    );
  bool isDarkTheme = false;
  late final ChatController _chatController;

  @override
  void initState() {
    super.initState();
    _chatController = ChatController(
      initialMessageList: [],
      scrollController: ScrollController(),
      currentUser: const ChatUser(
        id: 'user',
        name: 'User',
        profilePhoto: Data.profileImage,
      ),
      otherUsers: const [
        ChatUser(id: 'agent', name: 'Agent', profilePhoto: Data.profileImage),
        //ChatUser(id: '5', name: 'Rich', profilePhoto: Data.profileImage),
      ],
    );
    Future.delayed(const Duration(milliseconds: 3000), () {
      // Here you can write your code
      //_chatController.initialMessageList.addAll(Data.messageList);
      
      _chatController.scrollToLastMessage();
      final userId = widget.userID ?? '';
      final sessionKey = widget.sessionKey ?? '';
      print("userId: $userId, sessionKey: $sessionKey");
      wsChannel.sink.add('{"type": "auth", "userID": "$userId", "sessionKey": "$sessionKey"}');
    });
    //await _channel.ready;

    wsChannel.stream.listen((message) {
      //channel.sink.close(status.goingAway);
      print(message);
      if (message.contains('"message_type":"auth","data":{"result"')) {
        final chatAuthResponse = chatAuthResponseFromJson(message);
        List<Message> listMessage = [];
        chatAuthResponse.data?.result?.forEach((element) {
          if (element.conversationId != null && element.messages != null) {
            element.messages?.forEach((msg) {
              listMessage.add(Message(
                id: Uuid().v4(),
                message: '',
                createdAt: DateTime.now(),
                sentBy: msg.role ?? '1',
                status: MessageStatus.read,
              ));
            });
          }
        });

       setState(() {
          // Here you can write your code for open new view
          _chatController.initialMessageList.addAll(listMessage);
        });
        print("auth with data conversation");
        //Sub to conversation
        final sessionKey = widget.sessionKey ?? '';
        wsChannel.sink.add('{"type": "subscribe", "conversation_id": "$sessionKey", "sessionKey": "$sessionKey"}');
      }
      if (message.contains('"type":"new_event"')) {
        _chatController.setTypingIndicator = false;
        final sendMsgResponse = chatSendMessageResponseFromJson(message);
        _chatController.addMessage(Message(
          id: Uuid().v4(),
          message:  '',
          createdAt: DateTime.now(),
          sentBy: 'agent',
          status: MessageStatus.read,
        ));
      }
    });
  }

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  // --- UI Builders ---

  @override
  Widget build(BuildContext context) {
    /*return Scaffold(
      body: _buildChatView(),
    );*/
    return BlocProvider(
      create: (_) => ChatWithAiBloc()..loginToChat(widget.userID ?? '', widget.sessionKey ?? ''),
      child: Scaffold(
        body: BlocBuilder<ChatWithAiBloc, ChatWithAiState>(
          builder: (context, count) => _buildChatView(),
        ),
      ),
    );
  }

  Widget _buildChatView() {
    return ChatView(
      chatController: _chatController,
      onSendTap: _onSendTap,
      featureActiveConfig: const FeatureActiveConfig(
        lastSeenAgoBuilderVisibility: true,
        receiptsBuilderVisibility: true,
        enableScrollToBottomButton: true,
      ),
      scrollToBottomButtonConfig: _buildScrollToBottomButtonConfig(),
      chatViewState: ChatViewState.hasMessages,
      chatViewStateConfig: _buildChatViewStateConfig(),
      typeIndicatorConfig: _buildTypeIndicatorConfig(),
      appBar: _buildAppBar(),
      chatBackgroundConfig: _buildChatBackgroundConfig(),
      sendMessageConfig: _buildSendMessageConfig(),
      chatBubbleConfig: _buildChatBubbleConfig(),
      replyPopupConfig: _buildReplyPopupConfig(),
      reactionPopupConfig: _buildReactionPopupConfig(),
      messageConfig: _buildMessageConfig(),
      profileCircleConfig: const ProfileCircleConfiguration(
        profileImageUrl: Data.profileImage,
      ),
      repliedMessageConfig: _buildRepliedMessageConfig(),
      swipeToReplyConfig: _buildSwipeToReplyConfig(),
      replySuggestionsConfig: _buildReplySuggestionsConfig(),
    );
  }

  ChatViewAppBar _buildAppBar() {
    return ChatViewAppBar(
      elevation: theme.elevation,
      backGroundColor: theme.appBarColor,
      profilePicture: Data.profileImage,
      backArrowColor: theme.backArrowColor,
      chatTitle: "Chat API Mode",
      chatTitleTextStyle: TextStyle(
        color: theme.appBarTitleTextStyle,
        fontWeight: FontWeight.bold,
        fontSize: 18,
        letterSpacing: 0.25,
      ),
      userStatus: "online",
      userStatusTextStyle: const TextStyle(color: Colors.grey),
      actions: [
        IconButton(
          onPressed: _onThemeIconTap,
          icon: Icon(
            isDarkTheme
                ? Icons.brightness_4_outlined
                : Icons.dark_mode_outlined,
            color: theme.themeIconColor,
          ),
        ),
        IconButton(
          tooltip: 'Toggle TypingIndicator',
          onPressed: _showHideTypingIndicator,
          icon: Icon(Icons.keyboard, color: theme.themeIconColor),
        ),
        IconButton(
          tooltip: 'Simulate Message receive',
          onPressed: receiveMessage,
          icon: Icon(Icons.supervised_user_circle, color: theme.themeIconColor),
        ),
      ],
    );
  }

  // --- Config Builders ---

  ScrollToBottomButtonConfig _buildScrollToBottomButtonConfig() =>
      ScrollToBottomButtonConfig(
        backgroundColor: theme.textFieldBackgroundColor,
        border: Border.all(
          color: isDarkTheme ? Colors.transparent : Colors.grey,
        ),
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: theme.themeIconColor,
          weight: 10,
          size: 30,
        ),
      );

  ChatViewStateConfiguration _buildChatViewStateConfig() =>
      ChatViewStateConfiguration(
        loadingWidgetConfig: ChatViewStateWidgetConfiguration(
          loadingIndicatorColor: theme.outgoingChatBubbleColor,
        ),
        onReloadButtonTap: () {},
      );

  TypeIndicatorConfiguration _buildTypeIndicatorConfig() =>
      TypeIndicatorConfiguration(
        flashingCircleBrightColor: theme.flashingCircleBrightColor,
        flashingCircleDarkColor: theme.flashingCircleDarkColor,
      );

  ChatBackgroundConfiguration _buildChatBackgroundConfig() =>
      ChatBackgroundConfiguration(
        messageTimeIconColor: theme.messageTimeIconColor,
        messageTimeTextStyle: TextStyle(color: theme.messageTimeTextColor),
        defaultGroupSeparatorConfig: DefaultGroupSeparatorConfiguration(
          textStyle: TextStyle(
            color: theme.chatHeaderColor,
            fontSize: 17,
          ),
        ),
        backgroundColor: theme.backgroundColor,
      );

  SendMessageConfiguration _buildSendMessageConfig() =>
      SendMessageConfiguration(
        imagePickerIconsConfig: ImagePickerIconsConfiguration(
          cameraIconColor: theme.cameraIconColor,
          galleryIconColor: theme.galleryIconColor,
        ),
        replyMessageColor: theme.replyMessageColor,
        defaultSendButtonColor: theme.sendButtonColor,
        replyDialogColor: theme.replyDialogColor,
        replyTitleColor: theme.replyTitleColor,
        textFieldBackgroundColor: theme.textFieldBackgroundColor,
        closeIconColor: theme.closeIconColor,
        textFieldConfig: TextFieldConfiguration(
          onMessageTyping: (status) => debugPrint(status.toString()),
          compositionThresholdTime: const Duration(seconds: 1),
          textStyle: TextStyle(color: theme.textFieldTextColor),
        ),
        micIconColor: theme.replyMicIconColor,
        allowRecordingVoice: false,
        voiceRecordingConfiguration: VoiceRecordingConfiguration(
          backgroundColor: theme.waveformBackgroundColor,
          recorderIconColor: theme.recordIconColor,
          waveStyle: WaveStyle(
            showMiddleLine: false,
            waveColor: theme.waveColor ?? Colors.white,
            extendWaveform: true,
          ),
        ),
      );

  ChatBubbleConfiguration _buildChatBubbleConfig() => ChatBubbleConfiguration(
        outgoingChatBubbleConfig: ChatBubble(
          linkPreviewConfig: LinkPreviewConfiguration(
            backgroundColor: theme.linkPreviewOutgoingChatColor,
            bodyStyle: theme.outgoingChatLinkBodyStyle,
            titleStyle: theme.outgoingChatLinkTitleStyle,
          ),
          receiptsWidgetConfig:
              const ReceiptsWidgetConfig(showReceiptsIn: ShowReceiptsIn.all),
          color: theme.outgoingChatBubbleColor,
        ),
        inComingChatBubbleConfig: ChatBubble(
          linkPreviewConfig: LinkPreviewConfiguration(
            linkStyle: TextStyle(
              color: theme.inComingChatBubbleTextColor,
              decoration: TextDecoration.underline,
            ),
            backgroundColor: theme.linkPreviewIncomingChatColor,
            bodyStyle: theme.incomingChatLinkBodyStyle,
            titleStyle: theme.incomingChatLinkTitleStyle,
          ),
          textStyle: TextStyle(color: theme.inComingChatBubbleTextColor),
          onMessageRead: (message) => debugPrint('Message Read'),
          senderNameTextStyle:
              TextStyle(color: theme.inComingChatBubbleTextColor),
          color: theme.inComingChatBubbleColor,
        ),
      );

  ReplyPopupConfiguration _buildReplyPopupConfig() => ReplyPopupConfiguration(
        backgroundColor: theme.replyPopupColor,
        buttonTextStyle: TextStyle(color: theme.replyPopupButtonColor),
        topBorderColor: theme.replyPopupTopBorderColor,
      );

  ReactionPopupConfiguration _buildReactionPopupConfig() =>
      ReactionPopupConfiguration(
        shadow: BoxShadow(
          color: isDarkTheme ? Colors.black54 : Colors.grey.shade400,
          blurRadius: 20,
        ),
        backgroundColor: theme.reactionPopupColor,
      );

  MessageConfiguration _buildMessageConfig() => MessageConfiguration(
        messageReactionConfig: MessageReactionConfiguration(
          backgroundColor: theme.messageReactionBackGroundColor,
          borderColor: theme.messageReactionBackGroundColor,
          reactedUserCountTextStyle:
              TextStyle(color: theme.inComingChatBubbleTextColor),
          reactionCountTextStyle:
              TextStyle(color: theme.inComingChatBubbleTextColor),
          reactionsBottomSheetConfig: ReactionsBottomSheetConfiguration(
            backgroundColor: theme.backgroundColor,
            reactedUserTextStyle: TextStyle(
              color: theme.inComingChatBubbleTextColor,
            ),
            reactionWidgetDecoration: BoxDecoration(
              color: theme.inComingChatBubbleColor,
              boxShadow: [
                BoxShadow(
                  color: isDarkTheme ? Colors.black12 : Colors.grey.shade200,
                  offset: const Offset(0, 20),
                  blurRadius: 40,
                )
              ],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        imageMessageConfig: ImageMessageConfiguration(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          shareIconConfig: ShareIconConfiguration(
            defaultIconBackgroundColor: theme.shareIconBackgroundColor,
            defaultIconColor: theme.shareIconColor,
          ),
        ),
      );

  RepliedMessageConfiguration _buildRepliedMessageConfig() =>
      RepliedMessageConfiguration(
        backgroundColor: theme.repliedMessageColor,
        verticalBarColor: theme.verticalBarColor,
        repliedMsgAutoScrollConfig: RepliedMsgAutoScrollConfig(
          enableHighlightRepliedMsg: true,
          highlightColor: Colors.pinkAccent.shade100,
          highlightScale: 1.1,
        ),
        textStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.25,
        ),
        replyTitleTextStyle: TextStyle(color: theme.repliedTitleTextColor),
      );

  SwipeToReplyConfiguration _buildSwipeToReplyConfig() =>
      SwipeToReplyConfiguration(
        replyIconColor: theme.swipeToReplyIconColor,
      );

  ReplySuggestionsConfig _buildReplySuggestionsConfig() =>
      ReplySuggestionsConfig(
        itemConfig: SuggestionItemConfig(
          decoration: BoxDecoration(
            color: theme.textFieldBackgroundColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.outgoingChatBubbleColor ?? Colors.white,
            ),
          ),
          textStyle: TextStyle(
            color: isDarkTheme ? Colors.white : Colors.black,
          ),
        ),
        onTap: (item) =>
            _onSendTap(item.text, const ReplyMessage(), MessageType.text),
      );

  // --- Logic Methods ---

  void _showHideTypingIndicator() {
    _chatController.setTypingIndicator = !_chatController.showTypingIndicator;
  }

  void receiveMessage() async {
    _chatController.addMessage(
      Message(
        id: DateTime.now().toString(),
        message: 'I will schedule the meeting.',
        createdAt: DateTime.now(),
        sentBy: '2',
      ),
    );
    await Future.delayed(const Duration(milliseconds: 500));
    _chatController.addReplySuggestions([
      const SuggestionItemData(text: 'Thanks.'),
      const SuggestionItemData(text: 'Thank you very much.'),
      const SuggestionItemData(text: 'Great.')
    ]);
  }

  void _onSendTap(
    String message,
    ReplyMessage replyMessage,
    MessageType messageType,
  ) {
    final sessionKey = widget.sessionKey ?? '';
    wsChannel.sink.add('{"type": "send_message", "conversation_id": "$sessionKey", "message": "$message", "sessionKey": "$sessionKey"}');
    _showHideTypingIndicator();
    final messageObj = Message(
      id: Uuid().v4(),
      createdAt: DateTime.now(),
      message: message,
      sentBy: _chatController.currentUser.id,
      replyMessage: replyMessage,
      messageType: messageType,
    );
    _chatController.addMessage(messageObj);

    Future.delayed(const Duration(milliseconds: 300), () {
      final index = _chatController.initialMessageList.indexOf(messageObj);
      _chatController.initialMessageList[index].setStatus =
          MessageStatus.undelivered;
    });
    Future.delayed(const Duration(seconds: 1), () {
      final index = _chatController.initialMessageList.indexOf(messageObj);
      _chatController.initialMessageList[index].setStatus = MessageStatus.read;
    });
  }

  void _onThemeIconTap() {
    setState(() {
      if (isDarkTheme) {
        theme = LightTheme();
        isDarkTheme = false;
      } else {
        theme = DarkTheme();
        isDarkTheme = true;
      }
    });
  }
}
