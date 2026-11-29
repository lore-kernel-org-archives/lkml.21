Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911468;
	b=qM4i1KhcXcI9QyXQmZBEfSaJdX2AYm2mksk7i5GHUdsyuR8EkiQ8XKjW6GlYOw3AgSmg
	 f7oPn1OceL4PTWiZ9xKT7nHVpGl/NJ5Up/2SnGQh82PAGenLpVciBf0nacyOn3QsJsUGP
	 r7gG/KW5RDsPNH5QLqyHuydfcKVr0NE0QquXjcjT8K6CuQfbGhjBQEKHbEO5ZvHOKcz+7
	 ilhZ770wpiDmVEFxOztHDs+JyoSI/fQRkdNwxwMeZkvumI6T73SMqCpGPfQ6/o4qNCvKi
	 1fItTcG19gMxZa0DK73y7JCYBeJdGIoNlZkd3p/fpqawV0FCJStFBEUZWsN8ck76YTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcO7ilu2zmEnkU8TjUqV2QFg/KfTku4v5rRPTj3CyE0=;
	b=nnKcEQblRiAbbgiV8PQNJNEquHlMqHvjk+NxCwQgoXw3hlu7I31xRpbg5xn0UJgu3AQ1
	 Ervph978DLPJ6EfihNltJzuT0O3mW/N1jRGVErodhnsaSl4/ER6lmLwbU74wCkdsaRD2R
	 kZ6i8s2YlBWNqeWLvp4uDcU7NuIU68AV/ZCclF9aNqBfSYCafefqfz5H1+1E7+kifhtdX
	 IOWD2QndDxNb2LuanV1tqyoEMqaIo4aUZyDqL3O+7UhnMNE1Qm5hk/EW1ALmqw3V0R4I8
	 8J6pRYVMEOURF2RzKtXKwrMJWcbV6+93AdfCmPxDFVnVsRlZWxm8k007AOTUBL1Rt1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="h5k/RXcN";
	arc=none smtp.remote-ip=74.125.230.199
