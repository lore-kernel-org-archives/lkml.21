Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935115;
	b=d49YGJaMPGwUOoG1wjcl8vr3gwv+CbUv48eqJDcm4FyiI5Ee98AvnPJEnWojlLniSNg/
	 5rvwmPSMsnXMjg3QUxGYPY1suYX0oKB0nkoy4Jz0oZvD6MEg5T4FnxPSvvrxmTZdwRj9u
	 dThvntMDI4sjteIoDWP3dBUGv8iBGCpMA27YIKe0GYlUrdIDZfOR/eo++XGIEGF3qe49m
	 3mW9cm7T83UYcH4E+6ZpaCv1kxGyu2M+sWSfcoP6pw2GA0fGWlbHYLWDxEyH1P+MUVAvs
	 26CacrFPkMefsyGwtVUMkBkLdFGN+kXoN1K9fQUrz19RVtefgrbaitiVdpstz4CDhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DZKddeN1a3vdZzrFIU8GadKPt9AEDqTuCkZyOpWOLPY=;
	b=wAMQUivJfErZr4IzkLTtHjiH+xrFxMsaQkDG4MNeMFDpbUWZKRDz2I3mVIyX6l7V+irL
	 Rs0NinW0KB4hDN+DqtJX5idUHaJ7DeU70iAfyIlyO27Xeku8mwnkHZVFJbI50mJsm/Mfm
	 Ml9nkJ2/fWaZDVy98mdyoGl5uVk+EZMtqeK/LyTyp3U6gkSU7g1Wv2dyC1nHwwQ22du2+
	 AwyDtb4sOUnIPPZm7m3VtKjw2Ls87PtJXUBRiVKiVmRsr6fBa69solOASL6dG/vk/YE0J
	 6TGlVbkGWHZ5Ya37TIDiUDcb+1v3FIvVUkD+yuYMOFnGuCD2E/Nk0ArWryANMpxsitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdWK8n0t;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD7E606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD7E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdWK8n0t
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so251947a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935115; x=1798539915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DZKddeN1a3vdZzrFIU8GadKPt9AEDqTuCkZyOpWOLPY=;
        b=ZdWK8n0tyfKdtFAqmxMLe8OG3B6Jy46EtDkIZ2Dl/l+vMewLakIUwLfZIsYs/8vQ57
         6NK01HEB+eIA4uod++qCDlHOtGUO79Vh+n+L/Bg85EshrdE8AnxeJ26pMgRkmHdkuYmf
         DwUkvDvw2JAMqYhAlJ1GzvvUzS0mKC8wDl2KpddwLnMpmvRwUi2r3nsoR7nLm7EqqN2O
         JGHuDUM9feNJaeORjwgxMJPuBek9W+bAQzA6dE1+y+zTJxKUUZ5nm0nHxIm7BPvnQD2D
         YHgzwHq7R+VSm3i/ppzuQ/D413rJ/geu1nAncWtvEDHE+AOvGW2YUW/wZNZdff8dhvhz
         Cdxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935115; x=1798539915;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZKddeN1a3vdZzrFIU8GadKPt9AEDqTuCkZyOpWOLPY=;
        b=be6K2cB2f6+tcv6OLosNXY85Q7XladQMjroufyqyjloZzXqYtzxvWeB9soUsg++odA
         R118K4XcotC4dZTz5zy03Jcp31XUTNsJzhBdz9yDgfjHBzwexEMMwZcgZnw1SyuXQ4pq
         QIAtqJeh8aIF9fAXfY3tT5Gc5yosU6KYV0aWosqc5bAYP1m4HjYh6bECEQSwpgQPRiJD
         W7ThqEoHNDimVkcSZ99DV6246ZSl5KoYDGohCtWm1A8MbNn6ZXKBMebvCWdVPrQZPyyT
         2DqeoMQxqvqu2Y2nXoxj20lRgY6S+xXq/fTR0WyjUXulsA7z0iP9LK0S9NRxl/usYC4N
         g2IA==
X-Forwarded-Encrypted: i=1; AL+hErE149c7h3cBH8uGB7NBa7zNcsg/g5iv2whIRj3u/cO5idC0L4ilFu+d/1K+bMzKCHJ3kGVOM96cwgkXoCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Tf4X6TsT7SYBJXAUN3LkoHmeT/d30f5V6o9kHRAzT4gxI/Hp
	OfiRxkPIu5ou03uhkvUehbeq/yH96x+x5IClQbxYvOLXj27V5CV2BQpr
