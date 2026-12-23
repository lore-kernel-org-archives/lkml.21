Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052485;
	b=BnWbV6fy+5C3zmLFMxgXN7OexE36XtzZK05taHmvspnP2NzkkOkz8D3DIli4SNWdTJlA
	 IYB68eEU5/l+E2v7HBWUB3WMLVcSnMMHbSm7gZoI5ANJqaL2LP8hlfzQUXXhKRAGF2oD0
	 Zv0Vghoj8fdZ2K2j6vbPMsyygyayo6e81rHiVR1pRREAOvMR7fW7qBdQpuJ8/3o/+B3C6
	 2ooyTiLtZ0vo9+bdf4hKQm/4hKO5Y3vqk6XvcFuNt3WZ1PLzYn2bEQ6oUyEmlORMAxhcp
	 pn+omhV3zV1coWhiT57ihY6atJm9LEfdPq86oyFRhocA6AoO50r5vYlQnJbMCQfHEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YN2+PM11DjXdCIo2OYtGtafibZFcPtUHBp2c8waKBh4=;
	b=uQm5R66asaP1pL9LKkspkdINBic1suBVFfZndrCr+msYbnvVawt9krvOyOuYTq5czeCL
	 /FCPrSbUVdNleebpqzLkXGA+DTHtOCQMf/JH44b4EQ4FTBufy/4D+Kj/sjUgGF9x/RB+I
	 JXJ+IyCB71t8qNG04osX+lcaa+0YhiCMCW4mPAAuRth94vPa6H2O1wlTSBpt6MkjwsIqf
	 8DMJJh939zvlUEvQqdJDMNuh8r67mLPBSV7xGSja1V4ELbadg5qn8s/uZOHcxP/gefQ7Q
	 +vhM7LqoZ7jZfGQinop0Lzc1cILTB8YGuDCjEfXTAxnRz4pVMfe73Vmg8H/bsiMhQyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niHGVKJQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B4C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niHGVKJQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adbe81e8dso2706412eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052484; x=1798657284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YN2+PM11DjXdCIo2OYtGtafibZFcPtUHBp2c8waKBh4=;
        b=niHGVKJQ7J14h65ni4UKVFq/w+HBVL/tFxKxXG4skGz1JDvJmSqFW0lsS/Z4SopnFV
         muTiJROxk00dOEYypX3t60QOf4hcMN5nHUAiuHKtVpsRxPa+sxMT5j8glBV617HeNgzQ
         Szx/ljLfL94hTOAvOlkr56dHst24CFuVB++ujezylVLwq0phElu3W8INnunsrZwMsHo9
         BkAtPTrYCS+jtaOCz/nvKXpwFzKEUp12PCyCf/O/yQh9vTr2/ogVihE+JllJ08MGIN1i
         h1EQfguEVEysWcsA75RRUYrcQIJbLvLw3UTDHN42Bh/pUgwpl7Tyd+mtdWEVGyo+e1y5
         CjRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052484; x=1798657284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YN2+PM11DjXdCIo2OYtGtafibZFcPtUHBp2c8waKBh4=;
        b=tTiGFOj3SPykVCAcTgYgaToDiJcj7C/twLO/AI8Gxe3FmntYyBVmfR2ocndfb0bYs0
         aBcpkdYqHsnQnvQlaVLZwHs3YAVcXC6kh86wbmvZLzV3ojnBZx81fZOM36hOx8TlHNWu
         txaMLTyiikHt/j9DyzgwxKeOmB9af5gbCEaAN8xhBE1sc03W+a6EPxfKMBnCP7+IDXqF
         UlouXm7CadmHYmOx2SRiPPRRzW5qekoKFJjyOrl0Mkj28KROwKRncDt9iGtGYHUmmcSk
         UAoVm5oGaYEJk7wgmT0zhgWX7WRetfn55o6f9pTRwqhA2uNAHkUFHzglOE3jbpkqO+8l
         Nn0A==
