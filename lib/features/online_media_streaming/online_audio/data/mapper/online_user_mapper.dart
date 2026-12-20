import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/online_user_dto.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_user.dart';

extension OnlineUserMapper on OnlineUserDto {
  OnlineUser toDomain() {
    final avatar = profilePicture480 ?? profilePicture150 ?? profilePicture1000;

    return OnlineUser(
      id: id,
      handle: handle,
      name: name,
      bio: bio,
      avatarUrl: avatar,
      followerCount: followerCount,
      isVerified: isVerified,
      trackCount: trackCount,
    );
  }
}
