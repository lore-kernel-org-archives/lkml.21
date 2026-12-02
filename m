Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192969;
	b=QxyC+vdwmjmXa6d6pvymwP/8l5FHr8a4pDQs4x1QqzOK5ZJXP199Tzd8vzTHD2yFlMun
	 Un5fgUdJdXABXL4DWwLK8EeQK4zCdTZq1m0LPz1z6+NAYGUYp7wNbhhwWBMVtlzpwcERT
	 sCr/gN9brjIas2wHUN88HDwGT4shWhi0q1Xj7BY7PUuyJdmu7HPwouoiYcJVyX+UTdunm
	 57+UEmGizuWXvHf5t3TVnhjoLfwwHP4xwzWnu2FjK3f1W50D051Jj6xhfIrrAHMN5b6+T
	 ouCaPCw0WLZ7Lh0h32Ib6GXtqoPXUwJBHbuwXJfLpsQQP81tukG+jWc0QhBYAHrus9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192969;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vRVzcBMTIdBfQXY1BPSU+o45eh/PL5L0j9RN1pAZEz4=;
	b=bkkCC8ShqcD9IhDoRMb8dZEOk+SQBhXAcyqRM+mnSCVP2/DJKhgWiq01hahKpS0vMDQD
	 Eald1w8weZ3+nMIBV8URbBVQjMneIS9ae5R3Ximurg8xWrXbMz1OWEYm4+dXWytu+iEvX
	 I7FXLhwjsm2vvpvGiIT0fWt83GW7hYuhirDAirG4fC8m7Rh9FhhAYZO0uJgOK+AboSGuV
	 YHi5G9HmpqZ3rtXErblwbtDS8qnfo8Oc9HNe2nOeNlBYMmOYZLUdH8YhQc70jUr0AyoSp
	 t58UTmRnLL/FTzDwULxExAgx/yUAOHFgkSgyKdzHYjWDPWr5q5wdQT8Gq1A/FARjQfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ej4kfvN0;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E94F0606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ej4kfvN0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ej4kfvN0//m9Fi2mWjUWk2J6bnVcwix/PkB/SArowC4sJAs1M7SNvE/LlUIUPdPzhXxcWVWxwzzHz
	 l7B/hr48BYhycMiWuff5Jr/J1HS6deNB49RyOk0NxiJNI0LSXH2FmID1MTBaUzkp8/j9O7G9hHtyS4
	 BFqkgpO98ZepFsb8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0fbac4b84-89de1;
	Wed, 02 Dec 2026 14:29:25 +0800 (CST)
X-RM-TRANSID:2ee56b0fbac4b84-89de1
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0fbac3789-3a3e4;
	Wed, 02 Dec 2026 14:29:25 +0800 (CST)
X-RM-TRANSID:2ee96b0fbac3789-3a3e4
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Subject: [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Wed,  2 Dec 2026 14:29:23 +0800
Message-ID: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

rk_iommu_of_xlate() takes a reference on the IOMMU platform device
with of_find_device_by_node(), but when the subsequent per-device
data allocation fails the reference is only dropped on the success
path, so the error path leaks it on every client device whose DT
translation hits the allocation failure.  The platform device is
also dereferenced without a NULL check.

Check the platform device and release the reference on the
allocation failure path.

Fixes: f48dcda8f6a4 ("iommu/rockchip: Allocate per-device data sensibly")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
---

Changes in v2:
- Rebased onto v7.4-rc4 as requested by Joerg: the treewide conversion
  to the devm_kzalloc_obj() family rewrote the devm_kzalloc() call that
  the v1 hunk used as context.  No change to the fix itself, the diffstat
  is identical.

Link: https://lore.kernel.org/r/20261112021845.1867-1-laixiangwu@cmss.chinamobile.com
 drivers/iommu/rockchip-iommu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110..72a5243 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1185,10 +1185,14 @@ static int rk_iommu_of_xlate(struct device *dev,
 	struct rk_iommudata *data;
 
 	iommu_dev = of_find_device_by_node(args->np);
+	if (!iommu_dev)
+		return -ENODEV;
 
 	data = devm_kzalloc_obj(&iommu_dev->dev, *data);
-	if (!data)
+	if (!data) {
+		platform_device_put(iommu_dev);
 		return -ENOMEM;
+	}
 
 	data->iommu = platform_get_drvdata(iommu_dev);
 	dev_iommu_priv_set(dev, data);
-- 
2.50.1.windows.1



