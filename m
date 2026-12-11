Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950437;
	b=N30m/78d8Rr7vxhpV8/GBa+7xbVg/Hcn2WUmFCQxDa3eMZ9ZCKZoim27d6l6qNHJ3VsJ
	 mSFO02mSEhw5H4Fi7W6Eb7ywC9PH6zaRRi90aR5482jYPyaFdaleCDuXrVzIB8+NlCKPd
	 vKvwR6T2EvogxPwtBC5gYF9v1ojlV411U9n6442ABu7ZP0OUZB7HyGPWhPR0Hzyq0r20o
	 71CI5OuGA7WpOgeEgA/lEknHFisC3QpvNFvAhz3m2pP6EcWk5olSvG+iQ9+XKCJpPk3GO
	 MRY0tvACiH0+VDLwQXRsNUirupN/J/qOAa5cLB+mdiSkpPfDZKd9jb0+jJZmB/JwRpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950437;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=0P1D1kFmQcShoEaJDh/YS160MaY6bOPxdQpMuwNLtA4sN1+/gkeEWCLBjjwsCYRbsWaz
	 J6paD5nnJG6xxjgv42tRugsKCOInFtLZgQO1xFL5NGA/GN20/Mcj4VHD1kLk8nu3sH6Ln
	 4wmhd98aN9n+d6vLEE+WZciVyLfzdJS/gT7H/1fKPebgZpYD9wSvcXQR7j3GyLZTnKwzC
	 FcHlLfjZctltZ/ij8nZ/UDHkEYxG6EIPuZXAgjDKvV3fzjr5Usf8nHXUWPBAp1Mz2Xifo
	 NBI5B9p07ufhfO/8yglPAf6eSNtkpceweTdSDApzb4EkM21b6TnhxQxumKT4tegwAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=A3TY7RkG;
	arc=none smtp.remote-ip=66.163.184.44
