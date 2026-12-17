Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526881;
	b=R9z39J0PuQOPp3bCcBgQvFBcDP90FRTBtqRlpJ+21pwrE9GpNb8Yg8vTwCuMquFI+YAp
	 nqwnYg9TT1qq6FImr4K0awgHeqaK87whT5s3/ZBz9Cf7AZYkhxJ031IYxxaBfT0dMd69I
	 Iyfvcq4Zc9bTF+Vu0QTUBgmbHRcrYJUjux0Tuy4S6/sb9meEXpap3PDlsT82Fp2VEp2id
	 /S+ArvOmx7wIDg5qrxa+yec0SsY7+G7mtaHWEwHPNos1IptvD9RMYafiqGTPQCdWdf9hN
	 dc+cSfp6zGKHV2/9NF5qIkmo5lZWm2bFz++QKtNReRgrgKz5xnqwTEkySmxRegKtduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526881;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-CMAE-Envelope;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=QpaTQNY04+oXMt0ikYMDPJky15FWwusXA1H96flp46pAPFWH1Gia5/QRPpkQEjp9/2u6
	 Qjr4SHiQrrHhGJbVr0H2ydSIGJvhsgAw7/bjYkTthrIEggn3X/azXCBtd1Pt+/GPTodxa
	 ux7tQdRw8Xfl+bZTuIxsEkf1DIhkzJNj1a6WBkpa17857xr5feBH2KucU4N1zo3ZBnAHT
	 Gx6XOdhBYr6voBFojEr+V9MjUNsWcpoDZ0qcjltz++2Snddg8qarFHjNAfHT4NvtSJPAP
	 9yV8/pJHzkFaQ23XheS76/nDZi7r402kcSwB4u0h3hOktEmdliaG+pudburMYEVAGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.247
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.247])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9637606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9637606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eEpvxYoH0VYepeEpwxcKNx; Thu, 17 Dec 2026 17:00:12 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b24151c
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=LW9cNjHqm6Rms-ohjTEA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 7DF4BD053B;
	Thu, 17 Dec 2026 18:00:11 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4012C2BFE;
	Thu, 17 Dec 2026 18:00:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797526810; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=R9ADXAdLDfhINJTqzMcKlp44RL9AoCzE4vn6QqnsMv5wD6EVSByqpfYamwEE1PO8wJh9IE
	tbrhr8K5zO9snwN/nqZADpKRGO6kps+0teHM6KdXDMcBqmh/7+gUH7y6gb+g+OlyXL1xD4
	dH701KdIrv7r2ykglXtWbejCCM/o1Y8rg0rSz6V97RdOcG34+495SqxygGkF14b8IkNWRj
	40UsSCxnjjYO61UkaIDAN2NskDZ3dRHND0cWwlxSuP20K+diliyMsZfRfKpXROdWaTaJlY
	SXE2KkCrTfpWmJmqC9HqFbcPYOh+D27PaTEgzPw2QNNf2Ozm5sKnUmVnLZZQpg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Date: Thu, 17 Dec 2026 18:00:03 +0100
Message-ID: <20261217170004.835405-2-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217170004.835405-1-iliev@ronetix.at>
References: <20261217170004.835405-1-iliev@ronetix.at>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfMUbrElXE/TGSlM7ZdBZ+wzJI43yw/ISeVj/kC4AR5z26jGZ6E0egzC/gJZ9y6p4vMROPF8FFsERmNBK5yTIILrBrAFjaWGlG4Wz3r96Ib44FTIdzM7l
 9KtLHRngVtaRUmoQxXRsdeR+zMA5rHa+iaZXF1E74m14zpUHIR29skA/NKkhvWq/5RIUve3QbfQFYQndey1h2eYdXjoc1E52dwP7fuW4A58+8kfJ+PGNOqpa
 EG87k6rrFIxOHfMujs1XGo2Gl5za7V5/iH0uFL+XEh2IduGz0PwB7tt0l4vijdiD3f69OLqVifslGlf8rVDutwsB1Lx7kymDC6KdHmWUFnD7at8XrplnkDoG
 t79h/svPZAEOP7CcOOwWhvaxWRdrlVbPgq9FJCGqQ5XRyUBh8+SGiKAlX6xnzd8MiJzZqEBeD5V5VVK6/AUQnb7kWYwBxeT8Jn9YQx+pX72xC7qAfE5hxhXa
 hAObcWh3L1ayf7PImOsa7eThV94FZQw14BWNR18/f8zlSdz4kVa1wXR2dm+EIiZFSzX1wI7XTRgqybTdXny+rzQiaF1Bvhzpde0esg==

Add compatible strings for the Ronetix RNX-iMX93-SMARC, a SMARC system
on module with the NXP i.MX93 SoC, and for the module on the Ronetix
RNX-SMARC-CARRIER board.

Signed-off-by: Ilko Iliev <iliev@ronetix.at>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f..b4dd47379 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1790,6 +1790,12 @@ properties:
           - const: kontron,imx93-osm-s    # Kontron OSM-S i.MX93 SoM
           - const: fsl,imx93
 
+      - description: Ronetix RNX-iMX93-SMARC SoM based boards
+        items:
+          - const: ronetix,imx93-smarc-carrier # RNX-iMX93-SMARC on RNX-SMARC-CARRIER
+          - const: ronetix,imx93-smarc         # RNX-iMX93-SMARC SoM
+          - const: fsl,imx93
+
       - description:
           TQMa95xxLA is a series of SOM featuring NXP i.MX95 SoC variants,
           designed to be soldered on different carrier boards.
-- 
2.53.0

