Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364177;
	b=G0TEV4kaYeAZi63gMHfLO2zNaVowyCFuZq7M1W3FUryDvgxME5dJ0gA37b48gVMDjJoU
	 j95txgM+Prk5kmuTPrF6XjvRPICrGNouPqHAxhqNFmH2E+LwDQVtX27/S9qjYDDua8xKi
	 KNZb0IqInFHukvb9OIri28kG+IwJkLxpEhfm6UKxSulrhIAeWMM42ZHNbUKXzqbI1uXSG
	 GrDLTF9vJcYrJydqxeJIv+s/th7P4Cqa9Nk2tEfe2fXuLFcuAsVEBeWlbx+m8BYGYuHli
	 GMH7SDtMP9BXCG1kmnHzSHBz86V1KPCiweEorEGb0bDgs36MaV3R7rYnc/DYeZXua7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364177;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=OcHVUL7P1GwI55y+KcQ25pDcVmyywWRaeaEaruoT1sA=;
	b=k8x9FhQg10LJwEZKMVAjBpIl+lBreyUHT0RbhUq22fQ8dX8rqU5Tbtmpu4zZwdKu3zbx
	 PSERJYf9Vsc9q7KP1oBQ25tiA/4uFpRydllyHClsonjrWvaKr3A2lHs1zdh/s1FekKJKJ
	 aZl1ZgVUIkmdRZiXrbV/07QZUqqvBvZo2HdXqCedGCsrDYq9lYIL2lTvAYt3v8CtTEnsz
	 pAzb3M9kveP7EYzb93+i4HfH9VnwNBweEyIQ3qVEF/gpwP7Hk1eE1mS8uWiJX07rnaPhE
	 +48XE/2pddw6trtN0Cr4qUGDu6dhT7j02pe3sl0AOB6wFDptIzawvsJIX3Nq4Kgkcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=uqOF4jK5;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF35F606A68B;
	Fri,  4 Dec 2026 06:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF35F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=uqOF4jK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364118;
	bh=OcHVUL7P1GwI55y+KcQ25pDcVmyywWRaeaEaruoT1sA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=uqOF4jK5PtYzhHdizgzB+xAvusihr2MehOy16qbxcfBt0inpOwTmOFrI2vCMkNyAT
	 Ai5rb0F8cjvlwh/MUejQvAyu3DybUCFvmbVG0knbwVDapCX6dqj1YHBlW9jZmnr1GS
	 Bu40PAGOsNJ/Q+/uYXA+FGfFY6uHCwgZyiS4xin0=
