Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577763;
	b=w/EFpeHS+1dTxkrChWsH2tiRhcewmrDcSZjVvpJIn1MSQLZX9Py01htedQS1wogmFxyT
	 QeRki3q/UvehOhW4rP3ybEg12CIHgcYQQ3PuK02KVFd6O/x1pQZxlQ3tV8aNU6R8F8X5+
	 I2iL65xdojyvdQZBya3AM0qvhek84gIlOhiDfdYkfju6da7YOtEHSYXQkP7J1k9qPXGO9
	 boBJahgKL0DvzhpN9ZniwTLXNnLpXUEhUlAhQMHOd+O8VvpfS9qAxfBMSj1ZWRtZXbUhH
	 o3xrDsxvIn/ZEHJi4NTMSBMQHkl5zF/qZ3ntOePekDOJ+H/AjxD4qN1PGc3jsrYPgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=whKMR9vhNULCeRfdOIS8b6Ilwbz6lNDDnzHYwfdc09U=;
	b=Np8I52Sy9lHI7qlyvqnAjLWYZas5ZXezlJ7sgb48Pibo25lN2twK11Okl61fLHQScb0c
	 Bd64v2BRtO9OD6aIkZdTuT/ShLs/ILyOHsmp+KyFCrSjq6KF9BuqWq9fgwyzuAb8LhqIj
	 MlTcKubYlxe07pxQRBne0qP78d7sv/WGnbyFD39KRlcVb140NcInXvgBDfvELnJJsd0dJ
	 yzEo9RR/XDVdaC/ckfbLVOqfMhnrrRXYj4/M6gKXYxAlgV1uHc8+J6YdJPJQnQV6uaucl
	 xPkIsRmH8dZ++ltDzKRYIXsDXKD1YZ8uz9UOG7ZIeRoCr4Ca20n0P63Frdi42T9x9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PdYCag9K;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A540B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A540B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PdYCag9K
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5b37993ecso9779362c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577762; x=1797182562; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=whKMR9vhNULCeRfdOIS8b6Ilwbz6lNDDnzHYwfdc09U=;
        b=PdYCag9KFlxZATy0Qhw5bbEEQq1Ehj4BPkBIHyazgg7ip/oa8WSJfvw4jtjHl012FP
         ImyQceyZC67qbvVyj9yaztkupUcwlkUdoAth9ruIQR/ZoVCk1+leO8daAdhYUq7r/5wK
         Lj81GLSFSHX9SHuTWRhWCMoMZ+EwIdUFsWFFGQzjFTTIRRVHc3dxk6+lJG07+JD3wpFS
         l822sjiOuvscpy3ocnBG1/tP8QKrto50Yc/rpJIIdzgvSZCpsKhhUE92wyb0L6Xyqzut
         jtlkit6CrgLdngzzYxasLHR60YVhADU6VfucAki80e5lT1uZfjf/WGytwkhRT7v5B+g4
         AgWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577762; x=1797182562;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=whKMR9vhNULCeRfdOIS8b6Ilwbz6lNDDnzHYwfdc09U=;
        b=f9eOEFqwTshHI1qAR7quyjby9QpWELpF5GAtV/L5GSAOCK6eyHAch3Ks47u8x/jRHj
         pDsNk1eFYoVFNUEki31lfFws7FDEtE+J6jkoqThSZ5JkmHISErW/PkeNpYlFY1kP+LQd
         YWR+IjqBPPHi3sLJQqkX/uKXC1PE6lKd2fYX/PJ1unpP002apvcgrGUW97n4DfVH+SDr
         kZ7vHf6Iw1HoY0rZ4wSBdnAIsLtJzGB38a0pQ9I6Ycy/Ir37jwd8zRiGenq3OhKQFs4l
         8DHV6GaQSLUODx2AB5+7Lrrmt0FIVARSjQuLaMviBBB2d/FzJAaaiPeFNzBILqFL1XLs
         3qKA==
X-Forwarded-Encrypted: i=1; AL+hErG4SIvQFIzSo9QnaWX78YPY1raHXqmO2mJcJi6AhOP9ck2zwHyUnEmCkV2YbZMFaEibcv/fnyiuXiDpOPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5acix9VY/MsA0vfv4/MtelT5RrS5fInneZro+DMz8XppB3ceV
	L68/3tAi3vk+0PHmnXKYYvW/3YeAOna2pp2PhajmZQaU3RMdSpDbjhcb3zB8GMhuBtElg7QCeuN
	bAGhGMWok+Q==
X-Received: from dyay16.prod.google.com ([2002:a05:693c:62d0:b0:387:429e:8e56])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d84:b0:386:b089:3520
 with SMTP id 5a478bee46e88-38752199c64mr11487881eec.19.1796577761438; Sun, 06
 Dec 2026 09:22:41 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:33 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172233.3911444-1-irogers@google.com>
Subject: [PATCH] IB/usnic: Wait for qp_grp kobject release on remove
From: Ian Rogers <irogers@google.com>
To: Nelson Escobar <neescoba@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

