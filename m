Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945085;
	b=M+D/uusNJ6+EfKjSrovGzrbfxo9RJamlSGrCrpGaAo/rr0HxpSeNZJtT6+iE7VT1W9v4
	 mhCvv1eIJQQQgjdQMSdFEbYAplSyKQo9wZ0efM8xWsRJsLCIJJ0YuyMRxPITCw3b9iYp/
	 NBtRdtu9PieZQMQMS7J8f7i+NLpShoLCzDRBuRMVwSqU/YqRPGjbXkcsIpAVfjp4z0RYb
	 +Qh3RS3NQWjtqZyaj8vUt1seKieFKkqqUfqIig4jUk6ls0072J345DVattT9rMJiNPvan
	 9T73U01dDyaGd7lkzVm3MzcfLYvoHlMd6z6/WMDnKOwPe0si370w7OSp6uV4arxSDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=48U7AmFQ4l7mw7RT+o4LOBdVp+JhIl/Pf3u16xxiAPE=;
	b=260zwW3dAVHIYyd11IJnWG6r8zXZoIzHd/ZwTI1ARqMFFSfy+y6ykCkObMA0v/RrVSPq
	 oGUN1NMwhjGT9LJ9G0rd280BZwzXSMnfTyH1dTA2QJEYmnzA7LPya5dHGw6hQGhyFcIj3
	 C3Dfttr+yhDcyeXRYjrxQFx3gnBKr1A9IgCnBDIrLsml3Xo7wytWNFuYzU3CCqo86+cDl
	 JWKYRj7KWQLD3VSSdbigUL74uv1gBFHhv4tY6xf3aq+xy7f0hw9m/gyTER3JgoiYFDEkO
	 v7H3vpBhmlp5RfTu43K7SLmK+eKLHLr0A/FNXt2c8yODKqXk8papk5JSDZ7MM4x026Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6J91BRH;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403C2606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6J91BRH
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so471710a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945084; x=1798549884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48U7AmFQ4l7mw7RT+o4LOBdVp+JhIl/Pf3u16xxiAPE=;
        b=p6J91BRHKmT4y4t8mg5Gt4pvJjCMc1hEemnynp8e3UOJ9prGcJw84URK2enhSN0gRe
         yMAII1bbPXem8n2xYXuZtyL0zGrokDHB+6YfzZk04LNw6DY8WEnY3wIrl9TfKNuJmqQz
         NbTpwToXNLsKoCLwrMF36rMb5E0lSOF5N7pABuiZlwdzmYRUKb4R35YhtjNdP3w9fRVg
         0LpbCyRq/V1vTbbYNFh6STPDirB+uFqCLXaIHzLZyBfukWZqy0DmFmKpvu5esUelGsc9
         kmV84E5q4ectdWB+Qtqs5xeO2kdLt+lecIKBK9ZfK93xd1kiEXBtBiDuaC0YJ2/UlXXl
         It0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945084; x=1798549884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48U7AmFQ4l7mw7RT+o4LOBdVp+JhIl/Pf3u16xxiAPE=;
        b=wCHKVvbQj9aH+Hylh3O/SUML0Wk4vCXTP3b9DvHSCkbbNSPsI1UlL5D2cIX47WgvxD
         rkRAIB41PVi0dngL65RCcqNz0Bj6IPOZLvzr5bwB3LLs60xKEHltDlPUb0DVsxykMso+
         N6bNgFG6//qOS+7soPb6L6aFxQglhMvFN/pnkwSq2QStuSODTAvMI0X58JkcFO+u9hPM
         q2ZZvz6T/XK6VXVVD0FI0YlbGAmDWHz7LZYSYVaxy8BXn4WmU/fqo7PsR5c2wkZsJzAq
         KqpikQtCWtIRgIr1x6ztQ3U5DlBMbMeH6I/DUEv0/6uAV6hlT8IsF8yie856cOy0gO7v
         8S8w==
X-Forwarded-Encrypted: i=1; AL+hErE1erdNZvLbTtrNiOSzaOsQuu7e/Cm3fcAJOsmxE523+oBBsCc2T16dcvK9hbjnEOymJyTfTr2oJz58yew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSpH7SNezwhry6YUhJFbrKw7g4qTiBDdK2P2dKMuov86G+qxxM
	Jg39RPwBScv1Y4kPA2qYOczkFcJin9Ak+jPgdTaDkPv5PODlrHZIdBE=
