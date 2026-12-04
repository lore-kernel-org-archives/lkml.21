Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364182;
	b=B1CiWSBRtAED6E6hXS6Py8t2t2RVOnkJ7ynGrJ01BVb00QNHaJbkFNxCKv7QfHRWnZgf
	 4LUlAonYhCSmL73RczaiY1g9ZitfHYSDBd1BSy+1PDbi/7ENszx1hdGyqNP0KjoTaLE3K
	 oNgZY5u+B9Ws3pxi1wOn9uFgges3QGMMQgElvqFtvXN5PiBDKIe0ALUSqrFWun++N09bw
	 l6qGQ6/z9jl5H7uUr6xj3+dh4XZYFsta5b3eyhrxeJgV20osSf8UlMd/M/KGbXBk6FtmI
	 CfD8FeYEx5Z2MzSTCiSqpXDK5l+b/MlJwPfX/YaPnmJjCo9+DKI69Yv5JSSvSwEWPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364182;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=;
	b=Aprwn2CrZTktDDO4ybY0WPUMFQvDhr71J1Eh971dBj54HX8/PZd3opf3HZN72zA4g3ho
	 BzLW4xjlRe486XOQtdIPrTeCp4LrJByHgWOouuhLOPnaPKPxkOSL5JWyRA1/dc6DlOim0
	 vQJpO4D/R8EAGG534aVLJXkHvOzfYvAes2NEzcUsOIuVXjinJeki/dp1w8o5l/x3MDHRO
	 RwGYqMiBkvmipPdl9a+7zpEtDTlOfJ+QKg6WvG+lwSEf73bFDEpN+cBzynQ2ZGJwy8r5u
	 ZGDOJy2Ouh/Az7hFFpr5GhR8dRwMGc2GWGBiPlT6rxGlfcKoehYwH4PiMbvp/fD+ktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Rek9BZtc;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41D7606A33A;
	Fri,  4 Dec 2026 06:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41D7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Rek9BZtc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796364118;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=Rek9BZtc62/xqEAQ3WUhS9oe4HhJ+nCUr+v7jJPhvY6iufueNpjgGh/LV+OXFna0P
	 1RrhIpDXuoC/8djkc63IQV9TSCCcOuCRgT9D220gWjzDoRCWYnq58vqluIfw562o6A
	 siHEqsNpOjQR7TTDyzUxwCUuh5KuEKU4cBJF0sBg=
