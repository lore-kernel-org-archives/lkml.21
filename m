Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110557;
	b=SgPuTSwA+eNsYRhTbx6ZXhyJBzyt2io9kaGZUC+3yLsmzsqjJC1sj0Fs8DpDHCETy0Fd
	 zoczr6U/Zlb1aAB9Gyedex9pHt8z+sF4v1XZibUeokX1je+6imBmBjP/5w2D5Y/NqD7Xl
	 8/nYZgVOS6ihRykW0QmqHJTLyaF6wOZUobs7vKvPOrPWKIz9hV/Rl3c14RcPIjNoHXF49
	 587LgMTVsw7W/JwNoNK0FS7iQrDKZh46lYgWnBLw2/J5+wpeoVtrp4bOb4Xe/ebOH54b6
	 855o3qqJpWy/TEY33hc5QNiuh6PXny7zXGUn9td2W54XS8nUI8RMwotMKMrpbAax6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110557;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:To:From:X-Mailer:
	 Message-Id:Content-Transfer-Encoding:X-Original-From:Subject:
	 Mime-Version:Content-Type:Cc:Date;
	bh=P2uO6AiRD5zZC03Diq4FHHdgdXJMMXGu9vRIb67sPtg=;
	b=4tqL9GIc0LjgGW0YrAkXlVofWGYuw8NHOFjEWUNh0fqbpOSQPl1+3NN+oCVtFPyMlZRS
	 7M78mQMQLgbrBHO0c15UVXAE9TdE1eOJVsgyffNUxZeuw4WV9YLLnfWFzB0RbjaKQjxD9
	 JfBLj91hhUHo9yGwehUJY6q3+5Cosi9T4/0Y8HvbR7+gbJFu6tQX39tbRaxXwiTiOw/rV
	 o5RELAssWrjYSq67/uohVAV8Fq6J67Ga3xS2QXvdMR1Me5dhM+mCgqtZJXlHB2iQJoPT9
	 AEWzs8uu8FlgbDo+bDOusMZEg4QB3zTEGyNrxswq9S0xYRzKKVBdcye2nM17s1KwC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WA9f6gw7;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAAE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WA9f6gw7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796110544; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=P2uO6AiRD5zZC03Diq4FHHdgdXJMMXGu9vRIb67sPtg=;
 b=WA9f6gw7D6G3FmmVmr19ZU/ibMRhA7nT24SI1+uNEMFxs1w01KfHMlx9CbGeSBR5sLCVJn
 HilrHfrJBySMIu+xZxe5Mbz+3+7uVu2YAhlFmu7XggEPuqfbMNhnkcZfcgoCLYV7BK8mGo
 oj2Z7hbnK540u37wQCUu1WV4qI2Gj1/VcWvbgLY62cwUFrmRsxX/XDmoUCqMbT8e0vQ0/a
 N3/+2ZCLMrxl0FFugGQhSV9fmJ3gFJisrd05LzfpqrdIblk8UC+YO/fLCmx7T/peBjHEz0
 MqaoAYzOHF3O7teo9eeCmFDGzkoLsor3BPY+axrl/3irTHpiiaLqLG3IAm+6Ww==
X-Lms-Return-Path: <lba+26b0e78ce+03cce0+vger.kernel.org+zhujia.zj@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Message-Id: <20261201073538.33788-1-zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Subject: [PATCH] jbd2: skip updating journal superblock on -ESHUTDOWN abort
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: <linux-ext4@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, "Zhang Yi" <yi.zhang@huaweicloud.com>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>, <stable@vger.kernel.org>
Date: Tue,  1 Dec 2026 15:35:38 +0800

Removing a block device with a mounted ext4 filesystem can trigger a
hung task (or hang indefinitely) in ext4_shutdown():

  EXT4-fs (nvme3n1p1): shut down requested (2)
  Aborting journal on device nvme3n1p1-8.
  INFO: task kworker/u456:2:885880 blocked for more than 122 seconds.
  Workqueue: kacpi_hotplug acpi_hotplug_work_fn
  Call Trace:
   __wait_on_buffer
   jbd2_write_superblock
   jbd2_journal_update_sb_errno
   jbd2_journal_abort
   ext4_force_shutdown
   ext4_shutdown
   fs_bdev_mark_dead
   bdev_mark_dead
   blk_report_disk_dead
   __del_gendisk
   del_gendisk
   nvme_ns_remove
   nvme_remove_namespaces
   nvme_remove
   pci_device_remove
   ...
   acpiphp_disable_and_eject_slot

Stalling here holds sb->s_umount, device_lock, and (on ACPI/PCI hotplug)
the ordered kacpi_hotplug workqueue and pci_rescan_remove_lock, blocking
teardown, umount, subsequent hotplug, and device_shutdown().

Commit fb7c02445c49 ("ext4: pass -ESHUTDOWN code to jbd2 layer") switched
shutdown aborts from 0 to -ESHUTDOWN so a racing error abort could be
cleared back to s_errno = 0, inadvertently causing an initial -ESHUTDOWN
abort to write 0 over an already-zero s_errno (and attempt writes on
read-only mounts or NOLOGFLUSH shutdowns).

Skip jbd2_journal_update_sb_errno() on the initial abort path when errno
is -ESHUTDOWN, leaving the existing JBD2_ABORT override path for racing
error aborts unchanged.

Fixes: fb7c02445c49 ("ext4: pass -ESHUTDOWN code to jbd2 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/jbd2/journal.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index eb8e944f1f9e6..866132fbcd8c9 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -2629,9 +2629,11 @@ void jbd2_journal_abort(journal_t *journal, int errno)
 
 	/*
 	 * Record errno to the journal super block, so that fsck and jbd2
-	 * layer could realise that a filesystem check is needed.
+	 * layer could realise that a filesystem check is needed.  Skip
+	 * -ESHUTDOWN since no error needs to be recorded on disk.
 	 */
-	jbd2_journal_update_sb_errno(journal);
+	if (errno != -ESHUTDOWN)
+		jbd2_journal_update_sb_errno(journal);
 	mutex_unlock(&journal->j_abort_mutex);
 }
 
-- 
2.39.5 (Apple Git-154)
