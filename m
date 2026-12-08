Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745241;
	b=Uv8QksCXHmKWmxTIlky22qylAn4bvQ1llQgTxTX+UV4dZzTuTU56GN/GoP+dkfYZeDxi
	 dW2tHU7g+loBNl/fmUJS4ANBKpC3X1NA380qWyRTvwKYOVwqNUUhEzl+oATlgMoaVsO8c
	 LGSgNt9G80hVuD2znhw8KRIKqVP95M9ksfJUlbmnDX9lX0ZvcjdZjcCmJG59fQgQ9Je+o
	 OkN2dvxFi7LW4vMpyaWmySMHEwLCtGlzoKakTl4Q4Zz0Lm15J+d5dTcPehs9Yg7xAt80Q
	 dN1skoI59dZpVENQtql/m1rcIqpvNLDqxYVCSVioQ6eMxCoRpKWsgH03REydz59eTWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745241;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=f2pFfrfEhAqMhwD0Cpc4+dDzwdehkzrtuPkzodFxYao=;
	b=LvHJ83i4LUzkx8WTMfkV63x/vVFdij1hF+EzLFyeScP56YA3WmkZ+JcconaOeZWfsZf/
	 /PHy8iccqX6yd2f/RgT3F2FjWHAH3H2uxL8HvXcHS/wChsjSvxYemfp7Lk5j/caob047E
	 gsg+TmQ5zqlj4dDXNXthfoXFSq8V1Y6oRc1hF+X/07U4ZY8VO7vLMwAhgD8GGBXIyB3xq
	 RpoHv+JvjbhmQf3caalrYW5u/UV1J5kI+BEzz/H5dBdGE/jFHkminRFEYOm5j45pkT5Bb
	 G1CZ0U6sx+F3Ml8f7PXna4LE5gw5YG5cL3MQz1+1KI5Dn/zEvqrAeLN1rbVG/WnS4uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=cQlJPc8q;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA33D606A330;
	Tue,  8 Dec 2026 15:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA33D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=cQlJPc8q
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jkNmv4xfHz3y7Z;
	Tue, 08 Dec 2026 16:53:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796745231;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f2pFfrfEhAqMhwD0Cpc4+dDzwdehkzrtuPkzodFxYao=;
	b=cQlJPc8qGmwMNyZz/fexc4lEPI34ZNZn5rOawDBWS/GZ15QEdsz/gZM4FufwlXF9vcFJRs
	BsJdO8VRsYtuz4VzXHbQzY8g3cAS7zmH0OQ3LkrWnVb5GlAHLJyCVLF4sTgwOc05ootJJg
	BrqkOR79lEMYnWVYFHhwxCcniyvmIBPYEcEkGLgrcrQ5AYp9dMEgShshAB5Cst2YFgLJ6m
	WMJugBcMT1cPX3078e2kU0Q4Nyr2xri7z4Uz+EeR0/f7VRtL6M5388+o7kbz03GW5g6je2
	8yM9F/4OjByyC4L2uhT0viHJZtltZYwV3uPX06IXnxJmY5jdBIF197ExXLnNJA==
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
Subject: [PATCH net-next v2 2/2] ipv6: allocate the flush serial under each table's lock
Date: Tue,  8 Dec 2026 16:53:38 +0100
Message-ID: <4ffb9d1b84ef7287a8170f319bceb0539bc8effe.1796737684.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796737684.git.ralf@mandelbit.com>
References: <cover.1796737684.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkNmv4xfHz3y7Z

fib6_flush_trees allocates one serial and then walks the tables with
__fib6_clean_all, which takes each table's tb6_lock in turn. A route
change in a table the walk has not reached yet stamps its nodes with a
newer serial, which the walk then overwrites with the older one, so the
node's serial goes backwards.

Allocate the serial once the table's tb6_lock is held, so that no writer
can stamp a newer serial in that table before the walk does. Keep the
previous table's serial if the counter has not advanced since it was
allocated: no node in this table can then carry a newer one, and a flush
that races with no writer still advances the generation only once.

This is a preparation for validating dsts by comparing serials by age,
which needs node serials never to go backwards.

Suggested-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v1 https://lore.kernel.org/netdev/97a514831d146250ac95222f55ee5a9334b624d1.1796382778.git.ralf@mandelbit.com/
- Keep the previous table's flush serial if the counter has not
  advanced, so that a flush still advances the generation once. (Ido,
  Sashiko)

 net/ipv6/ip6_fib.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index c2ed54d39f9d..7bf51dfd63ec 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -139,6 +139,8 @@ static int fib6_new_sernum(struct net *net)
 
 enum {
 	FIB6_NO_SERNUM_CHANGE = 0,
+	/* Allocate the flush serial under each table's tb6_lock */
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
@@ -2344,8 +2347,11 @@ static void __fib6_clean_all(struct net *net,
 		head = &net->ipv6.fib_table_hash[h];
 		hlist_for_each_entry_rcu(table, head, tb6_hlist) {
 			spin_lock_bh(&table->tb6_lock);
-			fib6_clean_tree(net, &table->tb6_root,
-					func, sernum, arg, skip_notify);
+			if (sernum == FIB6_NEW_SERNUM &&
+			    atomic_read(&net->ipv6.fib6_sernum) != table_sn)
+				table_sn = fib6_new_sernum(net);
+			fib6_clean_tree(net, &table->tb6_root, func,
+					table_sn, arg, skip_notify);
 			spin_unlock_bh(&table->tb6_lock);
 		}
 	}
@@ -2367,9 +2373,7 @@ void fib6_clean_all_skip_notify(struct net *net,
 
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

