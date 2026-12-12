Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059583;
	b=u1BwBWJeN4GmJNGNfDj335+wlk78eXKV0kFPC9fpTJPW3dmXWfK3nDQo3p9YUcFL3yrT
	 nQuwq/5O8hFplWahH+CS8eFVMhqQY6xlARdGoF1uf+X78Yvh8lIaIi4yKn1sDDw3dyxL4
	 +G53hlCP7/diG1U3fzAc/DFh0kAZ/3TY39LFfIpHJ66DGGHu95PmMc1jT4IMbjYYNNfX+
	 KO4jtIr81ksP1F59gJp4KFhXQK909KwYYWe1mNozFEJ0T6R+DyScCvB1F4sB+pVXLkjTD
	 iHzGI1iPLDp07saWJdy12KCP8YI0g6T561p0ZTE94XSwUgewFygsia9yvJvQcjb+4ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059583;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ah7kgryKjFBVs7GnuGW5CALPAgQShVR+gtEhdbik+Sc=;
	b=20B/7Y/s22z0CH56jtMXMfQK720Z9PjMgoCRq0/g73JyXGwj9nNmerZTeAEzKCtiDW9C
	 Hg1M714lkRAh+n/ua2p4WI+IiMf8lJOOywN6ubzgvtUtiO/moYGpEDrUHr4aGodATpVtM
	 5nGSlag6xRYpZhJnviGA2COaHqMJpiltrQQF9TrQxAvoDfKKLcJZ0h4xF+My5g8ewwarA
	 5xONYTpRfXD4pC0f/hky8dY8vtUVawfwr9riZEzoNsqWEUlA0N7DP/DZTdYBdHWD87gyK
	 bJ9rWuEgRhQZRADCY3ebAROU7Tz2K062G+nN62wRte0stanb5W+UZ5NBA/bWhXWjK1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Js5aEyU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A81D606A325;
	Sat, 12 Dec 2026 07:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Js5aEyU8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797059583;
	b=lAdGS23ZXjIRG+TuQe+KjQt6CXvyrBTfjDJa0tZx4XFzUE32aNmKjseMnG6KiRi2hp+n
	 tU0tqVpe/4tkGQWm/PCAJu6f1HjBWaUki65xEatto5DZkp3ez6Ty+9O/hkp0tBovR0Ri5
	 koiUtNyb1AhhScUGCxVhn8ZjvJ6Demo2xX7K02USBbXBELJ2hNmgISp6ebqhVSA034K00
	 sIJiqsOD1ZPnruWLupvOYzKp5hknloeB1sz8accLHgX241bo0SIVjqNKUxNfRBVINRQL1
	 6hqlMWHDspROwrgPPJP/X/HrIh1Rjbap+4T12WisGtr5TTAWLdvPROs2f6smThuUFVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797059583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ah7kgryKjFBVs7GnuGW5CALPAgQShVR+gtEhdbik+Sc=;
	b=gTypjOdyrFLkTQwmN8mTElY7cPqOgtZzv5yj12iYosbUFuXnO5NQhLL/Ga6OFLOv7F1S
	 7eWWhilCng9Ngdb9/Bb+pDSuhK1bDrkaLB+8MTjp+Sk4oaHo2AscxEo0MNiinoRKkW5Y8
	 MgWrmTkrqBfJuUU4Wpv/5StRD5EZnFIkzUbb9yWHWCpl64oVGugU5c29WmKKCTYiXyVlV
	 +xux3ulJwlsV1EyvcuG2K475rXDVGKiwce1FMg1WzeQU9CXZvbkLhG+RA+yNKZBC5kEdA
	 cFV+RBU3fTpiinjnRK38Bi3gxLN7wBwTE5uflIoBBtCK8H+h4okmgt+Drg/ajEvT68w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 607981F00936;
	Sat, 12 Dec 2026 07:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059583;
	bh=ah7kgryKjFBVs7GnuGW5CALPAgQShVR+gtEhdbik+Sc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Js5aEyU8Zux1M9ZOTjKWh3jTk6l+m5HXcu3imTevZ7rN4aRQsWkc6rwF/k+9nQeme
	 W9AhOuZubspF5TX4TTXqg4LahzCuCz9T/w6P57RGqko9D3iSazYho9yKeDC+sZ2tXU
	 d2vApeF/HPnkJPH2Vc5LHSxHoF8RzYgcI+8EqNXkjJ9VYSiF4aB4sCNtRhEZOOH2R2
	 Qp9a7v9rPUyxzQ83vtXHCPeHYIe23LjhfbKP1+jJh/3HJAQGg+dqX/u6bmLoAhQaXE
	 b1k/EEA50H8uRcu6RBMQEvYi9tvGxw7CgZQA4f4NhiRYTa5uR3IQWon2pKyK/h7dk4
	 qEWjYnmqudlbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2E5752CF4;
	Sat, 12 Dec 2026 07:13:01 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 08:13:01 +0100
Subject: [PATCH v2] arm64: dts: qcom: msm8937: Add MPSS remoteproc node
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
Message-Id: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1lOwEevPVQYXYxs1QlUalQHx7
 lZdfov3DhAKTAJ1ckCgnYXnKQI/CdjhN/Wk2EUDpmg0aq28+LLKCuUXEWXQpK3LcmeLEmKyBOr
 4/+y+zWvZ2pHsej/gPC9Et7iVcAAAAA==
X-Change-ID: 20261211-msm8937-mpss-6260bd35dc78
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797059580; l=3879;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=3R2MmOEe3uCzyHLbuyn/Qd8uaMMV+tNHGWq6mjtkU8o=;
 b=RYCgQLTUSob+5MW7f5XzkU3tm0JlBntXZ7zMg9X3VwwKShmXqk5lw7lVQG05IvMjkosP7xjDm
 oAtWCJ8+WAsDZAHnJUwptPyWEVlx08hu9Fn+oG1Wf0E4DFIHdAIPuwz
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
index 7de6447de..ba977b0b2 100644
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
+			reg = <0x04080000 0x100>,
+			      <0x04020000 0x040>;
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


