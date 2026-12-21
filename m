Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822504;
	b=ZPaVeX6ZCX8Q9xMKqL8VRLPeuRB5cmkx1U4sook+YJ+diwA0TwARXjdN6AY8+i4mteY5
	 xyLqkrSX4R5Ih6JDGrLErgq7yW3PwL/6371imEzWT4siFd52OJGr0iK2zsYmtGwXWHTP7
	 x+brrwqixq+QxYQt1y14JnsFp17xKuB56CCKGIb1uiGm2CHPEAT7+SFIE+4vz/TttNrwO
	 QV5q7Vejn+xwEzm5F9nMzDN0nslNafH2T6ldFRil7e11jCd36t/7wLGoV1DNWuJutC8OV
	 S/GwPjha2ppib4Rl0/c2gCcUi313ch88O33jvz/Kb8/c/6Y59zq3BnynLB3SMljBXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EyHAls9i9l20D1gv5DreTbt3CIEu0fvur1muhekFHS0=;
	b=P7q6qeJu3FcSeBeaAP08WtgqtSm/uZipxGuW4E4y1I7VVM+x1U+yo383wALcWAeLaHBG
	 V/cxd64Ws/aGpDbweZsnSMGmQzG0YTdrM2uWDH0agpaBA5p5s6KUjnFlrL1r9LUp5ijWK
	 gyQOmE7na4XPipMBG/bA/5jaIqbgJM7G30ay0Z3gm8NNeO+eC66yBwzcf3hAGf4lzOAYN
	 KZ+C3PnOGiFU6ILP/luHQMHWhTfCMmIE14ZXWL9Got6qHMRQq8rJbB2it7H6O+xuUq9QY
	 bqus0eGLzcc9ztCT5bRUKnB54n0CcQxYdPsGtdNLUbschDjRYXKjzSSMWfkSKoH3F8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuBG7jCp;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44810606A683
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44810606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuBG7jCp
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8fc7740fcso4692737b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822503; x=1798427303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyHAls9i9l20D1gv5DreTbt3CIEu0fvur1muhekFHS0=;
        b=xuBG7jCpIC3ti8kWmQ65tis82vj5ZxiYlGgucx519BFnczoNNGzeWxbnB0MbpILSbk
         uXIsiws3SrCX5tNxYeW2pphv/AVZtdDF2Gd/oF/kStGFy3cVmlt9cmUcZG+E3HQy2IQm
         /8rorgNMM8t+3r+BkGXoO8rqpn6807frDdPfs4Ud4IqdypPDLmr4zuztuyflZVhSt+Cl
         BXDYB17f8w84KrM2sizVULknMCUxFAJDSsMKLz+iTtJDMrEkcM6XUWKh4DezbIguLuaJ
         8H6fWep2RqmNJrUKcZfvx2AkH+vnoYYuk06UbdoVB/IX0h5/59JhaSbpNTj5EQjJlCXD
         wckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822503; x=1798427303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyHAls9i9l20D1gv5DreTbt3CIEu0fvur1muhekFHS0=;
        b=2saBpqe6q7gyWoua3CL1jZy7tTVJl4kY5zMf/FhYwVkFVKEpfifqX8lkdDndC/JCIu
         bbXwbxMSOVXwVMJcrkBPZ5MhmWvEgEcseYfgMQkGzd1rONfSfSYZEW7y/iFOZXr3hlN+
         AHcdduApgU9TAs0oJit71/XSrC2JaLB8vzWmacCKC4/5g8b3ZM8KdgGKJdIZI/YUHkSW
         zGnbfLTiPJC2HM6OHXUL69Bnk4VwKHVO4wlabrh/UeQrdZoGGSnWrK4cohkulp46wy1g
         OMS9x8Xi5RLd3cKjlrdiOz2vtSL9oqWcS+HbC1Nl/XcFBb5MNWOiQKRqoPzpKiUraEm9
         t8YQ==
