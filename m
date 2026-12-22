Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940811;
	b=KPiwxxd1I6Pv/IW1E1oQfBx3BipFvxEQvFS1EXfMYQJaKa3nCBZd9ednFle6AVPEiuiK
	 KVZrTRtWoyLGSvSt4r0zE019awBg7qtpywI+R/pvUgwgaXYyRryp7U0hQSlKZFcj/sjaL
	 iecE+Ws6Umn5e0SeqX42pIKfhMm2egNaPIsWmV7LeG8AtLND8FifreCOxou21rQrfXspe
	 0jUQFbxM8oCTTfy7MDJSSp3VpEe99WL8tI1Is9Ogkx2bgsj5Mht43yrNXOJwF5LPaeQYy
	 nJlniUShduTL2ak+WROtASGKWo0j7gTJJPojHWF0GXBfQWS0sp+ztUPO6ttlC8H7B1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
	b=wbD/inBxaDrd9I3SKzkyvJm58aZnUU5nU1+8lM/QQsFVwqI52ZT5+a9cK/Y6bF4pRKh1
	 t4QsAh79lPg9Wen2Orxlee0gpJWMZ+WuLZaib/xtLdCCmMXUSBpHnneWRECvuQ3xPojKv
	 IorgxbKbN0xpob48BEWWn5cUpwaNZKMiEkOkj6OfDU/d4k/CSDI+7Xcd50aB78vUr/hi6
	 P8bYR8q0s3Ch0F+wolwFLaY75MEjaN2m05VtBRUeXs7+QWA/0FqFjY4S+xVvH3BU11Mgg
	 o8KoNYCZwKIo7PLuhl4uzpFAdpoyqGS1w//VIVZRhB8yWVraMlVa+ifR/KBbr3TzNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we1uPUiQ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF31606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF31606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we1uPUiQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71743cfafso4557555ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940811; x=1798545611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
        b=we1uPUiQV6KZ4zfWqAywbpMr4Ef/9GJQwDGLM9kw1FvNkMBgscLqhG2ZYQMPWKxmcJ
         t6RZ2esWYE858Oe9HUoWsUO9O/5ZBlo80MAzram8BS7hdCC0LikGgj/Sau++tCMqgQi4
         LMn+H25L5DnnpamRIH83hXoHGqnodBs+CbwGPCebLktdNsWJ5TSHC2GlE4Tz7UJp3TnZ
         1Nx88IKqzUJsroWtSJfM0NGCdVJIQRgolP2+x9+hVzh9m7jf9teay+zlp3RB6eG9kBw9
         fElH49AM4DGG1pMSpAvUxXtLg8xFv7rDVdsAS5FUVZGHvY8wzAzcjmGIdJGVsNTyltiA
         4dIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940811; x=1798545611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
        b=wvycWjoNMhqva7CtbSJWClo5PNsPioFXlbyuwZQ4goep0nF9VZezNfI4HJ9btO+xZe
         EzYCF/mbk+xzIQH0wxFwlLpUMNM6HaBP3GtwJRaCs7LShLVU7lfsm95ZTH2xfiTosxNs
         NtcDUMBn3DpOqlVSpeewoF6eHW7xmI53PgoY9MK5VTTcGvwCuYZhfAL5LycqbQxjR521
         0tVA6B9N7XtbQ90ij9s6F96su4+EkV2fRH+QlrXXfip6BrEf9Aa/wEfRRzdjbF2rX9FS
         3yyg8/VLaDzLNvJrYG32TMEMQb+lw8JRb9nruudVmRA59g9mCGp3veBZ9BumzBsNDH2b
         b1Eg==
X-Forwarded-Encrypted: i=1; AL+hErHALzW5oj79u9b3iTRIfUU58tFSf2AfyVn91RRaL7nSekOhlbA3vktSTJ7UUeolN5jX3isYUzQbqnc8JMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGngDpr2uVbhuZJnhpy+hfyooGqs1v6IRxy7PKPuLWYkcQpiyhq
	hAbuNpjjx+6ODaYJEJemWsdNca9cA2Sx5yS0PIr/43bPEa/Bkw21VWWr
