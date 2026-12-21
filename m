Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834149;
	b=tW9ise2mQFykYYA9gzuwhkOA4S8I6QdCloqs83PHw5Me9kbz/mrBx8W5MGplMr/VB+DE
	 jLpzY4z5oMrzK5sRLT5wKDRelWaT0L0XuczkFELViBhoI1rxUE8dTalQXKd/qltpgNb6L
	 kx0n7rq6UNMKXXkb0jCQocAXJR1APIIbjHSeQI7oOR2TdA12Eo47tkA45TLf73uZaPcLc
	 l+qbj2cjSq/wkrV1jZ7zd/10fwyila3JoQ7eZUklj1WQRlnSfJJiHqLEJt3zzjvjIwxQA
	 q4c113WRabptepSROoz8u6m4ByuQV2hCssvNHDQBRwYXGYKhLGqzY1up8o9horKrZ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K0tRoLI1MvQnQ2SLpjXANhSaJKUv8GcuocWgLC56u8=;
	b=Rt/6eR15prFxTCQkNyft790NGmhUD6VQpMDA3stFNArXhzVW7qV7/OCShPhqOIVdPLdP
	 DQNo/p45dUVP+YonKViHW6LxL2PLNCRAJzTca7X1B+9398/QXe+LbInRPKXcuYfgGy8gS
	 Pxwfuvp1Up9KXJxBCN+mn7xCjG3PoxUZ3ojsCXqs1UPMOlKujnNaFQXXFngf/JQpjP14B
	 qw7zA+a8AaFdxAN51+Q8+WpY4NL3A3EF71Ga1bPS1G9+NjDaeiytS6nH4D+VIZshFj9z1
	 mBvAFXvLdlcbKNC25aqPbdVp9VEG2v886nTPp5C3mSEXX6eUodwfl9PNDhX5CiQJAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJNQtKQk;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E0F606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E0F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJNQtKQk
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29059075e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834146; x=1798438946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K0tRoLI1MvQnQ2SLpjXANhSaJKUv8GcuocWgLC56u8=;
        b=CJNQtKQk8gmfBlGW+S3FfJDYgPTp/626GtUh6zlOdjJjg0P/WkVzO5Wzch6euPNpJ/
         ZtLy1oPumrXNHVtm/l5Z2WpDJDpNiyILkzB4M05mkIokdHeKrCJXE2gjowNC5ctwI4Sr
         3dlNtbWta4F4oaFst51nDZu7+nrVJJaudaeDduHAe+MvSOUKmO3FiNIEUJtLu8xNNvOT
         oZYgsxciJTij1ZWfTj04t6YDcNqGtVgOdbNgGRar1ZPdyz71xojknGIsCGOtF/O7G4E9
         LPpowEv756MruQAABlmnTqDHeUkhg73SMRFRtRwpbkakcxIfiHA3EeL6WZLebfxHKbVW
         /Bng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834146; x=1798438946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K0tRoLI1MvQnQ2SLpjXANhSaJKUv8GcuocWgLC56u8=;
        b=CKjU+YEqRwN400gsQ/e0B0rL+PAdJ6gpOXSjzfGGwgVJbRf0SiyXInkvi2fcylpVEB
         +fyWzQVXVkDoX84td4XMFcd1NA6sYG34g19ZIhAoMqopsaIu4tdO3GOpU10XNfwyAlkQ
         NhmTljs0uqENgmvFtAyN6MgNgE+hqIfAfanhZG0RYnYXO0RMZMo1vfhnD0gCpebBFHGL
         Z/N669ngjM5IsmmKpBUcTKKAOdTTmAYK6H+PdxJO0ZNmha0UWDsyLJ9EpI6kjxA4V8Kd
         PrsE3F71LIhfw2akXLr1HIOSs+ZZlRKy5517AYlc1EbcaJEiP+ipk3thtjDEPpjHEFjY
         Hr5Q==
X-Forwarded-Encrypted: i=1; AL+hErHFGDqJ/2ODKgH1kKroFfR+N5PRKfqrCddPyTia9u0AIwkK1QYrxvWd71TEVjFlkGRutp4QvpzQpO77LuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XolHCH6II2knhBPgLXAy5phdpAOcTU0ZGgaPYgfECuAT40sV
	CYED+QUFUCmvy5HpLQf09LQoylezg85sP2edJVs1OjE5PD601SITk0J9