X-QQ-mid: zesmtpgz8t1796364116tf8fc6896
X-QQ-Originating-IP: runBg+002fD7zF8ch7ojoDFxuUs/9i6akVlzB8+7QSQ=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5069307111577790227
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:34 +0000
Subject: [PATCH v5 4/5] riscv: dts: spacemit: Add the K3 APB timer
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
Message-Id: <20261204-spacemit-soc-timer-v5-4-c863b6ffc645@linux.spacemit.com>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
In-Reply-To: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1484;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=JChpqalPA/ZDgJGHsR+bgD7AcQUT3Yyo3PUJcXmqVCU=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4bZz51uU3TF7c5s5k10/j8GAqeaUz3JR1cOVmW231
 yVJ7+LpKGVhEONikBVTZOl+wLOtwCfKtkCg0BdmDisTyBAGLk4BmAjPbkaGxf7rK5X23hDPkfd9
 sn3y5qKUE7np5/rYflz48lTn2Z5Qbob/xX2MwnxH0w7NbdLk7/7uuNdncbFS9fTl7us/XJw7e+t
 mPgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Noy+ibaQGaj1UNoj2QF5aeaWaP+ccRTyg81FWIY4J4A8FiPKPGgQYazG
	kYxWf0dR74o0+i7gzKKM/SmuRu2O3niYnzj1ZieRPyZ0+w/9c8kupfguePb2mYscbFnieas
	gAf5Sczz+bLXonfzQ6B+F9rxlKS8zKEXKDMKaESgJJ/BgCCQWKAUIXKZd4XPi5VanEv8mFW
	yFQBX9y9p5ff5IYh6lc3gMGC5KeK+Tbzf2559W6HKXKaKkTqEQsSsneLD1ri0nFVHkvvIg+
	X+9YB1KbzhRxu03SC4zv2I4e5O/BZ8EhjgYM3Y9NylA/VHCxeJBqFa4/YIko261/uZ2YB7P
	KqT7dsa19udQIIfId6IsVqcGcnepHcR/Fk8yEke47dNQsrwTK5zDTl83ZlbdIEStVqDPrpf
	3jY8yQXYTF9vajsPJRz8/FfHm9ow0kJ8ZJmkEdRCepMCwEv5S6N00f10QbASbMBo9ilBlZt
	e/UitsaEFrfL6enynR5Y690AJ/6OazlBPOMDQDVvCIooG8gTvBqjggtg8oik5qsTQP/x40Y
	FBmyDlcxTzmL7ja79/tPdjES1pw/VbDWl18KVs3dsxtdaNvAar70n3+g7FjU9iuOx8tLfjY
	AjqDORp3E2mDfhOPUfw7lkanS/ikMFgGPeux4eQmVKwdsSVD+E8HoktPjnuaRHz1qb8tHtd
	D+disVUP3X1oGoOZFYHC+igY56KTgrVovmE3iluvLbEalBCE3+wyb2jIEDJmSC3/SUIOQUR
	mtPS2oPsgF+FQNAks9WgheCA5AxlA1w2DbImMUrz57O+tGzI+N4ZE6toTNxSuEsRq8wAR7w
	QNLrvzXUcY11t+TY33tMCTjl7f83EWcXqmmJcxrDcUNEhKiW4+swECy8hw99tjCVRgtTWoo
	Ty8/vcTiUsXvQFSTcTL9SfuGDeDpGtUupR62sMOCyPFy/YyiQgfPWNVWI7ImQbUIyj/7H3G
	0OSoIat/+Z8vCmLN9AoG+80mIh+0TwLfzvkEhrS4svdV3KJ1MdvLaYp0SpuzeF37trXl0ET
	lkETH2IjEIAdcg+fAoyNYxFkx/KTAwwtKkDMEshw0h3qdi7oMPMWOWYdrFHps/92CwolEmn
	cXVrtZMJ5//sZ9xXAIOen7j/lDbEviLvku7o63OwX5BJvqU7aZVQ1Xx6PVUaOZK0A==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Describe the APB timer at 0xd4016000 and its counter 0 interrupt so it can
provide a shared clockevent. Select the oscillator-derived 1 MHz input
and connect the functional clock, bus clock and reset.

The register interface is compatible with K1, so use the K1 fallback
following the K3 compatible.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..7c78fce0ebec 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -777,6 +777,18 @@ syscon_apbc: system-controller@d4015000 {
 			#reset-cells = <1>;
 		};
 
+		timer1: timer@d4016000 {
+			compatible = "spacemit,k3-timer", "spacemit,k1-timer";
+			reg = <0x0 0xd4016000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_APBC_TIMERS1>,
+				 <&syscon_apbc CLK_APBC_TIMERS1_BUS>;
+			clock-names = "func", "bus";
+			assigned-clocks = <&syscon_apbc CLK_APBC_TIMERS1>;
+			assigned-clock-rates = <1000000>;
+			interrupts = <26 IRQ_TYPE_LEVEL_HIGH>;
+			resets = <&syscon_apbc RESET_APBC_TIMERS1>;
+		};
+
 		uart0: serial@d4017000 {
 			compatible = "spacemit,k3-uart", "intel,xscale-uart";
 			reg = <0x0 0xd4017000 0x0 0x100>;

-- 
2.56.0

