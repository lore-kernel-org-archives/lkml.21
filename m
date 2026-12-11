Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796962984;
	b=qujJtaz1CykA26Z/b20dSfnCfzG1o7joeWpvIJKJphCcZq3JF9QvkZ8ySxQoSnWxtlMD
	 zOvnyh1tHMT4yGyTAQXP9Bxbl2DkAxjPfxWjVS7CGClx3KW2WiE1QjMpaxF54Aaqmz9Kv
	 sDuYwXRutICShPDyf1piAqZpDJ9Zu6WGfb52KHGWSOrVXmD45UaPZ5jdj5W0sYOKx6tLs
	 pkN6vA3j0ZU35NQn+v9qVxxu3r9z0QGQjzT/peKSLOaeVEwcNAV9fXnZTOW63cF0Rafry
	 ujOTiCO/z3ySiNMDNd7jaEJfit11TztdB+TradpBBu/j36pGzK4pfoHbylENGjmNIZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962984;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cpvipBHd2vRVcrItsGkLCD07f72az35H2b5UY83TWmk=;
	b=Z2sk1cNCxQ81zs6vFjIZxh6UvI3sP7Ts8e9ke5LY4uEu3W1uRnfrvdFUM28AkS8TgzUj
	 aWl3S2yUaNeQ6qnVrV2fXZKk1oDcA0Q1yMssO2gn9ikcRu4aLrkkrpFYZ1azBehrPjPJc
	 h5BdAqW6NIXMckNH5hn/838nz8KMJGNerrOHUu+q8b3QOe8H7/9XIZ75qHz4lsocSarMq
	 U6FxYwa8dtvjet3YxxmZ4X9yCh/Rlc7VXw8fx9gjmCWmi2AtPoJQJXgYc9gkoKqZ4324X
	 TKF2+K0id5uLXNEF14leJA8xMrMvDTduZqo5UEe3uw2aO7fViL+6NIbeUya2wDxpwXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N3sPi/6L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D432606A31D;
	Fri, 11 Dec 2026 04:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3sPi/6L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796962984;
	b=iptR8Z4EMwVNwnO19BfuKFuXBjOsqjTGpIyfXp7QRxzsDzWSl831abfX6mH9jZx+m3G3
	 HFS9U/s/g8sXvmkpzzo/rdFAb0Tk/f8QxzNLoFqFVvpQyWl3nxJDm1pij8TYIigjqjFa+
	 CM6y9tBEAVrW3ddefd09FR5BEUu/OU3mCQbWOYc9Eh+m60/HGhhYN0W25i6ofgObzRsbE
	 h7bSocrVjhCHn9ygSSa98MIAdD30XZGg+wGK9hkzTJNDj7Mevg/334sjvSqPHUTZgGuwc
	 SRbeSjTW62gAHtg1wwz5y6BGpJGTbOXxZYALGnoWCBjh3tfv4pIyHSbrmy2cf3BCydA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796962984;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cpvipBHd2vRVcrItsGkLCD07f72az35H2b5UY83TWmk=;
	b=mzLyeFHGK3nCltrHv42ngWZRFkGm1csXVl8nOmQ3jSRVACdwbeeQTTWQEbhHnaDDDLXK
	 CkgnAIupwH+7aP2kBsQbuT9uqUmM47VNN+lsClcDrMhnM79bGF52yCqBiake01ZhHxMxq
	 m1WeLMrMumKf20DwH9Mk2HwEpEZ4y5e4/qFNYfz6awy0T5MCkCHC1QnakeUC+r2QizzxZ
	 IPN60K+GXU+u1mxWo90RyxrYysQweM1OamD40Tx8pkF/2Bl1M0CzcSCiXvT7JudA/ZMYN
	 I5y7L3/EGGeYhuLaPT1aeVJAHTw+xCDO+6MEOWSEYuJMhemMR4C7nMmhzm7kLR41rbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DD431F0092B;
	Fri, 11 Dec 2026 04:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962983;
	bh=cpvipBHd2vRVcrItsGkLCD07f72az35H2b5UY83TWmk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=N3sPi/6LG6wIqEUdnFbo0WuZN/4lAE8/RR9r6evBQLOP9EyUVCxjsBLSVpA4yptNx
	 d9GcFLKJhvbzcyzVlDPfcPvW/aJB+l2d54MKVK9gEUE4AjiYkVF8B0bdem0rQqakpo
	 ia4UeQCl6Ndxp2J8kFDdUpTz9SRAxShk4NIprfAECbKky1B4mhQ0Fv4DzjRbsEjSsm
	 DnKUKHNjn33NzvwTssEpOY4DXb3g053YtFEJEwI5gd8Y6EuMt5zA2fsHYp+0APvKa0
	 txQnH5azVtI5wyHsMWwTVf7VuNOMXXgPSoZvAXls5GZYSSO0/sEnfSdAExbn/YzHNv
	 Vxo79Hm7ib9Aw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A31B2524D0;
	Fri, 11 Dec 2026 04:23:02 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 05:23:02 +0100
Subject: [PATCH] arm64: dts: qcom: msm8937: add MPSS remoteproc node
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
Message-Id: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDXRivq5iljQDkZSpINIxN0Vy
 2/x3gWMnpChii7weBDTMgfIOAIztvOAgmwwqERpqaQUjl1RprlwK7PQSiedTTNr8gJCsnrs6fx
 2dfOb925Cs70PuO8Hb2/3bXAAAAA=
X-Change-ID: 20261211-msm8937-mpss-6260bd35dc78
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796962982; l=3532;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=OwAsUc34mrksZfbZrgQdBWdkE718Szbm6OOmiQSrK4w=;
 b=0tvVuMcPJJqcSRmLNrYJNmUK9/UNfmuRC490R50iid58MFJ+ebux/ynzh3bRWhcCNb1xsaFjg
 +QezO5UTfVvDKEAeJ2mQ1ntKWNKFCSQcZGXIflEHVOyUsyMj55GkypC
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the Modem Peripheral Subsystem (MPSS) remoteproc node along with its
BAM-DMUX child, SMD edge, and mpss_mem reserved-memory region to
msm8937.dtsi.

The node is left disabled by default since board files must provide the
board-specific pll-supply and mss-supply regulators as well as any
board-specific firmware paths or memory regions.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 78 +++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..acc538e22 100644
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
@@ -1436,6 +1449,71 @@ bam_dmux_dma: dma-controller@4044000 {
 			status = "disabled";
 		};
 
+		mpss: remoteproc@4080000 {
+			compatible = "qcom,msm8937-mss-pil";
+			reg = <0x04080000 0x100>,
+			      <0x04020000 0x040>;
+			reg-names = "qdsp6", "rmb";
+
+			interrupts-extended = <&intc GIC_SPI 24 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&gcc GCC_MSS_CFG_AHB_CLK>,
+				 <&gcc GCC_MSS_Q6_BIMC_AXI_CLK>,
+				 <&gcc GCC_BOOT_ROM_AHB_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "iface", "bus", "mem", "xo";
+
+			power-domains = <&rpmpd MSM8937_VDDCX>,
+					<&rpmpd MSM8937_VDDMX>;
+			power-domain-names = "cx", "mx";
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
+				interrupt-names = "pc", "pc-ack";
+
+				qcom,smem-states = <&apps_smsm 1>,
+						   <&apps_smsm 11>;
+				qcom,smem-state-names = "pc", "pc-ack";
+
+				dmas = <&bam_dmux_dma 4>, <&bam_dmux_dma 5>;
+				dma-names = "tx", "rx";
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


