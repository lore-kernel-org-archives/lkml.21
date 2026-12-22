Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947083;
	b=qH0Pl3m84mwVJf4YUEOcTbz17ES6uPb0O1wn+3gC6OSx+6D+LIFyHW6FQhX37JtfUJK5
	 3sprQ2VoGgnu89NBv+h/SZfOJrf3FyIDGj0WseM1p3gKNlVEUmUe3K3vCG5lXWJvLzAie
	 qHY4OIavn29adEttIjRQ0ssClDS/6GCJd73JFQdlxgTtWmC/74nbYN5ixFS6BuUHo0JW1
	 Prl3wnwfib2AGS9ohabM4PgvmTy6DnjvkSI/83MXPgQYxYShu+TROfMJD2810cZyr+IIA
	 tc9UwqtYYHHStRVrWNwGpP9es9XtaFPx0hv6+/pGQO3Fz5ySfyMDtyldX44kSJN8Lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
	b=zP3ap9bFcUUP0WnmFTjn/zpSpzYqwTsyWXTBGC/zpRPiXuQv2R0wGBP0kwD0fz4wVSd3
	 vOCkWyRNOVNjrBWTYvzPrG53j98gYo36ZpJ+diL/uLpOdfMhZQBOk3O7N5cgJla18Ckh8
	 /Z751Fr4bt1Mn4hOnY4/3y+1xc88szZi3v0mrxH3ahN97udcQ2aFD0QaLDcewXj+k3JVB
	 F7gmqUgmKqFZvhx9eYgkVCuGEJWtXIvJfvgWR7boXxD1YrXKOm6K8yF2EJrwX+RKijn/t
	 3y54KTfaN/VNzKO4gCpztcMl3RReOPr8O0fep4RNF/R03KM/fcEL8yHztoZGqM/nIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZh9F807;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4971860A2619
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4971860A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZh9F807
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso7602635e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947082; x=1798551882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=LZh9F807kjP++dmIuebEMQbRPwr2choBvRgcHqa81nVPt8et1xwMvlZneHR40cZhbr
         Kyqo/gqlDqYy0oAvz5iRe+ZmbJRR39jcG2KfFJiwTyS0ixfjPWmRbkq95nW6qLfFdGvD
         JKQCYu8skgxpN8RnutSdieJwRXnvo2CfXRi8p4Ex6op8uIN9+w4B+r91gST/UtyTj/gj
         4Ey/nC8LobMbXyb1DKMBDAtG0e18tdGbCLGW4gJkomdCQP3dCRo0xZvVy0FQPnh/1QkV
         0ueaomgobYBglj3bPX3VvN9SLnbvkEfFIdUW7J47fzOgqrPw+ilh1wKg8CIPbn6u9w9Q
         EFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947082; x=1798551882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=OZu0FI1t0SnkJsO1NuW68CvA5EzsOopaNAg8DConyHgA09LMwM8jEQqu591lpdf4Qy
         ZY4xH7kdr/rB8cBrPBePy1et30/kIvpV1hb35oDTbkNduokRweBm0TZNMx+yhErRtHK0
         1IZrMk2fv7lxyJZXuL6PPVpat0EOz8HEJ/PJCoqMfnuGhu/nq31EeRokFanfe1PBD8BT
         z+DO5Xk8GmVkntlCnrmDmt4NbkNbACX1MTtohx6RzBYuRDrtUafNvYoI9S3xGcSXJKEN
         FKzI7PPy0ITI3xcXuxZPW0e9rj9FelgfS2RLlFJwMQUWlTl9IklmPBAnOE0l/LvUEWS2
         yE6Q==
X-Gm-Message-State: AB4q+uFECEU/u5lUx2jh21maTiPj4iarrFcTC7r7wdFYTRZ4lwCZu5yO
	1NYreKhO2HaPSo3bmzERdhlkT7WHrwyu1pNVenke4xkOisx/Me47FSBiebgOqmta
X-Gm-Gg: AZFdTZd6tmNJgazctm8TRnpqBzOznDIKk5w7N1eNy7McUcqq/Biovf4dOrh8pKyox/j
	yBsWmjRreRRpEeQ1r0DipL01vlgg2nyQmCmwT+AM3U2uRqlZbSUjwGljaPw1DSdQYmjsTsEyh0X
	mZD33pfXjPBZf83l4ojkO/1iWD7c7nwyYCMv0m1sSCanjPoqfs0u73k4ClwaXCYejYemCZBQOhq
	OPSyjMUhPyx0+B697tvHBIl4WNw34TaLrKd8rmUAvCsxHUrfJaZJ1O1TxV5lLbe1CDZ2S1IdlNa
	hvR0o1zhdR1rp9yAt6opGXTnXQ89+7oz+KkB5Dho/ZfOdrUvUMyTg32qIHIextym3C5Xc+CA2G9
	/Q59yu525fR1sQghJObYXFYc07FsljYPX7nLH5ntAOmEn2szsnzzekZHIR69GqmIFDOPd4z5Ey+
	vuokqVQ3lWfb2TK/tKYHdcLW+NQPdHwXM33hK0Jr8YEgtesU7fXnJCeqbWChGMbWWCZdbjQEsoO
	cCY8fO075G2JuiRtAbGCLq7mNFaUKipxQCqmIJ8jBBZ9aSyFtjg6JceOGa4XVTyUTqo0vyBptIM
	Dbi6ScR2UPSD49FqAZA2M0OnrPRPp9IG4wSJRfBoN15k2iXAH8anHr+WLQ8lnT9wvod3VZm8hfv
	YXEyU7oY1tgxUm8ZS8um1
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdccf54b92mr51684265e9.7.1797947081519;
        Tue, 22 Dec 2026 05:44:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:41 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 08/08] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Tue, 22 Dec 2026 14:44:33 +0100
Message-Id: <20261222134433.120031-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
DTE/PT through a 32-bit bus, so their page tables must live below
4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
4 GiB on boards with more than 4 GiB of RAM and the first translation
faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
table allocation and the DMA mask need constraining.

The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
DTE/PT addresses and keep working above 4 GiB (verified with Fluster
video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.

Select the ops through the match table instead of overriding them in
probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
"rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each IOMMU revision gets the right ops.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..0f982923d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
+ * through a 32-bit bus, so the page tables must live below 4 GiB
+ * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
+ * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
+ * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
+ * DTE/PT and stay on the plain v2 ops.
+ */
+static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu = {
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
 	},
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
+	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
+	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
+	 * DTE/PT fetch limit and get the constrained ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
 	{	.compatible = "rockchip,rk3568-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3568-npu-iommu",
+		.data = &iommu_data_ops_v2_rk3568_npu,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

