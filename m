Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470308;
	b=0l7YED/ESucJyQElBbqJkP5g6qGHTBfTjtyXd29fSUJULVJIMZsKPc1RRLYIXRRtLtii
	 MSwJvVD5u5pszrW0ADE1r/TZVHoMHHcyvj6cp9+//iPzDnSHjc6SRj8YYecnwDILdAtdf
	 3f/OQOwxeba8gkLu0TsPiQ0duHU8VoL08Oa3M/jtB7wW24YEW26/58SC2BL35wbABZUXj
	 uZniYtnkIwhG5PdlrActNdvfvH9N7PEWYN598gaPvN4ToNQEinSOceGPyKR9QhwlhG0XL
	 /p0K99j6IITMwa9n13JzHwXPbFBWBgkvIGHr0Kiu82ytFWl53yfAAsr+wb7lI4QMfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470308;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=NgQYRD1d1uRF4aPFKqKIMRuFG69ykW/AK0FXaIvxxQ0=;
	b=Di2gITvv9QI86pP4WYAmaNd03z4cDMmqPYyZTR9wueoUSmjRKwyuV7jI2xlJ4peBSPBB
	 vogvBni9UFbi25h5IN6TbLdsAQAe//NtexGn2nFYDvG9Frwax/irmvRg0yHmfb+ymgcl0
	 WK1eRV6NcERPIqt/wlhRHYZta0K5g3A48i8qIL5Wil9IYX9A/+lKnI653X6AcfSCjxIQs
	 lco8+ycH6Db0QVEqdzmqiF8SzDSdDX0h9zNQN/OS1aWlBDGwDVfe5+ZxDTkUbYiw3mBfI
	 1KDroL3s6e0w8r9nDFJkDheuY3bywRYZQj87sZCrDT14InLoZvu9bfoXCNA/I877mbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dl5t9aUW;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603B8606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603B8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dl5t9aUW
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so103010a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470308; x=1798075108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgQYRD1d1uRF4aPFKqKIMRuFG69ykW/AK0FXaIvxxQ0=;
        b=yO5GRGRle/tsi4liqqRuD1Y/dOJ0MTxE39rCJKB/1M0AbZzupjyI4CLwt1iR6D6YWO
         wShZ6iADtW20sPBnHueAWOjJ2MoGwQvKkUVtAHFtNd4uubDGMiOUZVD1EWr0suoGPZQS
         2f2pRDIB8c4NptR+1q6B14meV2et/X9+wvF/HHhtN1J5ndOFa6tgSXUrh9bbF8nXM9U+
         b8hRMsw7DnqI5z06142MG5J/ZtjeNnQhdQgG2QaL3cNib028w3rmrIjP7hAhtNZqYewM
         j6o4SQHgip3UFRgUq4ZX1sZddVHzERbGWuiizL6nZ7CxYDReo5sawYxSCFtkn0iJ01QN
         qSkg==
X-Forwarded-Encrypted: i=1; AL+hErFDD3oAPVc8333VPJfDxdLlEChfdASpIPQ+oISHuA/W0Nn0qjyYLGh7CgtCH5ZtWQd11jgNDPoLeio0NUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN5/Tqcic1umfuEtnvg2iCdYlh9Y1GTERStM+lZ0MtGrf9bNwd
	kG9SPLAHXSEZVCOI7hdOQkTInrWQxxy2Y2N8cClQIebSxFZpjUEWjyqqd3eF4IjpfcqcJ2HX7wa
	MwXsDCP+RL3S10c7B6UYsZXz6AysUVFYvBXgD/c2PwrL6gNj5HPn/ETgEEpNw9iPTeFv0Tz7ocX
	+WbhFmAL78iDWfiyVbS+2GxO2TwVzwpUToc10+5AR7Jd+K5BFGF8DQyt5UDZVfdM37TCJH+Jhx9
	HOzHB+boEUL22ydN94Q8+nb
