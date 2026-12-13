Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178991;
	b=Dlq2p5Y40R2UyU3wa/LTTuV8AbT3iAWE+kP5QshKDuL/jqZwhjW21YcmAWNvCRy2HkDP
	 s3FDlElhYjrWH2CNcxt0809+muaDf4JmpidhlefPKN6C1XdkTK0Ms7UddnnoU0q/LjwzB
	 j1aQ73E1VJZgm4vOkXT0ADGEOdnn3nHBCQ8ckiDQ5Sdk/4G6tdPCWLpO7P2tUDek+OJA1
	 OkH3PNdLzSPSNt/cjNBgejb5QlOzwhG1hxOYJsIjEnqyzDASjFyLs6hxFcXXqYetrxCkZ
	 EgNXmcd/YQx485vkKwJFtTnbrtK/GDU+weV1ygDSz/koQb3+CAuqzd++IxNE/jUuC8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178991;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=IJ2MQmduzfrZzYdOhENY3+4zQHGTWVX5u8LozOwyuWf319B7+ryrjzIxs3iCJKDnuP20
	 yJcTv4Wd4JgJNykyP21uxfvwduZIUSBW37A4T9da39NG7aWatAq6n5oNqZrsZvfFv4CIF
	 Ee23OLsRRkmHgYwKgKfqQIRV3KAxbY+yyqmrN783zptoxSLBGBklTI8mGCMYnd4tLo6rp
	 Y602okOpLqtrhKLxdfZ7bbWPYJmdUrjWkIAM+qpkzIW7rVm/0OSzs9UvGLdWIH/03xzft
	 +hFniRsBahAbowNGRMQgUR1Q5MRnBi3z34CZanmge4Eb7FedhBmuL2H7PPYQcvucfow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qZrQPOiZ;
	arc=none smtp.remote-ip=66.163.190.32
