Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964806;
	b=Bs4uDDsTdBzFFrBXhTOERwiQsbMbACjrOiG/FLkUjc+AQP3KFpaB6JSmCxUPNOOFR3k8
	 jtsPzx5Sla3h12qRlBgkEsTOewKooGecECqP6MbQlWHN8nGRct9xCetLrMuM3zDQq0j7l
	 BjR7rdSWdjwesHqvvos0U9cz1ZLWF69mrpD9SCCd2lPe9PH+BlS1CDl75PG8zUqZk0h3h
	 6ZtVqnINETa6skP4/AeF+cRWkp2xnITirDiWjS/9Zzbo/Bxda515BqkIl4/x1KmVVzF3X
	 mNRnuBnHQwJce36Ikao/RafU+9Ued6xTvsXZZcICFWlFLA+PFOgdQTqP4+Vj6cECPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964806;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=xitW6qcZ1ejPPIlKRlgfuIti0JCVeQK5wM3CIcpHvzKXQVsowt9t+X5gkNIOMCodGd8T
	 v/S7Am9mpq8glrUIWVl8tIKYn2tnUNrqbw6hH9btdchJAqhGi6eH6oMfj6zMm4rVr7Xno
	 amten+7/lXuj4mCQYjNlX9C83S0IR4TMGeWK2ogVa32KUibzLrma670ldr371UitVwSTs
	 69hylnmyHorXZAQb2skOSq4szukr4FUDfj7vnbykTnqzN08enZr9t0+ZpVubqgacNHrNg
	 PsCNsY9hds0mZDEROEXkShVWC5Ar2g1HRwHh75GLXaMDv5XOdrqvFO7ED2wwlfLDDVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mHMeqd1H;
	arc=none smtp.remote-ip=66.163.191.204
