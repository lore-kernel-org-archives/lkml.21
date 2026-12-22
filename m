Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966911;
	b=Z2yj/QemYmqsfukhFM1EfbREMD6RJwymbOm85PuaPf9ACAAWm2Vop3teB3FRDuJO3Vlz
	 iZW9X81NDB67wqaE83WedRftWK4dzINUCEggAbvSRVQCVfla7lRW1Y1tgVZcktjQOEtdO
	 RMsZQGw7ghUE+CeMOZy6YIYDZTMWSLnz0TgvN4vo1tWOnq1+/TwvLvQhaaxodMV7Z31G7
	 kUEFwZZOs7RTnvfVT8zR3wIl2tXOUumAn0PO3Y0loWci7/J7YPBb+lgIsLqQJMe9eI6Xb
	 LRZZlZ9mv9z7slgMd5N7D92whgqSwarFShrrwjgPV5dnbznnm9ExbrXU0NXHvZKq98g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LfTeuQIrWftOIdK2KCqHpmwQ9+kirfZ6rp2Tz1UPBU4=;
	b=d7yzlgO5CZ8ZgNEACbgh0N42IjHPcsq091S4AiUXYra+55frTeE/tCdEoHx05L2RqCVg
	 /aw2sjCTr3cBOBG/WByeq74CmoNCuh90r650kzmnCTc2WHZw5NkAT0S67bZpmgw79rE9u
	 ArU++xF9gbxKpr0p+p5dGGe2Yp+zIgymcg/Q0p6Ll0BS79kYg/8/2RkeleDqQJwqhCFrH
	 OOjncqLyvBss8vcboZyp6ZPDUaPWJXKIYqje8RsPrSvmOVZoxa70SZYmH0juxhTaXoAl4
	 fkhoXVvAikDnm1dKa2sVyWruYMRNSYW06j+TP3VwfUK/L9eUR2uuF8nXccxohP5GbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKIVyqg6;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B989A606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B989A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKIVyqg6
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7bf894fecso16356197b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966910; x=1798571710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfTeuQIrWftOIdK2KCqHpmwQ9+kirfZ6rp2Tz1UPBU4=;
        b=FKIVyqg6kqtkG5no1TNGw/2fuggaXlxuOFOS8hobbcILT8vJigGBuQ/OMHumEGCvuG
         lqqSHwbZ4qyhOSCZA70J5EZtQDMOZGaEI6EDTQR7ZIjCYPLKc7cMEeC2PzcWVJ9aRLAw
         ky2jvnmo6QjeKVpXcoffiSi0zmunyvZz0IuOnLfmOzU0LGCnyol8tlxu0RsRtzjYce65
         McXlOoZIR956owYswNGDsDS5Qpdo87hhXZeAnNMEf6FISiRLnoJpoP7KJ4inb98mboMd
         YrU4YAVlrewn+rfxws6MAXThiKajX1+f+ARfbBppVoJRMP9BRlabMj4vld4lui1CFCRz
         4xYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966910; x=1798571710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LfTeuQIrWftOIdK2KCqHpmwQ9+kirfZ6rp2Tz1UPBU4=;
        b=05EVUGsmsiC/EAs3x4veNGDclOs1GXCnWw+iA34UCIihCssHrNC+p7OgVMdGkMoI6x
         IqqaNpmCJCyDJpOYtNnHZxAkiLL0sOJQMW4P1JgOaqzWB4ItTiPsDb3TiFT2q8NON8Fp
         kbZG7/K4XBeDweQDMksl2cCptzr/zODodaorI8bh/FNrDDQplXfva573ZJ9zXHL2pP8d
         m60nQ9W+bzs3Oru9TlmZ2sjL41cLox6B4B0+/ZtK2N+ex8dXjG/ypP0BsM5HL7GYd2rA
         wuCkgsiU7DXCihQm4Hti9CWTOK+YrTUJEyEN+HJv85Vt0p0ichlseLDLno0RHHDlvR6h
         z94w==