Received: from sonic307-9.consmr.mail.ne1.yahoo.com (sonic307-9.consmr.mail.ne1.yahoo.com [66.163.190.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A14F606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A14F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qZrQPOiZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797178990; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=qZrQPOiZxlZ2yZwpf12AZdKaA2RpvCJD3KymhrnQsog6gqiRMoeLSgrLvnknjALS0fECQVhG7We
 qw9pXgcUOjTAoo5tMO5Q8JYHMW1xDPnkovM/KReXizSuNJRdnkHgc5MPUfMLwImJ4WrFZYzPJAdA1
 2LzrHUOqczvP7f/kM9KR+rDrBSIfRVdeWY3EAlJcB+Q0J6zqg/YOwvmURWe/fBGyG3EAm+s0qZ6SK
 9LjFjcR/KcKXyynGe+gZXRrbTIhXsML5QzViFyz1ioWeGIky1mK96kmWwtNApiqCJVasKm+0JIjFE
 czWHIJhBsrYWCUk0yG49v/RfEauZUj3X/jSQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797178990; bh=lkUoXi2DARxxWskY6A0p+6ddFeuzvpbMyoXztwrp5eu=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=cM9vSQdoJ5eXXekHktkHrPFfDF+
 JYwmStqt5pA23KNu5jjTl0Ml0JAZ+8XxPs2wGug3u1BaiH8OCB0/bVJ5Yuak4H1nQnrC+gqqNSUas
 0omXicfvzDRKmG2c1Ue88QveYOdXxjqAz0lT8Mxckh1fM+j7bUZFDtSpc7R92bcWKVdlxHVH4RDju
 UUOzVL2chxyxG5uUadDPkZCHlXSTZnZR8jEEWkQgsUml//aIMcCM7T6z7G03cNPHd20XyFtyo0Icw
 txe8d/CNubC3egizM9scncyIVestmYg1L6FcFkskgLIPnpGxTaNUDkLCRjVC3CN93V31sK1cNsDBb
 beJ7r7w==
X-YMail-OSG: QU9d3SQVM1lj4GwzsTOsbjHKIbucnAvWfRW3nm1IHYZbK80KXXc_5fIaJSjwEAp
 f7XM9eruRrWYD3F8y7OER2mgDaQNpA4Hfrhz5jSdIGZHxjeiSEXcC3vXzSOutfhD657iRgHEDFo2
 GBdbIada0g92NpRYkaKFL599aLueWIFzji1CbR_ich3PC_xcNNyKZd7mZxeO.dHBRf23QT3gTRLD
 QNXpweBdMzRf1E6aa6PNgBkbjBLoX4Efsj_Af2N_00tX5ArRtSBlvyl0vXAbIQ1eXgiC1ZX_5A1B
 nuC7WGuKixUA88LnxBMNpdB8qGZTZUSrxol05WHHD_J0I6oVUKSoV9wgdaAEtgMjPTtoo3W3.OnL
 4kuZXVFKfuQq.PbI8aC_UdMTuF9vMGSV5SD6xIRp9zMLZKSgtL4NdMKFt5gYqqxhftcpG1od7f4K
 EZ1H4.bOLfogtz4kVRDrYSgMtXCQz4EblBla1gO6sL0FTkLQHU1usb079uxQ2JGmW2dYjhXcHAMf
 j7Xku0FxM2XUFodTXxgfWl.1IkyLOkcg9DAwp1BkfyGklpNwcWZ3G.MHFjY.RcxXrYWd4fq5Xl_i
 HnfWGnoQrP.fodh7npwoa74Lx0nyURrSGl5NzjYoRYyhAVbjMJAHZZi9nJnQ6Cuuj9gR.JFLuatu
 9CcKN5qDT5cMv8ogLe_ATF5k57zRasLMe2lWI.UfR8xAltjVbxMTMVt_udDY33VDzNPZiC2DU8ue
 dpn3kis73kwJY1fX4nmE8H6eB1V2.uqzsqirk.f12YPG2fwQHpxCtYiVOw9cZL1MARZCCKQ.tySm
 oUOrbB4FY4R2KIZ82wSWqNcLqlPDoPgMFDreHXR6DguZklFd01jsgIxgH.5EJgmgtbdqTWUfF_SG
 N_1nj3rAMXF0QfRHLiB9UZpE2S7iKV.r9te6TXoOU3aUOtzCfrX3NJUuCswaKuVFvajX_YilWsDw
 xHxOZBFQqcHFZ2mtp34psvBAHOwpZEzraOqjY4ZNUvJbskBSVz7YDSwRs61kdmt.olnyWGYOncEK
 gC8PWijuMiUsacq2OQymZV4KfsJ2dAmUanuppECnqdUDtXEwxqE6rGSv..k68GjBHrIrcxpz0M6M
 YyDGuZzsrY6HWiTzxiWoWzn24cfnQ8b_ele.RlT4Ll3rzIZvTlPzpb4T3.v97KkWj0upF0kJ82Vo
 5SDgrRg98vPFnTiyCHi_8CcTNn5phGuo1_n3WF8b8GX.MRw8Fip3kitIgH.SnhSpI6.cinZcze37
 Mcb_JcrqMd6vv31A9yDLgSEjA1_tIo1dG603ugK18cAYz2uOd7xIGBq5afOMiWCkFenASvFQUaR7
 RiWtKfRqKLiZScuuV74Y9E6mR9Pr.Tmt_n2L8epzgYIcEJWuAB.wrgB9n5Uom7wFvEJhMa0k9e0E
 piZKYpv4jHexk_MAPlb04f4w5EwgG6illmZKS41FIeasEWAsCiG25OnQDEFz4hehTUBqgN.JvXLS
 dWDDBdqHbXrL_f8g.YyZSeX74XRhFsNd9GcL2RvxrPs_snGJ1JeAGac6LF428IB1_2TJRr.zL_Px
 fRfYODmwtH9N16BIvcxoZ.P9FybeDeH2KO5RhA4V12sxavhlUleaTh.v8TFSlfPf7vLEqwblFoCP
 bOiHcchT1hq1VmMavcodFYbuB3FjjmjvXCpSBmuXLcrhpCkLjCqmQdJmfzPCjLrghjs9bwlsr2i8
 tWudQkqi7tt0MBNFHAi_LJ2gKJwuBggGPhqlNkfQ9Yy4Y.ahoyPNexPJYSsbbD90qFABQYo2JjgK
 UxtGmwcXpWTZFPKp4P9.cngDKG80IJzAHhZMhAcFRt6DYZQv2pr7nrr4BbTDnpvnej17wQRdqmOu
 zvx2rCqPcXI1cLy3gt9GuQZsNBh3FqXA6AXFw5jWPeUIQR_g422opZuOoIiqx.Qx2H1nG_m7Lv9F
 NJe5.RL5Yco11Mm_LgfIP335Hqj2IgbQjo4wyuNhNpc8qt21BSXCUlviqokorvm6sYh8mcmIoU7q
 aQCo9LCxxZCBz5q6Dtoblj9KKIPNWfT0LYW66LJJKg7hd5W6Xwist39s4M5pHa9UQ73LPYu4QURQ
 jVAoixZAY3XLp0UW1KaRox9POwrvsx48rluX9lxMuWnbPsF1Nechkyeis.S4SvJsKC5i426WPSz0
 R2c5xWHhx_MkF1Pd3hbxMA.0lLHU5yBy4K.1rOUpznUg09w6lOQzyPOic4cx2AElPHQmC2TqMGob
 zpi.60x7y.n5n0BoPhALnImm2XwliTAhe7AkfQB43IFkFK6.Egqo3PyWPzTBk816sS2Tq0gU.CgX
 _XHZnyvG9ugWDkVTkMk15.YYU7FxjXqacvECmIYEN1RIZ59Q3myI-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 7afcc54c-df07-4d44-b2e1-905e5fd6bb71
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:10 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7266be8ca227ba113abdfd34ea72fa0c;
          Sun, 13 Dec 2026 16:23:04 +0000 (UTC)
Message-ID: <4116d3c6-4555-4d9d-9c09-3bb87f06d785@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:00 +0100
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
Subject: [PATCH net-next v25 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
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

