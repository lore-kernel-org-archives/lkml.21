Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940797;
	b=yb/Gr6DBrMfyAVTjkpCAds+SL69l3yUVgy1rd1XbQMp8FFQS6JMF2mPszkIcQpW56YAR
	 hhG9DpI/4CMqHvRlO2rVNNfWmZ3dsZTlFNrGDMQR1TayINfo4s3022Sa7ac0heaqCemiz
	 Iha7XvrfZY9rI+5m+HiktuYXnELZe1r+nHN2q7m6kDI4SMWTb1RdqZRUpIsWYlX9ctr7x
	 THTA1HnVSrqXTUIEJM75j9prmIKydhe2XUA2CjT78lDcJ5p+zYLanvQc/WQe8joW7HgvB
	 9Ex/DczAnUF2m/rF1zUM7BFpKvu32FfFB0PCyGj+hL6vxd4jJmqAzI/TZSMPpnGIYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
	b=ajLsgjWqA6aqbPj+KcIw5jIYKgq+067E9OAJCJ1Mx8sEifI0Y/YrzsCI327hyi27o339
	 2/PM1IzQdh89HJA4d8+zbJl1ApsGJRLMYpbs5ge5r/NW0ws5HJ5Q+RG3gJAoS59Dn92rq
	 iB+ZAlM1QjXKhVpkq2pTLQoRizq03IHf2/J6AUPqI7sKLtPJdkdQLZ6IaN1P8v5nOQjP5
	 ExnF6JhgDw5N7uIVkL7hpmNZmboQZCzt2R65SPnBD28B+iPX2lHq4l5HE6nV9dc8KEzrA
	 WKd0d51OZ1eU0lwaVbax3dQqUb7ZOeNhRf+HPJ7/QpdcW49+5xRAGjqxG4Mixfa09tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvcVds6J;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A139606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A139606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvcVds6J
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so384194b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940796; x=1798545596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
        b=qvcVds6JKB0DjotIZGUWRI3uffgpUyii8Owje9EmAeAUCAhlvValbXocfrxvlfn247
         yrjgaO/ZoZ+n6VWdjDgulmn8a/aBhfOFIg6nJILZ3/m8o4cVH6bmRlqU3uv+OMSt/w+y
         E+2NJ5jU9x9AZhC+qyIEX3U3jBRkWESIsgmFpPPzbJ/3Dyl6yt5kZGCgIdfsN8Z3fndM
         4eFXd9POoW0hYp86zmaR0PtlvsXJTrNpxnr8lDi/pO0u6w9sjN4aytIqkzUnjRlFnI5Q
         4PTEGy6BglSsKqdKB505mWyVuCLY0PYdMb1g2Iax8IRyiFnkwnlR5qgvCMDc0H4rPg5F
         Vy5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940796; x=1798545596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
        b=rDciWMe7cJ/waGIrm/8aQNjiawlBou7W6Uimby7J8A3SrKattibBiqTU8mpC6qyl/g
         o7IoZIkJyL5+l2yhYv/vW65FFUIm4f1NZizIKEsQQRtW0aKfyUcU08HsClUc3eGyZDyK
         HTJzrlQ0kTMxVRyjxjaIp5//pcXO9FcpYqVZeeTBphsBQ+U+CA9Hp7pmidS8cIyW80h8
         boFmrK30TTNvDyTDLqDp98dK9h+ZCZ7wHcqOxqKkzSwBhksHRfAJ2HTGnx+dHORl747+
         lOCy5g7Kwedbw64AVSmyXqDe3ff8hU0Se1tBSxgOgg6FXKiSUVUb7dj304TfRGNJ5yH4
         XW7g==
X-Forwarded-Encrypted: i=1; AL+hErHeNpdQ+hipkBKh3h9IpbMl5qrcmKi9ZE41Ij/E/zMOP5OAy+KZP5ePNEy618cxpeXg/QMauFufdkYk2WI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5si0TwN/tA0rFF50Uxnc7NdOr1p7V4uAm0liezlQzKsFisvpf
	Ku8CTIix1b/NTgBAaC1xghyLvmFGuDai5xAkdJqjg8kEzNwP5C7Gkrci