X-Forwarded-Encrypted: i=1; AL+hErEG1pEHYUyqKE5I23jiIFeWhjGVJVCvO6dVWG2qP+6BFuCHroj48kXnbGnRYynv8f6w55Nw2hXJH4tDSYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeBUqDLxh+B7NoPyc4ph6YnU17NTWbjqnxDB3ED7azfTxYNycs
	XM4DRx0Z39fiVNVNEySH/jgz4Jzl8ydm5PkofJc51fsOhxK7YO8dK/Xh
X-Gm-Gg: AZFdTZejqparXrK+afd6SGTqx2SmY41lbhcJOXT3QZlLvUzfrmyYOfZsh9qxl+LKXzi
	rO/9/RPswJo6giNBRwUxjDNX2PpnNLL/nTiN/rq5RqgxaWm2iz8mtVGPx7L/t0LTDjaTNtVh6MR
	qHc4E8xrDSlpFmOXQRhH4viwVoZQJTelWCEPmlPRsrBBC3OmeDgBUbCi8Lg4m6Pq2EJ6IGYhIfT
	07O7a9l62FXO69wlkbXOCR1zdP/e0bXBYsjWQNHOQZQ6WdQKr6ijB9W0oyZB0n17ZaGci3Nk5L4
	4yg1Ku2gP/TLlIWSH8EA+3Gy183LAqWdwKp61ppvEys6A4TJJ80RQ90UMWBF0XwShtGNh7QXDIM
	1aMdNn4Akln6OjuAhFjfsaYsq7Upy0oOE7B7/AKkHFnlzXB3NpDK6WH3+VR708hUcaPrbArjby0
	qIc1IyHG8H76UqBkDWKeOXzsv0mtlhPrDAwRdFu/jk2f95IoQ3Kdjj+PeUGlwaI7vtn79rVI0fy
	YN3raXLlepz/3KRp9Vi9dYAe9H38w98k/W6WWMTegEE8WxrOhETBJ+ow7xQDpSKbCiT3g1EIHh3
	0buCweKmmGv/Q96xzf0txoKkECMhNa6Ec4MPyiI5n+1aoPsKEV4tfUSAzvj/u/lTLeCNXjwh090
	4wQMleA==
X-Received: by 2002:a05:690c:4d87:b0:8b8:eae5:d3ba with SMTP id 00721157ae682-8b9114bbe55mr17854797b3.4.1797966909757;
        Tue, 22 Dec 2026 11:15:09 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm50252537b3.2.2026.12.22.11.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:15:09 -0800 (PST)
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
Subject: [PATCH v2 1/2] hisi_acc_vfio_pci: Only restore migration data that passed the match check
Date: Tue, 22 Dec 2026 19:15:06 +0000
Message-ID: <20261222191507.298582-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222191507.298582-1-jameswidner2@gmail.com>
References: <20261222191507.298582-1-jameswidner2@gmail.com>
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
hisi_acc_vf_load_state(). Clear the result when the file is disabled,
together with the stream it belonged to.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 190125adcad4 ("hisi_acc_vfio_pci: Move the dev compatibility tests for early check")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Changes in v2:
- Clear match_done in hisi_acc_vf_disable_fd() (Longfang Liu).

Base: vfio next f920bde87fe6.

Not tested: no HiSilicon hardware, no real VF, no arm64 runtime; the
test mirrored the migration statements of open_device and close_device
instead of calling them. What the device does with doorbells for queues
the VF does not own, and how long the loop takes on real MMIO, are not
known. Stable: applies with offsets to 7.3.y and 6.18.y; 6.12.y and
6.6.y have the bug but need a backport, which is not written; 6.1.y
does not have the bug.

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 39 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 863d2bae4..2e477965c 100644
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
 
@@ -656,6 +657,7 @@ static void hisi_acc_vf_disable_fd(struct hisi_acc_vf_migration_file *migf)
 {
 	mutex_lock(&migf->lock);
 	migf->disabled = true;
+	migf->match_done = false;
 	migf->total_length = 0;
 	migf->filp->f_pos = 0;
 	mutex_unlock(&migf->lock);
@@ -724,14 +726,21 @@ static int hisi_acc_vf_load_state(struct hisi_acc_vf_core_device *hisi_acc_vdev)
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
@@ -775,13 +784,18 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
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
@@ -1438,7 +1452,6 @@ static int hisi_acc_vfio_pci_open_device(struct vfio_device *core_vdev)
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

