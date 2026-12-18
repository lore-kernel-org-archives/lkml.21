Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582429;
	b=HD5ofqPZmgGFal5l7BJT/W2KhiyMrtP6MCpWCSLYY4NKGTnpR4liSgllxXlz0hrd23ir
	 ckhPMXtxHeHgKutIzTk587yZbk/lKevuly4QlYq0M27hvuo+WGGhlver4wMo0NJdLLYRS
	 nE9njwEw6hXOIiFz70PKqMoY469eFFC13D5p7I0acXndvnsj3O6yFwoG7t1D2DaX6osJc
	 w2m0An5qv9NzvVwr7JFd3Z18cDtw9LH3NvWBQKxo5aSFF8e1w9sTBTXiyjk45rg2io41B
	 xmI7JcENzA0Lejul7lVqPC8ARkBq0qbf+TA2385MieqX8DBphG7C4+k4RLgD7FfchxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582429;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=1NAI9qpPXHEh6qThUfluDQV+jBLf9/qytelcVQKrM5w=;
	b=h0CobTbIf3rTij/dvfAFOVz+H3x+HjWbYImsUfRg7HqtcvICbL4vkkZcMfBk93zT7prd
	 Hwg8SBpI1SlVcAJ/aaCnAPGUMnciI13IjshMC/0CDEuqw7Q21WSN6CRx3BS75K9vshSYV
	 tKJ3YUwGTv2hPoqUCXzeE5/HNPQgL2nldLQO3RY8p/Zog5mNp5/07/KYH5obnicxNpuJO
	 OqMKwEDV655vIfWGflayDUjBHnYIdGmjIaq98L1DcDU8UDI2JzkKR7jhkkIgxanzOpEbV
	 qNls330YX7kkbhgjpsR+vf60tVFHNuqWORAcmU3clVc0aEKL9OFdysZ2sWoWgPzg49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b="wiF/RmYx";
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7547606A690;
	Fri, 18 Dec 2026 08:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7547606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=wiF/RmYx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=1NAI9qpPXHEh6qThUfluDQV+jBLf9/qytelcVQKrM5w=; b=wiF/RmYx59SIlyv+/+Sx0pyKXO
	xqnTF+WVrk4oWj13EWWg0uCSv4wW40GnF6J4Eqnzl2gEqirDaQtZoNBREFG6KqKMJzKXWAgdNXmIm
	GUXJTigZt75rF40R2Z1tNvfhJhi7qsYHgrzKL1bMFpQzfzhP7OH+ABUPCnqykvABuec0=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xeTIn-00000000xt4-2fZs;
	Fri, 18 Dec 2026 11:26:57 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Fri, 18 Dec 2026 11:25:01 +0300
Subject: [PATCH 3/3] arm64: dts: qcom: pm660l: Add LCDB regulators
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
Message-Id: <20261218-lcdb-pm660l-v1-3-8c4a50f55cc3@minlexx.ru>
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
In-Reply-To: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files wanting to use thise to provide
the correct voltage range.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
 arch/arm64/boot/dts/qcom/pm660l.dtsi | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm660l.dtsi b/arch/arm64/boot/dts/qcom/pm660l.dtsi
index 59afe3ba6fe6..e2e0b5a5ffb5 100644
--- a/arch/arm64/boot/dts/qcom/pm660l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm660l.dtsi
@@ -87,6 +87,25 @@ pm660l_wled: leds@d800 {
 			status = "disabled";
 		};
 
+		pm660l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm660l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x3 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			/*
+			 * Supported range for LCDB is 4..6V, but each board
+			 * is expected to tighten this range to single voltage,
+			 * usually phone LCD panels expect 5.4V or 5.5V.
+			 */
+			pm660l_lcdb_ldo: ldo {
+			};
+
+			pm660l_lcdb_ncp: ncp {
+			};
+		};
+
 		pm660l_codec: audio-codec@f000 {
 			compatible = "qcom,pm660l-wcd-analog-codec",
 				     "qcom,pm8953-wcd-analog-codec";

-- 
2.56.1

