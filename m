Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263857;
	b=C5s7Cs3ycZoiMojPMhzTYkrPRVhOqJ/bHQSnTXl9sADu/iA+PcXOFvu2EiEK1N1h0uzi
	 kwgZd0oIHdwzkCOJejzt8WfzvVlwxImm8yhA1A3LPhKX2VlCKq7ad5X6c+ukPbAiFMjrm
	 WxY93K8by1D9MlLdGFL3Mvoo4iKvZg9NGR1Lrm+siwz50cmQVOHlZ4dGCC5H1F2VKDZYb
	 xPFjzR1JZ8wEtACfReRDj9Hjd15vdE9wUcRL1dW77TJ1HqUoTe5Zm/sO4yZkFaWCKvCVJ
	 4pmbrpmUqidt3OzIGnAEtr4EoT8OXs2coOSrwyE8jp0EAiERtsVQpNRbOSAUhixSKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263857;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=vqCbrLk0rZ60i29bFRWSrB5Uk9HmVmbnbUHDFxNX17ypB/aXZikrRIMoz3MPUpgchUOP
	 o6sAzkn8adt8vibHacXJm/KDlAKkKvfwtBe005vcFxyhtrBsfmsQpCiRk3Cf0cUY0zXOP
	 kxB2ybnwUPbJ3l/e2CgVYq4di5ES5wQUKp9OAzFULqj24/ymdNBA8uD6oio0LaVhkNLNG
	 5p31PxOn5w+WNiugj7TPHR326Em3D/4LikZ+2km0vIfRFS9/A1o59GHS1w6fySFmj+vEM
	 afOIDg5PaGzSwT0tMbSRj6k6kzQI/ihwIm0nvhs84J/feDPXcRoJemr8V9JzW7OnqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YB4pHdXt;
	arc=none smtp.remote-ip=66.163.189.148
