Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302846;
	b=1GTTFY/X2Ue9Fg0DWd3NoXrTJTTjDjRdj1vaoMiHHHzoDJBrXx8/y+4y0FLbBCpwUIlx
	 dUYlOEqCBTAANmWkFUmnNME2D3U6L38dtbLhTjjtQg1Hkv0dQ/qCMi8CzffAxr6iHIJk6
	 QWGmQ70rjLK5dXA9dqDmx75K8kH8GnVd1d1J9hFLmKDPoDOJZ6AMtPJiuzBPQee5uvB05
	 lolJP6a4a0XO9J0bKR+X6V+uqO1jEMYaXEsePsiLC/iry3vwwSZh93mwtCw1dbfrg0qoX
	 R8BQQzkIT8mLUCnbucydcTwmr40bu20SlZlDMEnPuExDLAwZJLL2H7qxFUretAp4WdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302846;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=S7qJH1JhKaNolYS2nx5fJQPCHh6pF5oeZbeK17JaXzI=;
	b=UGvXYCZkiYPfRvzgGhmKuNoeH+68qGeJP/1MG1+2TlPR/3Y1indisg5WtRNBHOAsj/HG
	 eJNFWlKHrU9bK76sk0i+Q/WPZPG1pcx4NOVIURDCD190Nhxk2MxoLs8/A3Kf7t4cDRe1K
	 RPT1xdL84vl3Q2EIKE6MpEX6iNrmBvj0i+qFFbrSqIx9dUaceSuFZHRrJ5pioxkDt4Qp0
	 3RxM7MzD2FpN5ceKK2U4hzP3KImEGSCghm38+ZQSlVVy8WKtDEWrWNY/4B1BP9WBeKisf
	 xMIBA1ljGU9PsIZNt3AIq/FNfxy31fcvnXD+EZLhfDbRduFTr/CnUDG+W3xi+CFVZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDzyzqdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4A4606A33C;
	Thu,  3 Dec 2026 13:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDzyzqdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19EF51F00898;
	Thu,  3 Dec 2026 13:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302845;
	bh=S7qJH1JhKaNolYS2nx5fJQPCHh6pF5oeZbeK17JaXzI=;
	h=From:Date:Subject:To:Cc;
	b=fDzyzqdBIGtrIyJ2pT/Dv4o6f3Q0qoOZJ842wdIOR/3Qk9F7CEGSJVcYfZYwvkwal
	 Ub9RGHhoYIsU9rtHpVdneKQByvNq9RBRtzuBiVu8KFD80upPUflUWZOR18nzvBbEEO
	 dPS4CBArfCiuzxgsEM/tEK8Tsh6E31bc73em7a5HEsAiv5JqCUVZLOizma5mQysqyf
	 FomLDiW0R5m0syuXOEsYr8H54BBQ8y3oxZULHRCp2itabCArhlhMEGilqdiCI36XoT
	 7Fq+QaWJ4eC8D8AePmCOfd5tAww1BRPfVe/Mdi3khYWOe1TbtFBuLSeIhiEyUtJtrH
	 0nEK885qX/gWw==
From: Yixun Lan <dlan@kernel.org>
Date: Thu, 03 Dec 2026 13:00:37 +0000
Subject: [PATCH v6] riscv: dts: spacemit: k3: Add UFS support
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
Message-Id: <20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5EQBBA0atIrVXSuocwV5FZNFUoEiZdTCTi7
 tNYvsX/BygHYYV3ckDgn6gsc0SRJtAOfu4ZhaLBGltk1jg0JU4Ot07REyGtihVnOZkX2cp5iN0
 3cCf7/aw/j3VrRm7XawTn+QcEVltodQAAAA==
