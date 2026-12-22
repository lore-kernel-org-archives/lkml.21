Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935119;
	b=2vU4OQv7vOq1Hpz3nW8r5ufmb9OHam+he939d4jCQVD/lIW9WXMiinLHO9QHk2BBTSaF
	 5pV7G+YCOQheEz2YZCc2cEiGktA/lcCmbSedbc+F3ZNgLKr2RXJJlLeV/9VkVXrv1/Gzm
	 0dr00t9LloJBqtzIVFZRrfrtdGC8wIpIgHnqhCefPG7XbiGMge+jxgRKQfMLsoNC3trL7
	 +7GGsO3YOI3wYeL0yiyDvFA0kzvwQfHaMcCN5jD0I8arMsYtQvgHW86Kjqp97lXhoPAbN
	 1TJR9bnLw2mmiOYNbma9xjGvN9YJQnBEPUSZLnNV/DCRj9a11/5ZiRbq9Wi8/I40lpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vWK0APV3G1IdVMG792mA1nllt0tcJ/LxAG3SQm6lAb0=;
	b=AR8QyNuLwD5aKYQyyMqhN0zwAVTRjuJdLzIldzMVz20AwU4U4x5I2iAJq4McqzYrxcS9
	 GuTJFxBmcwtiBnIDXhF5LsG6v1WIQCJrlk0R4qzisN9Wx7ubm4v5PmtyNQKy6IvANQUl7
	 DNo9j8VcmjBhN31JGDu75IzhvZGPjQ3qxGBksGD7GFU+zHnpIoCYqAr/ZbB3XOKjeK5G3
	 GK66fDBCzpEhtuyfHuf5p5gr1T2pw+iHeTkJL2qf7QjsOq9Vfpv8XmGaf4EZdfLfb2qN4
	 YI4FyWZXWpR4J0gC2h6LXsTTAHeR/VkCg0vyKm87YXIxdu4S2ryoQpitWgvsy3Jn88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nE9+6W/u";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FCC606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nE9+6W/u
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso275176a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935118; x=1798539918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWK0APV3G1IdVMG792mA1nllt0tcJ/LxAG3SQm6lAb0=;
        b=nE9+6W/u9rcMfk+wF1Ajw98tp7WahJ37L+SxevtdkGn4NT4DT/HvQlQsvz0qnaMNyX
         24A5X/3yG9sxG19sFGiv52he6XFS26DmAufZB8hfF0KfUyzVlxtdiRke/p5dRewt/6dE
         x4D4g1JsMXPJpd+hbSN4YgQFBDPKlY3UAqzavbjRKqGHcvvnMfTmZhTzTK+dLW/PZX27
         Isd2VAZzcxqRPqUE3U+DOV13UcTZ5npr/6qohmwYqNmAAS7H5fxmBmgil+8ka+KNV/Qx
         ca526Xyg8PwQXAcB4GOCSPjhGuyByNjFRVQ5bQJkmBZ5yjACldJmJPrnon0XcW16frdi
         sJ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935118; x=1798539918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWK0APV3G1IdVMG792mA1nllt0tcJ/LxAG3SQm6lAb0=;
        b=V87mVq16JJ81vLkj3fTqWtK0F/NkaOzlPAoGeEJ2uv0xc9PaS13l/qyN9DdGZ+6lrF
         ipglcZhl3TmTDuej+M1Vw+Ojeu27nD0cAZhNcU6fPG5oD06R7pbKMvZ2dVc28lvZP4wq
         axqpw8tk+EMuWCuuvl3BTCgLtWlgQLcphh0K+WJ8jXK4coR6emeQBcn3XWlK6OyD8T7c
         HzTGBa4NOnvazDkGL2rANVtmYOytTbS9Unx4zY6z/ndn3aTwKwK2GkimYxUBQQ34xI6Y
         Lg+5/Qht4BH3paKzeXxiHmJJpGVR05umZ1wjmRCwCyMlrXYbgPev+S0hT4BWIh7FdcM6
         l9WQ==
X-Forwarded-Encrypted: i=1; AL+hErGJqSaw8t4nWxHhEfHb0/BIJCFhMpCfiYYWLhqoIBao+pteW1ERzfnIqgy1t7Ksa6P+GbnbVwnNWNJQHzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uElNiPyMP/6A0RgUAEDuXnBvfkuUt6MjzSJts98W4seqF/OhGYZ
	pQgt9APSFYfTKu3quCXjjKAY2xlXFdK6KbHOBSoM5ecvz26DkViQmL8k
X-Gm-Gg: AZFdTZez6BcdJG+UQ3LZlDM1lea+D2dSDzkMWR82Zu7exl24QF75XyG30Dz4eE6H1PB
	gkPmigptssBUgZzSy7WFk54AB1Xw1w7hbrD2+wQoOfNuVityijIUyXiCJ8vnSp7ISH7dMgJykby
	EmI+7ZQxe13fTGhiivf7hEoL+0pKY8PjWUDxMx/PvMBkwu5EByrtGNkGyK0C77Akp0QWLN0GDB3
	abA+fi1ZU2IYyVzUwm4vHiQ3cL+LjoQC0k60I1xUhjMMjSHNelryisURIjuD+wq/dCVuiUWyW9T
	6TX1dQRbS2fWf5BI+BWOh966FBf8aJkOmV33WGe1YZhx95l4ptV2yckh6lAvgTeCuYwqYyz99SS
	DX4JvxOqHr/c2SO55UFzzJJ9+XBwpFnSm1BMXGLbViLxe2mC6wQ2Je+lG/87V7RjO+SiB1fgzvF
	L6xgT1mfVA7hfPh6m5eqcTtJ/RiSAP4vOouHEJNktLYVgq3ls1u9+vhWUyzwBxAwf4hTOKiZa0G
	0bKNIcQLg62a6K2eOjpAGkXR/eiB9ZmwX8TdouCXJkFTKuM5X/iHMN0uh5F+YYuUa0udqff/sUQ
	ES5qFP9xOQD0xpihz2+39VWT1h0dRMDdLaT06p0eZM9DQIX650bi0xo=
