Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408717;
	b=SjCToTbO9VpQatw0V4Lus/043SZy3CFvQHu3ZFw+VXoUOyF9SvINnhicf8WJmHpIucux
	 bp+H4LuouoYKHgPUDNuMd9lyVszfC6MBCrSFmo5d+8dvAYbk/Dok3MC4iSZA1I/uzCoIh
	 MBrf8AMZ24a5/B5k1A0i7EpuwpsQLpw5V7J7yeV+jyBED3nm3WU5gTW9W+ZWDT7S+zelp
	 1TrWm4uFqgEjCoUKi/iAH/Oyse6wLsaBPIAwKiQyYiNucMv/ig99JblRAfwzqrZvpQol1
	 wEN6w1ilAO9y50koLKYYMSQrtynK/V3vdqLZlBtB9P740AaodZmBfHp0nm2j6gU6kXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
	b=JAymw3uRzOXvlyyoT0iQ576XZut0tIpI5ysBUDd0eaqX9qdd3RRKmKZOaSpxaDQDsiXb
	 aF1taGcyUE3hDnotv0zlV81piN9n+j1r6EzhdHp890dpczEA+TquELXuivOBoZaqg83EM
	 /OXV4ujHTcR6WA5RIPIch409W/3vYrrcx05J4FL4O5RXX/1hGxKx732EM3sWVGQYrZE1q
	 CU7LiQ+kEZiCOAY/rS5wqv+pyIRxRNaMkw4fFN+Gr9YjAh/mTBk83xDB9xswLg0wXQ20F
	 c3hEmYbyo8p4mu7WPiMO2ZVg42on4gNA+tD5gkrd+Ku305TvzlseJN7W2Ik+VBBNANw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut8dRkPP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8424960A5BC1
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8424960A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut8dRkPP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso13150335e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408716; x=1798013516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=ut8dRkPP2hbkRTw4D29+GXqPibbVIMHJnYQSeQq71uLdw7NlXoXazCwspl/LZpRoDs
         Ryt+3ElFhdsfLo4nCwBnvMMltAvsizneTOxbI0tASTzMufZc+PgEqLQlpS0BwkiCvCtS
         SWmKYHHcumTcVY0vQUOqO482Be6ctvetvHBTNt6IHm6vk02/i8CIgYZXqodw0w7fQ7TI
         FPUalnXBAqbXJOIfOxgeG4qXQCY6h6I2pmNuZBFBisRH0PUla3I+GnwG9WcewSYbTD9U
         BbBYJb+kfCAmVTJ75nJjuLDfatf+lA74AGbExGOmTUvtdAxenx6TW7q9FlcnnAolJiMs
         eXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408716; x=1798013516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=aomFhxWlj59GHTUV+ZbmQKr+KqGi+wn5yYt5/V7aMHeZNX7XU+AxktGZVeIz4nhEEZ
         SRgeU6LsqYGHVo681380qbb96pGQoQOv06AEImA8d3nooZdW0Lhxcdq2twIPGiK5Ln6W
         7YS6Dn0ky6QvkHTJS1zmtVkMeyyWPIkVP+FG4kK6USLmS29OgzGC+IIftQhTfVBBaz+g
         g+KMzbY0QQyjJNqTpt+/UJmhfhEnNNx/mkTUdYNFQvvnm5Wjo8I81hFBMRmp0qL2gAKw
         PjGCSIO9Tjb2HkCxMF1M14lW+sKank207H+hKQveReQkNI/oFLzm1GKCAVnKXTVsEXIr
         eTgg==
X-Gm-Message-State: AB4q+uH2s86YdF4OWYAnsfFUiC/iGOmYIQhRmAzwCm07BKh65ZyiNymL
	GTVeAk4QjsIfNVYHky4yh7kucX1ymRX1QRWDU4y7Q/lx1j3lYYNRU0Nzx8VRnlB0
X-Gm-Gg: AZFdTZda3PlmQAjggbjST2oKrQAFno+JSmGEP9mSiOMKjzN0pZyjxDh3F5yzjv6clqx
	SuXklI6wIOnJJBC3ams5fB3ydr/ZAnEK7vCQDQwuvMLJHsIOsJk5FCnqa/PGc/gqDDOS6dGs8Y0
	AgIszLfTJMChYpxeGZnoJSzTxP6n/7yaJSSKsKSPlL1AHQGCrT37+1sjNigSdhk+0f6ERuMZAIJ
	/MDvyUKtbOP8Jo7a+AXF9UGwClpPbutso7ipVybHk/k4E0+A3f3vcdBmI3NVTWYmilJDVXt7I1Z
	8dAsQkwp3r2ALJeeXDB8mOsIQ6WfSmcSDPsv942FCLJn3igSxjLH094Z4eBdm9DFfQDhP+yUglW
	0a5PefhLVI+smcp0TEzpIxhgg1hqH15gVfffNitNUGLuiqQnPl4NzSiTMwe8BbrPFeCQ6egXSKF
	QohxCfAbuPn6REBgNR8YRy1nERwPFP0sdBVYWaK9aZCDpOVwKvMEN+zP3diBU4H2GoJx/zfsC/9
	0Io082F6VNSFtaO0S8cFu2dqd5V/1ONdqk6crVXeIkBB7MdRQ1gt6kSrHR0zZ/Yh0HTM0d5nXZM
	//lxpFmod4X/22R1DkqZSeO3/kklMfsv65hg9Dg62l0JWdOYOqU5KBTyOkZnvMQeVp8w/8peXTT
	75Ts0pStUt3B6dqgnVVg7
X-Received: by 2002:a05:600c:8b08:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd92d1b9b3mr34950115e9.18.1797408715845;
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 09:11:43 +0100
Message-Id: <20261216081143.2332759-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The DTE address field is 32-bit but the PTEs can still carry a 40-bit
PA (per Simon Xue), so only the table allocation needs constraining:
keep the 40-bit DMA mask and add GFP_DMA32 to the table allocations
for IOMMUs whose DT node uses "rockchip,rk3568-iommu".  RK3576/RK3588
keep the plain v2 ops.

Matching on the IOMMU node's own compatible instead of the machine
compatible also covers RK3566 boards, which share the rk356x device
tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..67a65dc5b 100644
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
@@ -1233,6 +1236,16 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/*
+	 * RK3568: keep the page tables below 4 GiB for the 32-bit walker.
+	 * Match on the IOMMU node's own compatible (not the machine) so
+	 * RK3566 boards, which share the rk356x DT nodes, are covered too.
+	 */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_device_is_compatible(dev->of_node, "rockchip,rk3568-iommu"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1383,19 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32).  The PTEs
+ * can still carry a 40-bit PA, so the DMA mask stays at 40 bits.
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(40),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5

