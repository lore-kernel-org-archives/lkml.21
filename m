Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093974;
	b=aaixPSinEcCoJvQxT3PvHEea5dZgVmCFP/mi5padBftDKdhFOdFUbm3a+o1pBy4eimzn
	 YGs6zuUkJJ+FxjFKPPt9QzCrxpDngpsJnNqTNuMSllqN5BehaI7XAE3gRSBMPFOa101fg
	 kKnjMWz/bmLAqzreaLPtYFkKWRp+HQEqLNRnZmpttSUxmc0r0vCXE6LMyeO0ykZhLM4fJ
	 TbEZ+xooi7GJZv6WpKobfwvctvS29CHorWT9haSofxLeR+flkGEp+1PHeVBLh8bYWseMd
	 Ydj/hqxWyWIzhdc3w2+w+4B8Kmbe75zgF53Fuf5pkhTww80yVVGQ6oq0aZ0/zK2kRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
	b=YtK5y6gK/9bIZO/qAMgQSn9gPZkIAwFkln1/uOlxQGqdfRN4EWHaZWa6oiVPNIVosTzW
	 r4GiRUHLveNclVXlHey+trpIYTZGEXwT4viCcYaIBUx8zqQqfUmObHq2zTGLiFijma9Dw
	 gtzxrPIRPCrGJFY4Jde7Y7k0MQjGsL7CAWfgFfO/rahRu19qRLOhxmKTEbugbKIQFfFNf
	 Jtm7z4EnsEhEdAND6pDdEe71Lpl5VfjT5nvaTBtfDTE47Re4EHBZhwZVAcibsFrYzWDox
	 Qz6cg9HEkicMmLFaFIPqCYITLaDPpN0x1yIaCWGNYtjpJOngGkF9Llxa+TRTsG7Z84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nJFcCA;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D398A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D398A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nJFcCA
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso4613595eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093973; x=1798698773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
        b=Y1nJFcCAtj5X7yoonuKcUhct8wnaERoc2bfl6WwbKMBKThCYn/2IYCb8NAzNzvKDEi
         95Wx28qE5hUyditWOUX9sovoYqgvsDpP3Ha04+Ammw1YSfZQjlcbpyzTTo+DQlbgmesf
         OYxS65DWwi5wmkA0uX/04FbhXgdSxqPj8OUwcdfprSjV68/p4f3esbAVtWWo8i5UhSgm
         6kPrzswtHG0mDdEDKquC3njgH7I2CFZ/hVaZrZP5jJT1BfZo1J1EHrH7FThFibRKLhAj
         cMlmVvNYyhwFiFUkD44jet4azh+1SAHUjK8le+IgeMnN3KHR3ttAPUt/KdvKqCn85QHY
         2jOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093973; x=1798698773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
        b=vW7XPkJ/n6sp87BSpYaKYeE+kDC/e3xJo4jkm/a2H3SYk7wbfQQCt+cEThEPzo9LzX
         izuKWl/6USmUWYhAsoWc/I00aaYICIES3ze4uRbtY21JaGVPw8/+3MzOLMhNqptYAvLX
         DUrpOJNyg3IpRTfKkb7pjFicHP04xgow1CwYzHrKR3lPxIJBPHbGBzTfzlQkv2t3DwNu
         IG3e7URUgUJg3zBQcI1ZRfAquIL6HzRIEHto5FmuJGAJc9Jws1igar1Iaq2ABAxcwdQ3
         r8f0OswCuzHdRXw0uy209b2ux4zGST17uiBZIxLFufhrL9P8Ji2cnOp1W0xBk0BHRpyP
         IRxA==
X-Forwarded-Encrypted: i=1; AL+hErEvSFBTX/vqQzu/+GvA4GB0ui+j/rQvxVbgW4U7+6LCfWBYdwiRsLiHCeQtS89cd/4O7xLAmLpBAXvU4dI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsnABqFV7tNdaf3gJUZk/DHdMjazvBtW92vk7k7s1jJQMriVJz
	180JKRsSnPyP2Cw83cm9Y4rYjR9J3chZqxOw7RgB35+NxGziNxNGlhgq
