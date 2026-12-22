Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940801;
	b=d7UpXNFNoRF1BMzfzlIv8HQEfunwiJ+JBEea/QE9UhyEKAinzmzbZLN+qct33E43tw8X
	 TmA7DGQTQddHVLB55HJq9FqyHloLy/hFMwng4g/fsKqTgeGuIb33XYscNOjeRwoz8RCbd
	 Athe/wjQB5swgfKULzwaeTO7Lv4wSR9T60XiD9VQ6OpMA8g1sLUR6f8f3jIjwe8DpJf1n
	 AAKJ4C3tSyntDC16tjN257wrR49sVy9Y9JU087BNib2BU6V8uB8jZgp5hEJTYFKJapAR0
	 N0ZoeNh2cduSAgeBhkPrTkBN0vxgVbtKebVUFv7f500HrmNVgnNIdjSubYG0hSIvyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
	b=AG2rMMmY+Iu6nVpCbpN6ZgZeOZpyPAN+ea28kv8+g1Jxp/7hfr23GKftELwCcXB/JILh
	 kkzIGjwlhGR0tAoOTv/d9t1i2XT7zg4S0/bFIqr+EDpYYdu3wyGapIlagcuf/KjS0692q
	 68NxVBkth3ybMK9eYoVyhq8O3VWz+PWzuzSiTIr14zfu9OQDacMz9AcaAJtaSPrL4hDkF
	 jbsbVHWjmZCJZIwLs9+4Lyy8HfKLPRs0nUixzdT0fHg6SBwx0N7lUOc57JgwKl53182F3
	 6OV9lcLUpXwW9td3TOXeaTwu43jmrDQjgbw8/aVdwVirTxM7UBJPWVwjUJty9W9pCVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWayzAu7;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8793F606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8793F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWayzAu7
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f720af013eso5063345ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940801; x=1798545601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
        b=vWayzAu7J8XS7s9dQNsIQVvcUmqu4+2mWwYoEqUr2DQH5U1WBm5/FVc9QiAuhOzq+3
         A9uwzHRdOuA0eYkGxZ5g4qRS5A8PoZDm8wwZ2kBJsewbE5kCDZ071D1QXRbNWog2nNHC
         14OMTBQA3ybGamwBF+MpOO5mNYvTEfs6H77EfeorrGr2VB/UJtGZn/PZhwzyO86LGU/g
         jA1o5LKCiXUPHyXnAtxK4Gb4j1NFFE1ZVRClUjKQ2bP1FO3LYMUUNOApGr2w6tXVDtjk
         7NVXxKOELCDln1AgFDXtyCQnWyl6Xt3EaUi1jLcUav0QTy1sIIQ6eJASSezeKyvVmN4K
         M39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940801; x=1798545601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
        b=mDzi/vTIzkH5o6hGHF9OJ0o/9wCM8JChiYDS3UgIXwDiWvwZPZZuTMoWUnmdA75wz2
         g4Excdx3JWFVJcZUL83pbllgfI8EJfmOrfn8pW7KGXEBt7xpapNaLeXcHQdkPGAqNgY7
         Z8m7JgWcmFnG2kuiNtyiiW3DjwG88srvm1J1p+QaCle9SVJCtW64jK1NGcoU+EuDZnda
         bon4QR4HdK7QGi31EnTtQKzhWvWzrLVbxACuJqNLyZKS0PEsrRHT+CT2d11+dkaeFWJ/
         WSjF7+m4XrNBJGX210q4cdhi4C6wByhS4TVRhb7UsoUqmvE/O0JpcP+wH3LjAsGtfkHD
         0BWg==
X-Forwarded-Encrypted: i=1; AL+hErG/BYvBYIGVL6udVpaRLjhzEc92V7rhExeaFe409y+i2PRuSHTvXsuywVrtR/IB5Y+37lXVoPYfDaFFMjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFfFuZT/qNpQMZVz0vmbU4vinZvYB4p+miU7y1fSPtBBIyJ0rD
	IY8p8sAhyDYbKoaRL2WX+qJVZg2k9ajxBlHVH9PRGFUYiO4tEs6XDGXf