X-Gm-Gg: AZFdTZevbu/8YNJKlLkROvgBEWvwOs8FUvyngyDpJDJ3IZ7nEVOR/3jfTKC40oif8tK
	xpOkIaDjjrY5DXcCYpANVJMO6NK7HyGoNv3bSSTIJB7thDj5WhbVbPKwozchfw4JUNve+dFf45S
	waeDiTpahrhNWJa3tl3BMcpn9uvQ1ENHdVkvNgtSNNVqs57YTJnLGocm72N5+mY3LlvUNk28OcU
	WGm0JJw1B9T96i84GqVpNq69k1HIRejUmN8Qg+0ThbpprHFPqMohEa2iVwSHOaOHPa7vSqQf9T3
	Vv5C7l/xfYWGKroUWRXMMf+KXhzjxg+ZROXQp+sy+26BZbm8siHuwxuPG1Xj+2pScpLu6F9d0IK
	+cyxgm7zOyHt9vGX8hXK77XodCyHkg1tH2qEXw0AQnbU65A58qKgGhmLNuGVvzBNY3QRFH168xr
	vo0WrgPFuKGIkUKMY6dKWPNy9XKNg6A4E6XXH9A3OA+QN78YRz9e71Z2XTBvrBA6tqq5aCRfuF0
	ZS45RAvRL7S4fO9sQB7OxIfFeXplurJyHaUW7on/mMyiTDbKaQlmcosgn5dC1AatgHarjJ7glrz
	vxGgUMyKkGN7LME3WlVoW73f/AW9V4tQfJzCcdOD92/gn/HkeBk0vTrCbLyXvAdlsNQ9gZA+gYa
	+BbbIFnjmFquRthdMSqcEMcBSzwKkCPZrxSSTR3NvkXOOaAHKgpYVhhMlLQuUxl/CWNrj9tALdO
	xP
X-Received: by 2002:a17:902:e74f:b0:2f7:34a0:8e86 with SMTP id d9443c01a7336-2f772267ee7mr15650195ad.66.1797940796247;
        Tue, 22 Dec 2026 03:59:56 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:59:55 -0800 (PST)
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
Subject: [PATCH net v2 1/4] rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
Date: Tue, 22 Dec 2026 18:58:04 +0700
Message-ID: <20261222115807.289718-2-ihopenre@gmail.com>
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

When a CHALLENGE packet arrives for a client connection whose security
class provides ->challenge_to_recvmsg() (currently only RxGK),
rxrpc_post_challenge() walks the connection's channels and dereferences
call->socket to test RXRPC_SOCK_MANAGE_RESPONSE.

call->socket is never cleared, though, and a call can remain on its
channel after rxrpc_release_call() until the I/O thread gets round to
disconnecting it, by which time the socket may have been closed and
freed.  The peer can then make the I/O thread read the freed rxrpc_sock
by sending a CHALLENGE:

  BUG: KASAN: slab-use-after-free in rxrpc_input_conn_packet+0x3c3/0x910
  Read of size 8 at addr ffff888003813340 by task krxrpcio/0/95
  Call Trace:
   rxrpc_input_conn_packet
   rxrpc_input_packet_on_conn
   rxrpc_input_packet
   rxrpc_io_thread
  Allocated by task 92:
   sk_alloc
   rxrpc_create
  Freed by task 0:
   __sk_destruct
   rcu_core

If the flag is seen to be set in the freed memory, the packet is passed
to rxrpc_notify_socket_oob(), which takes the dead socket's recvmsg_lock.

Fix this by skipping calls that have RXRPC_CALL_RELEASED set, as
rxrpc_notify_socket() does.  The flag is set before the socket can be
released and the socket is freed by RCU, so a call seen without the flag
under the RCU read lock still has a valid socket.

The CHALLENGE is still answered in that case, by the kernel and without
application data, as it is for a socket that does not manage responses.
Dropping it could stall later calls on the connection because a Linux
server sends its CHALLENGE only once.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 611c790bc6d0..474db9952b11 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -451,6 +451,15 @@ static bool rxrpc_post_challenge(struct rxrpc_connection *conn,
 	for (int i = 0; i < ARRAY_SIZE(conn->channels); i++) {
 		if (conn->channels[i].call) {
 			call = conn->channels[i].call;
+			/* A released call may still be on its channel, but
+			 * its socket may have been freed.  Let the kernel
+			 * respond so that the connection isn't left unsecured.
+			 */
+			if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
+				respond = true;
+				call = NULL;
+				continue;
+			}
 			rx = rcu_dereference(call->socket);
 			if (!rx) {
 				call = NULL;
-- 
2.53.0

