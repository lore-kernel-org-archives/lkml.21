Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253395;
	b=5YsJYT357GNpJUAHLxW8u9ZjbeTfRXMa6G4GvP6CiD7Iilt+U7OGTRuFLHYgoXMF90Qs
	 wurgyWfgZU+DvVGzpC1NgU2dEsYMxqvLL8vhv2Dw3Ym/nI9wMgg86mfTJEa9HUM/mkXnn
	 Ve5pkYBgN2BQnpZdNlbvz0EqJgzNHzYyWtG+IlxoVmZlEZ8NY15iZ9rTx69JbHiMgoCFu
	 LsBfjdKQh8Rzjbmb4kIbSnNnhB0p97JaZC2Gx32Lg6nmOnVdNUcLQjUwWeDXfQgPOM3mi
	 bJb2NxPXhDMj1Fvd8xZ+wqpijliV99tkIVzdi0ODtA/6V6zKhbh1uHDJMR6IiKkPr4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
	b=uU5qDaiXgH5GB0JkdzeRZCjq9G4udvWrm8VmSsVsJQxCVZ/sNGj2gZy39OEkhIPOaezw
	 gTHdhF9rqDuIJxY9/vqPuhf0hmhpXJtf+NUjbRlUWE0hehEeZ6T3mXN2qnDxtyaw6Zm7m
	 T3NCga35lQyLrklUN8CHgyMa6+Fd4d+bMPoW3pmd+bnKd/17i7B4p7zfIPjGSGnYd4S1T
	 sm6vxTLqEiUOs2M4w5kdNEgfXVs57FBE3yH5tk/WTcCZKLsq7egYs2mqEdPpTrLlUnhBu
	 +40Nomhp8kiPLstCFFQw6WIdEBgUSovpX4+HbI7pZGPJNKecbxUZP3MdUpmfHO6p0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5nrJaTb;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEBE606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEBE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5nrJaTb
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04f61282dso16635265ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253394; x=1797858194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
        b=a5nrJaTbTGWs4d93Y2ER/IGCs46ipxxbIuQ+Rc1NpZo6wLZis89Cq/DVYFlkrCzf4E
         xxjW9i1lP+CrbS4n9D9iDwNbpEk0byTXTKCRDjgtQh/i/SaUk32RpwaePLHGx0lC1dxf
         wECTELxP53+fBuDlEskCyfy3laOQltlGPwAmS3DV5p+0Ta73TmUUsM/m9qaNyA42lejw
         QJKg5/oKNCrpcUNnkyyZwrVuKIFyZu63cK05YhtzifPHPAQdYZxOoDHKwYN/zIXfYXdA
         WZc47NpH6+s7Ib2hAmNvlXHRb+DfbneY3EMkF3o0VSQclXW27YgyDDbktC+7jbVCJKdD
         v9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253394; x=1797858194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
        b=NLbrnNE8oocLKPg7t0gte8zxUL3n9c4FqE71KAHaoSa80npxyqomUP2IwxfAZAg5JV
         Y8kpKoJUyzPC6FEFCd6JA9WU7Bo5d127nIAnxslJ6n7YeKuVL3bTjwKBXZn3TX65zHDm
         0Sm21VwPtFZ6mqnYkmivvjE74F10CLyeBWpEc/Gr3B3+InIkS7bLwGuvQSinzMXZxHdS
         OtoW4Vp1DcV4/4JS7Ii45XaAQJjv0jiWs1D7z0Svqcw2Za2RvyvJVetOsvGJg+CPhaGd
         4q1ygLwTOE8C4oSj/xUnYCmQ+S3pxI0YRbczdwzy5pKFpMAByLOJIt9FvfF5TaUPHP/4
         Qw7g==
X-Forwarded-Encrypted: i=1; AL+hErG7JJ2pgkWi2jxGyslbcienFJ/8Me+xwtsroxFF2dVFOE+l7Wlri/0HTxBMs3UYt8S1brmB2dfOrKzYru8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBxIrq5RWoVHzDcxqkSdtOWIoHiF/ePI/w6gv532IhIYu3ELUu
	676+SSWQQl3XZ9Pp3AfNbUF2RIhUMokJCmWQ9CEajVLpB9Ni+PwFYxz2
