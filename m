Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133918;
	b=eFoOT5vH+lfnN0Bmvyc/+6kL9NT9ypOdQ81o6hXs1q08GQDsqqtYTj9nEdiH7SPCIypL
	 fhDV3ikwYftLmba/f4CKpWfBcv/AujshEc7s7Pt0uS3izH1F/N4PCWCLtiJXVS+0flsgl
	 CAWNzbLJmR33KO+OY0uvDa4KvSIcLT3BLJeMrRS0GTcC7yex52qs7yyerDpki8vGpwk6c
	 YyqE4kGdJa8DcwRtwcuzJ4+oxC1QH9cIWuwNUdSYoIPRGnWOR4PZLq3/8oZj4fs/4W3rf
	 ClQNMl0D+r+SSrJFzAyyWt0MLkQvUaSDuie1RO6Cw3E16vvwh/Zz5yuMePkJ+z95JUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
	b=1Uc6wGSNVdBtD1hfAttamlNb4M3kTA0ajC1OhtLXcipMO3ogdR0uEccYpk5feupa7WPS
	 4vZNIVC7pG3bJuq8o9Y6qWs+vXiml7ZBAxAkVlpBa7HJw7mMLFNqvNuuqCZSTFwcY0gp7
	 P34fFdpw4TozEJ/YI5BDBaUE4v5alD8hSI6o3Wdo6Dtz5A9IeZgN4nMW5dEeNnDQsvdkC
	 1K8GE0jCRPS89YGCqEg7pgOdDsLHdw77WTINjL5bpW86rsAfk3KRdXIfdT0dyJ79qq2XW
	 o/IJiE9G0xy5AKHSoSaRrxYOXlwbLB66/OukwDLg2IXlegnitKbv/1BJTxUE3QiXiEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNlzhQrt;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352A4606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNlzhQrt
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2023112c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133917; x=1798738717; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=qNlzhQrtrCmOW63ILf6Q32ne3TztULhRzg1OpstMdNov8ZcZdW0/RC7DCULyUSnJyF
         3o1W+OZRjMDS64m/vQiaoh3r8TEqv+u7SCrxYtesG0bGw7p0ysfNZOeT/Ij/cvcpPNNT
         yPPjWwD+g+CIjg349+fFIYrmWkBKfVBPDAKE1ouAs1LQHYX/G9vDZ39qBBaW7WPRWXmF
         59445ybigrtJyQWO2gbNHsoZ8Z09jZlVmLN+p+rcVmQHWQePmbjuymrbSQZ8f/MpmIz7
         zm3RosWKK2U+Jf/kZrFeOhVQyUh8+qh5AM3P5qaCa2dT1Hb4v1zumiJG1KAdmFxXlJqu
         Cklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133917; x=1798738717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=K05e+Hz+jjBZGrhF0VDcsOb4+Pqhd8wVClpTmBE9fh5DHJGeFkXyGfgQVEvxAX+Dm3
         ZM6IiowElnDVt2leVD8Nx5Ud388P8fZcRJJ0BI85N3CojOTWqfSALXaFwYw5gOJ8sd5j
         HigP7aWxDJGwYxU7RioOhoJkjXw12SGu8anLUglwjfxOlahVOzdiqm58xjh6meZ3IduB
         Hix6WSMCShYoWbjVJ9nShHdLpoWHairMvBpV6beKeaey5Zta/Gvyqxvmqa6MRdYAmdP8
         kMdenTFCQlpA7IcMNf37QBI9h5ThU8MduaDtaymzhFSeEyKiFUPVvjmX+3hcNVmNIraX
         FF0w==
X-Forwarded-Encrypted: i=1; AL+hErHciKfd1cxLAzBv9pKUTxTJb3ZaOVIFzBrwQg5w6Ia5LISc0REnoJffApYhTCgppRqNT1gRdvbseKpkNEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbPWk9+6fQl1t5qswaFV2dGP5zdoOZcYDtMvFkc6dXemNzpgIJ
	vel4HggcoBNop1nvfSNAJ+0yvy95tYFN8Vxo3d1w6IFCo0TFxFRew9lV
X-Gm-Gg: AZFdTZfdLaXyLVmMKsf3eCAHBcPal31Hn8REld+A0kBAX8LduM51Ph/JAeznZ+aQHwM
	r2ROLTZKdLCesuIrkIDv9qx7waJDL4MhYUXPxP9+hLSugLgg2R0tIZtEBVQetLE9Tuz/a3zeJ12
	+GXkVWKm8GuIqr5nLxQ4xiOVNOHrTOKwVxnQMrWJLHIYTQSbvhNt9OCi1Y/sU7h7TfkatQ3FGG0
	veG0Ic2Y9y3uDpoKLh+vMRRp2AtiM0xXAJNzn2XqADe30hnjCRfnG5qfd3mvAyMuoHbvLDPAjI5
	7UhTFrVNNkbu2uhgWstKDwAoTUxUCx2ezt2rnrn8victxNVYKSuaOqFpCeU38I5gIU+9m0is/4z
	TE+Jiq1NElr3r2HY9Qc7+S3ahCe2z4WYDViUKk6QAOO9R536o20TH2qtnl25UnRI4+S4NR4v3Ok
	+so/oWb6Vz9FNF0uLjiDRUu2c1BfB9VkWRXV7R45q27lG6vByRPQipaufsiL1o47dJhmT7A5T5j
	yJ9BkBQ9+6Qibl7icD7uDFjou4fBduzSDeTXrXuH7x0s72BsgxyfXP89jsu7b3o2XFPdYbwJOlC
	7SIA7run2l/kmNErZO9dbf2bcHY6T/j+VKcQe1zsn/IRnQ7WoDeKBRhAf2dR
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr8578052c88.19.1798133917366;
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:59 -0300
Subject: [PATCH 4/4] arm64: dts: qcom: sdm630: Add the MMSS SMMU's
 interconnect path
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=978;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=PZ9oOWrMfpUH3pd2tHmqB081QmNluUJy4DU5MLio1eU=;
 b=QVnypLfxzMokcWuFU1AP2cO0GtEuXb430aNp8RJJ91DUPePfG9VaBRDWj6OvNg47xvGQoXdc4
 jGK+YoqvqqRCNBM/tgwonuS5IZvTvQauRtUNIh33r76XMAFWQlkK8gz
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU sits behind the multimedia NoC and needs its bus clock:
the vendor kernel lists MMSSNOC_AXI_CLK among that SMMU's clocks. With
no vote on that NoC a Motorola Moto X4 hangs in system resume when the
SMMU's clocks are enabled again.

Add the path from the CPU to the SMMU's registers.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..1f628bf5151b 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2289,6 +2289,10 @@ mmss_smmu: iommu@cd00000 {
 				 <&mmcc BIMC_SMMU_AXI_CLK>;
 			clock-names = "iface-mm", "iface-smmu",
 				      "bus-smmu";
+
+			interconnects = <&gnoc MASTER_APSS_PROC
+					 &mnoc SLAVE_SMMU_CFG>;
+
 			#global-interrupts = <2>;
 			#iommu-cells = <1>;
 

-- 
2.56.1