struct usnic_ib_qp_grp embeds a struct kobject whose usnic_ib_qpn_type
lacked a .release callback. During teardown usnic_ib_destroy_qp() calls
usnic_ib_sysfs_qpn_remove() -> kobject_put(&qp_grp->kobj) and RDMA core
immediately frees qp_grp without waiting for final kobject cleanup,
causing a use-after-free if a sysfs reference is held or under
CONFIG_DEBUG_KOBJECT_RELEASE=y. In addition, if kobject_init_and_add()
failed in usnic_ib_sysfs_qpn_add(), qp_grp->kobj was not put and
usnic_ib_sysfs_qpn_remove() would later put it unconditionally.

Add a completion-based release callback to usnic_ib_qpn_type, put and
wait on kobject_init_and_add() failure, and guard
usnic_ib_sysfs_qpn_remove() with state_in_sysfs before calling
kobject_del(), kobject_put(), and wait_for_completion(). Although
usnic_ib_qp_grp_destroy() holds the vf->lock mutex, neither
context_show() nor summary_show() acquires vf->lock, so waiting for
release cannot deadlock.

Fixes: e3cf00d0a87f ("IB/usnic: Add Cisco VIC low-level hardware driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.h |  2 ++
 drivers/infiniband/hw/usnic/usnic_ib_sysfs.c  | 24 +++++++++++++------
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.h b/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.h
index 62e732be6736..baba2bb99986 100644
--- a/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.h
+++ b/drivers/infiniband/hw/usnic/usnic_ib_qp_grp.h
@@ -34,6 +34,7 @@
 #ifndef USNIC_IB_QP_GRP_H_
 #define USNIC_IB_QP_GRP_H_
 
+#include <linux/completion.h>
 #include <linux/debugfs.h>
 #include <rdma/ib_verbs.h>
 
@@ -63,6 +64,7 @@ struct usnic_ib_qp_grp {
 	spinlock_t				lock;
 
 	struct kobject				kobj;
+	struct completion			kobj_unregister;
 };
 
 struct usnic_ib_qp_grp_flow {
diff --git a/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c b/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c
index f6946524a562..815922e0af56 100644
--- a/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c
+++ b/drivers/infiniband/hw/usnic/usnic_ib_sysfs.c
@@ -244,14 +244,16 @@ static struct attribute *usnic_ib_qpn_default_attrs[] = {
 };
 ATTRIBUTE_GROUPS(usnic_ib_qpn_default);
 
+static void usnic_ib_qpn_release(struct kobject *kobj)
+{
+	struct usnic_ib_qp_grp *qp_grp;
+
+	qp_grp = container_of(kobj, struct usnic_ib_qp_grp, kobj);
+	complete(&qp_grp->kobj_unregister);
+}
+
 static struct kobj_type usnic_ib_qpn_type = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix):
-	 * usnic_ib_destroy_qp() calls kobject_put(&qp_grp->kobj) via
-	 * usnic_ib_sysfs_qpn_remove() and RDMA core immediately frees qp_grp
-	 * without waiting for final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = usnic_ib_qpn_release,
 	.sysfs_ops = &usnic_ib_qpn_sysfs_ops,
 	.default_groups = usnic_ib_qpn_default_groups,
 };
@@ -282,10 +284,13 @@ void usnic_ib_sysfs_qpn_add(struct usnic_ib_qp_grp *qp_grp)
 
 	us_ibdev = qp_grp->vf->pf;
 
+	init_completion(&qp_grp->kobj_unregister);
 	err = kobject_init_and_add(&qp_grp->kobj, &usnic_ib_qpn_type,
 			kobject_get(us_ibdev->qpn_kobj),
 			"%d", qp_grp->grp_id);
 	if (err) {
+		kobject_put(&qp_grp->kobj);
+		wait_for_completion(&qp_grp->kobj_unregister);
 		kobject_put(us_ibdev->qpn_kobj);
 		return;
 	}
@@ -295,8 +300,13 @@ void usnic_ib_sysfs_qpn_remove(struct usnic_ib_qp_grp *qp_grp)
 {
 	struct usnic_ib_dev *us_ibdev;
 
+	if (!qp_grp->kobj.state_in_sysfs)
+		return;
+
 	us_ibdev = qp_grp->vf->pf;
 
+	kobject_del(&qp_grp->kobj);
 	kobject_put(&qp_grp->kobj);
+	wait_for_completion(&qp_grp->kobj_unregister);
 	kobject_put(us_ibdev->qpn_kobj);
 }

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
prerequisite-patch-id: dd14276baa6d3a7d32438adbcf5c4e4b750911c6
prerequisite-patch-id: a49888d5ad816edb2081746af3e4fdaa642f819f
prerequisite-patch-id: e3f207b10ba4584add241557597d6105c6c851a6
prerequisite-patch-id: f1720b5d072379ec2605eefbb78ff28e20e3ad72
-- 
2.56.1.915.g69d5ec7298-goog