X-Gm-Gg: AZFdTZczaqWK2G/Ma854T4Wp2wUv/XnlN4zAOORCxEwzqvD+iSEEhbYHktk0Sn7kzF1
	OOr1b4F0OaqXi1wijWwFfS5zjAsVVxtCqox4IykpciwaT2kGfv3uTbdOxY5Mm/UPyj7ixNEfGyG
	bn4V0gAlpJ1SFr6VM3zEVdo3A0fCik21tOcF0woKC9hXhHiOuchOIndYEOSBhyVRpJ4xXgiQD4p
	eY/T1Q5bh3V6ODPtmav+SvxS1AEez/30TY+zPvx/NDuMRtJqUPlpUb9sV0J0yYCWgCebz1Hz5PI
	2CzFVPn/hU1Z419vfy5B9qzHrqlJf0SSkAoDvn4cU0kHtbB7pPfW6XTcLRsY0D0LJML9UvTbjNV
	Yr9MibHhE3KAfh0rtgsblXotjjulDXR1Cpvv1fDLDjhv7I00VMSr9LcnbGl3X+YdK3m9M1n4YY7
	QpwVO5N6pxuMu8tBM67PcgZrd+OKMSu0rBWXQYowtX+jFQg8DIGpA0lBlnmDmi2YtCpHNWEb4HQ
	M9IkpvhO+RVGB3Kh1Y+pr98gQt1flD7bMZZwFslYbDF4f839ikjo1KsinrN2nLPferS7hUkMJ8C
	qD78lSY+PX6Y0D1findre0FjPsfZtjWGLUk7oU64qye8EfyPpTWEGQrkvJVaEVjbL9b3f5kNhIz
	ioy0SqzzYyYKyiyw=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr11390254eec.1.1798093972717;
        Wed, 23 Dec 2026 22:32:52 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm48641854eec.14.2026.12.23.22.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 22:32:52 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: "D . Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 14:32:48 +0800
Message-ID: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

smc_cdc_msg_validate() overwrites conn->lnk directly when a
failover-validation CDC arrives with diff < 0 (meaning the peer's
sequence number is ahead of conn->local_rx_ctrl.seqno, i.e., we missed
CDC messages). This bypasses the per-link connection count and link
reference held by the connection, leaving the old link with a leaked
reference/count and the new link missing both, so the new link can be
freed while conn->lnk still points to it and later QP completions
dereference the freed link.

Use smc_switch_link_and_count() under conn->send_lock when switching
conn->lnk to a different usable link, and serialize all link-reference
ownership hazards around smc_cdc_msg_validate():

- Guard against SMC_INIT (and SMC_CLOSED) via
  smp_load_acquire(&smc->sk.sk_state), pairing with the
  smp_store_release() transitions to SMC_ACTIVE in smc_connect_rdma()
  and smc_listen_out_connected(). This ensures smc_conn_create() has
  taken the connection's link reference and initialized abort_work, and
  client handshake's unlocked smc_switch_link_and_count() has completed,
  before smc_cdc_msg_validate() can switch conn->lnk or queue
  abort_work.
- Keep read_lock_bh(&lgr->conns_lock) held in smc_cdc_rx_handler()
  across smc_cdc_msg_validate() (queuing abort_work only after unlock,
  with sock_hold() taken beforehand). Since smc_conn_free() cannot put
  conn->lnk until smc_lgr_unregister_conn() has acquired
  write_lock_bh(&lgr->conns_lock), erased conn from lgr->conns_all, and
  decremented conn->lnk->conn_cnt, this prevents concurrent
  smc_conn_free() or smc_conn_kill() from double-putting conn->lnk or
  miscounting conn_cnt. Nesting conn->send_lock under lgr->conns_lock
  matches the existing lock order in smc_switch_conns().