X-Gm-Gg: AZFdTZf5eFXN4k/HnAeqcrTtKW3/WKSEut/E4VTezOG0fzu10L/HeJdmqyi3eX4rI7R
	cdFCL0/0L2rWgZCvFYwHCeSC1RO5INKKsgLXWv+r5hWWWTIf5mzJTJHca9yaKnNr0kh7oLGC8xW
	eHoUiFsyHBU0GUNZjjA97LI6fM+tV6KITygLVlkcbYhjdPHyIzoUl1ARzwuwzkfsifxBqMvnhFi
	e3RnMM/ahe/dJ1b//3TkVDfR1c9mD2tzxQ/2pzVp+renoF9VuRQ/0puqL1ETSWUx/cLva/Yo8ay
	Yxvdx/EcwsWxzsGrjZnNy3NOql4ZtKxfOEqIO2ORHIvK+w0tNTMealL5y8sP9emspzDGfS5K954
	Xp97ShZXp2wnMEYj2WjGW2SgzO0k8V1pZWLJ0FelWehwormaUdBAbTtKK2IURuth1LiogTQAjGE
	1CseCf6P3TtlihU6WTj1uIlcGJ9Vo2XvZ361ReUatkmx579lTb
X-Received: by 2002:a17:90b:17cc:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b96ffd9d06mr66981a91.39.1797470307691;
        Wed, 16 Dec 2026 17:18:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b935089c52sm2897909a91.4.2026.12.16.17.18.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-544019b1831so5073901cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470306; x=1798075106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgQYRD1d1uRF4aPFKqKIMRuFG69ykW/AK0FXaIvxxQ0=;
        b=dl5t9aUWFBEhPXcxQyT5g6/oDowbltCx9iwU0qCgHgFU95ur7xaYS+dPJpVRmots8M
         aXWwlWsWnZXtO+PF2GIGoq7e8CWDqI8UcrV794ft7bSigag8iSfylAaQ8Ha8/YLaveAj
         CD2Hrry5sEtDTcaRfeO4bu1vBO0sXEBEhfN2U=
X-Forwarded-Encrypted: i=1; AL+hErGT9yy0jeNEwTlG5rFqIUEeHto46pSsiEQX11E4lJnP1KQBo6af8eaE35Zdj+eFUleC8dk4eClf9yRJyNs=@vger.kernel.org
X-Received: by 2002:ac8:5a0d:0:b0:560:3093:d7b with SMTP id d75a77b69052e-560508f902emr1432781cf.42.1797470306205;
        Wed, 16 Dec 2026 17:18:26 -0800 (PST)
X-Received: by 2002:ac8:5a0d:0:b0:560:3093:d7b with SMTP id d75a77b69052e-560508f902emr1432371cf.42.1797470305566;
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:24 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 2/3] tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
Date: Wed, 16 Dec 2026 17:18:16 -0800
Message-ID: <20261217011817.3157695-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit a90765c6f60317fe28a4cd2cdc7b13f97ed6e12f upstream.

This function belongs to TCP stack, not to net/core/request_sock.c

We get rid of the now empty request_sock.c n the following patch.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-3-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/request_sock.c | 85 ----------------------------------------
 net/ipv4/tcp_fastopen.c | 86 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+), 85 deletions(-)

diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 31389f875b19..e6c451e549ce 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -16,88 +16,3 @@
 
 #include <net/request_sock.h>
 
