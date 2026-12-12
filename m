Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046948;
	b=Ve2i/18LEdq80ynxGvsEyaHwNQst91YjiJ4etqCNdlmGctH/OCARHWjiTeCoV702pkKw
	 /ozJ+4yTp4xEJweu2Ty08uoyw2euNok1ygTlrDXJjRw4x/BJTWc/XxkGkPJ7CXkkaD0vO
	 wpCwAizD7PxKc3od+3XowxLN+vwI/jRifbP7OdWTGCvTY0IwtxStWKuCG9F2/G4Q0wc0s
	 8jezuXsyKUqHbJHeceZQU5MUL1f3imYhms3XWH8BdfvZZlze5O7hH5XHj8OXp1gpJ8FO0
	 mqAD1b1s/nXeqYObiBi5o4WORePVwfbk8D/Ec9VhWStzu2oh1Oi7m5fkoz32ixZmQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046948;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=c6gJf/3PAbsVEDaYgM5xjgESevVS6FquXujtk8Ij+9c=;
	b=Xep3f9hDZrKNANM+DZtLMslqifbcQ62OEOXzvTJIYnhYJiOqgbbO8UDWD74j9SO1o7oR
	 rSxPF7Hr6vgPSV9p+GMplcjeEn0zVh8+u90ZnGcefSe0D5GQRlDHqnxXrvEzDp3E1/F+b
	 DweIZlwVS+IpcgyI7rrfLgVD6lq0LQrZ0JXu1zc+f6Z6Wj0vvKVLCKz8vNLPed6AN7CKb
	 QeJWhD6TbJ/x8Mj6FuALItCI7+qZWJLRSb0bmznlUdGzNIn2KOrd9U67csRFU/pk1IVx1
	 BSCqKwJNMODJtiZKF+jSmqUTGi6nwLYSNif1cyMpKBmiPTM83tQjeRwba8qNJ2Vmpew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bnmxG5RT;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E01606A31A;
	Sat, 12 Dec 2026 03:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bnmxG5RT
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9635f2;
	Sat, 12 Dec 2026 11:42:23 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Stanislav Yakovlev <stas.yakovlev@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: ipw2200: fix divide error when reading cmd_log
Date: Sat, 12 Dec 2026 11:42:21 +0800
Message-ID: <20261212034222.2876911-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26858403403a1kunmc24804f710043d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHx8ZVk1LS0NNTx5CHhhOSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bnmxG5RTAKf8Vu1aU+YIri1rVTZzuBg5JPzY8vIMvRUC7oeNSEzdHpl6a4ejSy9+669q++wyKvPyUWp7BPOSRD9axC0XLDuHZywBAxe5j+nhJITRpmfOCWOE2QuFzy3DR5/UK+1vClEX0wAd0kT08wIaDqosTjUIIJMKtVrV4kQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=c6gJf/3PAbsVEDaYgM5xjgESevVS6FquXujtk8Ij+9c=;
	h=date:mime-version:subject:message-id:from;

ipw_pci_probe() creates the ipw sysfs attribute group, which includes
the read-only cmd_log file, before ipw_up() allocates the command log:
sysfs_create_group() is at drivers/net/wireless/intel/ipw2x00/ipw2200.c
:11669 and the allocation in ipw_up() is at :11130.  ipw_priv comes
from alloc_libipw() and is zeroed, so from the moment cmd_log appears
until the assignment at :11136, priv->cmdlog_len is 0.

cmd_log_show() only checks the pointer at :1330 and then uses
priv->cmdlog_len as a divisor at :1332 and :1334.  A read of the file
that lands after priv->cmdlog has been stored at :11130 but before
priv->cmdlog_len is stored at :11136 takes the modulo by zero: the idivl
raises #DE in kernel mode and the reading task is killed by the Oops
(the trace below came through sendfile and splice).  This needs the
cmdlog module parameter to be non-zero, so the window only exists when
the driver is loaded with cmdlog=N, and it is only the span of the two
adjacent stores, a few instructions of the probe.  The code is identical
in v7.4-rc6 and v7.3.8.