X-Gm-Gg: AZFdTZfcIUEkppjKHUCDgTvxExkVpRw3LGNgTZH9A5quUFvZgr4awb+675l8tov78F6
	Ob26KN9b3OeUA3Kpz082xxE5sY9kq5N468j3X4RZ0R0UqObyotEzUnFizlLyIek6qVyLCyF2Rw0
	SZRoe/KFGju8itNC1fbjmd20BTq+RHsSN475ToBN2MYFM9jXh969e9pmwCFfhL+fy0ilGn1mTrc
	BduPVCVHpRqJgdaauaR/eq80cZX34I5r2nfrQe4wRW1PJ7JMkx7+O7vme2KOYSGnmT6/qWVjKRx
	wKSNUWQbdDG4RY7XSocwSlWAPZuCh5zuoxHfBtCMfSZ1EaMhEvFilEdAT2A5RPhQ6gpHpvf5HuC
	/vLBVXuFTDskk4bAyzCTkMVH37JdNCP3Qxh4sU4r1U4f4SLM4e6bSXAADUDo0ZkTg6d3Ag7YsOU
	jYDlYpaBJnXEPN1nPak1ywnqBxhibsx8NPmWGyuoqwAb6ZRjCLHHa8GHR2DjTD8HTBPT39SFL1v
	t9RFqJrAN0dkrQjXgZQDLxdg2jCBxURKhVT0PIDb5qiCoGikCNn4YnS2qW74k5bKL9EQB1FqKNZ
	5AXTm8oigqnqXcW5IsoCA7dIgvXDwySEhK+0FyBAIvHI+MZSPCOuUMSE5P90P8J9YltrNh8c3fJ
	P0nayPutUS9Wr64bqtplbZfCxvdHKj1aXhceRLzar3mKFOP5cgFFLhDtuZ6jqvw==
X-Received: by 2002:a05:600c:4e91:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdc114f46amr32410275e9.16.1797834146477;
        Sun, 20 Dec 2026 22:22:26 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:26 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 3/3] nvme-pci: add a quirk to skip the shutdown before a hibernation restore
Date: Mon, 21 Dec 2026 06:22:03 +0000
Message-ID: <20261221062203.33513-4-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The boot kernel freezes devices before it jumps to the hibernation
image, and nvme_simple_suspend() requests a normal controller shutdown
there. On a Surface Pro 11 (X1E80100, WD SN740) the platform then reset
itself a few milliseconds later in about one restore out of four, and
the machine cold booted instead of resuming.

Add NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE and set it for that drive on
that machine. With it the controller is only disabled before a restore;
the image kernel resets it anyway. The queues are restarted afterwards
so that an entered request fails instead of blocking CPU offlining.
Freeze and poweroff while creating the image still shut it down.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    v2, after the Sashiko review:
    - quirk for the SN740 on the Surface Pro 11 instead of all controllers
    - restart the queues after the disable
    - notifier under CONFIG_PM_SLEEP
    
    Why the shutdown notification ends in a platform reset is not
    understood: the PMIC logs a PS_HOLD hard reset with no fault. The same
    shutdown in .freeze while creating the image has not failed.
    
    Not handled:
    - test_resume does not send PM_RESTORE_PREPARE. It did not fail there
      (0 of 16 unpatched).
    - snapshot_open() does not send PM_POST_RESTORE if
      create_basic_memory_bitmaps() fails; the flag then stays set.
    - after a failed restore the reset work does not see NVME_CC_SHN_NORMAL.
    
    The drive counts each restore as an unsafe shutdown: SMART
    unsafe_shutdowns +1 per restore, sometimes +2 (7 of 29 test cycles,
    2 of 5 normal hibernations), also with v1. The second one is not
    explained.
    
    Tested on a Surface Pro 11, 7.3.9 based kernel, hibernate + restore
    cycles, failure = spontaneous reset during restore:
    - unpatched: 16 of 69
    - shutdown skipped from a kprobe, same boot kernel: 0 of 44
    - v1: 0 of 29
    - this series as a backport: 0 of 29
    Compile tested only on linux-next (W=1, with and without
    CONFIG_PM_SLEEP).

 drivers/nvme/host/nvme.h |  8 ++++
 drivers/nvme/host/pci.c  | 84 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 90 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 0234730d61dc..02462d8b0965 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -203,6 +203,12 @@ enum nvme_quirks {
 	 * The controller fetches 512 bytes for the 256 byte APST table
 	 */
 	NVME_QUIRK_APST_BUF_512			= (1 << 25),
+
+	/*
+	 * Do not request a normal shutdown when the boot kernel hands the
+	 * controller over to a hibernation image.
+	 */
+	NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE	= (1 << 26),
 };
 
 static inline char *nvme_quirk_name(enum nvme_quirks q)
