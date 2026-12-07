Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675951;
	b=yO1vhzjFRBX3POLSBCFLk3zbUnPahcCE1s/RyDgswsPewnP2MrCi3rVjYe25gU6Odrb7
	 6cwA4KaiTAwAhIRci6TUM7Jl//oyc18cf8XSFQDs345OJMYKflR4Kyxq4F9QwyhEv42AG
	 BsPO0fgESuHoK0XSSQ5nD+aHKvmrgwZ421gJUs7bh6gjH4zNqyEalruAJx0Bb1QlH6ATi
	 4W9+xsnnQxQZGfjJck0aROk/g49KzA6+YF6QCy8gCZy5F4mR5IBuuSS3mygpx23rr6YUz
	 b7QQACvN3FKs15V/NWp60CfqDEIPdb4ct0yyi6r5mf4sYdT/c3WY+PDcZZ3t3fvZdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675951;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=lwEgSEfZJbW0l29FARn4yXkY6t3phjOrYoF2hFDBMHnk2gXHwN1RTU5nAF6tQX+9Bgrn
	 E7RgWs+HGIE4un93z8rM8DdHNoBGuDkuC6/gLcAQs/KG1UtRdGFQ0mKjROowRy3z9C5nQ
	 4GOCfRmOw8AfyrzMW3anJdWJGrNORk26xbhOld2IaQlswQ9JMPfzrtfkod0fjGSqYRjML
	 A0neWPhCOnlt2y8SpvFbIuYqEGLuaJuIkBpiOwVb9nntwOre7GZr0L4rpoDO+yfeAgHxP
	 uYpvvnsbHfWt4Tp06S1lmAIxXLmlsoM1W4y6W7NU/qTWokVlReZRx4NAcSVQ2XJYFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=kgzVKN95;
	arc=none smtp.remote-ip=66.163.189.147
