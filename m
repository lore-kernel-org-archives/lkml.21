Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897642;
	b=TACyel6Fo87XnZr59AsQin9pc3T45hmH3la+q/wnCLIOJR94lktgbpFUMrSn8NysbeN4
	 hICvzcP6tUlzvGB6yXmRnhuQkEWfR3q5DPpYfe2dyFN7jSidWN5z49dox8ppRWf0/xnV0
	 0S6VVyfAKqdb+zGiYTSEh80MoPWqJCh95fcOCEDtelWDpaJYa2yecpXzt2bXO0z5hRNeg
	 MOgPv2GJIFXV23kZYPoPnAjn6fMOPISgGKk+k0fm+tK/Lz6U6+XgwhwRdDK6cnZR5J1/5
	 4um9OB+1SSk7Mst0EqFVhpiCOhr92cgQBvpkapeygM92Ex+V/QcwxSB+k7Y3PA+ykxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897642;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IpkJ26INIkcQc2WsaM1eVfd0DC4GYp4x5ATJYhMGQ0M=;
	b=KbwzslpOG6VQWBX5kEV85yz83LA2r5T87A5laGhZu9+Vw1ZU5DNmgy5JaTeIKYzXPsHS
	 3UBpVyjaxXTgQGZF4ReT7AN+lx7WtIZR2IPbCd0n3r3TzGUkYVV0mJ97ctVjJhcrHMSjZ
	 cwM6J1bZNOPj1TlhmK+O+dLTCDbVn4p/ICELL5ykfWrcTp4EO68xTHpFVwxdeALn6Mygn
	 YD3bFtDdyvRKwmGAAzkcCYUJrFIB+0tlKhMZPj4g1uj6fXdF7XCRhBdEuabo+aNCGdWnB
	 /Ccin6QmwMsR1nm2C1djWk2KvNdA0t9PmKJMiRE33x5HjVaCvL8iEQKy3//Rl7RucDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lLgKddO4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D746606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D746606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lLgKddO4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 22B48C08CB7;
	Thu, 10 Dec 2026 10:14:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A8662604ED;
	Thu, 10 Dec 2026 10:13:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0C8111ED2720;
	Thu, 10 Dec 2026 11:13:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897637; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IpkJ26INIkcQc2WsaM1eVfd0DC4GYp4x5ATJYhMGQ0M=;
	b=lLgKddO4JCpLPWcCpTOdmRcbPI9Sjdb4wCnvVm55+QZMqbdVUmuGk2HDDKXxHP3vjzcFaS
	Pu84q+UW0MGTU81zxjZL4GexPBo2UoBLDr4etcaKQuQWaWG/FWw77Lovu1jz770HSJYboa
	ZIgrXatBLEAIeOFyWEvA+Ropecqv1K9M9FEwv2MT/ESHHnn4AqxRZ1lND1c9Ds1Nu2dyJ2
	9axjInK9UiYXjroInCNg/gdMK0aSPN9k7G+P4wGS6g+nS23i1LTIFdBnuJtsnJtNDXQ/js
	LibxFPqI4PAhRtm5OhlLLhQaGS4PO1gD1GkKH3kDbSrphAW17REc2nZctZHf3A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 11:13:41 +0100
Subject: [PATCH v4 2/2] arm64: dts: nuvoton: ma35d1: Drop HXT clock output
 name
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The clock-output-names property is not useful since there is only one
output clock, and the naming of that clock would already be clock-hxt
after the node name if we were not providing that property (so very
similar). Just drop it.

Clean this name so that both HXT and LXT are defined in a similar
fashion (since from a description point of view they are identical).

Another solution could have been to rename it "hxt", which would have
been more aligned with the other clock names. Sashiko complained that
this could break DT compatibility with an -EEXIST error because of
the colliding names.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 1 -
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 3838bdfdab83..7752e85734ac 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -35,7 +35,6 @@ clk_hxt: clock-hxt {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
 		clock-frequency = <24000000>;
-		clock-output-names = "clk_hxt";
 	};
 
 	clk_lxt: clock-lxt {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index ae9360f5449f..5c65f1fe5da9 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -35,7 +35,6 @@ clk_hxt: clock-hxt {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
 		clock-frequency = <24000000>;
-		clock-output-names = "clk_hxt";
 	};
 
 	clk_lxt: clock-lxt {

-- 
2.56.0

