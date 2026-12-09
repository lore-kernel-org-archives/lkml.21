Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816561;
	b=RapvvHsEM2iq8SHtmPDz42kgyry6e0V8XRWdFRh9qe+UChFDwxJpw+Q5f9LhESjaSXcN
	 MbiaspiKHTcZXh9t/W7kIPM1tY5iRkB4F+Mhs9rFbP0QqqctCi9xo4XuRDKfqxqottXEH
	 wVAOfR4K2ygqXIvqzQRQ05FJbU/DPCsMc4e1KbaDxK/IfQ3FYvPm9bYJELdESwlcpWsCB
	 5ODYHui3PZPnkJARgbEK4p9LKqPYd7BUd3wFhILqicjRPAv5mudJ7YNx822NSh48S7rX7
	 VzLFQF+z7tTMDr3aYOiWjo6S67y7KZY/QVUJQnbQiUyuDbY2vP4fNkdtIR9kYHvv9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816561;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=O5pR+ckX3AP2Tw8iE8qdDBLO+FU+WeMEx+Cof6Cfmrc=;
	b=yKqhMy+oy6yz9R4F+hFFzrZMIDAKbm6dNQ9F3W1AN8hVWJn9X641R1J/ZlVqIfdBz6sm
	 eiToCNLhv5ETao6FEwDZMzO6lqFc7KCMHf1KIQTgJKEwdnqCQRsLmjmnYXzg6ChwMBmR0
	 F7RwxIQXmfd3iPfdkPx3TJrMiqrhdCGBmWVRXw4S51c9Bv2h/9ul1Sf5e0wdwSHkpZY5L
	 a5havnm+L6boVqrYMA79YprukT/hngNNf0AB33jmPeSdG7etHzAFmezw8a+An1iB7OWE0
	 i31rCmJtYqm1juYMpE41SdYMXoLAzDDMocT+Zy0N6eQv2UYRQXS2dnLz11t69EQMeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=xgQqE99U;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBB0606A31D;
	Wed,  9 Dec 2026 11:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=xgQqE99U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796816526;
	bh=O5pR+ckX3AP2Tw8iE8qdDBLO+FU+WeMEx+Cof6Cfmrc=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=xgQqE99UIAcGYIxCo6JYDD49eutSDKahTysle41FBbt0Q7oisKx0MazoGaaoFY5y1
	 yOm2nz4TrbnVFEd/pdH4++1DZUEYuU2nwh6sSHplVNeTOb9eudPo5l1PUJDgomkJKS
	 ks0H3HvQLatEqw4qHx8buHh1W8kcsoVbOllQb3U4=
X-QQ-mid: zesmtpgz9t1796816521tfd94dfba
X-QQ-Originating-IP: Eu5fnGlLyEHGOwaJPK3peiv+UkeRx3m71+EtqC7kKGU=
Received: from snode5.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 19:41:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15538986689890869039
EX-QQ-RecipientCnt: 14
From: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
To: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: spacemit@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] riscv: dts: spacemit: sort K1/K3 pinctrl configs alphabetically
Date: Wed,  9 Dec 2026 19:31:16 +0800
Message-Id: <20261209113116.1460442-1-chunyan.zhang@linux.spacemit.com>
X-Mailer: git-send-email 2.34.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MOQKLT02knKOfhwDjWQBhlDldDlqT7b5Uy4ymhPyClJVmCZJhLEW4sJE
	/zOK6cWflY3iUSbSPAtPWVFQ93n4GTrWpGs0mL8IStTYF/NoZVboKvVGJIDhFm/0iqppKqE
	1sIOs8uqrkPNv2j8NevDndBkl7T+e2bFvptc/pt4QhSY3aYaeIGPIL+vlVDVhdjGvigI1Uy
	yBw4sOqbVVXaYg7UMPKO+yJ0AdQrIk3muNwAQR6s924FiCzk063ksZzhWoKF6zfseZVrnO+
	+pCREWw3jvfOftA6Hh3iu3uHK7Ka9ALnDkdox4Ka4p5p726XzzjCrERNkiBFzQ75xcvRHcm
	b0wK3Rpk1/ZEuIhX9+qIWjkIcRn/rwBJhBT95lSnpinuj8aPopQCPiZCI1fN7YmFOhTQxjL
	0C8BhcPkA0SVcwxukcUMy9AL7F5VIWzg6QwGT9NW+oujnmHFEcqYTkyomOMCrg7UH2uZbzr
	6A5KgJJrYaNWPHOkI/GxI8kDpT9RBq7TuJQokHiYhYwFcY85/HcfzWJB0ZKaOz4fnzDDpF2
	8ak04mYX0rLnJJrVzRYRdGoV1Flmt0MC2gM3Ql9jvx894e9tBfhYsaW9+tsmrpdPbKLKTG3
	Pr1A95rQ1Ujmm4URujLgE3AInvB300X06NZY8Wy+kcDFRppUx5KpDVZO4GHcp6KzJytDQO6
	bY3UpFv98BOz3EBxDg9S2ug69QdkE6aMd5+h1ic4KdXcN09jWoSyPjj1e6Sapo9IePqIUnb
	b7ciXAddDPpTeOWaTiaX4QjpA2X78gtp2rcpuleaTgelFw/sRXQ6VsUMDlwdADwui8HXjhO
	iFAiaHK6AH2tDvtYRfJ4ZxYslHKDfJsTsJzmcu+dUd8lXMuIDYcKVRnbYePt5ToJ0JyIX22
	FQfGvp5yqHjBrVXVEPsz5wSMTWSrt4bZoEqI5fsUHkGco9TbUmXkVci6UjIpJC9zWeBNqAN
	QrJ5spgqDbAfCAE1/agYUgCh6VWNDeDsPavbZQPXnJi2O75bSbY/3mtMb2GQnVBxrDMrgjc
	TYSHh7sev4GXQDKiNBr8XW0dHMpAJVMemw0GjGM2rKcOwmDBGq2pk0PgIg3AI=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Sort the pin configuration nodes alphabetically in the K1 and K3