Received: from sonic314-22.consmr.mail.ne1.yahoo.com (sonic314-22.consmr.mail.ne1.yahoo.com [66.163.189.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493F0606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YB4pHdXt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263855; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=YB4pHdXtZnYT6G3mldC8Rz2IZLWaoO65JDKQNXHQkhLC2xSSnePy2HTsYbLl4hP1JJnw01G/zH30+id3QAaDGPaU6+XqC6vNClC4tYROdD2bWy6L81pe1sfXfRIKt+MWdAaaRlVk7kOvS+ATqcO07GdyQFSFaMex6DfKT/spGQIzEX9ja+5eeoYhbK3UxbIihrZCkUv1eds+lIFqzY+TtPT9cW9c5PborxY37WVJ14Voa8lOtd4i67Bk8pQp8YmT6kB9As4SANlkBRVb77hJd64gYX0BldnLTM50tyq3U8CKJsCFOhKhG4G5RbhvJN9ErLoMThESYStyDBAsptvy4w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263855; bh=PvyTJhfyIqXl5vWyknw/P0xodVVMrneR9JgT6rZvCUd=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ELXL6cQa411iCmJKv8UbuwnbMg+gPuRI3pSKYLtwHiIqg4j+h25YtZr6gSSOXxa6f0RzWyzH7R2bggesfWadzU7JF7iwvnTdZeGJcZe6q38AyrVkSxjpAdCbe3ah1lCRWMbYrYDtNNUPNPpvKWuzlW79Uh9N3Ud01Id/bd8vU9FXAJ4ajaHHKFuyNNb+KOuW1aj/rGxLADhYs8kpbTjs5/niACNOFyg5GNWKLfUPB2plSFEIyDWe4jnASWA+I039jqU9lfPn2HVACSC9xKiT8PHqJrC65sOmwjJpFLf+lZfrTJCGkSWoxM67Kms5b4cHvHHDpc/6IS3s4SEfuiqtNA==
X-YMail-OSG: 0L9sLHoVM1miqlocsF2Nov1WT8UuXpo8Y.b9R6bqpnzHBMKex1Xa..mUTwNSpt3
 .71XDmbkMHHpUxmzmhUoc3E37vaQdnOX1AzpvZOAHo1vpkcHdAMwy.ke_zGJiO.n8uZMCzR1tIgL
 P3BGulrru4ZNm1cfLLDWA3b0cC64n7uuotTj8sLwR9eDFFc2JbUwGBz0LPZfGde.a1F46AdBkatS
 Z8tB_DoE6ArWnenS5hHKf6OASzx6gUKUlw8Dholo1DmUpchi2jS7AMhupyk5g35femdQqzyNEGKY
 EBttp2IWWMpkl2yN3VfZ8oHgsCw2DTCvTdKYNmnKVW0IASyz117uitl4y3JR0sY9zLA_mFH6oENa
 O4t8D9T_U1xvA_pcgnel9mvBJq7m7JmAZUZOaCkPwDisCZ3G0ELo8rnGk4EaiKmKLCShEFMAcgyr
 krSc6MOadasX1Dv0HAbn.bPUGq5HdCKFjD.QR53_f54Q_Wk45hDSYmAMzkFx37SruKXLPejHqMwP
 .nyejOdoRn8crme23DpWLRl6i57RZn3Pz5ae5qDAOjTT1wnhmDZzo7E9C31UHcywi1xVGsMo.j16
 nm3qw_GX7vFhxy5a9tozS.uNWlLxw7rHKTwDgxABLI6tkkyqvotgE63Tt6Or2KDatexPUD2yJuwF
 xeFXmd.sH5dP_XPd7E7PJtFLrglc3A9F78u_OD6qixXEpqCP2LrlbWG7q40zyRnH7TzE9w0yBdS1
 3kYEd2vrtwOEgjblWzBqU.ZtBEvtLDrJYsfjpinKDhH.0Xhv.Q64ararkfopJY_YFOd9jqoVaBWN
 A_zTrYEjafvHiKuggVTPObgzJJiTZW7w5XEqDlnFs1t.eJafccTxQOIdIGUmzbz2oLLjltCJZd11
 dMo1DTteweavDPUNAZHkboffZr_htl6YgI95YustdY0kmJjg.T1EBk_hQa4wGYxvn5jhduEx20PX
 wbeHBKrhUB6tgZ.YrCJKG9aVKin7NHvvsgZk7MLencSys93mVWyqmwjwdW5dlEoPkUlzJt5XFwvf
 0_2mZA_t7DJZ8XiA9rTZt7VCMtibChrYQzCX1R7M7re5t72agH_fxB7_287Df9uNl4IEz4VyvgvS
 y_ovlA03NidSYf5Dbd3WljAy8m2NlT5DeWrZqvPy70TvE05rf.KDWaEJGqMKI.pSDxW_pcp.Y6zX
 u37mJjIk.6c_hlPQhr2LNLk0uI0r3aCqhvBgcEmIi_6s3cB7ynVrKbf3.oupyLPIq5J7ngZa0LQ_
 Itl2MyohLW..a1psrG.L0Ga8ah6WceN9e7xrIhkpPcgk6PY9YpE13VKKKhG4_WvyqJg8bcZsWnhS
 P0fp0UV8i17MdpyGUwlfOiOJ17i4Uul5zShVJ8WLJ_2ZPPfWLKLGqg128eoRuKkFhKI9PNAWqLOL
 zno35fMMQppO0lG3Ebgg2bKhoqDLGJL58j5wf4gxPd78VLUc2iGzGbl9tH7QEO4_brY9dI9q0_TM
 tWlYxHAD4ApFIdoAsaALL78G.zLFQ9t43vOgX3nH_6dVkBPvCb05mkMwRYNwTjMP6ZQOvzG1m70R
 yhjDbKZ5Rh8tmg4fgq8061JPlVMsk7wBFEgYCQASLFs9YeisWIFUFMtTAWBJqMhhdVmhTThue78K
 1HF5nrrUhcRYTO_4BmFEFsjeCfs4lEi5IT9bAQIZgllX2e2ieoPHbHA6QOtot6Nhep0uBCAc4QEG
 jMFC1WPfbDRjrzapBoY9HNL6f5jTXQTouQxq24eJo1.gmTokx4Gcpoae0bg6N9N0._JHED_sgBuM
 vw4ghZLuL__mlR4LJ86tO3lsKakjp7s4n.XQDxntNTTcWlcTEqEAk3ljovRi3FacgIHgSVRiwTPl
 WGeUMwmTHtVcZthZkCkR1U1fxlMK0eRw4CtJGAFpYnjLntWw4Tzfrd5pSY_qRPviw.RYz2KXpgQ3
 uZfCLSBS36k_7FT7AkGy7qUPcPBFIlKry_hM9CwEJ538aCfqELeWGUxFnkwVyXzNlyZRcr_MWK93
 6BpIwlOstwsZUY9eVCMm7BhrNvU91hVuCGRUFL6iQp4QJQh6R3HJEOtMtPzSH0KMDM06pbmXlnf8
 8WZ4.ZypKpBP1zw0zc3wo_jFitMxB3xSis5s1r3WAzeCdXXrieg9M0K7D8QYQGpMJtv67kLieC.t
 hGRZNAH4JP99fZRCeCDa33PUlv0.xQFF7PINILagwfQX22xooQWWCEL652b5zScGwz7TefgS.nRu
 mFsXvCpl_MfQQAePKspi7fIr5ldGfuF4jw8GvOBjdN1HM4wlbboKoiu2GeLUgbouYXXq4S7HPnS6
 kiM3rzewDqVnWEuN9MlmnEk9GPfLlkmeRtQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 335bd83c-bc22-4f7a-9756-367085b27b37
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:10:55 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8763db0375a975c1c174d03f1599c151;
          Thu, 03 Dec 2026 02:10:50 +0000 (UTC)
Message-ID: <55b1103d-010f-4ae1-8cfa-3f28ca06911d@yahoo.com>
Date: Thu, 3 Dec 2026 03:10:46 +0100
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
Subject: [PATCH net-next v19 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
Content-Language: pl
In-Reply-To: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

