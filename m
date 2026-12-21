Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882775;
	b=vhJl5trSbMhYgaD7TCmlfnDYN03tjCo6pJGnfMw22jafwYIraCS2mjeHYE7J5QvDFufs
	 QswVgUN3nqE202elC5rV2KwHzjKPqkzxKXpW0lgL5nZ8MEWYngv+6XlKYGiObCG2rlDeo
	 cFv5QTzqPAx7PTNbOrvnKkL7rcLg3XSKJzgMpabL1njSFVdcgoGAoFS34sMkAUndd5ii5
	 pgJCbiBVHJfOfXgtlFDUiOoKahChJIWriHcaagracSfSEziS6diJi8jfUhFuA7OfDE5eJ
	 Zqw5vDCOlC83DQ8U5hHNYQq2E8gbRf9ZdZ5cVrO0TztQmdaTFNnIK/BtD2RGbSlCAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Gm2NgjrXkUo32sO8Thah1r4LnI4gXqmlshtuQTucB0o=;
	b=BxFaEgmWGOLSJKY8FRgY2FqKu0Zbd6rSrbISUy8xKGz25ewTctqWzX5/1PUpmot6F9xp
	 UrS723Xh3nylqwQqdqPPamDR5AA5f+ddw7olGekoDA+fV3R1uXSZNvFEs1UDeT0yiTkHc
	 RYo7L+Wu3tZDpNJoSaAypu3EDh7CFt55xMZvqmY01BQSw+vCOtNe5usWwgjiXTqmEett3
	 pFRTJcNntCGEIXiwoNjYtrBt0sH1sIJqCnNooL6Hz4mj0RBwwLdVRJio76Mej90k5GMyW
	 0wk0P/gaIzz9ek6LC8FQIF0gTX0dD3kDDLO3xHBukztPRCrM3EYRZH+njqNs3zOjagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ej+OWzIh;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109FD606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109FD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ej+OWzIh
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1b586179dso16578a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882773; x=1798487573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gm2NgjrXkUo32sO8Thah1r4LnI4gXqmlshtuQTucB0o=;
        b=Ej+OWzIh86JVOe5rnX8oZlxcCz6B/qMjA9RGR0upU5dNKhH4Go25aTl0/Xj99xeXA4
         ZmtdLrHuB2PPxjsnjeGCznSu+8J8y5jr9eOi+xd3Mqz+zov+OK0cb5ypgvCLAYJb6vmQ
         ix4JN0Ag6cq8T0/OibgK9r3kF/2QcdZmQRKll5V7sw3EmA3vnCp74wpG034zSgzpGp2o
         L5LjnsfGjqfn5Eebi0hHf22N8K4UuVBK3J5dy0lfZ2VSNbMRZJA+dFK3iwuqXZrB64Hl
         YcEqy2eiZdlY9J32cV1oxTNh0ZR8+JDa8ngsRB6KnC1Ap1XRyGgqJ8uYp8TWo1leMXZ7
         mn0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882773; x=1798487573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gm2NgjrXkUo32sO8Thah1r4LnI4gXqmlshtuQTucB0o=;
        b=CE5O47Bqzks9R/BdWilbtFs9mDI04LJwT4Q+6jPhg5LoXv4DPrPRSOEGuUBdaHTBBz
         AtLfRy9wbOM7zSccurUyOm46rj4ceey7IqH17neW5G0K+H7Ql3EFnJ7vg0qBxCnwcogE
         QZ/CELsLQRxrwmWVCNZOjdQPnIQbm7v9dUri0JszePkMuwWlr1SxB6WaxCzY0RtcZ6MO
         TZhCAS9dlpjk7IcMMEwZeedBMlr75YOMOv6WGHH7O4T8fW6C67RljAomWZsHndP5W63Q
         Z6QTcasF3ktC/9L3NmxScafFeyyFRbaTD1BwocBz+TFsbJs1Kb+uXs7cgrCYLmfQlIoM
         ZKEw==
X-Forwarded-Encrypted: i=1; AL+hErGGfkYEbLWs+rkZBLP/2kJAOK5JQD/UDTzoM9/Powp0wd4rV2vljmB9p7RfIXqz7BRSOQ8ODBYMu2onbxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqBBKcY5QAsSDDpqR2ksH582YtHyRiK9sNwCXzAmZ2akKqFKEy
	adlAXTLPsEJYnJWPcIh4hubyKsK77McHzeQa+NoFBN8x17SsjAYRJLvn
X-Gm-Gg: AZFdTZebpqazVO24/SPLqOKGzecwCggCPJMAOYEW1N9WcQSfkY5FNzUiF6HHSy4A3lj
	I7hqT2gjbHOYH+gvRG2SXuzNU7VnNtFHS4DpFo898H811cSGICE18QZXTrp2yoKmj3Gk7TD8pxx
	VfEnmtKBWHWxhG34LN0OIni3dUqUVK5DNrGdhJVxl9wZQojaflI61eS+B180SfI4a+atH70OOHt
	H9KHjztENOy900ger7wON4I933QMms87N2ntQLMNQu8ntU5XDjfKr4rBgD0UmIiZO6GNKvWq2a8
	QtUiRQp+K55y+ezVv5Ksq6SlGsH0cD/SiEaj/jeKUn0xQwnz7XjVU9qbIC/XD7S8JyVizVXqUQU
	SLRbQPLJxRq08H4Ujb7J5C4OUlRZBMKrdxCxLSds9xAY4XlgbVk6DTePyhWNslPDIF31eY46F+F
	nznpn+2ToeTcWSwwjOXWLm1mPqBMl+0rqO7+x9AdJEXL/i5p15rRL50HswvRJ73Rnl+fM5Oc9dQ
	ru+Ontg3ocfvt+GIQXx7xKg6J/Zkh24lv5fcsHt2l/c5PPM8QDDEkEh5RShLR2nyCcaHilvAEdV
	szez9bY4YL+GFKWCQkUjYFmqQYUDBOuL14KhCG+Me/sXqSPj2gHM3LI=
X-Received: by 2002:a17:90b:380b:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3bbada0cc4amr488801a91.31.1797882773284;
        Mon, 21 Dec 2026 11:52:53 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:53 -0800 (PST)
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
Subject: [RFC 09/10] pseries/papr-hvpipe: Remove dead code and a few misc cleanups
Date: Tue, 22 Dec 2026 01:21:19 +0530
Message-Id: <b570eea7c0ec4be8755f652a65954bd243211122.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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
  Remove the NULL checks.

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

