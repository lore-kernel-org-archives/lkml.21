Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133905;
	b=BSTHuK/xeBjXJVoEg36GAWiZC8T6JKaC3YoKF9hSqMyqfuHyxNOksMBl2U/6f2Id+ngb
	 hXzlDB8LHLQSVMIe9ytvvwerwf7F1Ry/Mv4j925l4oihwY/IZCEm0XrarHwPY6hX/iKEo
	 TRNPYEpolwgfg1uqBWWadNFV+P7QFKrdYhKQelXfEe4QPKI2JQtj1T4O+wzmvcFt4glQA
	 Fx98l+VixMC9Rw8XO4dH7on/ozZI+RRrnOpgi5i80L9WrPzn3ZgVwrixb8ry7pC9cDH77
	 7vmxFf1kOm3U8+v1aYFlcKfx5umM+CTISZVeICdlx2E++/hFJNhfGXg93lWkePseOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
	b=Wtvi8ZXeCqufncGqjPwIcvYAs6mdnr1JijHxz496qMcP0e5XcVGWuiAjCdD+C1Bf5IaG
	 ZYf4D5DXplzZ77HaJ8JqWkPet7bi5ggq82CnEk8K/fweCWKnJsMoR0xy4XZ/lJQgnwaMl
	 WxrvTEq3qPd5IEwp2sDDR6yylBqOMIQr0uoy/ZVnFn7HHPx5a5n6SKSuyQo8QGLkcFKXt
	 p4Y+k5wY85jKJDx8Fm7mxuC2OHB5xNFlgcGTCHyQQxtnCdiZY1cgXSIvhjVi7QOqXacqM
	 W9s1wCU/YAwKxPYBwoX/jYKGoQQwKtQZNZg/6TLJ79/6igslY5nzmtrIWkHJb3cAI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6AJoiBr;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3177606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3177606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6AJoiBr
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so3392738c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133904; x=1798738704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=J6AJoiBrdeElILsHLtcv6iXysxwKbjxVLjOInBswXHYQmId9zRtrinUsaI8ytXRbCn
         ABv3XwlgAI6pzI3SNUss7uU5Hmdwv9h7z239OPhcAKAcT7ydjsCrMbD1FAv4od6X20B6
         gdGjK/3xIF3mFWp4eXSbhcWxjtZg1A2yFbDYfk9HF+GHACL26E+K8kTp1SKK9bTasdIm
         +RmB//QmgLMq3Ip84Tj6Lb+7Ax1XkUfQT3ZOje4Fl1eYo/Ik9kSuKIGG53E3YfoDnF7/
         Ea+c0n5kV7Yg0wP5Qd6XpL5zKeNAEB1xGlvRB/QEAfrLbPVfvGVUX+JulHcchmfhFwvW
         Dqow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133904; x=1798738704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=UtIztliD0cvSop0mY/X183nkYphDnZYA/k3YJJM9LUIyy6DAUC4to1IPwS/pNlwzt4
         USPjLXeAx0hswlxd3urmRix0D9ko6VydfbR6+RMNmilJohMPkcb1D0GqHPTKxnbPIca3
         lXq/S461qoLjeWIfaAEDKtKYvyy319OdgDatnZzGgkH3PjinfXK9loOtq/d4/g3kuIiF
         k3o3jMk7GJFN1p8KH/ys2ezka0F3TBQwnW+hWtyRKN3aFSvBasC8GUjw6pneeaESb8pl
         VK7TUJlAdx03Ug3TmGUmlrjyk+BCmGv/uOXsiNdsDXmqpnV/3ZfrUZ7+bEQB66h17oqe
         DUTw==
X-Forwarded-Encrypted: i=1; AL+hErExFXEp/3U3SJDmMnsYmuS+3IX/UqRQ0lzWVBmCfaVEHaEkz971wdBQvMvieVktz3u93a4b+Nn6/MSo6Zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFel/+hoGp1qAApdwUCVQHxTrzy2amM+t8NE6cYGzkvRfE8vDiY
	3HzLwAFwvOhVYaHaLsSKzJAJu2EmgwXca31q5HKs3PxFe2lLmj3XXYqH
X-Gm-Gg: AZFdTZf1jVmXPA261IlwVkqYrTI+tIAQ1yaZI8oFS48xdeiTjSPPvU3kep3Mcx9inbN
	9ahyCl5lJwDdoHSdSR8nlioTwK8lz1UrkORWidekmFuRIHv8txjDmqwVEkmDGhUTSSLp7E3z2F7
	gbvaqiysnmXu+oQKwdWlQsRTLDuW9a/FoXu1tHk83E4S+jK0mlvXx+w/lgdBYJLhnPExGT9+6eo
	XLuJKBaY8PVlT4Tv2XRJnlOxpBgLxvgAT2xkRztW1BP4xQXwKor+BBAS6/vsWnI6Jk1zjFk6GHn
	rKAscloiWiLdtcJnBR4nqwVXOO1ox4i/H5q7otvA6sdDn7prycVE4SVVkFXTos8pUK2d7HLuPxb
	9N/GJYOuh6JPBlSen3jdYtGf1bo+kuvGMrHhUerCHc1iak3WdgPbUjx2GgOK2hklP0PocZAKVei
	0tbEcJGOZX5xfAfMw2QdjpqLyRyYvbHmHK18zHY8cVvnKiRNG3ggb54FBRxTVyxUybaZVGE+9Gy
	6IsAIOTPuVKc+oqxGvQRnQbi+d+J5ZEhlePwrjiWzOtB5l+PSgCeThrB1OptMzwSzd8eyrzeIP8
	sf0Ycj3On6zw9jzPLKLIjVsvMpBDOhAv7tPo2caf/Aa4cC9r3zHOO6FpPZRZ/zeIxBh4c+t7KTC
	ZnXAkhA==
X-Received: by 2002:a05:7022:281:20b0:1c3:4d6e:973f with SMTP id a92af1059eb24-1c9b5ed8760mr8161670c88.10.1798133903947;
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:57 -0300
Subject: [PATCH 2/4] iommu/arm-smmu-qcom: Rename the interconnect voting
 helpers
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-2-59eb5f9fc6d7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2526;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=aTBkXfJgTzE+m+j7doluZDwqI1MeIvlcHsO+D9otby0=;
 b=siO0V5PjZBs4jgMHcn9JuZlDNKQEso/TfUpNHL45l0Y3sBb2tHufzfi3590C+cFlh7Nxx4oEK
 bnHq8S6ObnzCL0aGd1CgfUV9vkIqDI3TwEWTL+RP0iM773D7OlZtbpb
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The helpers that get an SMMU's interconnect path and vote on it at
runtime resume and suspend do nothing specific to the Adreno SMMUs.
Name them qcom_smmu_icc_*, so another SMMU can use them.

No functional change.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 2ea0daed70d2..106dfd4032c8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -642,7 +642,7 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_init(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int err;
@@ -661,7 +661,7 @@ static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
 			     "failed to get interconnect path\n");
 }
 
-static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_resume(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -671,7 +671,7 @@ static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_runtime_suspend(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_suspend(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -736,8 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -821,7 +821,7 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.adreno_impl = &qcom_adreno_smmu_500_impl,
 	.cfg = &qcom_smmu_impl0_cfg,
 	.client_match = qcom_smmu_actlr_client_of_match,
-	.icc_init = qcom_adreno_smmu_icc_init,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 /*

-- 
2.56.1

