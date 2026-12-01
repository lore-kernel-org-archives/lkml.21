Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104988;
	b=W0FkmlJD9f2XqtYqVupoFWty0d6B0xpHgEIWfKbwCZYzo+zDHSXNqoFpaM/hkssHv6bX
	 FYY792K8GXVG9FRoNpbO+4ABZ7q0BlyLCYq9sefABAhB9IDGbLDazFcuduaE4E217iqTT
	 afeVD12+wKq8D46hu8K/hdWGNxfAoegOTlEV+wateUxvL0E3U3a4anSei7PV18/KzbL3l
	 /OFuAkjvYXqPMfR+jISwjiLXHauz1AvslYbHfs2xs6u84zUnNj+7jrHpdqvpaAdk1amhj
	 crbTlE5c7z4hySbYdSVf/7TwcBnIbgESbVsHa8bfMZ9vEiMxXVsEE7SuQrJAcEQ8wow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104988;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=;
	b=pLwnGpla6XP5FABaFEcRyXbZ9zSVvDeEGmfvikYgmw7KjyS5S5PIrGzaVZBD/PdhUDx7
	 H8CXp/O7nPe79rwNe4nCc+85Tmc5RLNPvJY5enEbAVFboAzGyWPxDyPpU917PzzoZipNv
	 iFc8ZvFEQfN3dNqShsXYChstFf6ZmM6ULgw1Z8oVrYDD4S435djQQ6opxxPh/5QaikjyI
	 gPyfMdUUHra0a+OWxQ1Wb7KQhKhbYhKhsADWo7I9prDFWfB1pu2SRwOi8rFgYNeoydk6Z
	 XUfUxbsGgV1dmAiZNIg25J5Troj2BZSVITjvAedwchg33DncGPYC1+I6O7UF1LJtofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b="W/xeEXoI";
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43759606A333;
	Tue,  1 Dec 2026 06:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43759606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=W/xeEXoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104933;
	bh=DFofFTmucjTJVOkDi0rs2OaFF93pPM6OPumy36OrhBA=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=W/xeEXoIbLfa1FZHR2NhRl/reYRtV+Y9VEypSwjyJFqjwn2XhzHhdOblvArcsX0b1
	 XHzbFKKoEyfORkbWyIFQagIoW/8WZgD0xV7x+RilwvchequtMJQeGoSzw0JjjCA99K
	 VZt+ZA1Xywg/9VS0B5fBJvOj6i31lwOL0WipUDEg=
X-QQ-mid: esmtpgz15t1796104927t0d97a492
X-QQ-Originating-IP: XIycrYS2uHIykjoSfGcG78JNmB+ODnOvc1ZLqn99kN8=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:02:03 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2779523790404864836
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Tue, 01 Dec 2026 06:01:36 +0000
Subject: [PATCH v4 3/5] riscv: dts: spacemit: Add the K1 APB timer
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
Message-Id: <20261201-spacemit-soc-timer-v4-3-738bd5a1f8ec@linux.spacemit.com>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
In-Reply-To: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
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
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8Scc51Tauunb+4vnjvXFbHx2uuDLP6ivfJbUdsuu6A
 p9XZZxo7ShlYRDjYpAVU2TpfsCzrcAnyrZAoNAXZg4rE8gQBi5OAZhI2VOG/346t7+FZC9ecdyE
 ry2Dg7HkNHO/G3/edDEfDb71W65JNDIyzC16d0/sNLvik9ZZn3gVVKc0td1g5TdUL5628PP+I0X
 3+AA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NKKlDaIUwjrcNtIdLwVdrNFQ95SjWOpMJe+o8yrVCk/u9d6CL4LHKvSU
	3PyoTORO5IF3rRyDccLwXICW4eSpLh9riWQ1nCX+LoC8/PEfVgtRM6ZaDlNFyRwnbIDbN1G
	HcOJ+yNmuKSzmA+uxMQinOEEqn7pGESAEtj9JoHMiaAc2JITNSHrCEa2g9k0OyhyXrAVTZy
	DEBz6B5fqnTjqVYd5ry2Oybt8u19u6gPRPQwu2IbFqroerzJvXrLrTFHTVpcNlvTd9yKg7H
	xOExMtVA5RbkrNLmqVDeeyrMTyXRyBXa/AtFWJQXfpUIkzf46a7N53P6bDgMjuktMqBtMob
	GgymT5V94noH+Rki4RyOvr5L5IDQXCIEPSPfMGSQlVN4vYIl3985tSCw+CAOF70T+rqK8z/
	xHUH9zceA6nobU60tihI92C8RHn1GyWtDsZDzL5Mxt+a9lhFnzfcPpFWXBD2x8obZspMmRu
	w/bz2+BoPJFfwd6/2KarZzPmMebFZXoGSm3NE73MBCZObGl9M+66bU5Kd538cEd/ZeN7Wvj
	G/wvF/k1cxGiVqwSxHV6DQcTlETFrBmOtkYgPPu5MXqH5inNeuaXSllqvnwUQGp0e9VCSV/
	pcAhjyEKpIMfvB2LkefKlx1BksIN2Zeix+Nw3g4TTRqpsFAPX2yUi22V+BFVITmbtmdysKV
	Vq3ZBIe5Q0a/3Zv/hg/ioHYtuy67w4DFtTPAaJDL1uNp+umR74eLWOzCgQ75JqMzGVkiZzX
	nIoAfXjTqHIIi+h1agegYRCqrp6bJDDuNS6YswbpuF1VEBUqVEAD5iSUQXRxJLXsH/tjyZQ
	QL/8iu7MYxLCN0WjEA8zhIvHZQg3ndJ5WZ24FlpGANx4lq5f1ouHgpa0DIMlM/4mW0f1D5R
	1vShgkl4Rpbq6cFKa+YFBy8Dnnz7dV7wLbBSo5MHJCxDn3xpH9SJh2nMZIHc6g3zKhkSXfm
	+P8I3UTmIMVsjRO9hMyKwsPCZsN196OUYIb3qoOZlWQAs/jAkQBsCnuyEqs/JzPWdNEpTnX
	z2tUx390UVCJnt3ANqHjs9YTUF4ltDI+QC1/mV4IY9hfJ67LfqX+ahXDkLtf8KfkmMoSVAQ
	LkYbSdGPFavy8DEyCxRQWF4EIgBmGOc74CWOFBc1aGaL7tdaIhDSKq/TMGEHsWRfA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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