X-Gm-Gg: AZFdTZdKoM+xKLSV/5SmFcFSNh1oXZoRPh03RFb4WGYOfoOu01b/f2tTmW5vOve9vrO
	KmEzRfnrsGnSzO1RaUmKoAEkuTRQuvnNBUCRP+NQaZPZAPHsZPmPH8wH82CnCaI2KQoGFtccQz7
	7M5oqvan+9pDXP47GhJ85/ZCTQYILiEMbZyFJfUtw8JI+eSS9v4HEcAwg1DVDagFd6gaP5Zzk0I
	S2WI4UA0utO+HW7hVM4nJXI+yvE1+H8PuFkGadSqRcPs92uz4osetsL11p2wvI/DfiTbmXaApYM
	LoRyCUZRjXFjnfEZpoB9wN56T5szyXDyoDhmMKt2vea7aAe1EwYEqe3FAAW+HjO28p7fjwJYwSm
	qezvGTywlytNa1gqSXWxV9rfHclo9pV5bQVP6n2DKNkSWeP7U79oj4kCeM2NItjBobsiHwAXFX5
	ajlFNunL848ypP9qtC3jv61ppezQr6qYbs+DzQQsXwOkBX2fXxKV/byjSqCGm+2WL2lARI37v29
	zgBTxHtj/wF8ySeb0oFecZZqgRAUSZh4eDRdAC1ddrutnEom1D9+fEc2q2LM18y2m+XNlk6QJnZ
	SVZbTyH9/72Z916DN3nZjCm6diXhxEP076X4dweRQTIoT3o6OdLMixM=
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id 98e67ed59e1d1-3bbbb48b4b1mr1543167a91.15.1797935114773;
        Tue, 22 Dec 2026 02:25:14 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:14 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 09/15] pseries/papr-hvpipe: Remove dead code and a few misc cleanups
Date: Tue, 22 Dec 2026 15:53:56 +0530
Message-Id: <2b196ee193b6405e2957a4f1315dcaa7b82fc68d.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small cleanups. No change in behaviour, apart from the rate limiting.

- rtas_work_area_alloc() waits for memory and never returns NULL.
  Remove the NULL checks - which was anyways dead code.

- Make the work item static instead of allocating it at init. The
  migration handler now looks at the workqueue pointer to see if
  hvpipe was set up.

- Move two structs out of the header. Only this file uses them.

- Drop O_RDONLY from the flags of the new fd. It is 0 and does
  nothing and the handle is used for both read and write.

- Fix the error message of the send call. It named the receive call.

- Ratelimit two error messages which user space can trigger at will.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 59 ++++++++++----------
 arch/powerpc/platforms/pseries/papr-hvpipe.h | 21 -------
 2 files changed, 30 insertions(+), 50 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 4151ca345d6d..8841286361c6 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -20,12 +20,34 @@
 #include "pseries.h"
 #include "papr-hvpipe.h"
 
+struct hvpipe_source_info {
+	struct list_head list;	/* list of sources */
+	u32 srcID;
+	u32 hvpipe_status;
+	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
+};
+
+/*
+ * Source ID Format 0xCCRRQQQQ
+ * CC = indicating value is source type (ex: 0x02 for HMC)
+ * RR = 0x00 (reserved)
+ * QQQQ = 0x0000 – 0xFFFF indicating the source index indetifier
+ */
+struct hvpipe_event_buf {
+	__be32	srcID;		/* Source ID */
+	u8	event_type;	/* 0x01 for hvpipe message available */
+				/* from specified src ID */
+				/* 0x02 for loss of pipe connection */
+				/* with specified src ID */
+};
+
 static DEFINE_SPINLOCK(hvpipe_src_list_lock);
 static LIST_HEAD(hvpipe_src_list);
 
 static unsigned char hvpipe_ras_buf[RTAS_ERROR_LOG_MAX];
+static void papr_hvpipe_work_fn(struct work_struct *work);
+static DECLARE_WORK(papr_hvpipe_work, papr_hvpipe_work_fn);
 static struct workqueue_struct *papr_hvpipe_wq;
-static struct work_struct *papr_hvpipe_work;
 static int hvpipe_check_exception_token;
 static bool hvpipe_feature;
 
@@ -153,7 +175,7 @@ static int rtas_ibm_send_hvpipe_msg(struct rtas_work_area *area, u32 srcID)
 		break;
 	default:
 		ret = -EIO;
-		pr_err_ratelimited("unexpected ibm,receive-hvpipe-msg status %d\n", fwrc);
+		pr_err_ratelimited("unexpected ibm,send-hvpipe-msg status %d\n", fwrc);
 		break;
 	}
 
@@ -210,10 +232,6 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 	int ret;
 
 	work_area = rtas_work_area_alloc(SZ_4K);
-	if (!work_area) {
-		pr_err("Could not allocate RTAS buffer for recv pipe\n");
-		return -ENOMEM;
-	}
 
 	/*
 	 * Recv HVPIPE RTAS is successful.
@@ -234,7 +252,7 @@ static int hvpipe_rtas_recv_msg(char __user *buf, int size)
 		goto out;
 
 	if (size < bytes_written) {
-		pr_err("Received the payload size = %d, but the buffer size = %d\n",
+		pr_err_ratelimited("Received the payload size = %u, but the buffer size = %d\n",
 				bytes_written, size);
 		bytes_written = size;
 	}
@@ -309,19 +327,11 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 	buf += HVPIPE_HDR_LEN;
 	mutex_lock(&rtas_ibm_send_hvpipe_msg_lock);
 	work_area = rtas_work_area_alloc(SZ_4K);
-	if (!work_area) {
-		ret = -ENOMEM;
-		goto out;
-	}
 	area_be = (__be64 *)rtas_work_area_raw_buf(work_area);
 	/* header */
 	area_be[0] = cpu_to_be64(len);
 
 	work_buf = rtas_work_area_alloc(SZ_4K);