Trace from the driver built from the unmodified v7.3 source on a v7.3
kernel with KASAN and lockdep, with a kprobe holding ipw_up() between
the two stores for 5 s:

 Oops: divide error: 0000 [#1] SMP KASAN NOPTI
 RIP: 0010:cmd_log_show+0x88/0x2b0 [ipw2200]
 Call Trace:
  <TASK>
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  splice_direct_to_actor+0x198/0x470
  do_splice_direct+0xe8/0x160
  do_sendfile+0x5a2/0x670
  __x64_sys_sendfile64+0x142/0x160
  </TASK>

The two stores are also published without ordering, so on a weakly
ordered kernel a reader can observe the pointer before the length even
after both assignments have run.

Store cmdlog_len before publishing cmdlog, and publish the pointer with
smp_store_release() so that a reader which sees it also sees the length.
Read the pointer with smp_load_acquire() in cmd_log_show().  The
allocation result goes to a local variable first, so a failed
allocation still returns -ENOMEM and leaves both fields at their zero
values; the failure paths are unchanged.

Fixes: f6c5cb7c6f8a ("Added cmdlog in non-debug systems.")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/wireless/intel/ipw2x00/ipw2200.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
ipw2200 built from the unmodified v7.3 source and bound to the guest's
e1000 PCI device via driver_override, loaded with cmdlog=3000.  A test
module held ipw_up() at an instruction offset between the two stores for
5 s; a read of /sys/bus/pci/devices/.../cmd_log in that window produced
"Oops: divide error" at cmd_log_show+0x88 (idivl on cmdlog_len == 0) in
3/3 runs, with the reading task killed.  With this patch applied the same
run did 500+ reads across the held window with no Oops in 1/1 run.  The
modified driver builds with no warnings at default and with W=1;
checkpatch --strict is clean.  On master b3b75d4f18c4 the patch applies
and checkpatch is clean; the driver was not built for master.

A reproducer is available privately on request.

diff --git a/drivers/net/wireless/intel/ipw2x00/ipw2200.c b/drivers/net/wireless/intel/ipw2x00/ipw2200.c
index 8249d493ee22..58608bb732e8 100644
--- a/drivers/net/wireless/intel/ipw2x00/ipw2200.c
+++ b/drivers/net/wireless/intel/ipw2x00/ipw2200.c
@@ -1327,7 +1327,7 @@ static ssize_t cmd_log_show(struct device *d,
 {
 	struct ipw_priv *priv = dev_get_drvdata(d);
 	u32 len = 0, i;
-	if (!priv->cmdlog)
+	if (!smp_load_acquire(&priv->cmdlog)) /* pairs with the store in ipw_up() */
 		return 0;
 	for (i = (priv->cmdlog_pos + 1) % priv->cmdlog_len;
 	     (i != priv->cmdlog_pos) && (len < PAGE_SIZE);
@@ -11127,14 +11127,16 @@ static int ipw_up(struct ipw_priv *priv)
 		return -EIO;
 
 	if (cmdlog && !priv->cmdlog) {
-		priv->cmdlog = kzalloc_objs(*priv->cmdlog, cmdlog);
-		if (priv->cmdlog == NULL) {
+		struct ipw_cmd_log *log;
+
+		log = kzalloc_objs(*priv->cmdlog, cmdlog);
+		if (!log) {
 			IPW_ERROR("Error allocating %d command log entries.\n",
 				  cmdlog);
 			return -ENOMEM;
-		} else {
-			priv->cmdlog_len = cmdlog;
 		}
+		priv->cmdlog_len = cmdlog; /* publish the length before the pointer */
+		smp_store_release(&priv->cmdlog, log);
 	}
 
 	for (i = 0; i < MAX_HW_RESTARTS; i++) {
