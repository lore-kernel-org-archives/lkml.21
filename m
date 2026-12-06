Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585444;
	b=YaX8S7k0X0n4OHGOYC1l3j5AZztHR5pUa/M8kYoPQxVD0/We2S+E2TNdFf20oRg9kZQ2
	 tgP0pXl1jwmZlIxeT1bW+AsDlxMVVGe8izxwJ7nX/3FwBBXl5RuPVtPuhJvT2uEmK8oi3
	 pk/R8swAaNhKyuu6zjeXumedm5qBlTvX0+tO0MPgw8RO7aakLoO2BNrvl3us0OaEyvvBQ
	 4vWaFF4LWzPV983aNZ0PvD9Pd4e1D19xwxKulI3WvWfbv9bqfWi+MBWUjdvqMsS+Xzi9E
	 Vtciwvj+RHA7ZhNg0GnUCjO8R5R3HJ1s/IXywAA+xggcrt7iJ69QYRDlTUaEnht7Oug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C0YIUsKCASaNvZ81l2Uf/e5Y/pbVpoC8ednOKeNFIIY=;
	b=HrLsFUmNZbOF1jJrgAuBi8jWDN1K7D+XkRA4+DYify4CI+Ry6f9zmBcPwlfCM3UlskDz
	 bPtwADu7IClMSweQC+7USojssv+F3tFIVHvVdhU22TnN3IreN7tpPpvPkOV77Y6+YQ769
	 KxkL1KSjrbjc/XnpKuO8PNnsi8zVoqtm3LteuuAGtJWcHUwwuSHpz501cTkI7zXnpWsZd
	 1SgBetfJJDqe5lTwsOQgf46Avp6AVO6iUn3/fpeoMLfk8GGWbNeHIneBNe0s6d+ldptC2
	 3ZPK9BkGxb2cLfQWS0wJTh0VAsj6mXg0PuhWoMLE8cWIYqXgzF6YuaOVZxY6cM/9uKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic70QQ2X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF38606A33C;
	Sun,  6 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic70QQ2X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585444;
	b=H0J6qHa8bOMhjbtBokaYKXlV4/wsA3QpLym9E+4c1E2uQ8fNa6BYLpkHD5bVuYlv/TSp
	 COpIDGhyGtuta2BVQQmpElAAUaIPceJrrJxEcokJX/gUs8Yd9Im3sBTzDckDHPGhTmZSn
	 5cfSH+Ace7ksl+A8LOgfCFnWorI7LXGyi7PfoDs7bH91y0f/pXIYZ/mat/RYXHNQ0202C
	 pRVIqAXzwmuZ5JNRmJ0AsGbEmNYRYFIwObl8dgCP5BxdM/hwPbqjaw5eAtwhsWp2lfklm
	 q29QhfbXRoGbtc3/1rtGtn1DStSh5PTKubjTSehC2JFUKDJNK1jKHNdtFe/ev548MOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C0YIUsKCASaNvZ81l2Uf/e5Y/pbVpoC8ednOKeNFIIY=;
	b=OEBjgPlhP6BFzMqHEOGE9dSFX0Tv0lnVBGb0lKhas4jSPKRWDbO684sTIo+vWQVV/2L1
	 WFRMOKnXqF2GN5CrsVe7kYppixCiXpCALZ9nKlhJSHnciDoxJxyCV5oVdOKsQu5JKHmiE
	 cu+VnL0OPkz8KsVTWobDL2KhGK7YfV2VvOMzrMMisiy3cOTR7J57zgiTk2E1NV5zSpcEe
	 HnuCn8cMdN+cLBEC4zoir6TmxFIGPcieDgqe4W37S0S1Xk+Fv4hkQe8NWv1KvhXlgtP41
	 gAYnMKzMmPW3J1OfbhoK6KUUuXlGriY5t2reLo67fRxHshZg0i0siWVI3/c6YFb0QEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 052DF1F00A10;
	Sun,  6 Dec 2026 19:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585444;
	bh=C0YIUsKCASaNvZ81l2Uf/e5Y/pbVpoC8ednOKeNFIIY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ic70QQ2XOJ7D9DyGz+jIXvsByzW+gjGV9M6uhvevwBASon1cjWIjA2oqXNF+g48UH
	 WLzTjqvYYJtdcZcHDMg6mQaQD4dL5g6qGVrHf946+C/xPYbMoHbqzTtzvExMhMClGR
	 GgrVfnylCfpJ+MGdKArO604aDJc+yHepAjWYKH+PYeGfWxuGjzp2mXOP1cvBkxhRnk
	 HVd4+84cgnmnu/xQBwBJ0phVwLMD87TV1yGHw5LR5q4DB1YTa5rT7WloSsXrqqzgni
	 NTe7wg0UxZMVlskAH2pvV6sODgTRWbvkV/QUWcbnTtSsom4PdEN4waQjLM0+8LLJrg
	 LGd/ZLh5e9Zjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CEAB508BA;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:43 +0100
Subject: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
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
Message-Id: <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585442; l=3471;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=QPn939r8xKvXHlzfZjTxewEj/Q3o+dbLJ08Qgr0T0tY=;
 b=oa9f8BVPl3+OU2v89tDiYkbA4R/5mWcZ+hVMiV+pJwxP/FWJGWqVkUJvFMk2q685rzmyuSvZE
 61dc2kx2dV0DfWp1Iq/yxjPPzKqneCry9uAo2qn/KNruE8bqIqXiSyr
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the disabled IPA v4.1 (ipa@1e40000) node and default ipa_fw_mem
reserved-memory region (0x98700000, 64 KiB) to sc8180x.dtsi with its
register regions, GIC and SMP2P interrupts, RPMh core clock,
interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states,
qcom,gsi-loader, and IMEM sram reference.

Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
(matching the existing gpu_mem deletion).

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts |  5 +++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi       | 53 +++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..7b59ddac38ac 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -15,6 +15,7 @@
 #include "sc8180x-pmics.dtsi"
 
 /delete-node/ &gpu_mem;
+/delete-node/ &ipa_fw_mem;
 
 / {
 	model = "Qualcomm SC8180x Primus";
@@ -542,6 +543,10 @@ keyboard@3a {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index e67941cbe36d..0c293a2c3084 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -646,6 +646,11 @@ reserved@89b00000 {
 			no-map;
 		};
 
+		ipa_fw_mem: ipa-fw@98700000 {
+			reg = <0x0 0x98700000 0x0 0x10000>;
+			no-map;
+		};
+
 		gpu_mem: memory@98715000 {
 			reg = <0x0 0x98715000 0x0 0x2000>;
 			no-map;
@@ -2253,6 +2258,54 @@ ufs_mem_phy: phy-wrapper@1d87000 {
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
+			qcom,gsi-loader = "self";
+			memory-region = <&ipa_fw_mem>;
+
+			sram = <&ipa_modem_tables>;
+
+			status = "disabled";
+		};
+
 		tcsr_mutex: hwlock@1f40000 {
 			compatible = "qcom,tcsr-mutex";
 			reg = <0x0 0x01f40000 0x0 0x40000>;

-- 
2.56.1