X-Change-ID: 20261203-08-k3-ufs-add-dts-9e15d04d293a
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Sandie Cao <sandie.cao@deepcomputing.io>, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2910; i=dlan@kernel.org;
 h=from:subject:message-id; bh=zeEyRcMmRPCFNq66eFS1VSLYmAKciv3y4sEhjDyNTUw=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrEWf2v9lnr2hJLJXVimn+UQcXtxSF3v/yNsIFI
 yvjBYhufPyJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxFn9hsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0cXA/9F2OxVykwKpYcEF+gIeUzHzQEqb/g6F9Q0szhEDKe9EppCYMH7D2wF
 tt4PqpS1eA5LlRWYuhfbbF+MP0Ciq5UO5k+G5o2eQgLThiDz2BWOamOgFeOx9mHfZalZdW3t38C
 mtju5XSMn7IX5qPwXP73xjWgqO1OmGnJvrhzPMDjyIDmBZqCPE8n7OTnd+b+xMqZanLZJ9xWleO
 6z3zZX/MB7SWPRCtKnNC9t4TD17GnCMH6j2SKOMIsoeSs2ydGLIvlA+QoND1/HrH2w1V/i/pktj
 nSxzs2ccOEvIVUSIu7ADwrqMc+YLVP7nlnCWFntFbxZA8GZAlGi8kM9meaisw5XyfIXOscInCPi
 S8edVw0EElN9VGUxVsk43BqIrCneoD55Z0ESeJmcUjSBAo1gA367SnkQSnKH1VMgH0Y+rvlRo3K
 GiuJu/oM7FQoWy+zzJDm2KofglZMhdAcgzhVyy1BpwX4LTQ1B0dLs8A22FZnQAixZ6k4HUVXra4
 ChpiuyuyuyeUxSPf8aE6qLujTRk0ade/6kvVxueGCi6veY5rxFZAm43XX6FVRzgDlJC1PEJA4X8
 vy4e9lRAF9p3peOeLBDjNcYxlMnBrYCqhL4JamxYeXP/m0bJPOdOkr1JX/Tuaq/FwGOhg0Uqy+q
 d6g8uoBXGeqsJwhVr8LHKG0sDofnHo=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

Add UFS Host Controller support for SpacemiT K3 SoC, and enable
it both on Pico-ITX and CoM260-IFX boards.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Just send out the dts part of UFS driver, it would be easy for people
to pick and test. I've only enabled for Pico-ITX and Com260 board,
leave other boards for the owner to test and report back.

This patch depend on UFS driver [1] which still pending for merge.

Link: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org [1]
---
Changes in v6:
- rename clock to 'ref_clk'
- Link to v5: https://lore.kernel.org/all/20260916-08-k3-ufs-support-v5-3-1f5d71f1027d@kernel.org/
---
 arch/riscv/boot/dts/spacemit/k3-com260.dtsi  |  4 ++++
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts |  4 ++++
 arch/riscv/boot/dts/spacemit/k3.dtsi         | 22 ++++++++++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-com260.dtsi b/arch/riscv/boot/dts/spacemit/k3-com260.dtsi
index 598a53461afc..10fdad55c9a7 100644
--- a/arch/riscv/boot/dts/spacemit/k3-com260.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3-com260.dtsi
@@ -257,3 +257,7 @@ &uart0 {
 	pinctrl-0 = <&uart0_0_cfg>;
 	status = "okay";
 };
+
+&ufshc {
+	status = "okay";
+};
diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
index a74e76ee75e4..a79c61b88093 100644
--- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
@@ -321,6 +321,10 @@ &uart0 {
 	status = "okay";
 };
 
+&ufshc {
+	status = "okay";
+};
+
 &usb2_host {
 	#address-cells = <1>;
 	#size-cells = <0>;
diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..a2c1cf69eeee 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -570,6 +570,28 @@ usb2_phy: phy@c0a20000 {
 			status = "disabled";
 		};
 
+		ufshc: ufshc@c0e00000 {
+			compatible = "spacemit,k3-ufshc";
+			reg = <0x0 0xc0e00000 0x0 0x40000>;
+			clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
+				 <&syscon_apmu CLK_APMU_UFS_REFCLK>;
+			clock-names = "axi", "ref_clk";
+			resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
+			interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
+			lanes-per-direction = <2>;
+			operating-points-v2 = <&ufs_opp_table>;
+			status = "disabled";
+
+			ufs_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-1 {
+					opp-hz = /bits/ 64 <491520000>,
+						 /bits/ 64 <19200000>;
+				};
+			};
+		};
+
 		eth0: ethernet@cac80000 {
 			compatible = "spacemit,k3-dwmac", "snps,dwmac-5.40a";
 			reg = <0x0 0xcac80000 0x0 0x2000>;

---
base-commit: 0bb077931e079d8061e33df94909fd5dd5967ad6
change-id: 20261203-08-k3-ufs-add-dts-9e15d04d293a

Best regards,
--  
Yixun Lan <dlan@kernel.org>

