Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427838;
	b=lJYyIaLg8vz5VCDlvvEoFzYe1fOzq473e5JFEMo2+xfFhO6GKFqxfktw7Qho+enTwWWD
	 AvI7wMkqhvZPrH3vQUZOa67UHEuHFgY4qwQehSSlMP6j2ev1P8jy+15dSByvLXyRV16l8
	 iYT/4zZboC7DMXwPNvPldyhAzUsYK2v2BLtMJNpwhvGVdtMvhgm4vB6f/TtRLL+Y6DM0k
	 aOfdSF2OzavEmoJ/LAgJ/vzp1TtnPMC4L2telVuMevL6SBgP+kcJee5mioA5mDyMOD5VJ
	 zH3wN7QFuG7Jog8SNDh2GBr6AxTjpX/N8qSNh2g16NsweeDKijDYHXyPamJY7TlyHTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427838;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hl/ivac6gzqtBKVASBOhVN/6lzbSbndIggmq1BmWDHc=;
	b=wff6/cQdSqNr4pRu48RBrbbSA3eXBfNpODaZNyE2O8sbpFFyT2wWqAXn6ZPOgNXjicVx
	 f1Cv8MQvudBEw28sSTAdQm/l41DALCyV2FPPXhkFNUtzx89F3SaSE/G4jh1oL16kLfJTi
	 f03XWCVLif1pfRwuqz1nlpt3HttVUNuSlCW26wCPQt2mLpX12ym0YjOM2PSk9IJf20QZj
	 I8iDWkKvmRXUwn8efigtjgqvrYfOH0wpH+/tSbOQaWCjcV/PTcq+uuWdE6tPzzjCZLAek
	 SABaTj8S3cPAypFaLKGrCbth7O280YgR3IwAr0t87ltB9++bHWhnZIahrwSR5SDYVUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZDeenDd/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC023606A337;
	Wed, 16 Dec 2026 13:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDeenDd/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427837;
	b=bp592rtNqXkhKUFDZaMdWhEaFxabtWO85KQgyAmTYNFcBKIL9QzE/DAgX8G0ofjbNUmy
	 sFRl9l/S6vSU95FEkG3GqhKwzJYIMoV0LJpGZlUborOFmpMlu5IYEuwAFOWuwPRDEIXld
	 cnsKWVKVJ+prP/pMd0iOd+TC5KUY8tPNmuybXjHcYoAaknYFFcGm20l/VfF/6G1WXorYn
	 xiqZ7sMwEw+39Tqymf5p010xICFPOZfRamXsJcz5iYHppFp+gJTwBGZFJeCfoS/YSPIg2
	 QBt/3NJhxViaScnuFoXLv9EW2eSgYK3aimZ3j/2xtkmszxHQ6eSDKV9tyGedRAT4joA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427837;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hl/ivac6gzqtBKVASBOhVN/6lzbSbndIggmq1BmWDHc=;
	b=KS1MbxiU/8emZtvAEpwHWsW0oeMbFTyBkmQgmrNmHuloNmdP//+8AS3uGa+DypkzLGlv
	 57T69UFfUmriVSersaLUyntOwQWbW2bQ/spfOgq1csbcHFB4x7sm6jbzDpqv+cYjls02G
	 QtVbKlzaLIJTsjGGioQSJFLq545gYnhpuxvYfYq0uG15h4dPICFkur+rZEycCJCMV7vCC
	 92YSgI0Gvq0Joa2Jqqpon6eiAoCZv5FlAsn3Wq6BN6h3SRLRJ4NZLtJU35H0RAYbH4daq
	 jgnQUf4dQce9XL2yQJ0kEPqzcynQa8AWfv8SKCFT5ZVpjkthEK3Z8knaj6SLEpX1QaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F23C21F01565;
	Wed, 16 Dec 2026 13:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427837;
	bh=Hl/ivac6gzqtBKVASBOhVN/6lzbSbndIggmq1BmWDHc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZDeenDd/tRyKGZo5J2DJNJC0J0si9Kf7jWhiS5zYnsPnY8SMLW5NdldjRTp6pgDIU
	 PjPpsBuBdcXUXCnwC/wfr67XesfkXC9BwdUrGPF/hioenexjjqedW0suYhyZSbdW74
	 hHnTZR/lafQvCsAFS0VJo7CjwkkJCiGPLVCMaR8BsOB3R8sSczvmtXH2LyRjmCT4Lg
	 kIqeKi/fReKwbK7yX35cFUWNlTJdr3w4zWzRk/d8JrFbiAFM5ahyTXHjBJKluHMU5B
	 qjRKtzHArv139eJpj5wzoSYlFXAAVrLKhXKUaqP3Vk/IIrOY9Guk/3Z+tSqgJU7lf9
	 Vx0nsdmZmiaEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E95E546F2;
	Wed, 16 Dec 2026 13:30:36 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 14:30:29 +0100