@@ -260,6 +266,8 @@ static inline char *nvme_quirk_name(enum nvme_quirks q)
 		return "no_fua";
 	case NVME_QUIRK_APST_BUF_512:
 		return "apst_buf_512";
+	case NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE:
+		return "no_shutdown_before_restore";
 	}
 
 	return "unknown";
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 3fb4fe7a59db..4e6d16514c9a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3922,6 +3922,16 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 		    dmi_match(DMI_BOARD_NAME, "PH4PRX1_PH6PRX1") ||
 		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71"))
 			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
+	} else if (pdev->vendor == 0x15b7 && pdev->device == 0x5015) {
+		/*
+		 * On the Surface Pro 11 the platform resets itself in about
+		 * one hibernation restore out of four, a few milliseconds
+		 * after the boot kernel shuts a WD SN740 down.
+		 */
+		if (dmi_match(DMI_SYS_VENDOR, "Microsoft Corporation") &&
+		    dmi_match(DMI_PRODUCT_NAME,
+			      "Microsoft Surface Pro, 11th Edition"))
+			return NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE;
 	}
 
 	/*
@@ -4300,15 +4310,56 @@ static int nvme_suspend(struct device *dev)
 	return ret;
 }
 
+/*
+ * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
+ * kernel quiesces devices before jumping to the hibernation image.
+ */
+static bool nvme_pm_restoring;
+
+static int nvme_pm_notify(struct notifier_block *nb, unsigned long event,
+			  void *unused)
+{
+	if (event == PM_RESTORE_PREPARE)
+		nvme_pm_restoring = true;
+	else if (event == PM_POST_RESTORE)
+		nvme_pm_restoring = false;
+	return NOTIFY_OK;
+}
+
+static struct notifier_block nvme_pm_nb = {
+	.notifier_call = nvme_pm_notify,
+};
+
 static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
+	bool shutdown = true;
 	int ret;
 
-	ret = nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Before a restore the controller is handed over to the image kernel
+	 * within milliseconds and nothing is mounted: only disable it.
+	 */
+	if (nvme_pm_restoring &&
+	    (ndev->ctrl.quirks & NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE))
+		shutdown = false;
+
+	ret = nvme_disable_prepare_reset(ndev, shutdown);
 	if (ret)
 		return ret;
 
+	if (!shutdown) {
+		/*
+		 * No reset follows to restart the queues: let entered
+		 * requests fail, as a shutdown does.
+		 */
+		mutex_lock(&ndev->shutdown_lock);
+		nvme_unquiesce_io_queues(&ndev->ctrl);
+		if (ndev->ctrl.admin_q && !blk_queue_dying(ndev->ctrl.admin_q))
+			nvme_unquiesce_admin_queue(&ndev->ctrl);
+		mutex_unlock(&ndev->shutdown_lock);
+	}
+
 	/*
 	 * Free the host memory buffer, which the disabled controller no
 	 * longer uses. Otherwise it is saved in the hibernation image and
@@ -4338,6 +4389,25 @@ static const struct dev_pm_ops nvme_dev_pm_ops = {
 	.poweroff	= nvme_simple_suspend,
 	.restore	= nvme_simple_resume,
 };
+
+static int nvme_register_pm_notifier(void)
+{
+	return register_pm_notifier(&nvme_pm_nb);
+}
+
+static void nvme_unregister_pm_notifier(void)
+{
+	unregister_pm_notifier(&nvme_pm_nb);
+}
+#else
+static inline int nvme_register_pm_notifier(void)
+{
+	return 0;
+}
+
+static inline void nvme_unregister_pm_notifier(void)
+{
+}
 #endif /* CONFIG_PM_SLEEP */
 
 static pci_ers_result_t nvme_error_detected(struct pci_dev *pdev,
@@ -4622,17 +4692,27 @@ static struct pci_driver nvme_driver = {
 
 static int __init nvme_init(void)
 {
+	int ret;
+
 	BUILD_BUG_ON(sizeof(struct nvme_create_cq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_create_sq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_delete_queue) != 64);
 	BUILD_BUG_ON(IRQ_AFFINITY_MAX_SETS < 2);
 
-	return pci_register_driver(&nvme_driver);
+	ret = nvme_register_pm_notifier();
+	if (ret)
+		return ret;
+
+	ret = pci_register_driver(&nvme_driver);
+	if (ret)
+		nvme_unregister_pm_notifier();
+	return ret;
 }
 
 static void __exit nvme_exit(void)
 {
 	pci_unregister_driver(&nvme_driver);
+	nvme_unregister_pm_notifier();
 	flush_workqueue(nvme_wq);
 	kfree(nvme_pci_quirk_list);
 }
-- 
2.43.0