-/*
- * This function is called to set a Fast Open socket's "fastopen_rsk" field
- * to NULL when a TFO socket no longer needs to access the request_sock.
- * This happens only after 3WHS has been either completed or aborted (e.g.,
- * RST is received).
- *
- * Before TFO, a child socket is created only after 3WHS is completed,
- * hence it never needs to access the request_sock. things get a lot more
- * complex with TFO. A child socket, accepted or not, has to access its
- * request_sock for 3WHS processing, e.g., to retransmit SYN-ACK pkts,
- * until 3WHS is either completed or aborted. Afterwards the req will stay
- * until either the child socket is accepted, or in the rare case when the
- * listener is closed before the child is accepted.
- *
- * In short, a request socket is only freed after BOTH 3WHS has completed
- * (or aborted) and the child socket has been accepted (or listener closed).
- * When a child socket is accepted, its corresponding req->sk is set to
- * NULL since it's no longer needed. More importantly, "req->sk == NULL"
- * will be used by the code below to determine if a child socket has been
- * accepted or not, and the check is protected by the fastopenq->lock
- * described below.
- *
- * Note that fastopen_rsk is only accessed from the child socket's context
- * with its socket lock held. But a request_sock (req) can be accessed by
- * both its child socket through fastopen_rsk, and a listener socket through
- * icsk_accept_queue.rskq_accept_head. To protect the access a simple spin
- * lock per listener "icsk->icsk_accept_queue.fastopenq->lock" is created.
- * only in the rare case when both the listener and the child locks are held,
- * e.g., in inet_csk_listen_stop() do we not need to acquire the lock.
- * The lock also protects other fields such as fastopenq->qlen, which is
- * decremented by this function when fastopen_rsk is no longer needed.
- *
- * Note that another solution was to simply use the existing socket lock
- * from the listener. But first socket lock is difficult to use. It is not
- * a simple spin lock - one must consider sock_owned_by_user() and arrange
- * to use sk_add_backlog() stuff. But what really makes it infeasible is the
- * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
- * acquire a child's lock while holding listener's socket lock.
- *
- * This function also sets "treq->tfo_listener" to false.
- * treq->tfo_listener is used by the listener so it is protected by the
- * fastopenq->lock in this function.
- */
-void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
-			   bool reset)
-{
-	struct sock *lsk = req->rsk_listener;
-	struct fastopen_queue *fastopenq;
-
-	fastopenq = &inet_csk(lsk)->icsk_accept_queue.fastopenq;
-
-	RCU_INIT_POINTER(tcp_sk(sk)->fastopen_rsk, NULL);
-	spin_lock_bh(&fastopenq->lock);
-	fastopenq->qlen--;
-	tcp_rsk(req)->tfo_listener = false;
-	if (req->sk)	/* the child socket hasn't been accepted yet */
-		goto out;
-
-	if (!reset || lsk->sk_state != TCP_LISTEN) {
-		/* If the listener has been closed don't bother with the
-		 * special RST handling below.
-		 */
-		spin_unlock_bh(&fastopenq->lock);
-		reqsk_put(req);
-		return;
-	}
-	/* Wait for 60secs before removing a req that has triggered RST.
-	 * This is a simple defense against TFO spoofing attack - by
-	 * counting the req against fastopen.max_qlen, and disabling
-	 * TFO when the qlen exceeds max_qlen.
-	 *
-	 * For more details see CoNext'11 "TCP Fast Open" paper.
-	 */
-	req->rsk_timer.expires = jiffies + 60*HZ;
-	if (fastopenq->rskq_rst_head == NULL)
-		fastopenq->rskq_rst_head = req;
-	else
-		fastopenq->rskq_rst_tail->dl_next = req;
-
-	req->dl_next = NULL;
-	fastopenq->rskq_rst_tail = req;
-	fastopenq->qlen++;
-out:
-	spin_unlock_bh(&fastopenq->lock);
-}
diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index e16b1828c8a5..78be122c72cf 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -5,6 +5,92 @@
 #include <net/tcp.h>
 #include <net/busy_poll.h>
 
