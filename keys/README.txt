DS_pet 正式签名密钥 —— 请务必备份，丢失则应用永久无法更新

文件: dspet-release.jks
别名(alias): dspet
keystore 密码: DsPet2026Release
key 密码: DsPet2026Release
算法: RSA 2048, SHA256withRSA
有效期: 36500 天

证书信息:
  DN: CN=DS_pet, OU=DS, O=DSFish, L=Unknown, ST=Unknown, C=CN
  SHA-256: 4cfd928eba746006d33c3caaf4aef070fe8bdf01668d42e74bce826b680c3c2c
  SHA-1:   313b9887c867d63f677cdc81c56e25e4a711ffbc
  MD5:     ec734b80abc000f52c5fd0e4a16df2e3

对应应用:
  包名: com.dsfish.pet
  版本: versionCode 2 / versionName 2.1

重新构建命令:
  cd /root/ds
  export KS=/root/ds/keys/dspet-release.jks KSPASS=pass:DsPet2026Release KSALIAS=dspet
  bash build.sh /root/ds/build/out/输出.apk
