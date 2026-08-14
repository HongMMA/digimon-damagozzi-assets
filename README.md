# digimon-damagozzi-assets

Desktop Monster **이미지/연출 에셋** 전용 저장소입니다.  
게임 코드는 private 레포(`HongMMA/digimon_damagozzi`)에 두고, 에셋만 여기서 배포합니다.

## 배포 방식

앱은 GitHub **Releases** 의 최신 태그를 봅니다.

| 파일 | 설명 |
|------|------|
| `assets.zip` | `assets/` 폴더 전체 (digimon, evolution 등) |
| `manifest.json` | 버전·용량 메타 |

앱 캐시 위치:

```
~/Library/Application Support/DesktopMonster/remote_assets/current/
```

## 에셋 갱신 (로컬에서)

```bash
cd digimon-damagozzi-assets
./publish_assets.sh v2
```

`desktop-monster/assets` 내용을 동기화한 뒤 zip을 만들고 `v2` 릴리스로 올립니다.

## 주의

- 이 레포는 **public** 입니다. 올린 이미지는 링크가 있으면 받을 수 있습니다.
- 대용량 GIF/PNG는 git 히스토리에 넣지 말고 **Release 첨부**로만 올리는 것을 권장합니다.
