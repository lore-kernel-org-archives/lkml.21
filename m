Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075079;
	b=mx2BhycZ0H0So0fcno3s7fx0+SNqRNbuvId2j7L3Unyct5xZafpUiPN3e33B6kqsk+Dv
	 AIKiXocP886uLj9X9AfV3yvw8cxw3Z9zluAskyKcABxqRfJ3eDTv6emO8ZjYfnKLVmeIU
	 EWrPm6WMrJQKAirhAHKmsMcMnUldLgDuluFCD7BkVx4SWCifFsb6OYlatrCN7Y1/hxoIj
	 DBQbBOtlX1VsIhTQpbiktkbj/d/VFSRcd2yotPOzAbyZWcz3dBFz9GGgmVxtrDbYWNcEl
	 BmkWZVkxrbgP7xofXvUWh6yJ1ai2DMKpzqhSffX4p4Zlf3GovOOetTOggpwl/7heHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075079;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=tBdPToicC0mrsxOAjDjCJ5PF3TVd8OS+CoaB93L9UVMER5oudNkJR2+jgY8jEX5LgV27
	 7ORaL4Jc6MhZV8aV4JC8LuO8yDsKQq69zGWtlVAPfQw657FB9P50Sp5eMEeKuKZejws66
	 oTBuXxRj8v+5lzB2C0oc8Uo+cBy4KKCLPtfOMpvV5h1fwrn6iXLZJ1CLVT9885mhBlSYV
	 RTq+2c+UExLv4fp6jqKNJvSoOMGxc/jACQzvoQvRLxCiLjLNCARau9R7w1u9ZKtpqvShF
	 /YYNPtIo+2corriSB3nb/mCs22g2Sqb2jymxpw2r146Xm/cl8cw2fRXa8jqMQhwbFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SyY0COcv;
	arc=none smtp.remote-ip=66.163.188.147