X-Gm-Gg: AZFdTZfNOZN/7P1UPAFH+t/Uy2t1aRqYxMcwVXy9qpA4daib4dDwCFdPICYvE30Hx4b
	EZ/ckyyIMPuWFqraygWHJeKyJLGTSyau3zS4wSlrZEtlAQNV41nDt+aqgcas2ypAXK52+PgSDG2
	ACylvT0tPuDVsikG6Z/w/qNgE8FdeVvSQfadw4GBOKwMOFPYYeukT5bVWXee/5NJaZkbbdi+Def
	YTyU6jHUY6+4OmLwAj7HME7vU+tO2ll1qzR2a/SdAr1odHEHtsRVqBuJmGQAEfIPKuukk5mhUJt
	1HLic1Vw9fc6XkWM1RHt9CpSOydUbfnAjMNUZTYWCnlB2SNxhqClhFX8Q1tffehR9/1ruwFAyZS
	2uLnKTNquRNa/55DjCOhot5Zf7qKoP3nwvX6eggskVJnzlDcF3d+EccZGF2+WNhdKJQaWJU/KPM
	eF457AMOXJVuusv6dc3qNNTKNj2tWaZg2ZmchWXEiNWlU9D0/zE3X4Kx600a2OqCbX6LFzqwtfH
	UweZMe4z+wGWTogemwQX+QRJUbWJjH5Xb8BMTPri8JGbrZ9a3SwiUJEfSgDfCOchqeodjFUb447
	HYgXYzz0txiQPMv4NP0SNURA08Z5yFFpNHev4j6bbVBTUvmmNVAK4QoHBoginDP9wZQUBzeIpHq
	gt3Q2V3ARLqHd9EKfOkG1nd4fIzeFyCuMDKrumjQXRpOMOtWW3bOVQF5Dn3hNjT3qqq1Ukkdce1
	k=
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr12047665ad.58.1797940800604;
        Tue, 22 Dec 2026 04:00:00 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:00 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/4] rxrpc: Fix call not being disconnected after being aborted in recvmsg
Date: Tue, 22 Dec 2026 18:58:05 +0700
Message-ID: <20261222115807.289718-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222115807.289718-1-ihopenre@gmail.com>
References: <20261222115807.289718-1-ihopenre@gmail.com>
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

If a received DATA packet fails verification, the security class aborts
the call with rxrpc_abort_eproto() from rxrpc_verify_data(), which runs in
the context of recvmsg() or rxrpc_kernel_recv_data() rather than in the
I/O thread. This completes the call and sends an ABORT, but nothing
tells the I/O thread, which is the only place calls are now disconnected.

The completed call therefore stays attached to its connection channel
until something else makes the I/O thread process it, which may never
happen: rxrpc_call_timer_expired() and rxrpc_propose_abort(), which is
used when the socket is closed, both ignore calls that are already
complete. In the meantime the channel cannot be reused and, if the last
socket using the local endpoint is closed, the connection is still in use
when the endpoint is destroyed:

  rxrpc: AF_RXRPC: Leaked client conn ffff888003b86800 {5}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Any peer that a client using rxkad or RxGK talks to can cause this by
replying with a DATA packet that does not verify.

Completing the call there is also not serialised against the I/O thread,
which changes the call state without a lock.

Fix both by having rxrpc_abort_eproto(), which is only used by the
->verify_packet() implementations, hand the abort to the I/O thread with
rxrpc_propose_abort(). The I/O thread then completes the call, sends the
ABORT and disconnects the call. recvmsg() still returns -EPROTO, but the
call may complete slightly later. The abort trace line no longer carries
the sequence number of the bad packet.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 03fc55adf876 ("rxrpc: Only disconnect calls in the I/O thread")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/ar-internal.h | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index 865f05fe37ab..3447f9ab3bd6 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -1444,20 +1444,6 @@ extern const struct seq_operations rxrpc_local_seq_ops;
 void rxrpc_notify_socket(struct rxrpc_call *);
 int rxrpc_recvmsg(struct socket *, struct msghdr *, size_t, int);
 
-/*
- * Abort a call due to a protocol error.
- */
-static inline int rxrpc_abort_eproto(struct rxrpc_call *call,
-				     struct sk_buff *skb,
-				     s32 abort_code,
-				     enum rxrpc_abort_reason why)
-{
-	struct rxrpc_skb_priv *sp = rxrpc_skb(skb);
-
-	rxrpc_abort_call(call, sp->hdr.seq, abort_code, -EPROTO, why);
-	return -EPROTO;
-}
-
 /*
  * rtt.c
  */
@@ -1500,6 +1486,19 @@ bool rxrpc_propose_abort(struct rxrpc_call *call, s32 abort_code, int error,
 			 enum rxrpc_abort_reason why);
 int rxrpc_do_sendmsg(struct rxrpc_sock *, struct msghdr *, size_t);
 
+/*
+ * Abort a call due to a protocol error found outside of the I/O thread.  The
+ * I/O thread makes the abort and disconnects the call.
+ */
+static inline int rxrpc_abort_eproto(struct rxrpc_call *call,
+				     struct sk_buff *skb,
+				     s32 abort_code,
+				     enum rxrpc_abort_reason why)
+{
+	rxrpc_propose_abort(call, abort_code, -EPROTO, why);
+	return -EPROTO;
+}
+
 /*
  * server_key.c
  */
-- 
2.53.0