pinctrl files.

No functional change.

Signed-off-by: Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
---
 arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi | 202 +++++++++----------
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi |  88 ++++----
 2 files changed, 145 insertions(+), 145 deletions(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
index 8c57ca05dabd..5cf245703bdf 100644
--- a/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k1-pinctrl.dtsi
@@ -89,6 +89,87 @@ i2c8-0-pins {
 		};
 	};
 
+	mmc1_cfg: mmc1-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
+				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
+				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
+				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
+				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
+			bias-pull-up = <1>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
+			bias-pull-down = <1>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+	};
+
+	mmc1_uhs_cfg: mmc1-uhs-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
+				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
+				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
+				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
+				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
+			bias-pull-up = <1>;
+			drive-strength = <42>;
+			power-source = <1800>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
+			bias-pull-down = <1>;
+			drive-strength = <42>;
+			power-source = <1800>;
+		};
+	};
+
+	pcie0_3_cfg: pcie0-3-cfg {
+		pcie0-3-pins {
+			pinmux = <K1_PADCONF(54, 3)>,	/* PERST# */
+				 <K1_PADCONF(55, 3)>,	/* WAKE# */
+				 <K1_PADCONF(53, 3)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pcie1_3_cfg: pcie1-3-cfg {
+		pcie1-3-pins {
+			pinmux = <K1_PADCONF(59, 4)>,	/* PERST# */
+				 <K1_PADCONF(60, 4)>,	/* WAKE# */
+				 <K1_PADCONF(61, 4)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pcie2_4_cfg: pcie2-4-cfg {
+		pcie2-4-pins {
+			pinmux = <K1_PADCONF(62, 4)>,	/* PERST# */
+				 <K1_PADCONF(112, 3)>,	/* WAKE# */
+				 <K1_PADCONF(117, 4)>;	/* CLKREQ# */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+		};
+	};
+
+	pwm14_1_cfg: pwm14-1-cfg {
+		pwm14-1-pins {
+			pinmux = <K1_PADCONF(44, 4)>;
+			bias-pull-up = <0>;
+			drive-strength = <32>;
+		};
+	};
+
 	qspi_cfg: qspi-cfg {
 		qspi-pins {
 			pinmux = <K1_PADCONF(98, 0)>,    /* QSPI_DATA3 */
@@ -110,6 +191,26 @@ qspi-cs1-pins {
 		};
 	};
 
+	ssp3_0_cfg: ssp3-0-cfg {
+		ssp3-0-pins {
+			pinmux = <K1_PADCONF(75, 2)>,	/* SCLK */
+				 <K1_PADCONF(77, 2)>,	/* MOSI  */
+				 <K1_PADCONF(78, 2)>;	/* MISO */
+
+			bias-disable;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+
+		ssp3-0-frm-pins {
+			pinmux = <K1_PADCONF(76, 2)>;	/* FRM (frame) */
+
+			bias-pull-up = <0>;
+			drive-strength = <19>;
+			power-source = <3300>;
+		};
+	};
+
 	/omit-if-no-ref/
 	uart0_0_cfg: uart0-0-cfg {
 		uart0-0-pins {
@@ -545,105 +646,4 @@ uart9-2-pins {
 			drive-strength = <32>;
 		};
 	};
-
-	pcie0_3_cfg: pcie0-3-cfg {
-		pcie0-3-pins {
-			pinmux = <K1_PADCONF(54, 3)>,	/* PERST# */
-				 <K1_PADCONF(55, 3)>,	/* WAKE# */
-				 <K1_PADCONF(53, 3)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pcie1_3_cfg: pcie1-3-cfg {
-		pcie1-3-pins {
-			pinmux = <K1_PADCONF(59, 4)>,	/* PERST# */
-				 <K1_PADCONF(60, 4)>,	/* WAKE# */
-				 <K1_PADCONF(61, 4)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pcie2_4_cfg: pcie2-4-cfg {
-		pcie2-4-pins {
-			pinmux = <K1_PADCONF(62, 4)>,	/* PERST# */
-				 <K1_PADCONF(112, 3)>,	/* WAKE# */
-				 <K1_PADCONF(117, 4)>;	/* CLKREQ# */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-		};
-	};
-
-	pwm14_1_cfg: pwm14-1-cfg {
-		pwm14-1-pins {
-			pinmux = <K1_PADCONF(44, 4)>;
-			bias-pull-up = <0>;
-			drive-strength = <32>;
-		};
-	};
-
-	ssp3_0_cfg: ssp3-0-cfg {
-		ssp3-0-pins {
-			pinmux = <K1_PADCONF(75, 2)>,	/* SCLK */
-				 <K1_PADCONF(77, 2)>,	/* MOSI  */
-				 <K1_PADCONF(78, 2)>;	/* MISO */
-
-			bias-disable;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-
-		ssp3-0-frm-pins {
-			pinmux = <K1_PADCONF(76, 2)>;	/* FRM (frame) */
-
-			bias-pull-up = <0>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_cfg: mmc1-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
-				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
-				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
-				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
-				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
-			bias-pull-up = <1>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
-			bias-pull-down = <1>;
-			drive-strength = <19>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_uhs_cfg: mmc1-uhs-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K1_PADCONF(104, 0)>,   /* mmc1_d3 */
-				 <K1_PADCONF(105, 0)>,   /* mmc1_d2 */
-				 <K1_PADCONF(106, 0)>,   /* mmc1_d1 */
-				 <K1_PADCONF(107, 0)>,   /* mmc1_d0 */
-				 <K1_PADCONF(108, 0)>;   /* mmc1_cmd */
-			bias-pull-up = <1>;
-			drive-strength = <42>;
-			power-source = <1800>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K1_PADCONF(109, 0)>;   /* mmc1_clk */
-			bias-pull-down = <1>;
-			drive-strength = <42>;
-			power-source = <1800>;
-		};
-	};
 };
diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
index cb4f4f4e33af..daa7cedeb5c3 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
@@ -123,6 +123,50 @@ i2c8-pins {
 		};
 	};
 
+	mmc1_cfg: mmc1-cfg {
+		mmc1-data-cmd-pins {
+			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
+				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
+				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
+				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
+				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
+
+			bias-pull-up = <0>;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+
+		mmc1-clk-pins {
+			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
+
+			bias-pull-down;
+			drive-strength = <25>;
+			power-source = <3300>;
+		};
+	};
+
+	mmc1_uhs_cfg: mmc1-uhs-cfg {
+		mmc1-uhs-data-cmd-pins {
+			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
+				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
+				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
+				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
+				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
+
+			bias-pull-up = <0>;
+			drive-strength = <21>;
+			power-source = <1800>;
+		};
+
+		mmc1-uhs-clk-pins {
+			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
+
+			bias-pull-down;
+			drive-strength = <21>;
+			power-source = <1800>;
+		};
+	};
+
 	/omit-if-no-ref/
 	pwm0_0_cfg: pwm0-0-cfg {
 		pwm0-0-pins {
@@ -744,48 +788,4 @@ uart0-0-pins {
 			drive-strength = <25>;
 		};
 	};
-
-	mmc1_cfg: mmc1-cfg {
-		mmc1-data-cmd-pins {
-			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
-				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
-				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
-				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
-				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
-
-			bias-pull-up = <0>;
-			drive-strength = <25>;
-			power-source = <3300>;
-		};
-
-		mmc1-clk-pins {
-			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
-
-			bias-pull-down;
-			drive-strength = <25>;
-			power-source = <3300>;
-		};
-	};
-
-	mmc1_uhs_cfg: mmc1-uhs-cfg {
-		mmc1-uhs-data-cmd-pins {
-			pinmux = <K3_PADCONF(132, 0)>,	/* mmc1 dat3 */
-				 <K3_PADCONF(133, 0)>,	/* mmc1 dat2 */
-				 <K3_PADCONF(134, 0)>,	/* mmc1 dat1 */
-				 <K3_PADCONF(135, 0)>,	/* mmc1 dat0 */
-				 <K3_PADCONF(136, 0)>;	/* mmc1 cmd */
-
-			bias-pull-up = <0>;
-			drive-strength = <21>;
-			power-source = <1800>;
-		};
-
-		mmc1-uhs-clk-pins {
-			pinmux = <K3_PADCONF(137, 0)>;	/* mmc1 clk */
-
-			bias-pull-down;
-			drive-strength = <21>;
-			power-source = <1800>;
-		};
-	};
 };
-- 
2.34.1