Received: from sonic312-23.consmr.mail.ne1.yahoo.com (sonic312-23.consmr.mail.ne1.yahoo.com [66.163.191.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F255606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F255606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mHMeqd1H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964804; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=mHMeqd1H7uiEQbmrOdDvkii+6l2CKydr0Rlesx6cHUU0cxwzDAI2RUqbaOAtrF+GEyOwDo9OljrwpZe8iK6JpA9P3By+os2b7LryJICmkTqkFTwfaTCyDLgF1eefev6foDbj8fihdbdiVmb0oxbOp/+nffFxBTE2DC+ohe6NCa9d7eUD8OxowdxRjblO37lT1qDgpe/eyWm4ct/xyl+1ywIURRrSzRjaQHT2tc3hr1NoTQnv+nt+hogoE1k2H00jFMduIaBM7ZVoyS5qDhBtr3eU2zZ2HwwqNi/WIsA5TnRyD6aonlOhcsNhwSBsyEaSslZETu6yFF9kLmVkXe5xXA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964804; bh=bvE7L7qvuNJSKkRonNXsanfHbBUAopVWhWCtiwNYEiV=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DbwdKu5cOjLROycCi38zDl3foZzG7b9X4x2f2srQI4VD54SIroycx8IpCL60mVnMkekOzGa1XwcfJsrOhbddv/a4nfY+fG31x6e0dprE7mCJFS7DZgYVM2PjpTdOGaNLLTLZ8FgW7zizIaxBl4rwIXTSSXkpXkjW3rP+/QBrLj0YPlq43Cw8LNUcGFO5FpfT+XqXd3vlQashBSD6iPG+O0jrYQCqTphUjSZ6PWKiqPwyxMliXdrMEq58VfBvBLtX3PU2nGIZktpeT5PDPsen/PVSIhaSqdbJKA3oirQLtwMsRJYKxUAuOsnUMXcbt66MTjWNopdY99v3ousbHE/dSw==
X-YMail-OSG: eXpVNh8VM1l8W5y88T_oU3ke4gN6j5GZzkbPtjDKS6ip0WetIfd1CdwWbGTarqT
 slBLswtuelG.BJSljYRbX0kh5loTnz0ymxZCURlS6EmB.dqne_6el6YH7IBiJegP.SiibP1gUi_.
 mZ9i4lwQhlTpbm6JFr7MB.62WdByEFghUcA99na4lvpHnZOsF3sDQEtxrJgHLH_xpHlaz_dE2WDd
 arlgcOoO.2hgY7wMbbHG8z_f_LI6A8YF6caI1LXTJ.E3zBBAj7miA1ntgv2kex6Ad9lSyCAN1lBT
 JZS9rOI2SgFroKc1VItouPGVn1odRmawW0I.btvqGjQc96mlg0oSskdA4_T9Xgx4WujWCO_dR3jn
 aeToKa_z6AHNZQS1FcNuczCNQ7tNvmVAD7v7x9tfvKbCLcwrhuSf8qceIXmCm0yEhC1PQ9HHD1iy
 lpXG_P7OISV14KzM80wLtsT7p8yvjEEFnNeKCouHHXhckrMpLAYCPsSk1iKRyT7tpGVs6.nERs2W
 AxCCmIst.JcTIuWFJEO9zQOp7pMyYUE7scFJFjhM.NZX9SO7d_IjqRdzwdzF5VpknQslFxUlUkn.
 n.t.VGFiqRyx3PikEXfDfC44jklpKQnPO9XZuXvJG45TvPaAo3wmf10SVHzZWiNAOmFM8bsVGkEJ
 QDBBEcah_1pufhQC6drMSnY6lDoIJNl8TXY.X79vo3YLtBpiOJ1ExE.ATzIujjCaOty7rHrS2rmF
 Pl39CHkFtjtfKeKjZ1cmb4ux_MBsKgTlTrOrOBL8g0KMkx0EcT5tcB060GdR3Wt.4Ro5C.rndeBC
 i4ERKBxl.LraAAxb5DI4wZs3TuPMuDEKXUKrHL_TiUsIv1mwZwGWmF3jDrkjHrtXS8oLgurShZXW
 5UM4gH58Xu.FyB.l4ET5sYHQYm8D5U1dn02sGwEbEoHXvRhuK7sPYY611qe.kJkC0VHHnnTQMf01
 oaGkdHr2QPG3pQvi_Zm9FZQkOPmYTe_npsKN0pW92VBWarYvGu13w1FC.n1LF_Kj_aHZiZA8n6F_
 z.2IaNsGooWYobpY8WTjqx1xl3FgrlMbh21DenlomqnhaMC9Rkyx3w8oECyNrKG93vTYRakNcJDR
 XSj5Jiq_ecb0rHxdnUKNSFF4RFonQtO5YSwu1u.O6R3scf.AVgvV3Iq7IpIFrWODXRBphch6E39e
 eBktemdFN0tPunusi8j8YiDKC241yDmbZ8Fq.doW_0E53wXuRqym7bTXln2x0nlGsEXPENFg_IWi
 j0MaRKSuMxPbB.7vzCgr4ooNUPnBv6mNFzqnapeVSExrhARQLxhqoIDmOQio8YLQq8D5MTrSMB7o
 JC6KXxlkcOscyYQCEug1Ss3GgAdmaG.DD3yN7f974wzJelZIaUqWQUjLDz9hhIO8XqkoracRiJaW
 5xKHkypXWh3ruuF0QkgwV44jFqlGyXgKw2NZWhng5r.Kikbd.FGOrnj4A8YAeHmO7zy6OhSMbJvx
 ZM_sPg.fr6jEOpQBhZFgSG0kMU6TlW1URD6K6mmtdywt7nL4lhAYUAnSOcP__KHAd3NUxPpDLnB3
 lvjV6lNDfe86l7nqJep3AyLSFts3Zg4vwMiCWcsXsTMODf18RxbWi1H1O03AWwY6FdNwXaIiGez2
 sMbXLg1tA1.5MCC4NoNwK935.gsXfwgdbKMQhrZzPAe4beIT17ijWFM5EHGLYzdedrYERulwqkyL
 gcm7lLxxXbcb1NxZeCSnxvB_dlafGp80DXQn2OoBSpHKUkze6cFt_2Lfq4Qs13P13Zpbuk_u6jsE
 Ftgy4n5aRek4A1fFUJCagdiaPwRHQqz3hXcOPelp.p9DQmuvaTD2xeVY6IlTvNEBxrqJwEkcG_0e
 TZAM.qwP3PyWHZ3nt3avjagAv6cmDpB03GWBvD8zqv0RII2BHQa_P6L96bruVVYpCHafG9gWd4q1
 1pQahU1RrcSLFVvHrm0tykOCn74hzkXuINzvpv3uquAVaWkzHfoznt4J8j_6poP6gI_E6HpFVOKX
 r_HGY9hIGVMtZa7Ysqs.8.H_.HdZQy8im95BoHFwU_33DvwswS4S6RTmSuCSsSvGyze7oo4Krw_6
 YPtLPQHJMK5pcJ3bP7cBVqKtZiqLgCPt08cfBYSdXFm0cDmN6m7UmXJwSiDgzP.oVq3EqVoP5YHe
 m4ympW.8KzBtL2zSR.QnQoyXi5du8Bnmp56lGrJ4ZLdfTpiyo4BZ4SwCPOOWNTnLbWi9MCcG5foe
 UPa6.nrQMXAs5gVnFSVUa9AHFu1ZbWKmjxaDealQ45qgSIaiXvf_AozeizlYvOESCmuPmgm4w2n2
 DLaGQS_sCKKwE0JaDB7YoW47QdUWubi.6ZhU-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: d72042a5-a114-487c-9206-b07fa158d6f1
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:06:44 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 3144b11f8bca1bd5b0a4cfb568d94d21;
          Sun, 29 Nov 2026 15:06:39 +0000 (UTC)
Message-ID: <b09b77e8-f729-4295-b32f-caa3ea463fb8@yahoo.com>
Date: Sun, 29 Nov 2026 16:06:35 +0100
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
Subject: [PATCH net-next v16 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Content-Language: pl
In-Reply-To: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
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