Received: from sonic314-21.consmr.mail.ne1.yahoo.com (sonic314-21.consmr.mail.ne1.yahoo.com [66.163.189.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34167606A6BD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34167606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=kgzVKN95
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796675946; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=kgzVKN95Ej87ziknRW0DOPaOZvvb4z2bfhz+1y0bK/xQxFDQOqLaZZ9ijmN7sUJF3liAICqxQ4g
 hUKUScNjyCvJ7uLG8i0/q0wRMxW0dZkeWS5UDQQeRU1XAZrHutHHI0tdVtb9nuQsnq9x6kxep0AKe
 AdWgsDw2ClJgGw/ED3CKc6Ubz/nHO/E7WDWa5eNcozYxMskYT1DXblMh0qUJCZ+Tuy3CKzDrQIKFp
 3aJPdQSEZ9AJEU2Bxshowgsj8bQc8n6aXJq3iHdKnAbHB94fQ1ouOKJy3mGbne1jSTTNmKj9z85xL
 A1lrvwAkcYe6mir6rATm0vH43wE3bUC8XDHA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796675946; bh=vyXZWYVR+xlw/O69s302oED5oJNtSyKQCOV35PiK57m=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=VknE9KSo2X18NtKthUQGUTkox9g
 AXl4On+59JUsqV/pYjkglrJRI/4BmwDVCi5RGRaHFAfohy6uh9iyh2d1wch4gTgZJFXZu01iiKtQ0
 NEMGq62JrRIRtJBoCva2XP5pWEdaHgD01RpJdAFbdqPdZzSVgqOZj+Ow57ajhdTCKdfqFaLoGZXuV
 BUlYGXRh1CInH9jf786ObVgXb7o4k0/KCw+DR7IqS6LR0Hw7h1W9mvWEySr43t+YiJUYt60gBxGTg
 Jg4xtQFjuc9hFC8lM70GI/7ehn6Gye0cquTRuGFuziLbcggMekygQSbrgs2PYuPr3vuCyCWaKnOLS
 AXHAxNA==
X-YMail-OSG: 9spJ4NAVM1mIkHGJxcLvIOBe2IAS1JoADxwn4ahicDN5xRNTqdGAdXHH9UplWTb
 s.gJIYQNss.uTFeRMZxqSocLNjz0txmcfznTEKGQhv.4r41yMHip3TyY1Zd9k0KyKyZ7s0FZPDcM
 3mZn4siEeaBkr0O2SgK9Oe821RceAuIWN0rSRQhr_RVBWwNEsdEfzI12rk74xOVt9CDFduQ1BtL4
 _.xAZSIfGj6XuVmzS4bS3dg8wt4g2uZROBWZzu9uy.8dcYoEzNY0Wa02QpVW0jx.UhxNT209XGr_
 kHYh38Dz0qpNjmyYoIruy1sDe9fHx6xj5cSTM85AkoKRtBszXK6n52_W__b4dNcMHiNJYtD6CwMK
 19tUupe16d.E3_9G_Ay67.__s9UZTIAIJi1_I2Mx.0PJAdZmEv3JiRSotkM9A_bVd69ViC78kZhG
 1ZDcGfqNozswDc1TJqAkYw4oXhitAVVZEiCGiTSSI9XijYqtEgbiI_acYKV6hHp2qHvS1o38V9sn
 cwUDHREcsQU1my5s2jOy.7gdSmUndBkmbb4J58vYE_97DaSjyAk.QYF9U_IbJBI7p9e0ZcCQEZGk
 uN0yqCuNwC.kLx3dCBdoOq9U5Nd5L2TsdlxogJoOb6KT.IiknWntFXhVS1dXrNlGXDeECMmWkwyw
 tMxvovpM5Be5upllut9pCm6CbAhbIs3RExX6u4XLbAA795pz0JPLnrZIRLL4VDTuZHERREkyvSQd
 bHLHx1c0ySopsP8H0kx1W1vtVhf_JRKA3Aq5lrPS6Q0_c.opSCn9eS6.k.qC8D9k2n_mJGbc_X82
 MBDoP6zzCZdkDgwnJy_HmXGww46hUeLre2uowux1i7T6iOKuQOihjQ43P0XHBsI8dnzNVszRUpsO
 OqFRxdqTYNDIz3vgVnvpIktF3DwZU5rw9EQH70LdBt_XkwPMojuIIVhtrpBIntUtzQiYQWPUOeTI
 tCw2MRaxSqJrvMUoXB.UYdROPRqxRq0MRjkd6G31iTJjIHdLRFhJtoOJdjFkfBNUExJQIZ3pO3H2
 WK0z4TYbj8yWJI_u43xh7TxzlR16KksLdyywel4fgPS8_6CtzWwoIJDsCOotCt_r71QfUDgACHzU
 _130dTrN08FQHnsAY_rEW_lmqD1TO7VZ79.XNJt0wmscvj8.ykvYfBw4CaYDzz4XOnyhHWvdvfxZ
 laYNZuVakr1wrd6ggsF0suiX99UyTkjKfW8Ho3luypiW9GoPnMTJPAVtb.NxPv_vtdRK86roUCc4
 zUbd3Mqx23LrXGCDqeFLyWTX1ne7aV4QJTR.pIO4l83koJIftFLNwWlmBWVx1VMwObpE9aqs0fVV
 ALpa7ovdH3H_.zl0MCuRBPFzFA5Ka1W6x1dy5DBRrfIX6ZoUsECARbnqefXe7EdMBmgaT19w7sQn
 cfiQAgABlJ8fKcxsBn.jMOUefdfF6XaKkF76WgttBlrkiec2VEO0Yx3F2Wbt_1X8QDfhb_5gkY3m
 py9AzbvafxvE4WYSqqSfbA_cfRoJ0MtQvsm7W2hLuLO37koRa7HDLatrTU_t419nZqHW_Et0nzyy
 LPxkXq3pLAbTRBIvCyJncqdqRhjZms6sdnHjSs_iQY4hBf7BrBvl3dX1755NgZB.7m42R.BeEUr9
 hELfjnJPb3pBkDI_DEeuDuxD_2L40M7U9s2UlA3xCe6xIAv2U5TtSTo7rck5fAXG.PfaBswtRZm7
 Hf9KIOJdcdYJgJmyuK3idrop0svXs3LoVr9oiIcf0Y3gtf_jpCRJXYIgsNjNwlmBxBF4Nuew8L9s
 7Zxy4yRw6GJTnZ67D1thls_DEKYNaWmVmtpoSPb.0lGVs2ZzOS.NIc4_vhMyto3IvffuwGwwX.Dj
 eRDQra.jC7V42ZkgRaKFvZt1mrMwneTMi8UR8aeyEbGfgDr.ZVxZnIzztoF1r5NJD3pE0LyVlTEv
 pOQ3TTu62D6VgDOm1EIDwqIn0o9_bTXLI33Ex4rYliiDL4NB3SaFr4Qfy_lgJBEna7krHyiYQ4pB
 1JjkyXZTcpdNPS32A4W2HXqPes42DU.VXWbdi0FSBg9LosrRPkeVDcDOVo04nUvdWJeshwHsSvla
 K0ZGd7Pp92wTRH9ocabOx_zOb0tlDWe6gV6mN6AR1pGaM6IOqIYBY1LcfcLzmQxqaolCYbm4OU1O
 DNy8pSlsnY2tSGhO4R5noTh._o3f1hwkohj_P6I.uds9xpZIcPg4yUBfAb7cMcqwX8svVSaY5XOx
 9AfWKnfiNQi6HEj3lkj6jsT9fVxfZ3w.UkwOB2eO1SNaRkVGUGHJGNLDWYqX4KFAzVq3S_2gRbov
 k.imYhsVIrq5h4XxYqvkmGQiS2ypGTLLMySH3KQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: d0389809-ab9e-42d4-b574-cca3ca3569ab
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:39:06 +0000
Received: by hermes--production-bf1-8768df57c-4wzwx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID f632f7a3147823e49dbf1636a6fe9ee2;
          Mon, 07 Dec 2026 20:39:02 +0000 (UTC)
Message-ID: <c3ea0745-739c-46ed-8ff4-6542b248e2fc@yahoo.com>
Date: Mon, 7 Dec 2026 21:38:55 +0100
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
Subject: [PATCH net-next v21 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
Content-Language: pl
In-Reply-To: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

