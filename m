Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784015;
	b=idKiU9Py2eY/9H5YXqs+L1F1N39UxHGvyJ6JDNGxv+tePVbxMlVbmqRFJCmElL51ztCv
	 UOJVz9t3tMOKaRj+nXEfhaoauPw3W+I/qRCfWSMFic6SQIMq2ZZuAVgrwq8DXYFV9u/ML
	 nTztalc0DWg9yYh+ASkEzidvvatJ16iBzWXyG57rZwA0XZ49Bv7nmsgVgmeYNpZnBFsdM
	 dMDOgWSljl57EgovylOJR9C4H3ZaSLQzwAIzooIVw6/DBNH3ZaiSFwa9ujZ+X7b+w7QVH
	 PR9ZPDc/mTnGnYx4cDRqH+gU/2jts1jMAHmlcKI3yaW+AfbHw3Ta3l99MudejBE3CKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
	b=nWw5p1uuh8hkLkEI9mBSMTBDWZXNGsak2zv1eaF07BjKH30AmhvwL6H8t5qZgpNalR0k
	 soWCnmFHgraZPoOKSOzwd6oFyeCzhiB/rGAA6ygk4OBfjGoDMqmNcTncoTXWTHad7Fxfs
	 1zSVkmbpHuBbWuQttXQslc5MHq3uVDJSJgljKKDIDi0mqccF3qIAm1yCVBfBJ12628RgD
	 sAtX6jEE4eNrKftgerW/I+Sp4A6Ksv0WLmLotLTp8JDfCjGFJUzeSlj/27Ls7cReCvDCt
	 MiuRRP68l+ZOaKBQIvkI7w+Cyh/HZ9zr4sVIglpCgvE9tPGmdNni5SoZwZ0etV5FI0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUw49LTA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78F2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUw49LTA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso184089f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784013; x=1798388813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
        b=QUw49LTAoUg1ySeDsRYlC8hekkRJPJJPAy+wzeOLWiqR6alzXv986SJXFt2ZK0OC7y
         /A5+oZ98fWyHFXihRMFXTwN4DoQaqb3dZoczMpVGyo/0jD8y5/CQ6Yc++S9LdOPLRuvN
         aDZIVLj00Z66x9v7lcnKvi63dwT8vt8J3bUT1MaEOaGt2FyPVZwitSZShJ+/TKwZLYdq
         yqwLt2EWgV0q3NA3akl5LXEV9BUp/GQeOrvvEfv32Y0cTWTpAZd9XhTE6XO8+u8fLBSx
         Uf3kzXQUGJTmZTY+j64jstcEpkknDLbWWxRi7usaG5d0UbVvH5hFePA85AHFyGj8hYwR
         Z3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784013; x=1798388813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
        b=liu2tmceWStMNw/EvcG2kAbDG15DRF1jx4cHDqv2uwgiAN5pNc/8PUczSw+lqA7lmd
         DznFbvsiO45BaNofsjrQO9rYCUugw0WA9Q977XOnCrAbyTE0dBS7QghGqxIe9ZrPdIzA
         7HXgYxGjGqRiQbLHWqN8iym3CeSxo+F2UfX1K6Svvcp15hXdZ/+V2Hgvr/6EjTEBtPXZ
         1/SsMvjlitT3YgXMm+uOjI/eeSW9r+Ks+YpGRdY5iRntHrm1zfWsQG+zKaj1J4nuJZQD
         ElfL68av3EvP+BRT2mgzKbODqroi0xhLBVy2MO8h7/UvJaelIdxAfDnoMPbpDIqnwQ9B
         AiZA==
X-Forwarded-Encrypted: i=1; AL+hErEXHXJBarVDyM5ELoqZ94VOG5QsNXroWWU3isANkstzNhdEVBeQJ4eCwSU8e+BinYaEP012Eh7se2H5W6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR2hArzeKiNI0R7xt2PQt2eatN5iTwPUi2oozaaHsp6r7rndWT
	NHS2+0cX4UuC2z3SFNAIaWHzzqP8ZPQd0+CCvniIHLshzQsa1ZOlbTJ+
X-Gm-Gg: AZFdTZdJmTCQkoeSlScSY1JE+UihWXuavoLypZaFVf+NJvknADaltm+n6ZfKT7eyxDs
	2Z+a++wTjNLVeOj/Hlh+jraDRAgic9r59bv7wJFRuQKvcisxrcH7+/OmFvMhdX0JIrDUNt0JTVP
	BEmq3UZycf3o/XaTZj1pOtKUSHTQ6D+Vn5Dkv/pidV2XErbUWrmKClQMbGWipfREePcKm1v/st0
	2bff5eEVpM3gniv4kvfRqboIjlP37i1peXlDeGLffGuXhmLso2xtpwxXhhwjaZQNoW4+z1zGJ12
	fBlYU3Tu+uyTUYMuLITDsHK+HdwNh2XhSf3pSkwZv7nt2vkVT6X1hx37g7EKRjcn5bPNTWX//+U
	RUalQh5mCR17kWmt/NMZOK30l9+MYuA71osQThr1BKuHPUxfrSyJ93nnA3XHg2Q5/gI3qzKqXW3
	LFCmzG0psVVekDbckJo4+6cm3U6B+42xBQEaP55HyabWAgVIkJgsNi8ze89RjehPmNtEk800Y6z
	DPEGfZijqyVJylliIZ2jRzu4PXbOQR8pK1zim6rhBtbQisTfmG87T+4NZsQxX1/+iaPtVRiJ7by
	jkrhP126mNQuHf6zpWAf3USf7hZdT32M1n0ISIGjlutxBJaNwL0fH8LfGB3jqt40lHenShv6xRt
	mPX8WTpU3pvT+9bjyRx6Ro2g9SA0j22+ZGRWkxvBALw16As5wEoizjaWimWPnXHAlOnY92QI+Eq
	L+pjUrLWg=
