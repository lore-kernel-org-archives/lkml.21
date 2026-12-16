Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420256;
	b=Lek+E3tpZwXwWTuj2z02wnYmqvH6ychcpnXFsUkkeRqs6wld6CKI/4Cjcen/kHOUfhpR
	 Wzb/BhF0UdpizrpWvMGUjNGyKlkbVi5/ojwyUmtcRNSWVWjE7k3zSCT+byP5vtj7JCw2T
	 PkjJGEGlqq9D1pQifo3Jz/w6kpvTF65q2ZDaHpvCeANUTZu5mkj9kCsWXkAiG+IJNT2X1
	 Nt6JlVPFgBHEWRHxsMZwtGvzvdgzdCX0WVCi3vssAs9vhH+Yy1XT8cVZMXDs3pgYd0Zm8
	 ftrNHnVGHv2vplvv6Cz625gaGyrQCi79Ud8ikvLyG2wdTuvEg9cQqRKdLCYnejqrnEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420256;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=966ua4T3FwxfGuyDo3WvQZ/Nr5HmUpPzjMcD0xQcUeY=;
	b=YVMsuSN6sSn//Trix6lxbPrt/z9nys7hAsllHkh2sXNjVCzMKdV54qmKF8ynGgAb2ZKW
	 1v2K3/SADspqyCmXY880zex37lDUL2khm2qnvgCGha94Auuo7wIHAmmtRlfZwhtZQaFoD
	 5s8QpaX3CZjgrAmaoPx9b31OjN9cclMlN850j8iHAXrwFycxPtQNZbcq2aIT77d+cWJNe
	 eQXoWHXfXu7X4Sjy7DVTepBtvCtqifvaS4ve2w+T5VdohOyosxTXJqRhUP3DlviLHxiG/
	 RduAVT8FPEdmBZKVUfEZtg5fKsv8SBUf7H/JqfHkRKavSmOM4B374tuFEb3qV2lXKLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHjnGHOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED91A606A685;
	Wed, 16 Dec 2026 11:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHjnGHOE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420255;
	b=rnER6MwGf2tGWY/p6puTJJdUD/RjjTWeKsxkP478aML8O+VvyGZCIHAJNhyyHRfche/F
	 VKK3GIHX79zb4u/CtH/BMYHlCnqi0FDo0RlJhUC9tEpFiIklXs7gLWpQOu/esSBX88D8M
	 N/YM2QEUTMBg5G9E4xEpLJKB/qbe1zWeKPFmzBo4G5//BbBPDKsCQB6IP15tf6eauR/sI
	 w7spyZJg7+CBlGmYX6jxJRa2bGJkBgPE2qWB1Y/sBHrXTYOaYGme/BsFx7CSkS4cMdYj3
	 QCTGy9vbruDfjdQ06NZv7mSG+SX/EbABfx7hkW8TMuCgjIXNP3WxLz8i+MfpboUoCXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=966ua4T3FwxfGuyDo3WvQZ/Nr5HmUpPzjMcD0xQcUeY=;
	b=hSFCRLUm6h8TnM2lljaE1m1H6to2+iR2v+W4kk/rKSjufUVoZCKeUAg8fYYNk2IN7IT6
	 rCjEu6ElujOCbo2v3K8nm6Ly20wFYhc7ttXU49mKmHJRfE8cZ+Q263fPOnJSFC124y06V
	 MWqE+NfbJ4MzaUBSg9A8EdLmYto9r0h2aLiZNWhn4D5cmaYRr0W4zGDvd8sreBZkrAR81
	 PDPJXepLe9qHEs/SUBnx4jIZbEhLLva2kYfqAPPKh/DfQitDmowClQ7a83vpmgKV7VDFG
	 NWtA5g04r+VfJqm6pHpy4KBeTc3m1+YR4Pt09RxHH4oMqm5slObUklEJsVW4yDhKlkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D2671F01568;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420255;
	bh=966ua4T3FwxfGuyDo3WvQZ/Nr5HmUpPzjMcD0xQcUeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BHjnGHOEJHjHiOq/pWl+tgHplDvG5j6mQJdDJe8107+KFbTvVDvZdjwv5Zs9gfE5K
	 w650KVO2uXdnoLV5EdBiFSGun8s5XEy99WuG93ZFOdA8mlsa46uub8OlbCsaSkwWcb
	 If8ndPyH1nTZUmFv/Eeh7ONTQjoIJIHgWumUF+ZOfkdP5piuFw/MJS29UeWRLTPOY5
	 znpeKW0DAiIdpBfStPbn8wUkgGeGPzs2JCSbYoVQ6IZsrw0RNvt5TDHExPVnF0NMwV
	 JpmfmQ941DnlIC9cAX2saDJpptUjjCj7vFi/GVM8fq0j5z8JK4eBj6iuCfo7jDKDDr
	 jzitbKhKUFi/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBF155465F;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Wed, 16 Dec 2026 12:23:50 +0100
Subject: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3 rail
 for both M.2 slots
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
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=2231;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=51MlstFubKVB8AxJ8mKbpyT9QdSVAzOisUv8eoMOd/Q=;
 b=HhDDjVqW9xYPGkpP/J6ge+FrvXGR2G7Ag9bk1FxFF33slZnaUrTRRyZ9Z2SheVU23J1VaU434
 SkLCvrOdr9ZBTPvVeR1tzxMz8rwb3r8IVpPnpRAQ6F9lpPs6yGFsj75
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
drives, in pcie6a and pcie3, stop responding within a second, with
completion timeouts on both root ports [1].

Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
as vddpe-3v3-supply for both pcie6a and pcie3.

Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
populated; both links come up Gen4 x4.

[1]: https://github.com/jglathe/linux_ms_dev_kit/issues/112

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 .../qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi    | 24 ++++------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
index 1af97c5f86fd3..38ab540d6e74b 100644
--- a/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi
@@ -150,26 +150,10 @@ pmic_glink_port0_sbu_in: endpoint {
 		};
 	};
 
-	vreg_nvme1_3p3: regulator-nvme1-3p3 {
+	vreg_nvme_3p3: regulator-nvme-3p3 {
 		compatible = "regulator-fixed";
 
-		regulator-name = "VREG_NVME1_3P3";
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-
-		gpio = <&tlmm 18 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-
-		pinctrl-0 = <&nvme_reg_en>;
-		pinctrl-names = "default";
-
-		regulator-boot-on;
-	};
-
-	vreg_nvme2_3p3: regulator-nvme2-3p3 {
-		compatible = "regulator-fixed";
-
-		regulator-name = "VREG_NVME2_3P3";
+		regulator-name = "VREG_NVME_3P3";
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 
@@ -697,7 +681,7 @@ &pcie3 {
 	pinctrl-0 = <&pcie3_default>;
 	pinctrl-names = "default";
 
-	vddpe-3v3-supply = <&vreg_nvme2_3p3>;
+	vddpe-3v3-supply = <&vreg_nvme_3p3>;
 
 	status = "okay";
 };
@@ -768,7 +752,7 @@ &pcie5_port0 {
 };
 
 &pcie6a {
-	vddpe-3v3-supply = <&vreg_nvme1_3p3>;
+	vddpe-3v3-supply = <&vreg_nvme_3p3>;
 
 	pinctrl-0 = <&pcie6a_default>;
 	pinctrl-names = "default";

-- 
2.53.0