+/*
+ * This function is called to set a Fast Open socket's "fastopen_rsk" field
+ * to NULL when a TFO socket no longer needs to access the request_sock.
+ * This happens only after 3WHS has been either completed or aborted (e.g.,
+ * RST is received).
+ *
+ * Before TFO, a child socket is created only after 3WHS is completed,
+ * hence it never needs to access the request_sock. things get a lot more
+ * complex with TFO. A child socket, accepted or not, has to access its
+ * request_sock for 3WHS processing, e.g., to retransmit SYN-ACK pkts,
+ * until 3WHS is either completed or aborted. Afterwards the req will stay
+ * until either the child socket is accepted, or in the rare case when the
+ * listener is closed before the child is accepted.
+ *
+ * In short, a request socket is only freed after BOTH 3WHS has completed
+ * (or aborted) and the child socket has been accepted (or listener closed).
+ * When a child socket is accepted, its corresponding req->sk is set to
+ * NULL since it's no longer needed. More importantly, "req->sk == NULL"
+ * will be used by the code below to determine if a child socket has been
+ * accepted or not, and the check is protected by the fastopenq->lock
+ * described below.
+ *
+ * Note that fastopen_rsk is only accessed from the child socket's context
+ * with its socket lock held. But a request_sock (req) can be accessed by
+ * both its child socket through fastopen_rsk, and a listener socket through
+ * icsk_accept_queue.rskq_accept_head. To protect the access a simple spin
+ * lock per listener "icsk->icsk_accept_queue.fastopenq->lock" is created.
+ * only in the rare case when both the listener and the child locks are held,
+ * e.g., in inet_csk_listen_stop() do we not need to acquire the lock.
+ * The lock also protects other fields such as fastopenq->qlen, which is
+ * decremented by this function when fastopen_rsk is no longer needed.
+ *
+ * Note that another solution was to simply use the existing socket lock
+ * from the listener. But first socket lock is difficult to use. It is not
+ * a simple spin lock - one must consider sock_owned_by_user() and arrange
+ * to use sk_add_backlog() stuff. But what really makes it infeasible is the
+ * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
+ * acquire a child's lock while holding listener's socket lock.
+ *
+ * This function also sets "treq->tfo_listener" to false.
+ * treq->tfo_listener is used by the listener so it is protected by the
+ * fastopenq->lock in this function.
+ */
+void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
+			   bool reset)
+{
+	struct sock *lsk = req->rsk_listener;
+	struct fastopen_queue *fastopenq;
+
+	fastopenq = &inet_csk(lsk)->icsk_accept_queue.fastopenq;
+
+	RCU_INIT_POINTER(tcp_sk(sk)->fastopen_rsk, NULL);
+	spin_lock_bh(&fastopenq->lock);
+	fastopenq->qlen--;
+	tcp_rsk(req)->tfo_listener = false;
+	if (req->sk)	/* the child socket hasn't been accepted yet */
+		goto out;
+
+	if (!reset || lsk->sk_state != TCP_LISTEN) {
+		/* If the listener has been closed don't bother with the
+		 * special RST handling below.
+		 */
+		spin_unlock_bh(&fastopenq->lock);
+		reqsk_put(req);
+		return;
+	}
+	/* Wait for 60secs before removing a req that has triggered RST.
+	 * This is a simple defense against TFO spoofing attack - by
+	 * counting the req against fastopen.max_qlen, and disabling
+	 * TFO when the qlen exceeds max_qlen.
+	 *
+	 * For more details see CoNext'11 "TCP Fast Open" paper.
+	 */
+	req->rsk_timer.expires = jiffies + 60*HZ;
+	if (fastopenq->rskq_rst_head == NULL)
+		fastopenq->rskq_rst_head = req;
+	else
+		fastopenq->rskq_rst_tail->dl_next = req;
+
+	req->dl_next = NULL;
+	fastopenq->rskq_rst_tail = req;
+	fastopenq->qlen++;
+out:
+	spin_unlock_bh(&fastopenq->lock);
+}
+
 void tcp_fastopen_init_key_once(struct net *net)
 {
 	u8 key[TCP_FASTOPEN_KEY_LENGTH];
-- 
2.56.1

