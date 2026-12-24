Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133911;
	b=K81H1L10Bz7/gaccPLOjc+YPCWULgMn7kNZspI6plWgu0pf+Oqla0SAXMIvZ6naf7RzL
	 w/X0lMJazAAIE0S9urZbeVJM4YinWTfy3SO1oZK4a/a8xLcyp7+05vwRn4rhkYX9z+tZO
	 DuQd88XJqsQ0oV1Sqwnod4P2XXJKQDDRmkUsEZFoSoZyQP4i5s1fQX080nA390UrVXCYX
	 cLtlWW70n1dG+6DgUe7ArRON5DIy+v6RlRZg/wja/pWHc9s4tTu7wbL8cDFKpQZpBrc+N
	 JIAWicm7FS1Y/MQjeN1fTBsQvTlQFJ8M538DleObCUjSjz44MqpzcaRJKzSm/jhcY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
	b=1YnshRGh8cmD7rPxLpqHHSr8GlIT8whVPPEePDAiQR5nc+0iUHR9N69xIotWfbQFn3AK
	 kQjE8h12yvkHgOn6oEvnHKN6sgRtqoMhQGgVEcrO3oG+jHDtjkA3osFiEB2eYdqkpwlbx
	 GX+eGNXT1AQIYa57mirmJeY/RoDzyz2hDaSkTUUpgl3wKoHsgI6mko5I9nKA72VzdmLEs
	 YtRvK8oZsWSy23glLDiQ+yT0GRp1Hq0OBKO9U/oOTxldjyq9l0Q/byjLmecD4BNubfC6r
	 /NieoALZir2oMB7nuNdgEDnYMbtttwlI3ufygofW1/3TXhIk5P330V2WIRvGTz9KkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBM62ttf;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9B6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBM62ttf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so3613408eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133911; x=1798738711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=JBM62ttfQVnGkaFVr8Ooz86ZpGGfUi4PVVqthQQaEaX0E1emcl8YC70+CwVwjqu37P
         b/c6/fcR8RkGihOZtBQNBRotNgavpPSLWNDNDl+7B2u24eiWhxv92A3dStEWfvRtOpga
         WOANAirVpsaIlIoaJlWL8XL/U5lsICUfkxp0ZuFqt2HROUnAMQU77ZoK6s92Xfc9VRwB
         QDWHIZiMOubXR4ZnooQ83NqyTly6NQPWYeePQA2gB7BAOjyQlO8L31PNwXd1ShCfYCUI
         rBBPW0xzkp1Mx/MJrluvAqefYlh2qCzBqiO97+U+RjGeZ8ut/pnv45hr5EFUg7mxEM9w
         +hzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133911; x=1798738711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=mbE5pA+tcxmRxeabMWXkAM5UPWs1s7KaaLJbNJTPkdjZ+YWSEe5AhFo5kuEYIWQ9Im
         ONwYZm+8Ed0WqBRCQdoMwwDhHmd/9hV8XZqcm8QDo035fXVCNj8k8/2NnNWxvutd4MzN
         BKDIigqDhfIgTJW4yRq3akjuA9iYydn/TRtvfxpc3jogMP8OVW1GxARqLWLO6e3qA1YB
         /lGtkicJUNxubM6RiS1kbwGtw9xxN4tLom0tN7+hV8zlwKWfL5/kA2uUj9JePj57L+++
         +XFC5NNcEvkw0UxS23usoiwu7wfnK/40vpnn+qp73MHK4SR8WDy9rZ4o3gmbrtV8HN5v
         CkXA==
X-Forwarded-Encrypted: i=1; AL+hErH2ms4undrIHeqSmfx3TKYM9iUBxRBqcWOLBJYeBGvr4IJ60qqWjfTj9OhoOgFo+syx9/Ng38fWMFb4Ilk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4otMJkT5R4P8Aach4i5kx1xoMk+t/ubKFscrpTVNuVvFbVuG3
	w0e5Esgm0Rpa0cbIs3Np7L4QikajlFcYZbozqzXYEt3Qmc3oH9/5Ayy8
X-Gm-Gg: AZFdTZfJJAx51Ye9eSlgghcEoBrnYTt6o/qnrSBHxTncnHfyQ2rDLOvfyhCpPBGM4z0
	00lmXji0ZMF8p84nFhnhzaxMUdAZeLU7d4SSsJNcM8tBLFl4lm82NOOrJ5697Oi8s9PforLCeMZ
	L+JenrX5wUib1gHdT5SGEDgNalHlUkFHMehBCsW7PXJnNZZVWZguXN6FA7LklycevLXBLYwG/rT
	lvoRKK+5U7ZTcrJJn50oBRpb5M8WCDUuguM4ow8aGVq67AJhgjEUXFBUjIVTQ2QykCUl/pJ68xL
	grxt9u5KIKdHt8Okav287qh7X8un6+AXZlZRNWuwCU6Qm2ClJzMCeoTldPi/Fg8spv6n2Kfvoce
	5BARv6xlkg/CrBs6iIIWwSlTX8bnMkOCRL2RYX9VphKpsAbAqOAf5qx8od+W6lX2BkNkjooKNhp
	s40K2WfJ32G/ODsmWfXVz2TrOphGXiE0pIqla68pGJOWveQBduKkk6tD74IYP0T88ga+uU9Q9ET
	fzL2LU7QbaFHtp4kqmDMOf9K0ryCKBWp0+FDiVqDHvH/aHd3EnyTzBFWk2aWsAbSKK6FfwVvd/A
	jhouZxiQZntUFa9UxSIsehnSsewNgQNG+1nUj9ng2fb6cjQMd6RoXFtSt2ba
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr8253473c88.2.1798133910615;
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:58 -0300
Subject: [PATCH 3/4] iommu/arm-smmu-qcom: Vote for the interconnect path of
 SMMU-v2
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1546;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=TbWCSZNHWV10pDJB9P79nSFBkd0nWySjKlWDagQ/+d0=;
 b=+rRJdOdEn9BAcjgWG8mUVKVzPEJ8bnwj36M27TDQ22x2UNTfacAP8j6lJ99dfLPuNfXw2Qi/B
 8tsgaoWzqO/Cer8WI5xTwt3rL7OokZfcO6aCZI663PqgrUbZr9Ak+e7
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 needs the multimedia NoC's bus clock, which the
interconnect driver manages. With no vote on that NoC, a Motorola Moto X4
(SDM630) hangs in system resume when the SMMU's clocks are enabled again.

Get the optional path of a Qualcomm SMMU-v2. Except on the Adreno SMMU,
vote on it before the clocks are enabled on resume, and drop the vote on
suspend. An SMMU with no path in its node is unaffected.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 106dfd4032c8..63bdaec4235a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -687,6 +687,8 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 };
 
 static const struct arm_smmu_impl qcom_smmu_500_impl = {
@@ -805,6 +807,7 @@ static const struct qcom_smmu_match_data msm8996_smmu_data = {
 static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 	.impl = &qcom_smmu_v2_impl,
 	.adreno_impl = &qcom_adreno_smmu_v2_impl,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {

-- 
2.56.1

