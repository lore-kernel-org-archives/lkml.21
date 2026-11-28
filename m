Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897498;
	b=Ae2NVCMdxGziK8WUmGwypnjR7B5fFdJW78g8+SfoooUAWxvL9bN9FdZgC4SLqs60twxY
	 TvM05nBHewciES85eb6UuEQXMsyUK4pKMB6W8+kszm1ie6FQU0ccprS2WaYAI5TudFUBz
	 W+ZTsk57U7AeB6LqWcZVbhPHc0pBADm+MUXcunpuDhDezopilECZ5iDNt+t12eWKHsqx0
	 Kz2aeT62A+UsESK7I7dmxKXpzbTznxk5C54nIQleBPk+krk+dmEnG+gCuFYdeprsvofTZ
	 rqLlm7Li2xafu2S0AdZjGS5ScH/dWH5EaR7Tvn8MMSMYFR+U8SDB4cvzEN8x6wCbmQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZDOMv7Iw6ayBhrKfYWvXMf0FuUN4Dnzjt6kzJxDfbJg=;
	b=q/CvpYE/WFNwV+z0+n84YD+1Kw4DI2ZH0Buu91fXBKe00F3ECHewpz5ZWqFsZa7ia+NG
	 Wh87xlJOoLKt+JjHvGQCP98DpX4oAkxIpcSPCv6RXLS5Wfr49vinNK7sVjrqvOHrtWcsg
	 HzWMhKNQnxy1Fguz3uQfFhG8qHimd0byjyhKvLFjS+VYcDAm2OXeyHwL0qKKyyL3Q8A7e
	 9QDkyqNjBeBhYUzutsYCju6fqe99gTLHVb5RvADSAKxkAR9g9lSFTmXva2syZhlz+zAYE
	 ADMa42xS6O0qh8mOf/o5ZEMGVlGumyeB4mrE4KsffKWoleSAUnt2ZNkdoSacmMkbK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DrR2+4YK;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66307606A324
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66307606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DrR2+4YK
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c4e670fc6so68989541cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795897497; x=1796502297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDOMv7Iw6ayBhrKfYWvXMf0FuUN4Dnzjt6kzJxDfbJg=;
        b=DrR2+4YKdKSAZtAEFm1Ttv7ipWyEm5P9ESp0eh/A850oHeENpvOUkVgS5PYbC2vnEM
         8MZinCBHYcyW9vCwViFlic1eFrm5yx7RqS+NigEt8a1iFPdKJjf7RaYxGrki9Nfz4FL8
         hV69uWMMUbXgx0WWGkvT9BlFzHGm37PwGsnBZXpcQYMnifZL6RSmdYt3dXvAi5FAHj2I
         y3Z2YexdiG/NQgykhoorLazJbkQecgGgpakMN1C+IXW9u7YD9Htum9/00o7e4RKhYOpJ
         vIQY9WEJlh+suQUift7YmWZTJbIhibWyIJPIc6eOo8um3tPzD1cMAIIHiTEZVmvyJbGh
         j8bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897497; x=1796502297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZDOMv7Iw6ayBhrKfYWvXMf0FuUN4Dnzjt6kzJxDfbJg=;
        b=uTfqAcQ9wCeGZiSfEl7ktiiJm8JqvUvEZQJO+Qp+f9HWj/q2ZYzc2cwCa8ZykM5xIx
         iN4yLrk4hHTqrNKmPZrgWmUjVcQDpCTtG3JDkewEThasS2/eN8ZPjrGN6fsLsbeg5way
         10MpdVEtVQZ3N61DCdgC+95HFNqnqE+t1YrVBipUUN81xLz/pEX2eFO2zJ74/wyR+kmT
         +V8QEyYaeAi7M95TR35pkAApgNXNzISrHc1qZcj56gNSXZS/6bYsep2g4RopErtEM9CH
         SiXUL9Pdw6ccJjDJow+dKdG5VK60qs7pP+GnVoEyLfaLQ/ShfMs4HJxW019vhX48r4uX
         c2tQ==
X-Forwarded-Encrypted: i=1; AL+hErEFIt1ieGsrU6iP5EANoKxhjkcOAObXSj8CKZInUp1VSrvZ4tIYnIhreikEyMzII7VQ4OTCDMA+vZvpqow=@vger.kernel.org
X-Gm-Message-State: APuU4Z867NhqEP8tUxEGjRsBwbKGrX9aTzjibb5tq8udwF+yBY0jSq1X
	Xe6Dmxg/swTSaJzV9W9BbUMEe5dgGzUxucqhqwIf7lpwd8sV8Vbb5jkA1dOv5vMszN89gCnpryB
	YRpRtCyo=
X-Gm-Gg: AZFdTZeSy3oCgh4+Dlvwz8ErSmMqL+w/HMzQEIBiUwv/kUdsXDDdrMdGsi5WszueSSW
	EPxnDGVxtSOMEXzWqUcA6eaym3VdYDkMRhaE4fIOqcdhZD2Ju8TYPSP7z7xYLPzTbblZYvN4LsU
	e7RFJz6H/mLAWMUySLBBeg4mAPe2/w5s+riowuaTON7xXhCuaTgEu/cH3mtvQ39o5ow6zHSJ/9G
	kb2IjEjzMETcSRnPTFMy8blJvEnQIYz3hAZH3Yzv8EjsJ+QCEe64LejODVHWzeTsO9oqHt/hEPn
	qNeO1hgjXzIyEwuB/FCkxgG5/fLMUkTZAZVyrBzv/JpJRDNfEEv3peFqIQWkx7p7MSFIAqVwwSZ
	SmMG8a4eDt+THw/OOb6tDSn69pvg72JDnlqZ3L6Der9Gj0vyCLBzL7LBVDg37TDDW8xqh6x5J/N
	C11rqqbPy/hQSqH6N4V/xGLLh86XmmNZKKtq4ZmjrLSJVBruyFwWID9TzE1BvorCgl15pitBIfE
	DQ4gqvgU1IK6V9srTxVQ5m3xmRvAa3vazXpn0o4/K2lKxOeq4wTZZTjdtiWTUW5l8Hdb5hA11Az
	5nwznI8fMPJ6J5AIjtEBfe5yrl/32LzsQPkIGuob14sic5AHmuKAmWey6vCvk3xlcB1cI6MJaq0
	M1KY3ID51HPWBZQq/xGf0beU=
