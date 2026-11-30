Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069311;
	b=V4uJdnG+3sYASPEsarHwqztkoP8drQaedamaeVheRmBYsLAidX+I9ule7grnCLNNsKe3
	 4KwhkEG0AS/y+V4nIARx5Ez0UWaRQd9vAi4lDWwN1es599zbj0lAqLXuC9O16kocUXzxu
	 dUTGOgO38K38Eu4Ad/ltegBZuyHfLKULzAJCyfZk1j7rPSKbkckbA+W4asNxCz/v9C3Ht
	 4o1sz486xsBx8JZKcwsJC0kpdnGmZz9+64jtmRfhMzv2mfEpIiEjfB0QvHFUalTe0QawG
	 oeDMo0dJE4hSkdYzsioTZdNzZcJ+jdc6qn0vxyf2eFZKOvCGbIAO/n/0zEJ1ZExoPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069311;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=SGj8LVRoS9/pmkEp3yNQFnHuvtyMqA1ZYWpBFH0BFGd2RSqx8VWp6w4UX8wk/Nq67mrV
	 7J5ce08e1QX5J8hOnPoqmipotYZOejDfrd2+bwhxON8pHyMh2T7ddcIttQN1LKS/RSGeG
	 LPyX4Xva7sIpT2YQ5j6oSRnL85vn5UeYU2vaLVHizmunAXJdE5S8RWJcbz7icEYbDpYr4
	 EkVVEPFNQV/4atHm6vRM6LoyWttsVTpF3dGPMeYyk3tYW+5LfYQ5YiJQ1mAm2PcpeEqV6
	 nhNAee2s87IzjQNDmkSHBWsu7+3l8hZQfzpNxrZPk7zjWMdGULC+FyFbJmbJk9EBblg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=COaUCGG0;
	arc=none smtp.remote-ip=66.163.184.201
