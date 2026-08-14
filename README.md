# digimon-damagozzi-assets

Desktop Monster **이미지/연출 에셋** 전용 저장소입니다.  
게임 코드는 private 레포(`HongMMA/digimon_damagozzi`)에 두고, 에셋만 여기서 배포합니다.

배포용 `.app` / `.dmg` 에는 이미지를 **넣지 않습니다.**  
유저 앱은 이 레포의 **Releases** 를 받아 `Application Support` 에 캐시합니다.

## 작업 흐름

1. `assets/` 아래 이미지 수정  
2. `./publish_assets.sh v2` 로 Release 업로드  
3. 유저가 앱을 다시 실행하면 자동 적용 (코드 재빌드 불필요)

로컬에서 코드 레포를 돌릴 때는 형제 폴더 `digimon-damagozzi-assets/assets` 를 바로 읽습니다.

## 배포 파일

| 파일 | 설명 |
|------|------|
| `assets.zip` | `assets/` 전체 |
| `manifest.json` | 버전 메타 |

```bash
./publish_assets.sh v2
```