X-Received: by 2002:ac8:5e0e:0:b0:55d:32a4:dbff with SMTP id d75a77b69052e-55d76a1fd20mr518924601cf.36.1795897497285;
        Sat, 28 Nov 2026 12:24:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78880604sm241560061cf.24.2026.11.28.12.24.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 12:24:56 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 rdma-rc] RDMA/siw: Fix NULL dereference when disconnect races the RTR callback
Date: Sat, 28 Nov 2026 15:24:52 -0500
Message-ID: <20261128202452.45307-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128140843.59029-1-bugs@stellman-greene.com>
References: <20261128140843.59029-1-bugs@stellman-greene.com>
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

siw_rtr_data_ready() releases sk_callback_lock and then calls
siw_qp_socket_assoc(), which reads cep->sock->sk before it takes the
write lock. A concurrent disconnect can disassociate the socket and
clear cep->sock in that gap.

In QEMU (arm64) on mainline as of 2026-11-28 with KASAN, a test server
accepted an MPA v2 connection that waits for the peer's RTR frame. The
server calls rdma_disconnect() when it gets the ESTABLISHED event. The
peer sent an incomplete RTR header. With a test-only one second delay
added after the callback unlock, this oopsed:

  Unable to handle kernel paging request at virtual address dfff800000000003
  KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
  Internal error: Oops: 0000000096000005 [#1]  SMP
  pc : siw_rtr_data_ready+0x218/0x2c0
  lr : siw_rtr_data_ready+0x1ec/0x2c0
  Call trace:
   siw_rtr_data_ready+0x218/0x2c0 (P)
   tcp_data_ready+0xd0/0x3f8
   tcp_data_queue+0x1898/0x506c
   tcp_rcv_established+0x94c/0x2e80

Take the callback's socket write lock and check that the socket still
belongs to the same CEP and QP before installing the QP callbacks. If
it doesn't, do nothing.

That check relies on the socket being disassociated before the QP is
released. siw_cm_work_handler() closes and puts the QP before it calls
siw_socket_disassoc(), so move siw_socket_disassoc() first, as
siw_qp_cm_drop() already does. The worker now restores the socket's
original callbacks before closing the QP. The ordering problem was
found by code review; I have not reproduced a fault on that path.

With the patch and the same one-second test-only delay, the incomplete
RTR header and rdma_disconnect() test ran without a KASAN report.
Without the delay, a valid RTR frame connected and disconnected the
same way as on mainline.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
Claude Opus 5.5, and both were reviewed by me.

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---

v2: Disassociate the socket before the release worker closes the QP,
    as asked in v1 and following Sashiko's review of it:
    https://lore.kernel.org/linux-rdma/20261128140843.59029-1-bugs@stellman-greene.com/
    The RTR callback hunk is unchanged.

A reproducer is available on request.

 drivers/infiniband/sw/siw/siw_cm.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/siw/siw_cm.c
index ed49818793ddeb..9fa25c287dc1d8 100644
--- a/drivers/infiniband/sw/siw/siw_cm.c
+++ b/drivers/infiniband/sw/siw/siw_cm.c
@@ -181,8 +181,15 @@ static void siw_rtr_data_ready(struct sock *sk)
 		siw_cm_upcall(cep, IW_CM_EVENT_ESTABLISHED, 0);
 out:
 	read_unlock(&sk->sk_callback_lock);
-	if (qp)
-		siw_qp_socket_assoc(cep, qp);
+	if (qp) {
+		write_lock_bh(&sk->sk_callback_lock);
+		if (sk_to_cep(sk) == cep && cep->qp == qp) {
+			qp->attrs.sk = cep->sock;
+			sk->sk_data_ready = siw_qp_llp_data_ready;
+			sk->sk_write_space = siw_qp_llp_write_space;
+		}
+		write_unlock_bh(&sk->sk_callback_lock);
+	}
 }
 
 static void siw_sk_assign_rtr_upcalls(struct siw_cep *cep)
@@ -1214,6 +1221,9 @@ static void siw_cm_work_handler(struct work_struct *w)
 
 		cep->state = SIW_EPSTATE_CLOSED;
 
+		if (s)
+			siw_socket_disassoc(s);
+
 		if (cep->qp) {
 			struct siw_qp *qp = cep->qp;
 			/*
@@ -1230,10 +1240,8 @@ static void siw_cm_work_handler(struct work_struct *w)
 			cep->qp = NULL;
 			siw_qp_put(qp);
 		}
-		if (s) {
-			siw_socket_disassoc(s);
+		if (s)
 			sock_release(s);
-		}
 		if (cep->cm_id) {
 			siw_free_cm_id(cep);
 			siw_cep_put(cep);
-- 
2.53.0