Received: from sonic301-32.consmr.mail.ne1.yahoo.com (sonic301-32.consmr.mail.ne1.yahoo.com [66.163.184.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4BB606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4BB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=COaUCGG0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069310; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=COaUCGG0THkJoGzAnVPXfiTIcZFFYSdRFeBCKXe8XZk/ieFqgow+pXGEyVkeLmlMawjKK2Mk+3jcwSsm2hPj4uguwafMS7SLGg6K5qTba3MvH8HBGmhzBd5vwkHroeW9LncAUMJVy0BLYbkoDe9M/Aozd2hfS4f4pGjfOCwg7G74cmltuM1qNvUXG5e3hlsu+QVIyrJc5AoXovT9CgQx1UfKGdq2/QjKKg7O6+awOQyTt93rGUJFbqaJWErONEG2+6ixRz9TkOOhn1z+bMhIzu/FqeTmOA3T8ntDSQdtiJ3oK7Y9PSkChCjcSMy+yASAMMPZBqARebVUs8FWO/5AIw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069310; bh=23X6nEt+mGIzPHRBZz79pwlMK28zHCmwECDxCwQvAqA=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Oml/0sjnEfyf4Yp8ik2iB5pj49xEkHOFuGg5OA73a42y0bxXsaKDDBYrrp/Zs23qniyKNPeSkJdgKyp8zDTXKTiFQSJOhAWcGkSn/p+o/kyipU1ZbScFSGstaPA1RyxXXAvGAuGZ56dO+r2uc0T4gYClnNGpnd4HFdc4xPXuW7UHOcnmkZk1l9y0/Sij8daN/hf1BYszKI6sXN+c6MM3+BQd+VEvZ31qEjNlrWe4zwguYvQ+HIsh9oA64DoUMp2ItGwpte79gun0KUmJuW4WTlyoXw4WCZiLyzqK9xysbZwBrrACdJpWTe4VqXQZgaawM156+BiSDdEJTZukrfv4uw==
X-YMail-OSG: h1hKeGAVM1np7rmyp7VQabf44JbhjFvv5PMKKnLb30nnKQ9v_F0rHEqLRp4GJHx
 c160Ufr3ju6ueEBFIWvpCyBFR0pp.q6Mi.VvZVZ6bH9Qhfoh1ktCaILT5k9B.BvrTCViPzHgAF38
 8RM7EU0xL_rAj0vQfZni_urFI0B2MMESlYEkqqq3B78P2gzfbRH4lHoU.50q2gvGySUWslJGlLwr
 LI4KLsYVik.DzYYb.3EUuvGX6Ux.Ityk3c8srqT11aAnc.o.TYng2RYGnD_PZwpE.1ueYOo.1S0h
 XwfEE2h9uu8LJQJPmjr6f9vpLPJWLOKa2JmYL.R4dAgDEK3jp3AjszT621b_ByglXodM8FdLTutN
 gwyJhG75nTt27ne3CdV1dd2VaKp2dIdFz0v3Ygo_CkSwxStYgNCX1kMTWbeibHF1gM3pexct3Bfj
 CEhUaGmSG0vXUkgg4cJhue0FRdWVZK7s2_DkJ1cs2Uk_7HgQqURXFFuLlEgCnwKsn94.bH6W6YNS
 EseMiwNTGs3IOeN2oJEppPLRGImxg5O_ZLE.HbmlJBVTe19PTa9vQNj7_oMz7_qqyZIj1qi6VVUq
 j6ZIQ12mljZ9A9IrT7348JKGCBcPndQeMu2P6DshkryXljp_.V8KhTCjH9ws4awqwYS7Vh9e2kIV
 8s3Pdeucq7scSIVogoeaj5DYHrTFqq06UK2fktW8EWyEIqiisjH_N5w6HncyH8mH9tIffU1GPrFI
 I538NEcuj_ezNWov2gJBFPHw8sAdf3GdPtH4tldpt.2MOD7x.xPlY9.S0qF_yZxceyKcCuMshWT0
 5S_hAN.ZJEDt5xEznlNkcI2llqewvJpgXN2zT6euePx89TT9Pew9iLVwEowqjNJKw8S8dWXdpSMV
 3bSDCOk2P_.OIgtZLpdTHjBMW47kHwMTdUHvGfdqVgq8.qlIXu4VKtKRvo2jynZ9EBDtXMGOxmvB
 bfu6tiRU67ZZx_Mi6dthRIJRl5ZPeO6Fcx2u.5MLDwK33arex5lXsoo8oruyAzxXA_cw3CblPwEU
 cZDsj2Vv.9L9mmFJ1Nml8TiTeEmRb5GCIUzhdodFqSEXnJAJtOhf8V3dxo2.KLHUa.Qny.CGSeym
 hMH5fJEV7mMr9uxnuqRGsXPYb4W8yxTfXdl4UAoJVfDZbXMBnN4799EyLKgx920d6BQwSmTrTa6n
 dNNKWMzRgds8f3vvl98Y6FsdE712DrdXZQl3g5m9PXFrECUXuqvinZqO1EjJ5kuo_TlbV0LbbgDU
 GX9eR55vkR1eoFeYNhiGBE4y4uJHMYxmbZsPXxtCD5jkKKRdg9KpVW8ZJTqtNx29DIGdYgpCMlRq
 1TFf54GwumO07HM0kxDEG.tNIcHM7BU8eDtpcSEhAUMuifsX1x4IUZXvptWU9JYf57omrhvOBDTc
 ZPFwLruskQFAna_D4aOlRz.zm4043VDWo_UmjfuuXQJzGW6yVBnBz0rL4A7RsnN_w_tooLwIjTAL
 WM_vh2G7rAO9jZkIuOpsZbIpHP14I6IapY7mUfMA0X0l5h2mjVtteHM3jMxQKZ_YZTK38uHk_rxu
 _HsRxXkTLGzuLCQ4O3aYIIjX8pD7pTERN6XBcIgHbaKUKEeUDYZgnxfqpR1GwH6H.UYXwRFFRcgu
 MnMJKXw987o8MAr.nbDxUw4WNdpodHKG00yWrwx3rqEX1axUAaVH61xlirFhNCB91VqgdexJpvuU
 in6v4PzD0mRCpkj6o6954RDr8hBgG_O5gWNPgASHvxwltDv2yfv5DR0DgFwYnk44t6_g4vrSaGda
 lYRsimjrKfNQlPwrFySQk12l7GqKeoB94VKEzdt3yJjnvCPGLperaI.A5dXJTzcOi6jAFTmkVYpt
 pNcG2VkPvd0zr2zh8HVPah9QTeNsWePFYRrb9WKuOKE2FLFNTr8UDVko27zCI.lmIlUOPCvqxmI_
 bOyKaxbGonfEfihbGjpNiDK7IPnCXEws77K4RLzB9vsvKw89z3LOW4.DATlpKawQ97nyeD7LAFcG
 83xxpGQjCEymUhB8o3fe6B0KftLrGkmg37HVQO3ZRWv3Af7pJHkDLgJ.bel6KnzsAop92TFjIoxC
 psATy_5TurFtIY5IcXtj4RpS_24lT_qRGJwkldHD_em0z2sdxXU7TAdcvBtG5VceMBSrohuEXoEd
 AA8NhZ6mAJhndmnrTPyHWpJVyedGtulV68Vjd_rI7FVkIOlRO9MqtCJSHYQzKukO1UHdWNJhXfER
 9IzkmCbRlZZVAm.Jb2Rvp3zsktYB434.5VAUrvvvBPIhuqYOxmDmktWgnTP6zkbdJiBfhykdWWNm
 Sd_x5E8IK6s5DNo6Wa8nWybg.aXTq5x1q7Nt8awiH
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 52e74488-7367-4bde-900f-c5fa540886e1
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:08:30 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID eaa583dd7bd05b2c2811b3456b37ff99;
          Mon, 30 Nov 2026 20:08:26 +0000 (UTC)
Message-ID: <8e5b03ce-4dc8-4539-8450-f409185e8a14@yahoo.com>
Date: Mon, 30 Nov 2026 21:08:22 +0100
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
Subject: [PATCH net-next v17 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
Content-Language: pl
In-Reply-To: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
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