X-Forwarded-Encrypted: i=1; AL+hErGqrCRbq/eunFq0E/HjBIzS7Qhvgaehk7Pa2l1WS5Z8iivZeojpllPevv7G4FN+B6EjeVh/6p9BXyh+O7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0NLun6eO7FLSQKLGV5yQUdyi11glbkfDqFXNBHSVL4FsDbpRn
	Gc8gXtvQiUsMMuD3JswxlKrTEnUggBtuEBq1DjnDVoqzTJOYsIvO3F4W
X-Gm-Gg: AZFdTZfwt4TGilGKLGN5cEsJpHVT7gPsuHmwiNmdkOFwpN3C8SI1SsYVkceoWc1/53q
	tWOZXfeZRp2XcQFU/9CZkfnwsC0FQYVgKybWSKkLMQ4SWB7A9w8aaA5tgx3cLejUV0KMT/u9XRV
	B4BReuQ8Bufd901oeftfjEkwfSisFtP1A5Fq0N0/bY0eSp6MOdWxMg76lVpG5mX38ph6Dck//EJ
	VCpySBWDLdlT/LXFeMbIYBowHFUqHBwz4SkxDiPcsLC3umHyfBMUOgnCNS01qkChsvsSjO1SMr4
	JTet0pHOgBgD4xJFju08sT6jckchp88fYYPWE8E6JIhpEj3x7kZ4ma96ZuMmParkTJqTzwAq6eU
	dlViX3g5OLojPxfWuxaZ+nPzq2s1i/lrT6l19acyL5Ey8SNjcvCZiC39sbqcDKZtWiwPwTZzyVu
	DYO4c0BSwkqLlvhxvJdURB6c5BprsBUY4pwGXNb6h2gtMdGVXY/OXzDHOM7XkKGeWI/rBthfc/R
	g42wnMaC2UM58xgOCLGeJSr35a3M5B5GE95jiy6618eyj1ND0RWeC4w/D7EyuSZDFA7U4eiYgb8
	og3DPt1oh9dwnOgyjugUzL+4ROHr11aZNDwpjdUdlPVg4XoyJiF1zChge1Bbpj3xagCZMfZs7wH
	C6VSEwgC5R/af73OCivA14J/gDfs=
X-Received: by 2002:a05:690c:c513:b0:8b4:dd9a:91ea with SMTP id 00721157ae682-8b8e4ac0766mr20299177b3.4.1797822503351;
        Sun, 20 Dec 2026 19:08:23 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm28530817b3.19.2026.12.20.19.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:22 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH 1/2] hisi_acc_vfio_pci: Only restore migration data that passed the match check
Date: Mon, 21 Dec 2026 03:08:19 +0000
Message-ID: <20261221030820.2624632-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030820.2624632-1-jameswidner2@gmail.com>
References: <20261221030820.2624632-1-jameswidner2@gmail.com>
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

hisi_acc_vf_resume_write() adds a write to the stream before it runs the
device compatibility check, vf_qm_check_match(). A failed check only
makes the write return -EFAULT: the rejected bytes stay in the stream,
and hisi_acc_vf_load_state() programs them into the VF when the device
leaves RESUMING. match_done is kept in the device and is cleared only
when the device is opened, so after one successful check every later
resuming session of the same open device skips the check, even after a
device reset.

Without the check, qp_num from the stream, any 32-bit value instead of
the VF's own count of at most 1024, bounds the doorbell loop in
vf_qm_fun_reset() when the device is started, in the caller's ioctl
with the state mutex held.

Keep the result of the check in the migration file and run the check
before the write is added to the stream. Refuse to load the state
unless the check has passed for that file, and take the file lock in
hisi_acc_vf_load_state().

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 190125adcad4 ("hisi_acc_vfio_pci: Move the dev compatibility tests for early check")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Base: vfio next f920bde87fe6.