Received: from sonic303-21.consmr.mail.ne1.yahoo.com (sonic303-21.consmr.mail.ne1.yahoo.com [66.163.188.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB65606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SyY0COcv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075077; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=SyY0COcviuGd4NrbKxxafQoxkgSA7PisBXsC0osGh/Em5+KJsRLhNNhzFjfNNUZgPdOHck5wd4b
 zHuhxBWtV6frWTnQ6EFjtSZoUTSJIteG9CwqSqoMaT4kuYxnPQ5t9cFr2HDk0BzZKQUIN2dcPCPNE
 Z4zTdgaovspCurpz2CmMjo4wRACOzZFAyrKMfsXfn3pbtBTGgz3jzzqXFHONvYMUr6wBhTLRrWtod
 fBgmWfJMGrzVYXwZSpsNlzv7gtVluT+XLDWCma6HElD7gSUETHSkZMvGYnwLCWqeo0VA1vfHDuM40
 s2yCv1FQuSOuttl/vvbTKpyAfigppHudM5ag==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075077; bh=uph9uuoujVSBrkiVehld5907DnwMfZnk2TRs/8ycJbp=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=BujvO2WECSqKHiFaLLpa7VepaLH
 ATqYaFrNtwzYJ9YL8JzXFxpjbtux0NUfvHz/W8eoaoOOmwSrCozfMyfV0RRcWljX5Ho6AsskmBzKB
 3T4QraCnbGaV/lfKzFnAJFwugSYC7P1TZFEkrzWQGiNbTFLXcxaa0eLvbzDdrRh5o1wGXs4Cn/UAp
 oOHKKNNg+tTY0g9rRK/sptW5+lQDAaVThA87dD9h3UiKUGkCxiu0N2VvSJSvv1f50QUGGUTIeWCXp
 Lb67V0z4G4uMzKeGhkq0W4zLzH623Rr0gdd8tAQNUjUsBZW0Sm9dMm/ZKyjkU9vr04XeWURgu35j9
 x4lxmVQ==
X-YMail-OSG: g2qsSJAVM1koi0FxFygwm3atUfo9zdOa4k5RPIwfiTlp_OJ1x3qiNaoxBaP7clw
 aYPyslGPwmDvywUbnbc2KUjp6mIAmI0JAr0Zggtyf4Xp7NLQOqd54Mk8zur3rN.NbNY7z5XIOrCr
 mTFijSPZ8JVD5mTUn92ZntMelgobQV8SQtTVpoAvw3TJOz6vSGoqNpOAzWtRwRHjTsUdM92tzVSA
 liYkzf3924nk9m8p.NGFf0XGvM6wVdx9uSW15zVIdsURJyNJCzyucr96urgD0sBaksEsx7Xqc8pZ
 9UhITMNjKxOYL8Rm5F5DVSqcKbnozFwrGK6yQ2YEHGxJYgX.o.AszP5tpPBK4ERsMYoE_nq0SJ3n
 3_0U4vOyiK955eBk8ILEx.EBF2dQGvMPzwiqDuHn9egoRF.29fq3AZwjl2iq3_8vRRshBppP3V1.
 j6UGXn_ooqx6K1Yf4pIiQS79thUnohKR93m43MIZaX2DUIeJYE9nvPv_2Qpr5ZWLrK1f7QVIn1sS
 uK0Ow.4Nd0Hsn0LB0K9eoA_Xoh53UNwJ5U2ox0WPOEJGNKVrZjxZTgR9ouWDhjmuYsH3OtTqsxMq
 Iii_Dq1jU8U3KA1k84S5UEYZPmkrkHnCZDMHa4IoKYEK9LqlQxz_AHMzMchukH5_L1ITABqnW8z4
 vSAdpJvP.O8EGYZVoEbRJadkdvxvmGMKgznP8RmQcpO5aG5SZOeRtF8ezLir8euqh0acVKztDBlz
 2VkBGfXIhScTJSuF.hjqFAZjZIr6b3LjrlhVdQ2QLm4Dk5tFxXSpljyYz7xQh4cW5.mcz6dOaqy1
 AXCTHstls5vC8XPtytb9R01LZ9PAr8P8KUugGqCQIvHatSQkz6UqurKj.RjxductNtstn4uOfk8s
 fP05.JXLwg8hpOu.AqFANXgYYxYOINOJ6jbhA6T8zr1t95WFbp1Erb7nylNk44ccGJOIeSJB_9jy
 9pJCl3m9_Xi3ZcvkgIEFhzWCMf2iYM1Q4U66pEE3z3AtnRyh1zZXeWB7G5BoT5TdWA5lqwL9YvmG
 TWxlHGQur8GHiA2V5SMBSaNOm.l_5VSSdBbp8T7T2YUN6TY9XNj7KDW.yPmtHTFQm711wblJY04K
 fZax66IQKn67wj7mh_YhWleGyrXpY2d_uc5W0JtdTOCCMr7DpTMKlz9uzSfgkC4ydYdOcQSdTtMq
 AncBE.DGHgJF53GIT0ddqZWJgcUxspqRv5I8b_wqpv2uJBKfra60WbW9UWIML.tbGSiptddRCNW1
 o4r7OnmcQyhtajgTLc_JcG178ngWd626mhaspVh8RR5HflFQamLmSISh6BGMZV9Ujgqa35chY85u
 6II97AvYU3wc.TQyE_MG8W22V5w7ty5vo1PwyFX6nKJ5tfZH1GcnJX7DDR0z4FcVSgoL0p8EpMUG
 ZU0rRvbBPMxQIT2KLogyikCwR02R.REzFZVRTr2QZiTyT7FV4oH1lPVSciojll.M_hhUBD7DMxib
 0cfOPBSAAkPs8e6w5PQkx0f0gZN01snuxB4Q.U7uPTNpUAiWkkYvL6hCCKCAnB0Ht5bv3CGvDmOT
 dg7PJWuduPR2N4g1u.FZXrtTGII1euMERyqleRO6UCqhhdYSYJMIjdWAIIP3cJnK7cf0_LVFGq84
 Ko25ranPQHvrDEcblM4SD0_w.trY9LhNQjcIjvCso_jeKlj2Qmnn1ej5OCrNXVEtqT1emmF6PJV2
 0LZ6wNMeIoK45ODEu.cgCBDXF3.xD_3oayohQAJ2eOFf3k.bigGkHocjtfgSyX5GZ0T_OduHzzpR
 kLjitBYQHWn3cM5RCVRA_9hlWw5tUv9bZIbjXhH1CXXlQUWSchLlmcW9D9Sj.IkZc3R4BRaB4Fjz
 FbJ4.HP_oMEWOMQXGGTkcq1K.xGEI6HXrXnEqxK.TCI_rsBDR8V2T0wOWJ5iY1PPauKGQ5ms3zIX
 FK9BMrIfJG1rn9u6N5.byB70jIHecgnh1ug80t8vMX7ayWUGTpOZi8L9PO90tV_orJdQj6Id3Bq3
 z7t.HzJuWCYTfArGsUP1so.flGtXZ.paAXJ.XQ5oqwFwb_g4LWuDbRWjU8RwYCpB14PXTHJHzFrn
 mLDDWH2ajOqVNz1SV8lsflkwIVLvG_252FtzU7dsY2XHPKUqnIJBwDQl4p7vjbQfPicrTdSaV4D6
 fk6peI70nFvbBPKKovIBQpufUiF9SYA8j6oFSUCF_F7R4UpgPq0VbRDWcRHCOepjqwIWgLfIuhDH
 McbcfoKwf3vDL25ufp37UZ53aL6pxmX5IcWGn2CynjJ70l_HJq.7XcZc6SZkMviTaFtxhdeDTLuM
 ab98D.CFO8ScX4oIQDM5l7gk.9_LSxfcMW7YLrIvv
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: a342b6f2-0d26-45e5-b247-73fafbd6fbea
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:31:17 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8048acf8ba33f38c744cc1a0bee4760c;
          Sat, 12 Dec 2026 11:31:12 +0000 (UTC)
Message-ID: <cc670f41-51c6-442a-9e12-f3dd25afb300@yahoo.com>
Date: Sat, 12 Dec 2026 12:31:08 +0100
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
Subject: [PATCH net-next v23 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
Content-Language: pl
In-Reply-To: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