Received: from mail-qk2-f7.google.com (mail-qk2-f7.google.com [74.125.230.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C54606A321
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C54606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h5k/RXcN
Received: by mail-qk2-f7.google.com with SMTP id af79cd13be357-945f95a738bso576349485a.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795911467; x=1796516267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcO7ilu2zmEnkU8TjUqV2QFg/KfTku4v5rRPTj3CyE0=;
        b=h5k/RXcNj5A4fF6BsPS+fpwrGZjIFw7J15dNw4gNDw2RmsmVu2BFxU19H1Gi5UuGZ+
         GQBMMgqTSTFnGaYI1zW2MKUtYJkpRIhbAiA7jwZTdxw653/6BZLcjs4s3FfLeTveI+In
         n7Ar/Jz06DqEelq4Iy/iy7XxCwBckYGvI5NwyBwLPy4eLUOjwd0+TSxQUMsq+YCxTeJi
         XGozMyMUoCaROOdo7bRJwUedPfGC1qBW9u51CGZr/KkC5/DDeJwDBsjHPC1vq3+MLUTF
         zHg1uvH5uMwy9Pyf53OQ+AkHiXLP5BOyyTOSk0/cZPXkJokfRMDtOmGvc0UWp/oFn3TN
         Qoyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911467; x=1796516267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcO7ilu2zmEnkU8TjUqV2QFg/KfTku4v5rRPTj3CyE0=;
        b=PNB+NnUybzR+iGFDcmrVWrxA5d2pL3CCy28fQbeatuZ0+nuftFhwvwdgTcnhMlizvC
         tPqjsxcUNeIiRC25xXS5TILS2d7r+DcxEwtIy9x5c7bR8bSl9QAcS+hrmV5B6kxb6MtW
         QjU4HUZoDNjx/LK3GZHyS+ZjLYSZyrOlNOc/HeoJ75Goh4F/nIP3X6f35mj3OyRTFTGz
         nwLRBoQxvzUHdcwf1dU5LD8qv2z35GLPW1dUmLT3Expk+pZhQ7cNmO9qdmeuy8bvIeGU
         NPI1W/GZcI8VjlSWrP4sAiqGLJu5GAvMLmL1YHaE7JLE+d/xLVCvSEalAXlqDmaO1PH5
         rlAw==
X-Forwarded-Encrypted: i=1; AL+hErHdTo4JNt4VJWyK9/GUbv7jWS59E/DHy3HCxho6/mqvvjuIYzf9z8UslMvAbRol18cUFDy4d6j2jPmnDsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hZm9vVfkTjSbe7Es9eIppcV7O66UPBCL2CGVaM0Nsg0OsscRA
	jTJmwGXlXBSRdooMjwyIh2Md2jtLW7uHtlPuoybXQL5/x4Uem7c04c1OfSaG8Aj3lKaVINO1OzD
	x5oKEqUAqlQ==
X-Gm-Gg: AZFdTZe5xsfQDQyh5jGJXtvSsVks96tdyOTQ5C4NFRleX2VjrRBkqyvOK/jQgYLefkt
	cLDf05anc9AXzW68KWOpotesKGjbxjEoSkHdOa4Y6OTOnybqPYFCM0/ZtLEtnJfMTjhtFUrZkxT
	nnvL7mDeqK2oxWSYPk+T5h2QlBl6vUnek5VeHr/JkZG9onBMORiIe2TdnyRKRkoNJSShmvbcqOS
	KvJjnmsBUpyGptU3Tn1kOETSAdu4CV4n8k3t0S1dTQtyB/14/GI9LsuPsPejkO6gcxiR+lCzzUQ
	xTjbzD5Gp4hAOwyWKA2oq1AA2T8Ekgi64rYOI309kmRWKC1S14Trw7b2O3S9/4D6U0b2FBKpD7r
	DLOIAnC+NWXEirhAki2KCV9BiqdNHyF/369wNqldMrt3QdgaT01ONDOab6BcamJBrpZ8pzzA/4e
	YTbHdMyD+/1gZ71R7NpBEkqV1smYHuVzv2E6GVTDkAh+amuzaM4pz4X0n5mNwtwYUQu3PQzP5s5
	jJBgRZEmQg1kKUAEzBm/7R9MU6piBah5Oi/nMoBx+riWaXYzlqmZwStXVVbzWChBCwg3XfY67Um
	cLc4MjeoDg2i4xT5qUZI+xS8jnLLknaKl7H4GMViEN+PWn4OQgCZnOFpCmGF3x2d4e/YwAO4Eb3
	4pA==
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr5066552385a.70.1795911466698;
        Sat, 28 Nov 2026 16:17:46 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3ba04bsm2206516185a.24.2026.11.28.16.17.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:17:46 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/iwcm: Handle CLOSE before passive establishment
Date: Sat, 28 Nov 2026 19:17:45 -0500
Message-ID: <20261129001745.78689-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

An accepted siw MPA v2 connection enters RDMA mode before receiving the
peer's RTR frame. If the peer resets TCP or sends a malformed RTR frame,
siw reports CLOSE while the passive IWCM ID is still in CONN_RECV.
cm_close_handler() treats that state as impossible and hits BUG():

  kernel BUG at drivers/infiniband/core/iwcm.c:966!
  Internal error: Oops - BUG: 00000000f2000800 [#1]  SMP
  Workqueue: iw_cm_wq cm_work_handler
  pc : cm_work_handler+0xf40/0x1098
  Call trace:
   cm_work_handler+0xf40/0x1098 (P)
   process_one_work+0x5f0/0xcb8
   worker_thread+0x3ac/0xaa0
   kthread+0x36c/0x420
   ret_from_fork+0x10/0x20

The fix belongs in the IWCM core rather than siw, because siw can't
report this as ESTABLISHED with an error status: cm_conn_est_handler()
moves CONN_RECV to ESTABLISHED regardless of status, and the CMA turns
it into RDMA_CM_EVENT_ESTABLISHED.

Handle CLOSE in CONN_RECV as a failed passive connection. Move the ID to
IDLE, clear the connect wait flag, notify the consumer with
-ECONNRESET if the provider gave status zero, and wake waiters. The
existing exit path drops the QP reference. The consumer now gets a
disconnect event for this case instead of the BUG().

Tested in QEMU (arm64) on mainline as of 2026-11-28 with KASAN. A peer
running as uid 1000 with no capabilities that sent a malformed RTR
frame, or reset TCP after the MPA reply, hit the BUG() without the
patch. With the patch, the server got RDMA_CM_EVENT_DISCONNECTED with
status -104 and no BUG(). rping and a valid RTR connection behaved the
same with and without the patch.

The issue was found by OpenAI GPT-6 (Codex) while reproducing another
siw bug. The fix was drafted with OpenAI GPT-6 (Codex) and this
changelog with Claude Opus 5.5, and both were reviewed by me.

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/infiniband/core/iwcm.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/core/iwcm.c b/drivers/infiniband/core/iwcm.c
index 4b05867dad895a..60579e2a0999a3 100644
--- a/drivers/infiniband/core/iwcm.c
+++ b/drivers/infiniband/core/iwcm.c
@@ -843,9 +843,10 @@ static void cm_conn_req_handler(struct iwcm_id_private *listen_id_priv,
  * FPDU mode.
  *
  * This event can only be received in the CONN_RECV state. If the
- * remote peer closed, the ESTABLISHED event would be received followed
- * by the CLOSE event. If the app closes, it will block until we wake
- * it up after processing this event.
+ * remote peer closes after establishment, ESTABLISHED is followed by
+ * CLOSE. If it closes before establishment, CLOSE can arrive first.
+ * If the app closes, it will block until we wake it up after processing
+ * this event.
  */
 static int cm_conn_est_handler(struct iwcm_id_private *cm_id_priv,
 			       struct iw_cm_event *iw_event)
@@ -950,6 +951,8 @@ static int cm_close_handler(struct iwcm_id_private *cm_id_priv,
 	struct ib_qp *qp;
 	unsigned long flags;
 	int ret = 0, notify_event = 0;
+	bool wake_connect = false;
+
 	spin_lock_irqsave(&cm_id_priv->lock, flags);
 	qp = cm_id_priv->qp;
 	cm_id_priv->qp = NULL;
@@ -960,6 +963,15 @@ static int cm_close_handler(struct iwcm_id_private *cm_id_priv,
 		cm_id_priv->state = IW_CM_STATE_IDLE;
 		notify_event = 1;
 		break;
+	case IW_CM_STATE_CONN_RECV:
+		/* The accepted connection closed before establishment. */
+		cm_id_priv->state = IW_CM_STATE_IDLE;
+		clear_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
+		if (!iw_event->status)
+			iw_event->status = -ECONNRESET;
+		notify_event = 1;
+		wake_connect = true;
+		break;
 	case IW_CM_STATE_DESTROYING:
 		break;
 	default:
@@ -971,6 +983,8 @@ static int cm_close_handler(struct iwcm_id_private *cm_id_priv,
 		cm_id_priv->id.device->ops.iw_rem_ref(qp);
 	if (notify_event)
 		ret = cm_id_priv->id.cm_handler(&cm_id_priv->id, iw_event);
+	if (wake_connect)
+		wake_up_all(&cm_id_priv->connect_wait);
 	return ret;
 }
 
-- 
2.53.0

