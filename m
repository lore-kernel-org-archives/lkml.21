Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808403;
	b=JzaSdTZEpnEGClQdAJ2zBFyzs3h05Jsb/KaSj9QFbYXrkr0IxWxtlWgmLAAoRcpYoLNJ
	 oCOgv6mtNYwzXlgi6QTWpTyizkjM/VjVMKBw583MP5enUMvqCPFlCFFm62XXS1I3Hdo4z
	 IcJM6KaEOqlgX643k9AGd4VRTEUwgEmCwDNBOCZLucM082ZX4IhDO5LGoTkacQ99BniD4
	 VnWuHbOwL+QxY3o4tV7VGkOOmtWsqmUNoqJOr1iGF3jq4CTxpdwggOtTz5LCMiBxo2RTh
	 cvWtcs64m0QOt9ZUeZ0dHX86/eAKrgB5lgBTUWa8y8xQ2FtIz5VM2k2GfF2tT9/WICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
	b=DJL4qbvzOcnfnQzWO8O0jkRLky74DOjyvt+mOTsOuJYxgo/EI/VaUE1WKhx7Fb2RGR7E
	 fvfFZuzhJNAsyE96ppeZ2ER7UNUZfcypGCMss/71OLDlWjv5K2zZCjnRokt7W+NRJ1wpK
	 9iYUBQiBZ2nfzl1iuRPZ0IK5F1FtWVZwwGPxhmVxm9dypMkpr2xOQS610ipwGhc1pC+4g
	 zmDjBQRCbLTGZe8QeXUhtIBK0NSPpqV13dxYhr6m7sUuD/XPw55SRiWZbXSsf94U0eaBe
	 uzybFLsuylu1uHOfqrm1xtueclOHlG5oTRwImP3sC5Z9PsVTXwegJ4SthBUIZlQXyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGH5Q21e;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EBA60A3801
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EBA60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGH5Q21e
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so5388f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808401; x=1798413201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=DGH5Q21eImSvysU0E8RQ6GDeN3NyvKjYDPal7j6tInXefZgQgC4OCIblHiPKZe4SUq
         AoyCDgYRl8wKhJ9ClCh2AxLFa13XWhyzQe4Rof7c1DYJ0gTihqSUVHjhkFSDRfGc779d
         jo8k0zgQZY69lOLHC7G30FRtp0LCD8xQu+5dq0WXvIR+gm4WJgYnyzuDv0XuQwltLwws
         gRpghPOpdiuGGFXGTYWWvafXT2jFVD/RxK909gemM3y5EY8jse4KUNPrZVk9epLSw6ub
         JLayWTLnwZxAaWJXfD/LbGB9f5vJZzpkIlTp/fEeC49vMvc6wvd+FXwvnsYlzZZFH3Pk
         jCgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808401; x=1798413201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=Q4BFFHJRKB7VNjT1c2D22qeCCl1aEq8Xu5yzgH5k5xYJZclM4cW8tzBJD7gaU3aDb3
         x9ZV1A9T/l/yBYE2VQJJBxoGwULTRbw606blcB3+42qQ+xbiCjIIlXB1K6Grz1MRkDbI
         lsFxu0Kh2kq/k2SO8Be0H+SMKgPOtsTzW1HdcMgVjqz2BgyHgPs1eOLyZuSdT4QZjJVd
         mm0mfZKfe20E90Y1BH8sAyrKRuZ+QjUIfRHeKwIhgTx1SATsaiDmmF07O/1q6mSyndDM
         2UzwVROt1BdSFesW1F3KPfshO23X9bZjNjsk5Ho5bMkzJG44t/OI5HA2a4m6ieQY5hvr
         mT8A==
X-Gm-Message-State: AB4q+uElRRLDHDJkz4kyXA2nmG54+ay4Pop6IXJWrNd3bN42rs7xKENl
	Unnyw1kTHsU9NSTUoqq2kYjHSzFOYJTu90KcNoui1lPlfmIhIfzyG38aPJWGlfIP
X-Gm-Gg: AZFdTZczrrEERgxONYt05F6VzStxgl4SY/FXgS8lQHssDFanrRhqORCeCC0X+ldFWTj
	zgiuC42MuY2vzW6RWIOO/fS4bXOyTv3BoPl30Q18fjn7HZdNn5Fuz0Hvb3xuulHqWAz5NOBIvly
	tba1cEIdLvKQJ3L6VW20sd463kxMKpX0YBR106O7Mv4PBjQN/KZSLFbV+Q4HKzhzelitt+xCL3h
	tDwggl1RG/nENimx//zzkwATWAWfON2AnQoLyd31yqhcO1eC8HkzsVGbwzcLtfFijLZotAB3DV7
	ONMgZ/AZMoCn4vdjRtXX1EcR2mePrMPs0FPYnbYmwqTCbz9rkckbmjhzCsS/5PwXBCO/TPy1nhV
	t0BPkjb99VzbLpnw+eDdlG7zLKUN6/1X3dIyfS5xsVb9gSiyFow4oHsfP39L3SSFv1gvJC52RhD
	v3q+6ik8v1hfdLcRbRdvYtxT4FNJ0H0WtN3Ir5B/W8ekgJjKxssb1DTcKzHSSOchVM0wk7sITNo
	DBOLgMxYXC1Vyj90BynafIOL9dN7jbrRAFhSy4Sp2zQgMqWNlZnNzhuiHKVIZ0eOQi2CZUht0df
	0E8UeixrxRQ7/i0DQcy5uIgM60erbbAqQCspwa4DTjhx2qgYhRqmjX5Q9fsJhxGh4RelKE0otIA
	jvx1Opw7+TQvqiuFMLJCXhIvqzmK7e9/LeJvrtPCeY7qVew==
X-Received: by 2002:a05:6000:491e:b0:4ef:d993:2441 with SMTP id ffacd0b85a97d-4efd99324b9mr1696094f8f.38.1797808401431;
        Sun, 20 Dec 2026 15:13:21 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 13/13] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:08 +0100
Message-Id: <20261220231308.40951-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