X-Gm-Gg: AZFdTZfrvS3jnjawUqPbib4NTzmoSHe7uYVGuOr4ZqPST8Yls+G7jaiXe8hCAoW+XKN
	RN42NOhuvMrTbZ3IBhNxovrIjgJtOGU2ofM1G3EjhnOmnsoCXQD1CHCD2flAniUwm5d+MlxglqF
	V6tvutG9BlTTKKMsLfkDnIa2vcxwJTavB5Mft6VWWw1soq6WwkK8/y+MYNq9moyKq16Iw8wPkL3
	HkzSlT5USiCQkzYA/83m6qs3ZT6wxki86dWglcYu0LHjuLfXLhpu687KFkgvLpMp1Ly3Dun12LU
	O7pV46hgibBDof6bZrKU0Afbwwyitz47btDnA/wrh3XqDu5FiMAlg46eaiuj+pgDURQQgJgh0my
	w/u4Zjb9PLoF3rMMsUOfk/Cg1W1zG6npYL3WyP/M2yudRoaAu4hOe61QdZ1e0Iq3nWdaiGeObzw
	OeIb4jTRJXJIL4Ky/BVh/y80bGcBZ4H0C3rAoi7pQtKxRo/ZcI4pbXgJG6SFJ5CyccyF5qwHlpp
	pCYCbsouNN8jhJEq3pXqtXjk46lAagQkVMY6rdM+vH4NuQ4zuzilGZEYAqNNB+bPWNKgEYe1mWk
	JrVxIPlDdex97Z8EL5Vem8O688tVC+k9HyfhM4fZZQUC8EWjIHsYgOm1ecZ+rjLC0sOtNhfNIuo
	xNOGNdpFnFWobU3gRR/6ueW5EoyZnwcbCvjQZY46CUJl4E03IjR7S1GY9QXFOVYRYB/VdW+zPfF
	VAqusr95UPb+Jv8SYzgurU
X-Received: by 2002:a17:903:1a0c:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f77228d1e0mr16648345ad.9.1797940810784;
        Tue, 22 Dec 2026 04:00:10 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.04.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:10 -0800 (PST)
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
Subject: [PATCH net v2 4/4] rxrpc: Fix release of the ID of a client conn displaced from its bundle
Date: Tue, 22 Dec 2026 18:58:07 +0700
Message-ID: <20261222115807.289718-5-ihopenre@gmail.com>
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

rxrpc_unbundle_conn() releases a client connection's ID when the idle
connection is discarded, but only if the connection still occupies its
slot in the bundle.  If the connection could not be reused (for example
because it was aborted) and rxrpc_add_conn_to_bundle() gave its slot to a
new connection, the ID is only released when the last ref on the old
connection is put.

That ref may be held by a completed call that has not been cleaned up
yet, so when the last socket using the local endpoint is closed,
rxrpc_destroy_local() can find the ID still allocated:

  rxrpc: AF_RXRPC: Leaked client conn ffff8880038c4000 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Fix this by releasing the ID in rxrpc_unbundle_conn() for a displaced
connection too.

The ID is released again when the last ref is put. That was already so
for a connection that is still in its slot. Only remove the ID if it still
belongs to the connection, in case it has been allocated again by then.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: f06cb2918936 ("rxrpc: Make the set of connection IDs per local endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_client.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index 48519f0de185..a9d2379d5a52 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -40,12 +40,18 @@ static void rxrpc_activate_bundle(struct rxrpc_bundle *bundle)
 }
 
 /*
- * Release a connection ID for a client connection.
+ * Release a connection ID for a client connection.  This may be called more
+ * than once for a conn, so don't remove an ID that has since been reused.
  */
 static void rxrpc_put_client_connection_id(struct rxrpc_local *local,
 					   struct rxrpc_connection *conn)
 {
-	idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);
+	unsigned int id = conn->proto.cid >> RXRPC_CIDSHIFT;
+
+	rcu_read_lock();
+	if (idr_find(&local->conn_ids, id) == conn)
+		idr_remove(&local->conn_ids, id);
+	rcu_read_unlock();
 }
 
 /*
@@ -692,6 +698,13 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 		rxrpc_put_client_connection_id(bundle->local, conn);
 		rxrpc_deactivate_bundle(bundle);
 		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
+	} else {
+		/* The conn was displaced from the bundle by
+		 * rxrpc_add_conn_to_bundle(), but still has its ID.  Release
+		 * that now rather than when the last ref is put as a dead call
+		 * may hold a ref beyond the destruction of the local endpoint.
+		 */
+		rxrpc_put_client_connection_id(bundle->local, conn);
 	}
 }
 
-- 
2.53.0