Not tested: no HiSilicon hardware, no real VF, no arm64 runtime; the
test mirrored the migration statements of open_device and close_device
instead of calling them. What the device does with doorbells for queues
the VF does not own, and how long the loop takes on real MMIO, are not
known. Stable: applies with offsets to 7.3.y and 6.18.y; 6.12.y and
6.6.y have the bug but need a backport, which is not written; 6.1.y
does not have the bug.

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 38 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 863d2bae4..1c1344009 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -369,7 +369,8 @@ static int vf_qm_version_check(struct acc_vf_data *vf_data, struct device *dev)
 }
 
 static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
-			     struct hisi_acc_vf_migration_file *migf)
+			     struct hisi_acc_vf_migration_file *migf,
+			     size_t length)
 {
 	struct acc_vf_data *vf_data = &migf->vf_data;
 	struct hisi_qm *vf_qm = &hisi_acc_vdev->vf_qm;
@@ -378,7 +379,7 @@ static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
 	u32 que_iso_state;
 	int ret;
 
-	if (migf->total_length < QM_MATCH_SIZE || hisi_acc_vdev->match_done)
+	if (length < QM_MATCH_SIZE || migf->match_done)
 		return 0;
 
 	ret = vf_qm_version_check(vf_data, dev);
@@ -418,7 +419,7 @@ static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
 		return -EINVAL;
 	}
 
-	hisi_acc_vdev->match_done = true;
+	migf->match_done = true;
 	return 0;
 }
 
@@ -724,14 +725,21 @@ static int hisi_acc_vf_load_state(struct hisi_acc_vf_core_device *hisi_acc_vdev)
 	struct hisi_acc_vf_migration_file *migf = hisi_acc_vdev->resuming_migf;
 	int ret;
 
+	mutex_lock(&migf->lock);
+	/* Never restore data that did not pass the compatibility check */
+	if (!migf->match_done) {
+		dev_err(dev, "failed to match the VF!\n");
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
 	/* Recover data to VF */
 	ret = vf_qm_load_data(hisi_acc_vdev, migf);
-	if (ret) {
+	if (ret)
 		dev_err(dev, "failed to recover the VF!\n");
-		return ret;
-	}
-
-	return 0;
+out_unlock:
+	mutex_unlock(&migf->lock);
+	return ret;
 }
 
 static int hisi_acc_vf_release_file(struct inode *inode, struct file *filp)
@@ -775,13 +783,18 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
 		done = -EFAULT;
 		goto out_unlock;
 	}
+
+	/* Only data that passes the compatibility check is committed */
+	ret = vf_qm_check_match(migf->hisi_acc_vdev, migf,
+				migf->total_length + len);
+	if (ret) {
+		done = -EFAULT;
+		goto out_unlock;
+	}
+
 	*pos += len;
 	done = len;
 	migf->total_length += len;
-
-	ret = vf_qm_check_match(migf->hisi_acc_vdev, migf);
-	if (ret)
-		done = -EFAULT;
 out_unlock:
 	mutex_unlock(&migf->lock);
 	return done;
@@ -1438,7 +1451,6 @@ static int hisi_acc_vfio_pci_open_device(struct vfio_device *core_vdev)
 		}
 		hisi_acc_vdev->mig_state = VFIO_DEVICE_STATE_RUNNING;
 		hisi_acc_vdev->dev_opened = true;
-		hisi_acc_vdev->match_done = 0;
 		mutex_unlock(&hisi_acc_vdev->open_mutex);
 	}
 
diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
index a3d91a31e..99f8dc4f1 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
@@ -120,6 +120,8 @@ struct hisi_acc_vf_migration_file {
 	struct file *filp;
 	struct mutex lock;
 	bool disabled;
+	/* The match data written to this file passed vf_qm_check_match() */
+	bool match_done;
 
 	struct hisi_acc_vf_core_device *hisi_acc_vdev;
 	struct acc_vf_data vf_data;
@@ -128,7 +130,6 @@ struct hisi_acc_vf_migration_file {
 
 struct hisi_acc_vf_core_device {
 	struct vfio_pci_core_device core_device;
-	u8 match_done;
 	bool set_reset_flag;
 	/*
 	 * io_base is only valid when dev_opened is true,
-- 
2.43.0

