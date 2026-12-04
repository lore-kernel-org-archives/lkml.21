Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383712;
	b=rlu+ZjbOhTX0o4OfGmsTr/kqm5eQq5IdTCoIl7Zrgag3y8E1/5WSlAJXJBjilJkrN/ab
	 sM8a8kvb6wBq5yTS7GIytKZLM8wNOtB4Qj51mCz0i2bZTvRrUR/IYxB/lQ1jJKjfS2ClS
	 ojUlhjUQQIPE0F/PBdODnsMTzQieCX2dowln9BK4sumBFYOevzTrdp3YXiQ6oAaUsonor
	 Yb/mTW9xq3StQI87z488KUlDXH3+nL2Mq8AFNnuT/JF/GUfVTBeBS7+TG+wfnI6Fx4GxN
	 1bSd8yjs65jb9mSvozlrhtCppOJ0kL8Ayrd4N4ZLDS/NeP8u51txarIZD5crh+S+MJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383712;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=m1jipmCzfHsxClG17eA3xWSfJYg0CvPPZe0cX1HG0/A=;
	b=ivhDMu9wEP7UaGNFV4yCpLbdq52eHk95XfaRK5qp/PrYvsSQiiu+ZiaoNdEfXeXmUI82
	 TMsmuP0h2U1cM/Gzt6MCV5HA2Sxz7TmsoEFTyZKRal78xBZkz2fGLmh2LcCfFNsFY9ut9
	 lQp90X9q7zPkOl0AqzCqYrrqewAq8zxzFwY4ofqQDyNnG5Ir9Bj/mzAHOz8PCCUXLa/Qd
	 YcjXEVnGcGcGvUPycf/rnRf4sdT/eqHk9Kw7gC6zv79C5Pvo8wgSPyn2sE7x6APGRRO0D
	 bkCssr1HT5CMbLnFbRq6KfmA67wbSxxXqaf/DdtZnleEEWAedSmr7msd6aKpSIKQAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="LG7Sw/gh";
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7244F606A332;
	Fri,  4 Dec 2026 11:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7244F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LG7Sw/gh
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jgq4P28KyzLmPX;
	Fri, 04 Dec 2026 12:28:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796383701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m1jipmCzfHsxClG17eA3xWSfJYg0CvPPZe0cX1HG0/A=;
	b=LG7Sw/ghhLIEwWTk6HM2Tw8vrWOqqACkU0JTGxSCjhWcz34SoanijdnFKkggBC3RE1XySP
	RxAKGy7VkjOOikYqh8htDDdNWjxCTWvCezBmaa9VD5wd8Ac46RfwXsW5QtLUhRhlaHIlAu
	d/2sXMaNZqJMBSL775aFVU1n91+BYrmHK0rbW//EiZ/TiKrAub+6x0ZJJRm9vpBE3l1adY
	zaiTTEigIAIh1VNOYN3zkRGAApefk+yG1TExy8tW50N2kAzHAT4Jsbhr+EeZia1iSRsXqB
	BUTedWhr7q2YkjVWeaRIabzpFn2M9nGw0Mir0gcymbbggxeCB/bA9ShZh+6jVQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH net-next 2/2] ipv6: allocate the flush serial under each table's lock
Date: Fri,  4 Dec 2026 12:28:04 +0100
Message-ID: <97a514831d146250ac95222f55ee5a9334b624d1.1796382778.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796382778.git.ralf@mandelbit.com>
References: <cover.1796382778.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jgq4P28KyzLmPX

fib6_flush_trees allocates one serial and then walks the tables with
__fib6_clean_all, which takes each table's tb6_lock in turn. A route
change in a table the walk has not reached yet stamps its nodes with a
newer serial, which the walk then overwrites with the older one, so the
node's serial goes backwards.

Allocate a fresh serial for each table once its tb6_lock is held, so
that no writer can stamp a newer serial in that table before the walk
does.

This is a preparation for validating dsts by comparing serials by age,
which needs node serials never to go backwards.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/ipv6/ip6_fib.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index c2ed54d39f9d..7a31490890d3 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -139,6 +139,8 @@ static int fib6_new_sernum(struct net *net)
 
 enum {
 	FIB6_NO_SERNUM_CHANGE = 0,
+	/* A fresh serial for each table, allocated under its tb6_lock */
+	FIB6_NEW_SERNUM = -1,
 };
 
 void fib6_update_sernum(struct net *net, struct fib6_info *f6i)
@@ -2337,6 +2339,7 @@ static void __fib6_clean_all(struct net *net,
 {
 	struct fib6_table *table;
 	struct hlist_head *head;
+	int table_sn = sernum;
 	unsigned int h;
 
 	rcu_read_lock();
@@ -2344,8 +2347,10 @@ static void __fib6_clean_all(struct net *net,
 		head = &net->ipv6.fib_table_hash[h];
 		hlist_for_each_entry_rcu(table, head, tb6_hlist) {
 			spin_lock_bh(&table->tb6_lock);
-			fib6_clean_tree(net, &table->tb6_root,
-					func, sernum, arg, skip_notify);
+			if (sernum == FIB6_NEW_SERNUM)
+				table_sn = fib6_new_sernum(net);
+			fib6_clean_tree(net, &table->tb6_root, func,
+					table_sn, arg, skip_notify);
 			spin_unlock_bh(&table->tb6_lock);
 		}
 	}
@@ -2367,9 +2372,7 @@ void fib6_clean_all_skip_notify(struct net *net,
 
 static void fib6_flush_trees(struct net *net)
 {
-	int new_sernum = fib6_new_sernum(net);
-
-	__fib6_clean_all(net, NULL, new_sernum, NULL, false);
+	__fib6_clean_all(net, NULL, FIB6_NEW_SERNUM, NULL, false);
 }
 
 /*
-- 
2.56.1