X-Received: by 2002:a17:90b:3c84:b0:3ba:c5e7:94ea with SMTP id 98e67ed59e1d1-3bbbb4b9309mr1290693a91.46.1797935118345;
        Tue, 22 Dec 2026 02:25:18 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:17 -0800 (PST)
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
Subject: [RFC v2 10/15] pseries/papr-hvpipe: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 15:53:57 +0530
Message-Id: <44a25cbdf05214a4c08d20840e76c7b221e43f94.1797933993.git.ritesh.list@gmail.com>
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
Content-Transfer-Encoding: 8bit

This adds Clang context analysis annotations for the locks used in
the papr-hvpipe driver i.e.:

- hvpipe_src_list_lock: This protects the list of sources and the
  hvpipe_status of each source.

- rtas_ibm_{send|receive}_hvpipe_msg_lock: These serialise the send
  and the receive RTAS call and must be held while making the call.

poll() reads hvpipe_status without the lock. Mark that read with
data_race(READ_ONCE()), because poll() only needs a hint there. The
IRQ handler wakes it up after setting the status, so poll() looks
again if it has missed an update.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 24 +++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8841286361c6..b0c2f49a3502 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -20,10 +20,14 @@
 #include "pseries.h"
 #include "papr-hvpipe.h"
 
+/* Protects hvpipe_src_list and hvpipe_status of each source, also from IRQ */
+static DEFINE_SPINLOCK(hvpipe_src_list_lock);
+
 struct hvpipe_source_info {
-	struct list_head list;	/* list of sources */
+	/* list of sources */
+	struct list_head list __guarded_by(&hvpipe_src_list_lock);
 	u32 srcID;
-	u32 hvpipe_status;
+	u32 hvpipe_status __guarded_by(&hvpipe_src_list_lock);
 	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
 };
 
@@ -41,8 +45,7 @@ struct hvpipe_event_buf {
 				/* with specified src ID */
 };
 
-static DEFINE_SPINLOCK(hvpipe_src_list_lock);
-static LIST_HEAD(hvpipe_src_list);
+static LIST_HEAD_GUARDED(hvpipe_src_list, hvpipe_src_list_lock);
 
 static unsigned char hvpipe_ras_buf[RTAS_ERROR_LOG_MAX];
 static void papr_hvpipe_work_fn(struct work_struct *work);
@@ -97,6 +100,7 @@ static bool hvpipe_feature;
  */
 static int rtas_ibm_receive_hvpipe_msg(struct rtas_work_area *area,
 					u32 *srcID, u32 *bytesw)
+	__must_hold(&rtas_ibm_receive_hvpipe_msg_lock)
 {
 	const s32 token = rtas_function_token(RTAS_FN_IBM_RECEIVE_HVPIPE_MSG);
 	u32 rets[2];
@@ -143,6 +147,7 @@ static int rtas_ibm_receive_hvpipe_msg(struct rtas_work_area *area,
  * @srcID: Target source for the send pipe message.
  */
 static int rtas_ibm_send_hvpipe_msg(struct rtas_work_area *area, u32 srcID)
+	__must_hold(&rtas_ibm_send_hvpipe_msg_lock)
 {
 	const s32 token = rtas_function_token(RTAS_FN_IBM_SEND_HVPIPE_MSG);
 	s32 fwrc;
@@ -183,6 +188,7 @@ static int rtas_ibm_send_hvpipe_msg(struct rtas_work_area *area, u32 srcID)
 }
 
 static struct hvpipe_source_info *hvpipe_find_source(u32 srcID)
+	__must_hold(&hvpipe_src_list_lock)
 {
 	struct hvpipe_source_info *src_info;
 
@@ -427,6 +433,12 @@ static ssize_t papr_hvpipe_handle_read(struct file *file,
 	return ret;
 }
 
+static bool hvpipe_event_pending(struct hvpipe_source_info *src_info)
+{
+	/* Lockless hint for poll(), the IRQ handler wakes it up on an event */
+	return data_race(READ_ONCE(src_info->hvpipe_status));
+}
+
 /*
  * The user space waits for the payload to receive.
  * The hypervisor sends HVPIPE event message to the partition
@@ -452,7 +464,7 @@ static __poll_t papr_hvpipe_handle_poll(struct file *filp,
 	 * If hvpipe already has pending payload, return so that
 	 * the user space can issue read().
 	 */
-	if (src_info->hvpipe_status)
+	if (hvpipe_event_pending(src_info))
 		return POLLIN | POLLRDNORM;
 
 	/*
@@ -460,7 +472,7 @@ static __poll_t papr_hvpipe_handle_poll(struct file *filp,
 	 * hvpipe_event_interrupt() wakes up this wait_queue
 	 */
 	poll_wait(filp, &src_info->recv_wqh, wait);
-	if (src_info->hvpipe_status)
+	if (hvpipe_event_pending(src_info))
 		return POLLIN | POLLRDNORM;
 
 	return 0;
-- 
2.39.5

