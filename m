Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331427;
	b=rJVJsX7uFo7wXy+Yw6RJ/iZzxV9nHb4TyMcvZme+LsobU89BltTKWTOpMHo5XffRqk7z
	 rFosoPfIMejZr3Ywx1fVaKSNpFRUXRQdT5dj7CdvaSRUSVxpkbA5gGjW3SL9Why5bzHGC
	 9pdvS9uhTlXRJrjgsWCN9/sSR479mA4Ds2TbYuG0vEe+Q7rHHjfBXPPFjQd9mSiTwLFSU
	 4ZiX5RB1DJ532QtEiw+PhmHW9ameT+1YomjpEUE2bLiRNixdNuqGa/uxQ2WSVkHeOqn2v
	 erjrX5sWV+MdQuFK4P6fpaM0RD1Y3sxzDbv1otryEoIlYAh8AVgcYMxqduR2qSv0J3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
	b=AOFHcnSU8ZWD7Rqvz1cz8YW+S9z/XsG0OyNFKv9pzLTg5phu5VzrcWzek8AfSqwsB0eB
	 RhCu6YyEN4b9VYW4DtNj3QpSEbLvHZhA5ThqHbTs4etjmN9WCrcmWevGxsmclPA+dffec
	 SXbNCRBxDYP9tlTqk2qW82+BtHUBnP7TeiLjPpLVdvy0vTPBXDntohdK5fcWwz7kZrGd8
	 ecGE3w2qeBdTlUb+YUNE1C5f8KHWPk9LHJDis2Or9gf1Vbe4aEPcFg7w2BVhU4aXQkBax
	 xJt4bd00OA3nfjRPXXqW+z4gTWcCAT0MlGH/oW6LlS/mnf5PjejEP5Vs3nBPMRv+SAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSqCE0N3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A154606A69F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A154606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSqCE0N3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so446414f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331424; x=1797936224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=HSqCE0N3eBsfhKjx/G2/eQc0cqLL2G3mq4wWX0YCC/2AzizGHVWW2eqvUbBXn3orDg
         JY83DyaIHJ9sIkwRSH4mQbR8kf7UolgVCp6M5Mj6OmRznNz4v/ThZqhOhn656/EQKVzP
         eCujZFmyML1DoZG5v4p16HPyUD9unTnjM/L7sTRdFk6jW58hh4NHUyE0TG24LPnxKxga
         BE2d0eTM66eWV2S0y9wzxO1gV+UV+wz/GqXy8g46eYRqAat4EUjXJLjzE1o2lZYy6N5j
         usK/J/ZUZW7rc/Zuwo+NnMvZ12zciUpCSP7TjYlhvSFP6A/zoZVxDyNSZezy7qQkRSfH
         egLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331424; x=1797936224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=fRQg+fdFXd2QVnoW5RNZLtYCSMbcb5QRXhxRCxEmUInVlIRpT7SGRusXxqSN/jKO2c
         5x4Df007/q/qFL4ClPelisBm7GvksRK1hk2kAbmCx3I4kCWc+lKBquuTEExv9vJF4Wir
         kKpd0YqMujkJd0Ycq8B6ELzM6oO+IIQMR1iJneQpJEocf9/QNbUQFGdCTTX8sS2HTtiL
         532yHCEAUN/4S3zvxIB9wN24K13Fyl1ZQpv+ulGLfFXbLQNHsdpWcQfMU5yS8mnPblLw
         s/NUVAuLa0IyjvAW0xe5P5ReMM/+HUrQ2bJiqkTsS8AsRh7FaFNdNnwXnqVUqWaCyQo8
         tMCg==
X-Gm-Message-State: AB4q+uGSO92GQldYlh4Dgpmw+WZpbBeznWECntsTydmanbiref54cWlq
	lJsPEt8FafnTei/cuxF23onbt81FTETJGCoek9887g/QXnQr9mvvpgDYmknzgpil
X-Gm-Gg: AZFdTZfEglhZ1/m+cCWGnpjcAl6bc/uttsx9M+iRMQBuzuKDOXI5AnWcHG1AXGzj+ha
	hXtyxmXO3w+UupHILR4WBL6ZEBoCZXfjLl3V1cENytL1F5JIpyetGcZrPIqOdjh/onVUzZeMA7i
	nuLTqAz1YsUS7+zwkbJA7NI3cHvuZWG+oJ8YURJyIF1rH+aqgozXLcPNJSug28ohsN1Vz9N6BWx
	oCGESQpBI569w3d2KgPP66zE9LLFkoFq34jE4H8trHLddqeCh4CxBC/83szg8x9AH7HKw+3b+mA
	Uy+FZbj+atG3P1pZ0d6hkvNlv7XdWjvfao0HpNs/Lrc4gc/QcSvAq/4QRhcuxYAMusN1nAQ5lL4
	bWwRpiuvt5HBVgiRl3WRp0vjtWRisCrSWX2vDDAO1/atcln/UD6GHabHwTncZ0DztSoLqZYXqku
	tPRAMeEPmS9Vr69wY+auENo9O9OBfW5IemPqIkzRvBmfLuBfDcg4f2QpHJfJ8TYaRyL6Bq3JPHk
	7F+7Prp4Iz1AjGX0Vk0C9170OZz7uPqUxuq/vuGAiLC6eLZIHukusiy6zWfJ0PnnQFkVs2EWT1W
	/VyBmWRkOWH4p8UcNxKswxW07w70Tc19k3SNZYbPZHkQ0riA3W5ir0hXfdVXg+/50I9k4H8Kf6Q
	=
X-Received: by 2002:a05:6000:490d:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4e55a212aadmr17942163f8f.26.1797331424413;
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs
Date: Tue, 15 Dec 2026 11:43:31 +0100
Message-Id: <20261215104332.1959585-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Midgy BALON <midgy971@gmail.com>

The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
fetch the DTE, so the first translation faults (BUS_ERROR). Select
32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..c967d4b64 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
+	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_machine_is_compatible("rockchip,rk3568"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
+ * page table itself must live below 4 GiB.  On boards with more than
+ * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
+ * walker cannot fetch it, so the first translation faults (BUS_ERROR at
+ * the faulting IOVA).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5

