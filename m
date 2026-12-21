Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882777;
	b=zXREuCHxOy49rapA8Pf/Y1pdFJ1b3tNoWIoRcfa88UrY6j2b4Ve+PTnMBASDtpiaYnpn
	 2PFUHFxIqEKLE9NG/bFuTAodjdw3n1eb5K6nFoOqQBdbCxNJADeyQiBdx24IEMJquHEgY
	 9V0G1E3ZoiJpwk3j3a1WD7AlgkXpqXcDjxUae2DyOrgxiObCNfYy73/rnHFXqj2x8PQkP
	 TU3NY5edBJJ1t7YMMTxpyVziT2VkE5fPdawJzUaUaizvYUH4LtKUwd0z9YGPi0dfeQLHp
	 4tlk4aU4R2Hapz5/7CSqaC6Rr75v6esi0Np1WNNrkbpvJKsZP0rBtTyfTU0ATdmLuDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3nCsjFT0/2WqcUdqKFtY4zH94I7sWUA5dhpz5EfbQo=;
	b=OiqMoJCGWJXyWGWw2hulYC0kDtZBIzUpGrLxE96o7BghoOd4bksX/t1k+sArTDoXTwaO
	 0NwcqdpPQINfuUSDn/nQje9UPNsj6w8o7lQAiIthsPuXGenRGU6Mmc0Ht2Z2cdT1ma7wU
	 v9z1osQNzRkokAxrqSWHixJh7f5IM5vBA3IAYA++XSIgftOF4IVlyuZ1AkSrMQrOZQ/Pu
	 tiWBIL5xK3U60UqL99ayaXr0iNIoYoIm47BfBDpLe5Fj3hfwAwPJXIiG/Ogn4DxC2bfZx
	 fftSItPTAujBL9qOY2+rdr+eVdBHE0M+viA49b2Gxgwpr9/d3fJmH4HtsT/r0kFuCNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D08cUG2A;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840E0606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840E0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D08cUG2A
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so9557a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882777; x=1798487577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3nCsjFT0/2WqcUdqKFtY4zH94I7sWUA5dhpz5EfbQo=;
        b=D08cUG2ALXQw5vySmotBeREnemJPZ2KAsOBd+Z08aoQtDwAEx6jg4YLnD4KRTH6OBU
         DZH7Io5JyDzVf3ci5SEYTHeIXpoLmKA9DMtz+Jl+IFaFC29VzTBMSzzocrCWWTxyWE47
         e5ckQWZ4RfAVvM2hUFg1HRsgKCuuunLtVoRPdGO2mo8kUh3ZjRDUtPtLOY+9kra51EdV
         0s8xRhtR4mlgU5Uw+WT928rGPOOCSTawebE2FbODcDQp0S8V0fFa3u/2AMVULBUydp4+
         yw8KlMerz3d/UmvELrrFL7gAQrbPj8M1RMgeII06Aj9sOTqbwK/dggUhJg+RBmb5g6kO
         bX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882777; x=1798487577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3nCsjFT0/2WqcUdqKFtY4zH94I7sWUA5dhpz5EfbQo=;
        b=j5OAcIqmxinNDkUlZ/RvPqDQo50kdy++RJ9WJ5bQfP1+JxnHNTY5Scv60e6lXbOgbW
         HtKLYFKA8UvGqy+9tNgEhrdrD9T3BDzSgPx0UphfUBsrN6MK3q7in5PyIlSiPdXHM1Pn
         bV/EQDx77ASn8E6C04yWmHxXNpniOph5rpXNUD4NVk/ALuafeMKfW5Ohi2aLOfz1V0Dk
         D7CqdcUjgfB3qa9jGkLKnuxIw7cAPywWGxGwm83Fsu6o2SS5wDoYTWdjvYKpdMAfihtI
         TeqFW5f+8a33bbJaX4EmMxl8VWpqbcXYX5UEXarvoKoDLcOjpMbr7rW2ZSBiZgyyWQI2
         al1g==
X-Forwarded-Encrypted: i=1; AL+hErFwx2xAfzhHSypnRguxWa0TIyk8D7hoVI9MoxV4ZlA4ov1dok2gYbsMYodUVBTkzz0tJOfMBu7AoIhPE+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG79wemVmX46cQd4A1LcTOWZnLoY/p+6K/nF80ojqNV9I19Uus/
	OADp2kmhRxa0Xe4SaHCa0CTLs/kkILSicgJL7z4XzxSjIbqCc+eEEk53
X-Gm-Gg: AZFdTZfm+Kpjy4DOIwwg7JWycu/+8a4M/b6VPL8mrUm5u0CwVxYrYyamtpkmDvFO+4H
	qfnP4Lc/tFWD2N+mlrz16EBuRiZDvon+x8IfVfC4ZS5aYQFt1Iim7DJ5MprNv+z2JT47MlQsX2t
	d+DYt2aqI1uxzCxKTtgt1qhUy3ZSTcHS4jM7o4xd5NBpSeqP+I5XVBkYZkEnD6x0Fi3fx+pa95X
	Afy5fsGClGiqDeuqLYUkR2r9zLb5Ll+QWAdP18OeDXqvvIZ/QoO0tBD7t6GbuaYaJZxq38kU/Uv
	u28qtYuLYS6RBW/xlTpbkelqCcoYHqQbP1py7dJLYJYZi56Xvxj30ym2/N4Nen5qtLW8Et2jRtC
	ib9u7v6NzK6XCm4R54QiVrorbE0exIBDlUwnztiqstod5nXQu0QNvN1umK+tj6RAQWdBio063FT
	ZM0YtsK7v5yBWmJ9IR2d/9c8aRiBe13Zum0+Mke5GwjvspSjPg0i+uOxbyFvBDN4ZWBgX0IzFzU
	Nl9sziAtrCqO7ODCY1/7oGKAiDNHkr0Iakp2s1+vsCmDWxVQVrrZP7ibPJsI6bLq2dIIY7P//iH
	oI/lWk478YNiT62FJkskdBknJfvNd5kEhUVNWlMRiNmvmZs9+4Gmk+Y=
X-Received: by 2002:a17:90b:5249:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b9b3891b53mr5941133a91.4.1797882776765;
        Mon, 21 Dec 2026 11:52:56 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:56 -0800 (PST)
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
Subject: [RFC 10/10] pseries/papr-hvpipe: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 01:21:20 +0530
Message-Id: <ae9141565e08aca6b9fa68256f114499e3e5f2ed.1797881986.git.ritesh.list@gmail.com>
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
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 22 +++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8841286361c6..d49b518e334b 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -20,10 +20,13 @@
 #include "pseries.h"
 #include "papr-hvpipe.h"
 
+/* Protects hvpipe_src_list and hvpipe_status of each source, also from IRQ */
+static DEFINE_SPINLOCK(hvpipe_src_list_lock);
+
 struct hvpipe_source_info {
 	struct list_head list;	/* list of sources */
 	u32 srcID;
-	u32 hvpipe_status;
+	u32 hvpipe_status __guarded_by(&hvpipe_src_list_lock);
 	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
 };
 
@@ -41,8 +44,8 @@ struct hvpipe_event_buf {
 				/* with specified src ID */
 };
 
-static DEFINE_SPINLOCK(hvpipe_src_list_lock);
-static LIST_HEAD(hvpipe_src_list);
+static struct list_head hvpipe_src_list __guarded_by(&hvpipe_src_list_lock) =
+	LIST_HEAD_INIT(hvpipe_src_list);
 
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

