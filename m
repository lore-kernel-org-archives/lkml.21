Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069489;
	b=KICKnXkOHIvJPbFMfaq0evG/DWpfzAxlQ3TFIcImPprQXh9CN3Vqw0TLfaslqsDtxPVE
	 Kn/Hed7DNbupnL+B2k6UeqhKYDlA0DcEi/R812HRhh5uWYShh+pkLoQBAvwB3qU8GZf+E
	 BfAIiuw7dYWd2mBoFz7/PPGslfIiA3RJJN5PkmO3YVnet8OlmQ/ldcv0g9Z96ynlsGG9m
	 c2Qk9+07QeZe63reOIGXdMBrJdNdINILtSEEs6jtMnhzq3HJdJVcg9ql/zsm717D7BaeR
	 Tw3wiPepgrJdcQYn8d/ASqRU4ZCnU18JC5O+5MKiDfogvkB93ub/F9EUStGHWcrY2zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069489;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wiZbp2TTRP3gaBUtk4AKXVQS58s8ME/z3ohq7+HKBoY=;
	b=3678IkjyQxU9wYlR2RuY/kcl1arSGYKehJ0R0EsWYYFqFGYGlpEeNlGzLii9MeMwxv/3
	 nW/rg3HyyOyl4JObj4ejU0POnhoEm6QpH2RS9aYAXwvQ9ZPyZTHVZgxAuVc9IeEeWHlgi
	 hwlIY13bCIzG9qHaYI39ArcMQnyqnciZY/iAWSLjemunsTISU/XKngpf2kDgJkbWHA+hV
	 efJOcM/jXNMEA5gxsU0RZJ+xRKqPPHVE4x7J4gI4/jpCaUjXynMvOoRWkCBFWn7S81APO
	 dKZFowpgV9Q87aTXHIAaGN/GBUNn175SCWCP0OFq0Kb78Wql5WFyAiUp3GxX0O7sU+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARsqxx2s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760EC606A32E;
	Mon, 30 Nov 2026 20:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARsqxx2s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069488;
	b=fVIA0IexAXj3JOBtUM7wKMr+FpwEk9LnhS6q86E9c+Oe/nm1faAj3p1XiikgL3YRwmrv
	 j+gpyJOVomAXfom+ExElYtzRLLH4Cg+vQI6iEzKEhRyPN8H2EAtrdaQPwnLBbRc9Lw1dp
	 RcIBGnWLZy7nVxpuoWgjuYWQuOzXBm1EZnaDFqTuwsInQZ7caDo+yrrhC1c5NSpbCf6AS
	 9ASfLeHzjllfuoehra6PiTafK9ry+NzCBav0XYi9aqmgqLaKyANncOiIAP3v1R9rgefVr
	 mYsf0UmItc9ykhFDtGn14/AaEotnIN2PEmWx7B/owVIEnOKQlz5lVh04xFmxoEjSWWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wiZbp2TTRP3gaBUtk4AKXVQS58s8ME/z3ohq7+HKBoY=;
	b=oi7KhR0O4kCikDUGxkuLULQZEWZKwEnGKZLeuEVMwAzWaURXlG2inAkl7EOBCkissWb3
	 9UEj+IXOgqY6DFcJSrODDw8Rm7ggvhxdZb0ebGFDOq6jzdlm3h4ujz4Iw3EUPBA3iAjAz
	 FYvRiZQkA6SjuCkwcHVrQDq6BR2pilbAUO/jcBPYqPVjMZ2e28HR/WsimzVzhFsGuanze
	 qZsD8pBTkyxSRNa9/HT5kPHgKTKl/fJAsHya9Bc4InMmJLczbbSdsmLwnC0cc1C7hCLLN
	 NxWHN5HupJhNtkLlB9fY3rav9JckSPKRFSpr+LAnHPnOGd2uwca47gmQ77CToljy0Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47AD91F00926;
	Mon, 30 Nov 2026 20:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069488;
	bh=wiZbp2TTRP3gaBUtk4AKXVQS58s8ME/z3ohq7+HKBoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ARsqxx2s6vVHivG00RCOMq/CT7p1dZgSlG9BWOUEeZXCtsg3nlQXlMCyl4mGD0Zyu
	 Z7+0juAZMUSO3Zku2X6pHAyVNHR0eSs+oQxC5iI5ANTJYGS5bqbUwXg9rkaEA320gU
	 UkGg5GSHZDqFAIpoPiR6XiBUjdazt8fRnpqZztQNIx3qht9LlDDWrGdCuqKTgYCqVX
	 acLhulnVFhfVtg+ba7XU+zxlR+aZO+OfGUf9j4/YBjGhkq8THJzo4/agg0v6om9thj
	 aWiFl/o1OXh06p3kEQ4iRc2tvR+PHb8+lLzHnhZDri4grhk3W2zAw6u6gr2qlrWjmt
	 g2LMZkT1AursQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D34864E9B7;
	Mon, 30 Nov 2026 20:11:17 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:11:17 +0100