X-Received: by 2002:a05:6000:4516:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4eee4aff738mr5278025f8f.54.1797784013294;
        Sun, 20 Dec 2026 08:26:53 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f19a929575d499d96d557f0.dip0.t-ipconnect.de. [2003:e3:7f19:a929:575d:499d:96d5:57f0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11138035f8f.48.2026.12.20.08.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:26:51 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org,
	jacek.lawrynowicz@linux.intel.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Javid Rzayev <javid.rzyv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] accel/ivpu: Add PCI shutdown callback
Date: Sun, 20 Dec 2026 17:26:44 +0100
Message-ID: <20261220162644.6857-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The driver has no shutdown callback so when system shuts down or reboots
NPU stays running and PCI core even wakes it first. So when NPU attached
in to VM, after virsh shutdown or a clean poweroff inside the VM, the
host's FLR on the NPU freezes the whole host.

Add a new PCI shutdown in ivpu_pm.c, same way like
ivpu_pm_reset_prepare_cb. First disabling PM recovery, setting
reset_pending, disabling runtime PM and taking reset_lock, which stays
held so no new jobs can be submitted after shutdown. Then if NPU is not
suspended, preparing for reset and doing shutdown. Current jobs are
aborted at the end, when NPU is already stopped.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
Changes in v2:
- Moved shutdown to ivpu_pm.c, based on ivpu_pm_reset_prepare_cb,
  after Sashiko AI review
- Take reset_lock and keep it held, so no new jobs after shutdown
- Disable recovery and runtime PM before stopping NPU
- Skip HW access if NPU is already suspended
- Abort jobs after NPU is stopped, same order as in recovery
- v1: https://lore.kernel.org/all/20261219011055.6522-1-javid.rzyv@gmail.com/

Tested on Arrow Lake NPU 8086:ad1d, host kernel 7.4-rc7, NPU passed
to a KVM guest. Guest kernel without this patch (base bc1673beace7)
hangs the host. With v2: alive 3 out of 3 (2 poweroff, 1 virsh
shutdown), with v1: alive 6 out of 6.

How to reproduce: in the guest run npuload (a small program that
opens /dev/accel/accel0 and creates buffers in a loop) followed by
poweroff right away.

 drivers/accel/ivpu/ivpu_drv.c |  1 +
 drivers/accel/ivpu/ivpu_pm.c  | 20 ++++++++++++++++++++
 drivers/accel/ivpu/ivpu_pm.h  |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..456d52b06944 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver = {
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_pm_shutdown_cb,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},
diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
index 9daecee4046e..51a0db5682c7 100644
--- a/drivers/accel/ivpu/ivpu_pm.c
+++ b/drivers/accel/ivpu/ivpu_pm.c
@@ -401,6 +401,26 @@ void ivpu_pm_reset_done_cb(struct pci_dev *pdev)
 	ivpu_dbg(vdev, PM, "Post-reset done.\n");
 }
 
+void ivpu_pm_shutdown_cb(struct pci_dev *pdev)
+{
+	struct ivpu_device *vdev = pci_get_drvdata(pdev);
+
+	disable_work_sync(&vdev->pm->recovery_work);
+	atomic_set(&vdev->pm->reset_pending, 1);
+	pm_runtime_disable(vdev->drm.dev);
+
+	down_write(&vdev->pm->reset_lock);
+	ivpu_stop_job_timeout_detection(vdev);
+
+	if (!pm_runtime_status_suspended(vdev->drm.dev)) {
+		ivpu_prepare_for_reset(vdev);
+		ivpu_shutdown(vdev);
+		pm_runtime_set_suspended(vdev->drm.dev);
+	}
+
+	ivpu_jobs_abort_all(vdev);
+}
+
 void ivpu_pm_init(struct ivpu_device *vdev)
 {
 	struct device *dev = vdev->drm.dev;
diff --git a/drivers/accel/ivpu/ivpu_pm.h b/drivers/accel/ivpu/ivpu_pm.h
index 2f07bb0b43be..32f437a4c13a 100644
--- a/drivers/accel/ivpu/ivpu_pm.h
+++ b/drivers/accel/ivpu/ivpu_pm.h
@@ -34,6 +34,7 @@ int ivpu_pm_runtime_resume_cb(struct device *dev);
 
 void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev);
 void ivpu_pm_reset_done_cb(struct pci_dev *pdev);
+void ivpu_pm_shutdown_cb(struct pci_dev *pdev);
 
 int __must_check ivpu_rpm_get(struct ivpu_device *vdev);
 void ivpu_rpm_put(struct ivpu_device *vdev);

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