Received: from sonic317-33.consmr.mail.ne1.yahoo.com (sonic317-33.consmr.mail.ne1.yahoo.com [66.163.184.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AF0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=A3TY7RkG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950435; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=A3TY7RkGe9CVjJ9ur0AilMJpZmhWs6AwHCmMr0VGsl86JcQ+uqzCwz2HyFf3hKOC7ehzxsVXjbl
 sYThUK+5X1IO8j3vXlQ6zTLiMT6B+iPrXTUEEqt+vFMA+1cj2AWf716zVJefMMx6ktdPOzLHgXL1D
 PEazTLuP+tmbtxwJpFnPC/hEF84mxZ25t4uEm27iojUkig/vzKnxaRSqHua3J82DksiJb0w52dVus
 iTfkePL43VcgJ1tr5MJBKlT7b5zNtNDUmJZpTGu2GWSpvlzYXucn8VFBBBi5vyY52NwIxyvqL5MsB
 Gxuv9laBayzF6l+6H8Tki/9CqPZXg8lWiGYg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950435; bh=GdERx70GVJ/aT4McLKBk1JX6TCgrxVzwFrrjZWjycor=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=YGOq5qYLhozWs32D2I4XHjlhcDi
 jkEuv2nTjSIQOioB/FtrZp1ZxaX9oAxogUoobhfIaupMalv7NcLPz0QYX2QXk7u/Y4NLUoObtwdxm
 normZo/vgHPhN3Z1PUgqj98qZ6WRnXs41hDNAGZrCuCxUumaf0l2I8lYYMJjQ85J5cLv/YV4IuGC6
 ITNkJKLhL+KS0CsYHjM/FQGuoXu9lWHVaWdayDQSF6THsyGsCdHQ2Brile7lkthFDDSzGd/FXTRfY
 UWn8ZC02X2qMs19DBkgumhqPWSU30///lrKDJGbBYeRa8nFn3hYe/+nWMV4b77rWmoyDHgy5be19v
 cRM1teg==
X-YMail-OSG: dqnWHvYVM1l7vzVVHcipBTp4rV1noSSpzerCMBfDKXwVY1YRZd8gqejxGCuGRda
 GEd6mXfJgaH7iMa_7yqexjwub9UKTIT8LbKJEqcLFYpuoCMse5zgU5.5tew1X8XrmXqCIzwqHVF1
 zNF8TxGJUtWZT0xSrfkTnJAekuhF5CRB.eYJzwN_UbTHQjOWvS2.xJ2GmI6wZxl0FLd.k7fMxUbb
 gy6QoJqs3XboQ99M7NuRheOHa4HGY_Y_td9.YJnDKswbUYXQHAZDd3LduRwjQAVHSPBds1CxyJya
 COXCD1PNJr3DEtYFXzgJ2drcuvZOh4_eYrRqREaGQWTjo_Skks2sfGo1IxQkp9pC7E7u8lxTebUN
 ZvToCgn3smDlItZEBIS8ldGcCYaYYxZL94voCaFcAvsgwwGoJ_aIbPxN4NOWM0yCG88TKdcXeoJF
 RaZHimeMg7QDiL_QkVRy6w2.xrecIOfMK.NBwMmzI6QAp4m9.RL6ai475dn7RzvWZiERayfXnYWM
 5o8S8jQzU_MwmDeYUr2cyxKAZMYv4NbRM5XCKJed0WGnEzEEY5zNRgFr.D54vNgUe2LCuf91uHR4
 SMJ1HUF6URQetUTYxO.DU3dJhuKLwqBoD.2MBKc0mGC9UShvRrDGDsowGm38AbznA5QVtLcV5aqa
 TNdQizUyRxLM_kezoIqSxH8le80z2T8CMYXJ8lF.gnsy46tgOfYDpFkLT1U4Aj7u7IYbJhjRXj_E
 5.90m66Q0iNgJKqKaBvTwttepg1lRFXBCbybpDwqFpOy0Ez0O.._5PllGmt_Jrt4LidtgoR_oeSW
 79eXhXZYFACuDJykkgb_gXckKE_0rq_f137eGaR8NDVxrT1H10NYnZ6OkRmNCyi5EVLq8MFdBSmN
 aTfv93ptYfmIwpWkmZhTCls1thV4JJ_XUiLN3y8oAbneluITiui_a1794zWmEAZyya6WpWx7NjoZ
 wrriHD3m11xiOmQytcomI4E7KCl320npqVhab0EGX8aqYoo747OXLnbTdQb2S3Nsic9MmIMR3jzl
 yBzUjjNRvlQ4RHevbCjUeCjw3bwYPVbFYlVpXTy2mvOCoukNzXFS6niJE7JCpwLK3LXGgXIbtFOG
 kSDC2UDXQnlokaIcppPuIZh5NHZ0l4vYsfhXxiCohb1MBmNqqpPH1VigY3byIQXu4u1SdS_DXdyM
 ra0.LTR.wMjhfo4GyIhQpfRmRtziurDwj0C8jE2MAcuYBd.fwG7OgyLK95o01OUHKBRLXedSxFR6
 pzxpqsIGpKhUnCZzknHUzk0UpaTrgzeDAzHnClVql29nyU0tT8WG9M92y0HCM778tAiUn5GZJiK4
 TJEMx4CZ6lThgkavKj9UZkKOjIfYHk1Nx5cooTLUNUgmacAWIECEmzrn4kkAZUux6W5QwGxSeVsi
 PzpWoR55CfjH.z3_qKI.9sRpy0WkJyYyT3dRDoiDYLJO7Q8OUKQoWduSU4Xr3GgFZjM3IC2K_wzA
 pWZ20CsV4Zqu9VHulGbcg0FkU_TRJrRL2yCNctPssortY2JrC77C1hacwnHib.gqAvmPOAM_f6Q5
 OlYScf1X1Aa_1LbUsmSleqU_3z3wE9JQ5_wbSqR0JoF1hIGJl.8nXdMjyYLgdw2u.bSgIK428ySC
 W7VzIQbGlS.flY7S4IMulPGvGDBvylCsP__956qcuvbmxPNe5k6Gap_NQHdk6IxcV._gPs7Uxe1g
 D4VsEAmxZfaFaMBM5MkYN.XyWuP10D0bSoiTBrvUZPJf8YUwMhkYuHPCgkfq7Mwv3jyhOZhZfesr
 gVduGxO2p16F_E54rLPWsua02SKYrJEwzfTgffP4bQz2KnnqH.xCPP68JaIaRa1c7oI07FQU4_vX
 6yLskUr76bxx0bNwlWX3FZviArGQOAQdqt0rj5hIGDItwxNlAqso9uNbbeXDlQlhaHonlQtaAaf9
 tCLqAH.iAl.CBIjMhzEa.F5vKzYT6eynKikegGzCfarFky1m3M8MYM9MAyk9lesgjdZ1TAHuV59B
 bUuNTNXsOY2CRxA9B04EKOtYgeKoonsbArUPbYx3pT9r19dwuEQKFUtqYElQVMJMoqctICx74vWq
 7M_NH5OitJlk3jWt7SZurx9kHS84eYlSgasQCtDh3CQKokPWQeM8z2o2M_N5RI1uKm6zgxXDKuqn
 szLT0CgYpol2KGid0jE7KMl4OU6Vjz1kt5flg7RuPWv_rOR9WS2CDOZPY9L9GLXdBu3n74ZWNrAR
 S73R4ZELvFJYzKR5qlKrs_ep11E6bedxZqlJxPfBjSUcQ7JykH.jpfh28wLaS_zRpzqb_8e3gHPV
 KKB.eiPDyoPpv.5OymYpaWiMUt0iWQ_4vRuvVtA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 32d1175c-7929-4636-9491-aaf5f388f6e4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:53:55 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 391c3a7a91f9a24e35ff49a1f6f28fa2;
          Fri, 11 Dec 2026 00:53:53 +0000 (UTC)
Message-ID: <08503c83-d627-446c-bfcd-d821cfd7c63e@yahoo.com>
Date: Fri, 11 Dec 2026 01:53:50 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH net-next v22 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
Content-Language: pl
In-Reply-To: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

The RTL8367S-VB (chip ID 0x6642) is supported by the rtl8365mb driver
with the changes that follow in this series. It is identified by its
chip ID register, so it does not need a compatible string of its own.
List it under realtek,rtl8365mb.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/realtek.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index 473facd..ca775f6 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -43,7 +43,7 @@ properties:
       realtek,rtl8365mb:
         Use with models RTL8363NB, RTL8363NB-VB, RTL8363SC, RTL8363SC-VB,
         RTL8364NB, RTL8364NB-VB, RTL8365MB, RTL8366SC, RTL8367RB-VB, RTL8367S,
-        RTL8367SB, RTL8370MB, RTL8310SR
+        RTL8367S-VB, RTL8367SB, RTL8370MB, RTL8310SR
       realtek,rtl8366rb:
         Use with models RTL8366RB, RTL8366S
 
--
2.53.0