X-QQ-mid: zesmtpgz1t1796364111t987dfe78
X-QQ-Originating-IP: Kz3BdylHeL19k0WTCoE4XugjiYe3B7kVoiQLYUANEl8=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:01:48 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10885879211429674945
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Fri, 04 Dec 2026 06:01:33 +0000
Subject: [PATCH v5 3/5] riscv: dts: spacemit: Add the K1 APB timer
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-spacemit-soc-timer-v5-3-c863b6ffc645@linux.spacemit.com>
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
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1463;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=dju2cjwL+dklb+gY4s3VaBV/GJM199usGcRTbx/+4PU=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNlC4bZL5ZbNnOubFHfleIbtjVqbyHdmP7Zu378sgqEuQ
 /pm7+HEjlIWBjEuBlkxRZbuBzzbCnyibAsECn1h5rAygQxh4OIUgIlcEWH4XzZzV/jCqisH0s13
 PVAz5OqO3PSzfmV4wuw03lfKbk/0ljP8FfApCdp29MWb94ayzzPKP7206Sq1fNZ14Nz66f+m6J+
 azgIA
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NoB8wbfua8uQA34GYSG36SbHH8VsU8vJmXHmHdppXzi1eJDAMe9E8R1s
	6+ZLGVXfg627zR7WaW4unHbmJ0D5Z4QrDnGjU3OUuCz+VdQjqCWb1YPuVLnlvetwPO2w64H
	N2F+MQI3W9ZU0WrD2JhlRb7GM+J1JT5TKd/CXkmjnlKfQzNRji597HV/k7o4nr/Re36yk9d
	AjqvzFTrXoUT+V294nIIARAzD/T2kvqXCZIz2NI7UjKnclsuhREh8zenhxsxrgmwKCNH/Gf
	YEJswXOUyjU2M2s57ARDspEUf6Hu31jFIQi4Q/bQ/9KhfMu1yqjVPpCk3wkSsbys1wIB5OB
	QqAZvKveL1NXxL1wDvXluc9n/8vEpMvhf50IFGA0U5DyHMVf/IxTRxjgIeP0VtTMnXRk+Qe
	oKTkWj2L+LbrERIgD7xr/S9uFBbuZAS1BSpnyjJU2JVERQljgy7zr80fx0tt5foJtWIZvI2
	/+Pi1z3cqfd94RGIjP8ixbULjmaFWRaD3Rw7de7FMT87fUZ4nkGsScpklzhUUT4UrWTxsOa
	BgUNqbacfzbzAlbPG1UTgAVsGrwYkwpAYTqRuvnCWFoKQwqjNKJ5io5fdINU/4FzJigti0c
	u8gHTGMXNZpnD2nJ3liPpdiRofYRs7pWuTqOP3VF6FHaRAjHiu+0she/w1vYT61FOyVNBU8
	gN7r65Qj5FGv5PSNb6/LEkBj2J1A3+r2E2bgwHKGRLEnFvyTvBoJbwoAHRn7ifQjPodNiPg
	xpu3+4zIR02Df8krSYFvFxDLB8AI/Ja8QqgHNsa8UuZ8tikdUAn7eQj74kFFGsJRGIO8HFS
	RqVLUZNiDDxYIzHBhL7rSjbDjhZDkCyZrnH8Eg4juu8XcKWMNDVridSZWK1P6llHe3i7yps
	QvqKmRqz/8xol/0yaRUlmmECHWPbanNL0kvj4iB6gzPFuVQdj+r4JQtU6fDyMdhHCqZZT10
	W+O0BIYtEu8+2mhjpijNz0COOveU+p5zou2MNUfonk3dfAYaxSORFTNwaJ3DJ58Okl90n+s
	CcXV8ePN1IvaKSfqSkAbZNPTNT8siztzc/iRxvFMsfNHO3XhOQ+//WbIdRb3ilXsuZ+E4Lg
	jyYxgfmorIA1t2JD824p6DRMurH59qw9A==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Describe the first APB timer block and its counter 0 interrupt so it can
provide a shared clockevent. Connect its functional and bus clocks and
reset, and select the oscillator-derived 1 MHz input for a stable counter
rate independent of the PLLs.

Tested-by: Frédéric Mahé <frederic.mahe@cirad.fr> # BPI-F3
Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k1.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k1.dtsi b/arch/riscv/boot/dts/spacemit/k1.dtsi
index 542bfc0d19f5..caa6af38b555 100644
--- a/arch/riscv/boot/dts/spacemit/k1.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1.dtsi
@@ -583,6 +583,18 @@ i2c5: i2c@d4013800 {
 			status = "disabled";
 		};
 
+		timer0: timer@d4014000 {
+			compatible = "spacemit,k1-timer";
+			reg = <0x0 0xd4014000 0x0 0x100>;
+			clocks = <&syscon_apbc CLK_TIMERS1>,
+				 <&syscon_apbc CLK_TIMERS1_BUS>;
+			clock-names = "func", "bus";
+			assigned-clocks = <&syscon_apbc CLK_TIMERS1>;
+			assigned-clock-rates = <1000000>;
+			interrupts = <23>;
+			resets = <&syscon_apbc RESET_TIMERS1>;
+		};
+
 		syscon_apbc: system-controller@d4015000 {
 			compatible = "spacemit,k1-syscon-apbc";
 			reg = <0x0 0xd4015000 0x0 0x1000>;

-- 
2.56.0

