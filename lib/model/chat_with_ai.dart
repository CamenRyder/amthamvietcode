// To parse this JSON data, do
//
//     final chatAuthResponse = chatAuthResponseFromJson(jsonString);

import 'dart:convert';

ChatAuthResponse chatAuthResponseFromJson(String str) => ChatAuthResponse.fromJson(json.decode(str));
//String chatAuthResponseToJson(ChatAuthResponse data) => json.encode(data.toJson());

class ChatAuthResponse {
    String? type;
    String? messageType;
    ChatAuthData? data;

    ChatAuthResponse({
        this.type,
        this.messageType,
        this.data,
    });

    factory ChatAuthResponse.fromJson(Map<String, dynamic> json) => ChatAuthResponse(
        type: json["type"],
        messageType: json["message_type"],
        data: json["data"] == null ? null : ChatAuthData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "message_type": messageType,
        "data": data?.toJson(),
    };
}

class ChatAuthData {
    List<ChatAuthResultDTO>? result;

    ChatAuthData({
        this.result,
    });

    factory ChatAuthData.fromJson(Map<String, dynamic> json) => ChatAuthData(
        result: json["result"] == null ? [] : List<ChatAuthResultDTO>.from(json["result"]!.map((x) => ChatAuthResultDTO.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "result": result == null ? [] : List<dynamic>.from(result!.map((x) => x.toJson())),
    };
}

class ChatAuthResultDTO {
    String? conversationId;
    List<ChatMessageDTO>? messages;

    ChatAuthResultDTO({
        this.conversationId,
        this.messages,
    });

    factory ChatAuthResultDTO.fromJson(Map<String, dynamic> json) => ChatAuthResultDTO(
        conversationId: json["conversation_id"],
        messages: json["messages"] == null ? [] : List<ChatMessageDTO>.from(json["messages"]!.map((x) => ChatMessageDTO.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "conversation_id": conversationId,
        "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
    };
}

class ChatMessageDTO {
    String? role;
    List<ChatMessagePartDTO>? parts;
    ChatMessageMetadata? metadata;

    ChatMessageDTO({
        this.role,
        this.parts,
        this.metadata,
    });

    factory ChatMessageDTO.fromJson(Map<String, dynamic> json) => ChatMessageDTO(
        role: json["role"],
        parts: json["parts"] == null ? [] : List<ChatMessagePartDTO>.from(json["parts"]!.map((x) => ChatMessagePartDTO.fromJson(x))),
        metadata: json["metadata"] == null ? null : ChatMessageMetadata.fromJson(json["metadata"]),
    );

    Map<String, dynamic> toJson() => {
        "role": role,
        "parts": parts == null ? [] : List<dynamic>.from(parts!.map((x) => x.toJson())),
        "metadata": metadata?.toJson(),
    };
}

class ChatMessageMetadata {
    String? conversationId;
    String? messageId;

    ChatMessageMetadata({
        this.conversationId,
        this.messageId,
    });

    factory ChatMessageMetadata.fromJson(Map<String, dynamic> json) => ChatMessageMetadata(
        conversationId: json["conversation_id"],
        messageId: json["message_id"],
    );

    Map<String, dynamic> toJson() => {
        "conversation_id": conversationId,
        "message_id": messageId,
    };
}

/*class ChatMessagePartDTO {
    String? type;
    String? text;

    ChatMessagePartDTO({
        this.type,
        this.text,
    });

    factory ChatMessagePartDTO.fromJson(Map<String, dynamic> json) => ChatMessagePartDTO(
        type: json["type"],
        text: json["text"],
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "text": text,
    };
}*/
class ChatMessagePartDTO {
    String? type;
    List<ChatMessagePartText>? text;

    ChatMessagePartDTO({
        this.type,
        this.text,
    });

    factory ChatMessagePartDTO.fromJson(Map<String, dynamic> json) => ChatMessagePartDTO(
        type: json["type"],
        text: json["text"] == null ? [] : List<ChatMessagePartText>.from(json["text"]!.map((x) => ChatMessagePartText.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "text": text == null ? [] : List<dynamic>.from(text!.map((x) => x.toJson())),
    };
}

class ChatMessagePartText {
    String? type;
    String? text;

    ChatMessagePartText({
        this.type,
        this.text,
    });

    factory ChatMessagePartText.fromJson(Map<String, dynamic> json) => ChatMessagePartText(
        type: json["type"],
        text: json["text"],
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "text": text,
    };
}



ChatSendMessageResponse chatSendMessageResponseFromJson(String str) => ChatSendMessageResponse.fromJson(json.decode(str));
//String chatSendMessageResponseToJson(ChatSendMessageResponse data) => json.encode(data.toJson());

class ChatSendMessageResponse {
    String? type;
    ChatSendMessageEvent? event;

    ChatSendMessageResponse({
        this.type,
        this.event,
    });

    factory ChatSendMessageResponse.fromJson(Map<String, dynamic> json) => ChatSendMessageResponse(
        type: json["type"],
        event: json["event"] == null ? null : ChatSendMessageEvent.fromJson(json["event"]),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "event": event?.toJson(),
    };
}

class ChatSendMessageEvent {
    String? id;
    String? actor;
    String? type;
    ChatEventContent? content;
    String? messageId;
    String? conversationId;

    ChatSendMessageEvent({
        this.id,
        this.actor,
        this.type,
        this.content,
        this.messageId,
        this.conversationId,
    });

    factory ChatSendMessageEvent.fromJson(Map<String, dynamic> json) => ChatSendMessageEvent(
        id: json["id"],
        actor: json["actor"],
        type: json["type"],
        content: json["content"] == null ? null : ChatEventContent.fromJson(json["content"]),
        messageId: json["message_id"],
        conversationId: json["conversation_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "actor": actor,
        "type": type,
        "content": content?.toJson(),
        "message_id": messageId,
        "conversation_id": conversationId,
    };
}

class ChatEventContent {
    String? role;
    List<ChatMessagePartDTO>? parts;

    ChatEventContent({
        this.role,
        this.parts,
    });

    factory ChatEventContent.fromJson(Map<String, dynamic> json) => ChatEventContent(
        role: json["role"],
        parts: json["parts"] == null ? [] : List<ChatMessagePartDTO>.from(json["parts"]!.map((x) => ChatMessagePartDTO.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "role": role,
        "parts": parts == null ? [] : List<dynamic>.from(parts!.map((x) => x.toJson())),
    };
}