X-Forwarded-Encrypted: i=1; AL+hErHZiCqQRixUfqwfUB7UpDWmy2CefZuXDl+jRND5P6WwpVYvABwrYdjLwqK8wcxJzaxSVN+YwS31613PKBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL4MiiCLsiy2uXkfzK/IrUB9qISiPyuTHWxqA4sKb7ZKzRkbxN
	14Oh94GVkewEwdK6fj73LX3pSwiM9CJKo0F53F6cK26Qs9Lm+q8kLDfm
X-Gm-Gg: AZFdTZfkrJtuJsMLvUyRZk9neoqaQdROUFi3v8vxHOyuIaFKS3vFazr438a8aJVErxY
	vF03A04LToZU70boUQFy87FuzLSMCA3L9m6mN33JaOSGhXTbagOct8Wjhdy8PJdQgalinG2VJ4K
	+FMUyRajzFWj7vENu1sSQ0UrAfeu10wsgI3wSs1TCGtoO8QS4E6ESASc11ZaHh6TIR64exv96M0
	n0xBW740Q5JcQoayFVR/o6tN5djqe5fZ/N89Jw2agpZBKeH+u6x+OLApYSZ1gSqvggXrV8LPOo0
	dLl5fxncCs0o3Ls4Rs8p08nm+P7h0J8zJQS1Hi9nmTG68u6PHgY9Xh/gzZroFlZBBTbZDjpgXrh
	h9sFZIbbih2qqR5g+hXkH991wYWfQ+vTXpzw3KCvUAGOJH8F2+CySrn21djGEYN+5/FE4l0ow0d
	5nIiCqXGCRpus17wwoRElRHH+u5BXz70lUHWA38d7eaUb3RQ7ZTuuD3iC+uLlmXhzY8q/aKOvl2
	X5tokwvERFEIGnvXX42BWEFdwmWG7QTjc2xPPIvrZ44qygWVLw3znSATAt6eyxmIqcrt0cxpQcr
	T2JwmYhENlZaV77j4XtjKF3WMAaib0k/cofab0Nu3CiRlF+N8Oes2gp+C5+walThisOe14Vo98v
	/qY3lJAbwl+tD930KnAHr6Lc=
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr7978023eec.28.1798052483544;
        Wed, 23 Dec 2026 11:01:23 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm46015385eec.19.2026.12.23.11.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:01:23 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/smc: reject CDC messages after connection teardown
Date: Wed, 23 Dec 2026 11:00:51 -0800
Message-ID: <20261223190050.2063989-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

smc_cdc_rx_handler() drops lgr->conns_lock after looking up a
connection, while smc_conn_free() calls smc_buf_unuse() before removing
the connection from lgr->conns_all. Because smc_conn_free() only holds
lock_sock() (sk_lock.owned) and smc_cdc_msg_recv() only takes
sk_lock.slock via bh_lock_sock(), smc_cdc_msg_recv_action() can
dereference conn->rmb_desc after smc_buf_unuse() returned or freed it.

Update conn->freed under sk_lock.slock in smc_conn_free() and
smc_conn_create(), and skip smc_cdc_msg_recv_action() in
smc_cdc_msg_recv() when conn->freed is set. Found with LLM-assisted
review, reproduced over Soft-RoCE (rxe) with a test delay before
smc_lgr_unregister_conn(), and tested in QEMU with KASAN and lockdep.

Fixes: a6920d1d130c ("net/smc: handle unregistered buffers")
Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive buffer descriptors")
Cc: stable@vger.kernel.org
Reported-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - serialize conn->freed updates under sk_lock.slock and clarify the
    socket locking and guard scope (Sashiko)
  - add Fixes: 69cb7dc0218b and rebase onto net
v1: https://lore.kernel.org/linux-rdma/20261021171256.166870-2-bestswngs@gmail.com/

 net/smc/smc_cdc.c  | 3 ++-
 net/smc/smc_core.c | 4 ++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..499a2473b79b 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	if (!smc->conn.freed)
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 747d13adcb7b..b204c5e1ff70 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1285,7 +1285,9 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 1;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -2092,7 +2094,9 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 0;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.56.1