X-Gm-Gg: AZFdTZe+MU5BO38MyHsyjF6Bq8TkVlZ6fYDtK2DQgo2t9nQMK52/9A1NPw5ETbZS3cL
	6ob65IPgaZ4uGo93gjZlkKZiy2k099qOoPrG3OAwoUGCYoStyfUxeEJq1F0pRjUUuAK6avlHxlC
	GDd11PVlMQks+Ckbk7z+Lo6DTEEGmPjlCf+8rUsa/JHSaT2s/WNUF5ZzOja77N9gQfKYpEhnAP/
	MOU47+kdtul0pvnbzAcFBljGeoJHKOi0n8jD2VT4HRjJ+qoYdw2ehQyUyUNGBtX2lUZ+DlINjmy
	0CF22QJ8jvilbHAQ6V10NfvL+fwv4vs/676xYfO00oM4ypOzVKLYigXKKU1qlTpvzOy35mxdu9a
	DoG4D1vvIeGlJioyPzDn12VzNtVZz7XkFazCRvxAVbe3QqJi1eDFOwnfdwy2SZ9ThO0NYB328Wo
	xpiU5QHbwdm7iy0dkYvW2Kq5bdyQg4JUsXwF/jZXRFlZlx1FnidkpP39j6vgtZGkM/KTRY447HO
	GYSfcQQuDbyAbtI3g7VTqJcOkHkMy0wmAZDOjRi3OM+thPiaveaw+gs6QWKtopL49sWV1boiPhz
	5Gscxn0YArwm8KNF7O0+NupVrwYaZ580Af5N0YI6LN6b2EcsTg==
X-Received: by 2002:a17:903:120d:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f4a92b94e6mr48619725ad.25.1797253393994;
        Mon, 14 Dec 2026 05:03:13 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:13 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:50 +0900
Subject: [PATCH 5/6] scsi: ufs: exynos: Track the PHY references held by
 each host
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-5-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

Suspend can power down the PHY while the host still holds its
initialization reference. If link startup then tests power_count to
decide whether to call phy_exit(), it skips the outstanding reference
and takes another one with phy_init().

Track the initialization and power references held by this host
separately. Update each flag after the corresponding PHY operation
succeeds, and release any references still held before reinitializing
the PHY.

The PM callback and the UFS error handler can both reach this code.
When pm_op_in_progress is set, ufshcd_err_handler() calls
ufshcd_link_recovery() before taking host_sem. Recovery starts the
link again and drops the old PHY references in exynos_ufs_phy_init().
If runtime suspend is powering down the PHY at the same time, both
paths can see phy_powered set and call phy_power_off() for the same
reference.

The PHY core mutex serializes the two power-off calls, but each call
still decrements power_count. Hold a per-host mutex from the flag
check through the PHY call and flag update. Keep it across the entire
exit and reinitialization sequence so a PM callback cannot take or
drop a reference midway through that sequence.

Fixes: 7f05fd9a3b6f ("scsi: ufs: exynos: Ensure consistent phy reference counts")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 75 ++++++++++++++++++++++++++++++-------------
 drivers/ufs/host/ufs-exynos.h |  6 ++++
 2 files changed, 58 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 9467077aa631..0424edede80d 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1064,38 +1064,62 @@ static void exynos_ufs_specify_nexus_t_tm_req(struct ufs_hba *hba,
 	}
 }
 