Subject: [PATCH v3 2/2] arm64: dts: qcom: sc8180x: add IMEM and IPA nodes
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
Message-Id: <20261130-sc8180x-dts-ipa-v3-2-141ff9b0d2ef@gmail.com>
References: <20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com>
In-Reply-To: <20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069477; l=3003;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=Xl8nF33pGqcjUB2KkjHC87DZc2tgo5yBGYEW7KJc3zs=;
 b=xohkDQXOEQ3KtMIAVLBMknG8vC4qXNyfpjup5LTD76oPqio9wrPk4jnIoY7Plk9yFT6aJ+r5s
 euPfUJo8gTRB79E8eCfgRKkxMzb9zwqxQ/+HpTdxamJwvJ6PxqtoSFm
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the on-chip SRAM (sram@14680000) node with the IPA modem-tables
region and the disabled IPA v4.1 (ipa@1e40000) node to sc8180x.dtsi
with its register regions, GIC and SMP2P interrupts, RPMh core clock,
interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
IMEM sram reference so board devicetrees can enable IPA with their
board-specific firmware and reserved memory region.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 60 +++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..0189b9d7d8a8 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2253,6 +2253,51 @@ ufs_mem_phy: phy-wrapper@1d87000 {
 			status = "disabled";
 		};
 
+		ipa: ipa@1e40000 {
+			compatible = "qcom,sc8180x-ipa";
+			reg = <0x0 0x01e40000 0x0 0x7000>,
+			      <0x0 0x01e47000 0x0 0x19000>,
+			      <0x0 0x01e04000 0x0 0x28000>;
+			reg-names = "ipa-reg",
+				    "ipa-shared",
+				    "gsi";
+
+			interrupts-extended = <&intc GIC_SPI 311 IRQ_TYPE_EDGE_RISING>,
+					      <&intc GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>,
+					      <&modem_smp2p_ipa_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&modem_smp2p_ipa_in 1 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "ipa",
+					  "gsi",
+					  "ipa-clock-query",
+					  "ipa-setup-ready";
+
+			clocks = <&rpmhcc RPMH_IPA_CLK>;
+			clock-names = "core";
+
+			interconnects = <&aggre2_noc MASTER_IPA QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&aggre2_noc MASTER_IPA QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_OCIMEM QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_IPA_CFG QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "memory",
+					     "imem",
+					     "config";
+
+			iommus = <&apps_smmu 0x520 0x0>,
+				 <&apps_smmu 0x522 0x0>;
+
+			qcom,qmp = <&aoss_qmp>;
+			qcom,smem-states = <&modem_smp2p_ipa_out 0>,
+					   <&modem_smp2p_ipa_out 1>;
+			qcom,smem-state-names = "ipa-clock-enabled-valid",
+						"ipa-clock-enabled";
+
+			sram = <&ipa_modem_tables>;
+
+			status = "disabled";
+		};
+
 		tcsr_mutex: hwlock@1f40000 {
 			compatible = "qcom,tcsr-mutex";
 			reg = <0x0 0x01f40000 0x0 0x40000>;
@@ -3615,6 +3660,21 @@ spmi_bus: spmi@c440000 {
 			#interrupt-cells = <4>;
 		};
 
+		sram@14680000 {
+			compatible = "qcom,sc8180x-imem", "mmio-sram";
+			reg = <0x0 0x14680000 0x0 0x40000>;
+			ranges = <0x0 0x0 0x14680000 0x40000>;
+
+			no-memory-wc;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			ipa_modem_tables: modem-tables-sram@3d000 {
+				reg = <0x3d000 0x2000>;
+			};
+		};
+
 		apps_smmu: iommu@15000000 {
 			compatible = "qcom,sc8180x-smmu-500", "arm,mmu-500";
 			reg = <0 0x15000000 0 0x100000>;

-- 
2.56.0