X-Gm-Gg: AZFdTZfWpWtro84l6yMhdFxh/0VgrC6ap0PjjIFlcPgCgAuw9DqIvuon4f3DsEvK6uj
	qtBBi313uDXmwCD1jNSx4anG+BfZpi2qL9CpF/tOY02Q9LHxTcrn8RFPbL8KlXjD0YU91h7wpaC
	OMXr//SnhG1seOLODkRPk+sLWAnIbKudk/rusR164pj/a21DWMHnz1v/58eFwKgZnApL54hyVHm
	YhOU0Er4tabGVsv50sQjxTgL9vrYMQyDyvS6a6Trq8JeFS0s5fVXnhqzyvhLMCsSFPaPK44ITAa
	/6pFGOMqUQV13Wyx+5zMZUiC9YyFfoWAVJR+DdlcEjG6411RL2V9ukhDQH/cRU+H9mdGO51XPRa
	njsriD5pZYWvgUVbmqr6kuxCD0ew8wuqzd5KwCbQBWQUYVMNdJyg1QIeEh25ZoAqjNdzjn6X0+e
	WJkAk5xYqRmyUzfPxPz8FuqlYh+DytDyjlvMGLi5v84+Kwc/mZjozHO86R273ZhyLeuoY/7c5VJ
	mqtx5lPO6U5emdaFEc+DE3FbBXvQrKUuiwzCVai9Eeng7A1IQCKMzgNrwVfAlnVTmTJo09xxMLt
	EoBF99xEWYU9Dp02voQ6yOwXOmrAn/Pk4X+8BOxgVFOF1Q8jTE+/9IFtMspL7NbghiTLsdouNfo
	LQKqFIzj1KVUyzA==
X-Received: by 2002:a17:90a:cf01:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3bbbb49107amr1220582a91.12.1797945084446;
        Tue, 22 Dec 2026 05:11:24 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm7839842a91.4.2026.12.22.05.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Kashyap Desai <kashyap.desai@broadcom.com>,
	Sumit Saxena <sumit.saxena@broadcom.com>,
	Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	megaraidlinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: megaraid_sas: Do not release host resources when resume fails
Date: Tue, 22 Dec 2026 21:11:17 +0800
Message-ID: <rc-900-20261212-vc-371-8a80dea2ddbc@gmail.com>
X-Mailer: git-send-email 2.50.1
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

megasas_resume() takes no reference on the Scsi_Host, but its
fail_init_mfi unwind puts the host that megasas_probe_one() registered
and frees the controller memory and, after an IOC init failure, the
command pools, most of them without clearing the pointers. The device
stays bound, so a later megasas_detach_one() (unbind, rmmod or
hot-unplug) frees the host and the instance embedded in it while still
using them and, if it gets past the IRQ teardown, frees the same memory
again and puts the host once too often. This happens when
re-initialization fails on resume, thaw or restore, for example when
the firmware rejects IOC/MFI init or the controller-info DCMD.

Leave this teardown to megasas_detach_one() and declare the adapter
dead with megaraid_sas_kill_hba() instead, as the driver does on other
fatal errors. That refuses I/O and ioctls and, except on SR-IOV VFs,
stops the controller before detach skips the flush and shutdown DCMDs,
so a stopped controller cannot complete a pended AEN, RAID map or JBOD
map DCMD into buffers that detach frees. The IRQ teardown that detach,
shutdown and the next suspend run after a failed resume is a separate,
pre-existing problem left for another fix: if resume failed before the
IRQs were requested again, irq_poll_disable() never returns on Fusion
adapters, and on MFI adapters free_irq() is called for IRQs that are
not requested.

Fixes: 31ea7088974c ("[SCSI] megaraid_sas: add hibernation support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_MEGARAID_SAS=y CONFIG_PM_SLEEP=y CONFIG_COMPILE_TEST=y (object only, no new warnings).
Not runtime-tested.
Trigger: re-initialization fails on resume, thaw or restore (e.g. the firmware rejects IOC/MFI init or the controller-info DCMD); the later detach needs root (unbind, rmmod) or a PCI hot-unplug.
Found by our LLM-integrated static analysis tool under development.

 drivers/scsi/megaraid/megaraid_sas_base.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 5e1aeec..0948495 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -7799,7 +7799,6 @@ static int __maybe_unused
 megasas_resume(struct device *dev)
 {
 	int rval;
-	struct Scsi_Host *host;
 	struct megasas_instance *instance;
 	u32 status_reg;
 
@@ -7808,8 +7807,6 @@ megasas_resume(struct device *dev)
 	if (!instance)
 		return 0;
 
-	host = instance->host;
-
 	dev_info(dev, "%s is called\n", __func__);
 
 	/*
@@ -7869,11 +7866,8 @@ megasas_resume(struct device *dev)
 
 	if (instance->adapter_type != MFI_SERIES) {
 		megasas_reset_reply_desc(instance);
-		if (megasas_ioc_init_fusion(instance)) {
-			megasas_free_cmds(instance);
-			megasas_free_cmds_fusion(instance);
+		if (megasas_ioc_init_fusion(instance))
 			goto fail_init_mfi;
-		}
 		if (!megasas_get_map_info(instance))
 			megasas_sync_map_info(instance);
 	} else {
@@ -7930,9 +7924,11 @@ megasas_resume(struct device *dev)
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
 		timer_delete_sync(&instance->sriov_heartbeat_timer);
 fail_init_mfi:
-	megasas_free_ctrl_dma_buffers(instance);
-	megasas_free_ctrl_mem(instance);
-	scsi_host_put(host);
+	/*
+	 * A failed resume leaves the device bound. Defer cleanup to detach.
+	 * Stop non-VF controllers here since detach will skip shutdown.
+	 */
+	megaraid_sas_kill_hba(instance);
 
 fail_reenable_msix:
 fail_set_dma_mask:

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