+static int exynos_ufs_phy_set_power(struct exynos_ufs *ufs, bool on)
+{
+	int ret;
+
+	lockdep_assert_held(&ufs->phy_lock);
+
+	if (!ufs->phy_initialized || ufs->phy_powered == on)
+		return 0;
+
+	ret = on ? phy_power_on(ufs->phy) : phy_power_off(ufs->phy);
+	if (!ret)
+		ufs->phy_powered = on;
+	return ret;
+}
+
+static int exynos_ufs_phy_exit(struct exynos_ufs *ufs)
+{
+	int ret;
+
+	ret = exynos_ufs_phy_set_power(ufs, false);
+	if (ret || !ufs->phy_initialized)
+		return ret;
+
+	ret = phy_exit(ufs->phy);
+	if (!ret)
+		ufs->phy_initialized = false;
+	else
+		dev_err(ufs->hba->dev, "failed to exit PHY: %d\n", ret);
+	return ret;
+}
+
 static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
-	struct ufs_hba *hba = ufs->hba;
-	struct phy *generic_phy = ufs->phy;
 	int ret;
 
 	ret = exynos_ufs_get_available_lanes(ufs);
 	if (ret)
 		return ret;
 
-	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
-
-	if (generic_phy->power_count) {
-		phy_power_off(generic_phy);
-		phy_exit(generic_phy);
-	}
+	guard(mutex)(&ufs->phy_lock);
+	ret = exynos_ufs_phy_exit(ufs);
+	if (ret)
+		return ret;
 
-	ret = phy_init(generic_phy);
+	phy_set_bus_width(ufs->phy, ufs->avail_ln_rx);
+	ret = phy_init(ufs->phy);
 	if (ret) {
-		dev_err(hba->dev, "%s: phy init failed, ret = %d\n",
+		dev_err(ufs->hba->dev, "%s: phy init failed, ret = %d\n",
 			__func__, ret);
 		return ret;
 	}
 
-	ret = phy_power_on(generic_phy);
+	ufs->phy_initialized = true;
+	ret = exynos_ufs_phy_set_power(ufs, true);
 	if (ret)
-		goto out_exit_phy;
-
-	return 0;
-
-out_exit_phy:
-	phy_exit(generic_phy);
+		exynos_ufs_phy_exit(ufs);
 
 	return ret;
 }
@@ -1622,6 +1646,7 @@ static int exynos_ufs_init(struct ufs_hba *hba)
 		goto out;
 	}
 
+	mutex_init(&ufs->phy_lock);
 	exynos_ufs_priv_init(hba, ufs);
 
 	exynos_ufs_fmp_init(hba, ufs);
@@ -1653,8 +1678,8 @@ static void exynos_ufs_exit(struct ufs_hba *hba)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	phy_power_off(ufs->phy);
-	phy_exit(ufs->phy);
+	guard(mutex)(&ufs->phy_lock);
+	exynos_ufs_phy_exit(ufs);
 }
 
 static int exynos_ufs_host_reset(struct ufs_hba *hba)
@@ -1869,8 +1894,10 @@ static int exynos_ufs_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 	if (ufs->drv_data->suspend)
 		ufs->drv_data->suspend(ufs);
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_off(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		guard(mutex)(&ufs->phy_lock);
+		exynos_ufs_phy_set_power(ufs, false);
+	}
 
 	return 0;
 }
@@ -1879,8 +1906,10 @@ static int exynos_ufs_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_on(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		guard(mutex)(&ufs->phy_lock);
+		exynos_ufs_phy_set_power(ufs, true);
+	}
 
 	exynos_ufs_config_smu(ufs);
 	exynos_ufs_fmp_resume(hba);
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index 93d794272e29..67aff9797b43 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -9,6 +9,8 @@
 #ifndef _UFS_EXYNOS_H_
 #define _UFS_EXYNOS_H_
 
+#include <linux/mutex.h>
+
 /*
  * Component registers
  */
@@ -213,6 +215,10 @@ struct ufs_phy_time_cfg {
 struct exynos_ufs {
 	struct ufs_hba *hba;
 	struct phy *phy;
+	/* Serialize this host's PHY references across reset and PM. */
+	struct mutex phy_lock;
+	bool phy_initialized;
+	bool phy_powered;
 	void __iomem *reg_hci;
 	void __iomem *reg_unipro;
 	void __iomem *reg_ufsp;

-- 
2.43.0

