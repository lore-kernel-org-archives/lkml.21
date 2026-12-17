Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470327;
	b=ksSkyNR6EgQ38LDxYJywQkPmU85klocaEydOuMPx4I72aN/LELDhMyo+OP+OJcgf+PnK
	 OLMVGyt8A8g8PFEpVPvtLONB4kOYIOzQ8w8fOel0qmHn7D3hPZnagkAzH4lhh5iRYveRT
	 jXkXWoznBoUdQIZ7cIZxjA4noTwXuwbgvnbOukEbad6v05RA1wqs7+p0jOEHkaL3qVVtX
	 Y8vdT+VBZmE8KwT6dbPXTM3aVJtYwATUAuzEebsWDveG44IeDJXpV+JUo/ecRS+2kj92l
	 4bdqdTQPBdSx1MjUfPR9G4kIqyXzj2M40p4Wbe+nY8TtpAtJyFMS60hEdaABD8qDNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470327;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
	b=oVYt3ZawPfAy2XlvAzjByhTDDPBImpBfpQzP364yK0qVpdvaDEiglb+UkEN4IiOcdR4H
	 dcwLZkQT8omtSgQhsTO3Tx1rMcdE+HTQgScUnAyBPL3xf6uNuIHY2GwaST70/nZcca8K+
	 W6llcJKLCLAWSEqHaeYSoM4nLBuPso2jCFi6wJ05ROY93P9ikouUJ4iHiHDWU5nQ1PnNW
	 hsNasMtXNHCrnGm7COZrSjlBvojzEig7skskaggE+w5IJvv4KtEfUt1O345xO/NHtzLXf
	 9KQAF05xDLWJ62UbX9O6rfXBvWgpZtUNLKzlrZkK19HEEZqQPHAZqbM0zQdWqLMTgAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FgUIlK4E;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3680606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3680606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FgUIlK4E
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7db7f87b82aso38536137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470326; x=1798075126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
        b=MwlpMZEjPQNPLzZZxbTY6/LKzeFMZQfWmKX46FCQkMJN+g3YG0fNVletGjNKVIo/Cv
         1gceY7fcucnN2eA8ky8NZdG+YTYI1x8ikBNJ/gxqeRwrmhrgUUz/2HIvZBebvpgsaPLO
         BBi/RIJNxN2eKh+nD1138W5FWS710Wk/ltSOsp7HPBQBf8bLBdxG3qr6hH/7OhXDxvhH
         VkEbHLsfScqRQ5YuoMdSZFMenRlIS4MXJEoOZdIOSwOUMt3wWMxTzFn/WuN85Xc7AsAI
         d0ACkzsmrn+BGnzD4HzlPIDNYYk+DiWceSUt643hbQJ9+Sl5N+XrNmSeUmTHI/tIZXJ6
         K0kA==
X-Forwarded-Encrypted: i=1; AL+hErEfo8jjvgRGzhXqKLX+ccowBJipezorgotF0+tOv48QBfLBp1dQl60C67O+NO6wLg+9bCXas2Cd/nxTbr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZcHLheRZthyzIH9aMkuoBUz/3i+CCkJHYG5yHFA4SKk7fExYA
	BlJhM5Wo8W4v9BVGu7xTZ6v+/360pI/AR7+Q6lCKeGYgMfxhEulwYqwu1UE+bBViO+AvYtSjB0M
	AXpTovohiSuomhD8m18kXoLm8Hy49dBqFxMge5su8xpU+EKPIw9OCPNB3n+1ClGuCzJWm7yXQUs
	4HbicuXzzFHQjEt9bDgcyvTvCti14s17HG7E3UwN1fm/qLX7R4Ep34ymGUE+FAUenZDBrTPEKda
	uv1aIVgDXiikH5gdikTwWFK
X-Gm-Gg: AZFdTZeIu/NZrm8X9CWUcHV+70+2PY2wJUpHSTZm6wF4avZ8w2VkkabSXsgGJp5+PNQ
	065YaL5aX+Tk9qgIDG6JPn5t5nqk3DtiAkXrpQOFQJ5k4EKf12JMqWsIu71N0EBM2kWYyqgZXqG
	fWMEG4AamlcPBGCkL90TrX+2iXScAd0LtzyhH0e7hPQqT6aLASidbyropTDAVVuycy80C/GIMzK
	l7/ai9dqSzhtk/8VjWM5xd2zhgS8GOMm+qa6Sy0NKJsLvlycm7JjPKg0XByJmfLencRE7n9yBZV
	MohqItUfIYhWNto8+JwDjZaSIfqQy/k2uLTFpqWNdp0JVSEQhqWz8yDhXAiR/tqCtL3TGUInPAB
	JRT1Y99TyOvP5/7fhDWiahpFAHk1qicRyie6HeNd7hrzfi25lWDlnaa7koOP54EccsASjKARpAX
	KtZC03JBaL8jimMJK9z4fvWmxYeAS4AsnAm98IhGlconYqTLie
X-Received: by 2002:a05:6102:4188:b0:7cc:b246:31e2 with SMTP id ada2fe7eead31-7dd6c1e710amr53769137.22.1797470325848;
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a18340216asm186962241.19.2026.12.16.17.18.44
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso42334085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470324; x=1798075124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekOwV3A/pwLL6tQWqfc9dj6L0T0GQEbkX134mPNqQdo=;
        b=FgUIlK4E7xcz4w36ntcdbHs/ZTG2HYm1Bd8uNNa1PIvq5gwXz0MovT3ikYmMSWOG9S
         Y5mAWXEeM7Gr7H47jdTPN34RskQpihupLTt2TTMUFCQU/CYe98N00AkOb5ClJJ7yopKC
         pYIDhnjDpMjl4eF48Fr66NlY+1ICNrhNAoo2Y=
X-Forwarded-Encrypted: i=1; AL+hErFZLkj1WvL5uEjfAOxGycFYOPLifhdsChk91oG0MclOcOgNzRTvulRcE1g62OrkdBM8PCji4Z9HFXnShiA=@vger.kernel.org
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id af79cd13be357-94f12c9c970mr20075985a.77.1797470324107;
        Wed, 16 Dec 2026 17:18:44 -0800 (PST)
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id af79cd13be357-94f12c9c970mr20071285a.77.1797470323527;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:42 -0800 (PST)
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
Subject: [PATCH stable 6.18 1/2] tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
Date: Wed, 16 Dec 2026 17:18:34 -0800
Message-ID: <20261217011835.3171692-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
References: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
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
index 07a0b35ea3a5..1cd32a33b1da 100644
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