Subject: [PATCH v3] arm64: dts: qcom: msm8937: Add MPSS remoteproc node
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
Message-Id: <20261216-msm8937-mpss-v3-1-b3210fd5bf1b@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3dziXAtLY3Pd3ILiYl0zIzODpBRj05RkcwsloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAXf99wnAAAAA=
X-Change-ID: 20261211-msm8937-mpss-6260bd35dc78
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427835; l=4097;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=2v4/zcwSN5NrIts7cyJW9CJDp/mtyMMdDxJHicq/y4g=;
 b=ziYVwjv2q409T7YOSqv2CX0zMofKbPR6X3zSSi0uO+eoD9RU78dhKlnQMFlCM/gHzmEH9YoGx
 leOz8QF9tfKDhr3VFxwaZlIGgrezfUxxuPyRndXMsQNgvU8AHOWOCKc
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the MPSS remoteproc node with its BAM-DMUX child, SMD edge, and
reserved-memory placeholder to msm8937.dtsi.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Changes in v3:
- Increase qdsp6 reg size from 0x100 to 0x4040 and rmb reg size from
  0x040 to 0x10000 to match qcom_q6v5_mss driver register accesses and
  avoid out-of-bounds access (Konrad Dybcio, Sashiko)

Changes in v2:
- Put interrupt-names, clock-names, and power-domain-names one per line
  (Konrad Dybcio)
- Use RPMPD_VDDCX and RPMPD_VDDMX
- Trim commit message
- Note on supplies (Konrad Dybcio): qcom,msm8916-mss-pil.yaml and
  qcom_q6v5_mss.c already define and require both pll-supply and
  mss-supply for qcom,msm8937-mss-pil; since the PM8937 regulators are
  included at board level, boards provide mss-supply and pll-supply
  when enabling &mpss.
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 89 +++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..0e1f92212 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -212,6 +212,19 @@ reserved@86400000 {
 			no-map;
 		};
 
+		mpss_mem: mpss@86800000 {
+			/*
+			 * The memory region for the mpss firmware is generally
+			 * relocatable and could be allocated dynamically.
+			 * However, many firmware versions tend to fail when
+			 * loaded to some special addresses, so it is hard to
+			 * define reliable alloc-ranges.
+			 */
+			reg = <0x0 0x86800000 0x0 0>; /* size is device-specific */
+			no-map;
+			status = "disabled";
+		};
+
 		rmtfs@92100000 {
 			compatible = "qcom,rmtfs-mem";
 			reg = <0x0 0x92100000 0x0 0x180000>;
@@ -1436,6 +1449,82 @@ bam_dmux_dma: dma-controller@4044000 {
 			status = "disabled";
 		};
 
+		mpss: remoteproc@4080000 {
+			compatible = "qcom,msm8937-mss-pil";
+			reg = <0x04080000 0x4040>,
+			      <0x04020000 0x10000>;
+			reg-names = "qdsp6",
+				    "rmb";
+
+			interrupts-extended = <&intc GIC_SPI 24 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&gcc GCC_MSS_CFG_AHB_CLK>,
+				 <&gcc GCC_MSS_Q6_BIMC_AXI_CLK>,
+				 <&gcc GCC_BOOT_ROM_AHB_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "iface",
+				      "bus",
+				      "mem",
+				      "xo";
+
+			power-domains = <&rpmpd RPMPD_VDDCX>,
+					<&rpmpd RPMPD_VDDMX>;
+			power-domain-names = "cx",
+					     "mx";
+
+			resets = <&gcc GCC_MSS_BCR>;
+			reset-names = "mss_restart";
+
+			qcom,halt-regs = <&tcsr 0x18000 0x19000 0x1a000>;
+
+			qcom,smem-states = <&modem_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			memory-region = <&mba_mem>, <&mpss_mem>;
+
+			status = "disabled";
+
+			bam_dmux: bam-dmux {
+				compatible = "qcom,bam-dmux";
+
+				interrupt-parent = <&hexagon_smsm>;
+				interrupts = <1 IRQ_TYPE_EDGE_BOTH>,
+					     <11 IRQ_TYPE_EDGE_BOTH>;
+				interrupt-names = "pc",
+						  "pc-ack";
+
+				qcom,smem-states = <&apps_smsm 1>,
+						   <&apps_smsm 11>;
+				qcom,smem-state-names = "pc",
+							"pc-ack";
+
+				dmas = <&bam_dmux_dma 4>, <&bam_dmux_dma 5>;
+				dma-names = "tx",
+					    "rx";
+
+				status = "disabled";
+			};
+
+			smd-edge {
+				interrupts = <GIC_SPI 25 IRQ_TYPE_EDGE_RISING>;
+
+				mboxes = <&apcs1 12>;
+				qcom,smd-edge = <0>;
+				qcom,remote-pid = <1>;
+
+				label = "modem";
+			};
+		};
+
 		sdhc_1: mmc@7824900 {
 			compatible = "qcom,sdhci-msm-v4";
 			reg = <0x07824900 0x500>,

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-msm8937-mpss-6260bd35dc78

Best regards,
--  
Devon Openheim <devopenm@proton.me>