-	if (!work_buf) {
-		ret = -ENOMEM;
-		goto out_work;
-	}
 	/* First buffer address */
 	area_be[1] = cpu_to_be64(rtas_work_area_phys(work_buf));
 	/* First buffer address length */
@@ -335,9 +345,7 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 		ret = -EFAULT;
 
 	rtas_work_area_free(work_buf);
-out_work:
 	rtas_work_area_free(work_area);
-out:
 	mutex_unlock(&rtas_ibm_send_hvpipe_msg_lock);
 	return ret;
 }
@@ -516,7 +524,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	spin_lock_irqsave(&hvpipe_src_list_lock, flags);
 	if (hvpipe_find_source(srcID)) {
 		spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
-		pr_err("pid(%s:%d) could not get the source(%d)\n",
+		pr_err_ratelimited("pid(%s:%d) could not get the source(%#x)\n",
 				current->comm, task_pid_nr(current), srcID);
 		kfree(src_info);
 		return -EALREADY;
@@ -524,7 +532,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	list_add(&src_info->list, &hvpipe_src_list);
 	spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
 
-	fd = FD_ADD(O_RDONLY | O_CLOEXEC,
+	fd = FD_ADD(O_CLOEXEC,
 		   anon_inode_getfile("[papr-hvpipe]", &papr_hvpipe_handle_ops,
 				      (void *)src_info, O_RDWR));
 	if (fd < 0) {
@@ -675,7 +683,7 @@ static irqreturn_t hvpipe_event_interrupt(int irq, void *dev_id)
 		 * be blocked.
 		 */
 		if (hvpipe_event->event_type & HVPIPE_MSG_AVAILABLE)
-			queue_work(papr_hvpipe_wq, papr_hvpipe_work);
+			queue_work(papr_hvpipe_wq, &papr_hvpipe_work);
 	}
 
 	return IRQ_HANDLED;
@@ -736,7 +744,7 @@ void hvpipe_migration_handler(int action)
 	 * HVPIPE is not used (Failed to create /dev/papr-hvpipe).
 	 * So nothing to do for migration.
 	 */
-	if (!papr_hvpipe_work)
+	if (!papr_hvpipe_wq)
 		return;
 
 	switch (action) {
@@ -788,12 +796,6 @@ static int __init papr_hvpipe_init(void)
 		!rtas_function_implemented(RTAS_FN_IBM_RECEIVE_HVPIPE_MSG))
 		return -ENODEV;
 
-	papr_hvpipe_work = kzalloc_obj(struct work_struct, GFP_ATOMIC);
-	if (!papr_hvpipe_work)
-		return -ENOMEM;
-
-	INIT_WORK(papr_hvpipe_work, papr_hvpipe_work_fn);
-
 	papr_hvpipe_wq = alloc_ordered_workqueue("papr hvpipe workqueue", 0);
 	if (!papr_hvpipe_wq) {
 		ret = -ENOMEM;
@@ -820,9 +822,8 @@ static int __init papr_hvpipe_init(void)
 	misc_deregister(&papr_hvpipe_dev);
 out_wq:
 	destroy_workqueue(papr_hvpipe_wq);
+	papr_hvpipe_wq = NULL;
 out:
-	kfree(papr_hvpipe_work);
-	papr_hvpipe_work = NULL;
 	pr_err("hvpipe feature is not enabled %d\n", ret);
 	return ret;
 }
diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.h b/arch/powerpc/platforms/pseries/papr-hvpipe.h
index 4bdf7bb2fc4d..b69c3b24be07 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.h
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.h
@@ -16,26 +16,5 @@ enum hvpipe_migrate_action {
 	HVPIPE_RESUME,
 };
 
-struct hvpipe_source_info {
-	struct list_head list;	/* list of sources */
-	u32 srcID;
-	u32 hvpipe_status;
-	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
-};
-
-/*
- * Source ID Format 0xCCRRQQQQ
- * CC = indicating value is source type (ex: 0x02 for HMC)
- * RR = 0x00 (reserved)
- * QQQQ = 0x0000 – 0xFFFF indicating the source index indetifier
- */
-struct hvpipe_event_buf {
-	__be32	srcID;		/* Source ID */
-	u8	event_type;	/* 0x01 for hvpipe message available */
-				/* from specified src ID */
-				/* 0x02 for loss of pipe connection */
-				/* with specified src ID */
-};
-
 void hvpipe_migration_handler(int action);
 #endif /* _PAPR_HVPIPE_H */
-- 
2.39.5

