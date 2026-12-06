Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585444;
	b=wYt4KgUhb3UUBvODepRrBNbted1GHP8g4gAfoOuq4gEigjuZ7meowpTzTpy8s7y7c9p7
	 n/+5W9qJ+88xRbKXH6QjZdNaWI0LOr9KL0aE1MVOP4phte19KKPJvN2aP4uyETRHGv8Tb
	 bkMKGUEJOfUopZpmeuQyaCUFsSlDioPtIcQbtkNmSYOXIBwbjRXymuT0TOF2YIKhH4cBf
	 UjTmmZ+mmX87UeT1SgzETsK/oRwfq8on0w3+De1Dfd1kMqmz4HdD2ac/c7ozEQ6cScdsg
	 1Mq6P8cpAnYe7VPNJU460djDmGGM047fu/IFBihHaWU2goiFZFvCmSa19CPr1OEIIAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gQ/T6qXEvsHrrr8MCDDLd1oDlMuQzG1tlOjXT5CkpVA=;
	b=jMljFc3hXWuoMXIehoShizV1Iop/JceEROhJwHTmGeLoEBGSrwQeFQtfuwJYWB0uUh7v
	 bgmLylCwK7uPPxg5fBaLvm7CF0aGV7P3iJOzsRerPO7sFuSjGAxpRMrMvRMd7zFlkUMx5
	 cjCYq1yp/l9gRVrV7D5LUcas8qNEzDobtmDs63Uo43uAagNH4nOAM0AiDIuDGKxHvZHgP
	 PBmfn5+YnbXc4FUKGMyI/047R+m0BkKhcbYWGGgWB7g0pSIXg79Q3KU/237HsY3U7UyCe
	 qnfg2/Zc+TSSr1zrRF88dIJwzkpGef5x1uUusr1/4TRzWoHJ8sDk6z1OQBIElbwBjOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAzNn0lS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D921606A326;
	Sun,  6 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAzNn0lS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585444;
	b=OKGy+UCEm2v7490/6Oq3Qn7549bIbbCPchG5Fc+dOAPBEIv8ddGdPtIq552mQ48BRf7W
	 8DMPP4keX9oO5u6jVD/3LtrbfAqbLOlQ/Dzv046Ui13bx6EER0ThJSN3/UmGis2/IFF7T
	 meLCdioKGzLIACsSkSB3k/7HFoCJNXfEQFAfGqv3XmBBMvEygShdiaitu4oDF/+rA3XH5
	 zDaQP6qGItVF6iPFho5rIPsUPNWG5bHDfePyI0fw6lqxMzRNGVMMZxnjBykgItDL9jF8f
	 yAx11yyPUFdHZlOylO2AYN5R28/dMFs3opdRP4T48xTL7Yk80koO+ABsreY7EX8lpVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gQ/T6qXEvsHrrr8MCDDLd1oDlMuQzG1tlOjXT5CkpVA=;
	b=sY+PiMUm5LZWJkydoEbsBL0cFrV+xzSLjRTzSgb9Q7ZlBviRd+lYz0BNaZDDtzu80Cmz
	 PIiCk/IdbaGbHkSDHelviCCnL9XmOMNTEQfjNe+2VDpaBKEaq0IeWKIu3R1OD9YVA2SZq
	 F7oM6DXNplhoHxLI9ZMPXaGXLfUXD/DfD6O8Xe1QZMPeitjLK0Kz10HPFin2ViZjk1nbW
	 Qb+v9vHQ2sCc/35Uqa6EwHUC2/LVR0m5/ohDhWJGv2d96XWOoB5P/9PSZqaxJ68GFvESQ
	 XujVGOdwwnrV8ibBFr995UHeC9iEx0TR/zIjwwGicMQabw647my5GGu3ZNgnDL4wBug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE2091F00A07;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585444;
	bh=gQ/T6qXEvsHrrr8MCDDLd1oDlMuQzG1tlOjXT5CkpVA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oAzNn0lSgwNEotSyMVTy2KA/WkRA7LM/44Gj/PzXxvFAT6M6V3b0FYTGBH3tA9eN2
	 1WrW900UfcAABVHnGdhIh9ZLl0lrKMU1DN0wnRKWyj0S6ydZWqT3ZjeoveBiKn8J0O
	 QzzQGpMzhsyxvss09ElDrl1w2z6okRL7Q80r5hzSarJZGwrtQj83Z+hVfORGq7WYFy
	 weZaRhpUv0Joy1Lpss9J/c7u0K5JxP4o7U6VXy7/wpbCDrLk8tvzRUqmoXURu1RAg8
	 RqH7y7PpTyBRBxRdCGyMeOJezQE/t5N9VPir7LMrZivxnOJ1Q8qq0UM5yJO/mmHTxa
	 nlazduAzVwIZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63588508AF;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:42 +0100
Subject: [PATCH v4 2/3] arm64: dts: qcom: sc8180x: add IMEM node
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
Message-Id: <20261206-sc8180x-dts-ipa-v4-2-ec706490b5bc@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585442; l=1187;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=hPq1FJB82KoJVEO/6iS2GGKIyWpOmFaG8koXS25sq58=;
 b=Vk9tCJicjr/Ba7tNQX7uTgpZ+gZoB2NHAsPfn6HRhdkNgzRLzm1S8ii1ekgjGoaDa9IdLHHxo
 0DIhk1op7DKAajz11vIl7vck31pwOZ0n/lR9JocMyovt44fYwnd9pe2
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the SC8180X on-chip IMEM SRAM node (sram@14680000) and describe the
8 KiB IPA modem-tables slice (0x146bd000) so the IPA driver can map it via
the Devicetree sram phandle.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..e67941cbe36d 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3615,6 +3615,21 @@ spmi_bus: spmi@c440000 {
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
2.56.1