- Check and set conn->out_of_sync under conn->send_lock to serialize
  concurrent failover-validation RX tasklets across links, and verify
  smc_link_usable(link) before switching conn->lnk.

Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link access and clear")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
v1 -> v2:
- Fix commit description (diff < 0 means missed CDC messages, not stale).
- Target net tree and add Fixes: 20c9398d3309.
- Skip SMC_INIT (and SMC_CLOSED) via smp_load_acquire(&smc->sk.sk_state)
  so smc_cdc_msg_validate() never runs before smc_conn_create() takes
  the link reference / initializes abort_work or during client handshake
  link reassignment.
- Hold read_lock_bh(&lgr->conns_lock) across smc_cdc_msg_validate() to
  serialize against concurrent smc_lgr_unregister_conn() / smc_conn_free(),
  queue abort_work after unlock, check conn->out_of_sync under send_lock,
  and verify smc_link_usable(link) before switching.

 net/smc/smc_cdc.c | 51 +++++++++++++++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..057eb3c 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -305,26 +305,41 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
 	sk_send_sigurg(&smc->sk);
 }
 
-static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
+/* Caller must hold read_lock_bh(&lgr->conns_lock) */
+static bool smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 				 struct smc_link *link)
 {
 	struct smc_connection *conn = &smc->conn;
 	u16 recv_seq = ntohs(cdc->seqno);
+	u8 state;
 	s16 diff;
 
+	/* Skip connections still in handshake (where link ref, final link
+	 * assignment, and abort_work may not be settled) or already closed.
+	 */
+	state = smp_load_acquire(&smc->sk.sk_state);
+	if (state == SMC_INIT || state == SMC_CLOSED)
+		return false;
+
 	/* check that seqnum was seen before */
 	diff = conn->local_rx_ctrl.seqno - recv_seq;
-	if (diff < 0) { /* diff larger than 0x7fff */
-		/* drop connection */
-		conn->out_of_sync = 1;	/* prevent any further receives */
-		spin_lock_bh(&conn->send_lock);
-		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
+	if (diff >= 0)
+		return false;
+
+	/* drop connection */
+	spin_lock_bh(&conn->send_lock);
+	if (conn->out_of_sync) {
 		spin_unlock_bh(&conn->send_lock);
-		sock_hold(&smc->sk); /* sock_put in abort_work */
-		if (!queue_work(smc_close_wq, &conn->abort_work))
-			sock_put(&smc->sk);
+		return false;
 	}
+	/* prevent any further receives */
+	WRITE_ONCE(conn->out_of_sync, 1);
+	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
+	if (conn->lnk != link && smc_link_usable(link))
+		smc_switch_link_and_count(conn, link);
+	spin_unlock_bh(&conn->send_lock);
+
+	return true;
 }
 
 static void smc_cdc_msg_recv_action(struct smc_sock *smc,
@@ -483,18 +498,24 @@ static void smc_cdc_rx_handler(struct ib_wc *wc, void *buf)
 	lgr = smc_get_lgr(link);
 	read_lock_bh(&lgr->conns_lock);
 	conn = smc_lgr_find_conn(ntohl(cdc->token), lgr);
-	if (!conn || conn->out_of_sync) {
+	if (!conn || READ_ONCE(conn->out_of_sync)) {
 		read_unlock_bh(&lgr->conns_lock);
 		return;
 	}
 	smc = container_of(conn, struct smc_sock, conn);
+	if (cdc->prod_flags.failover_validation) {
+		bool abort = smc_cdc_msg_validate(smc, cdc, link);
+
+		if (abort)
+			sock_hold(&smc->sk); /* sock_put in abort_work */
+		read_unlock_bh(&lgr->conns_lock);
+		if (abort && !queue_work(smc_close_wq, &conn->abort_work))
+			sock_put(&smc->sk);
+		return;
+	}
 	sock_hold(&smc->sk);
 	read_unlock_bh(&lgr->conns_lock);
 
-	if (cdc->prod_flags.failover_validation) {
-		smc_cdc_msg_validate(smc, cdc, link);
-		goto out;
-	}
 	if (smc_cdc_before(ntohs(cdc->seqno),
 			   conn->local_rx_ctrl.seqno))
 		/* received seqno is old */
-- 
2.50.1 (Apple Git-155)

