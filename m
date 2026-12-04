Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350974;
	b=XpyhRZGOiUOHCSEH62msSiinQiOSn1UYQR34W8+vdF/hPcDt5+QnWP6HM1X3zgQ36o1j
	 PsWn+bQS9qbCuz7FW280p4+BpTfUQUm6Mu68I2ifocaWU1s26SKZVq9sG8UGkc8eFKYkL
	 Ex9TK+ffwRBLKHGa6Iib9Gj6L2pYpjPirHeFNi5lFIgNv9w/7T1v9oR8I070Gg355eYQc
	 p79OiBB/S3Ae7y5dwte3dTYZmdECcNmq5yQeZ53qUP8sCvt+M5SaL9zv1824HNWuon76X
	 Zs4goXYu41508PZuEhTWJP9kghfraCVOPpySA6nxUMWS8vX6sSQ2aKqQY2M5o4vVYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350974;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTeezINgkFAfxLGHgG5qpYi/zQ1pqy6j3GxW6jcIHyU=;
	b=5E4GiSWXWiEJ4+VcAodz59v9qgJIUTxr+awIi6D/QKfI1I3D9OaWN8tZaX49+Y3ZGwlD
	 XvoA1cGb3KfySfxSrFpgFr5t4RNrcgJbhxIWpHf5MG9CTzdf8sgHYKnHw8Fgimd+rvtzt
	 L+Rtm0erNHZy5w2NybXjvT8Lx3FlbqbHn+oBArbXGcGmpJY8gkMlOfqSBiYjyiC1uhBYH
	 RhR3O0LLpchURI/Vvamt2Txu/SHLzTxUQEGTTswg8MikXMs2sgfxSRN/dXXa9XZubrk7s
	 pfAPFyIyR2Z/R1IlEmfQq8Uf+dNYRl6fwq2kKOqQFqPS2p9G8TtzPtP/By5UyE4b0sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=SvqusOpV;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBBFB606A322;
	Fri,  4 Dec 2026 02:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=SvqusOpV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=SvqusOpVfZbEYwHGqs4RtzpO4iqLYZfBaAvKn4roHZ8yatJHUKGFX3ticSQQGoXUQ5sbBpHBiaH0R
	 qm5NlzDWY31SEBAEdL6TgcUJnvi/JmEDw/9kN2tDEt3rkNK+NEuYlEscumVvJGz4wQLeGvygCBiPJL
	 tVN0PNph58zfFMTo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b1223f882b-7bd3e;
	Fri, 04 Dec 2026 10:22:49 +0800 (CST)
X-RM-TRANSID:2ee16b1223f882b-7bd3e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b1223f64fe-846cd;
	Fri, 04 Dec 2026 10:22:49 +0800 (CST)
X-RM-TRANSID:2ee16b1223f64fe-846cd
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v7 2/3] net/rds: drop rds_trans_sem around laddr_check()
Date: Fri,  4 Dec 2026 10:22:43 +0800
Message-ID: <20261204022245.381-3-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261204022245.381-1-chenaibing@cmss.chinamobile.com>
References: <20261204022245.381-1-chenaibing@cmss.chinamobile.com>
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

rds_trans_get_preferred() calls ->laddr_check() while holding
rds_trans_sem for reading.  The IB transport's laddr_check() creates a
temporary rdma_cm id and takes rdma_cm's handler_mutex, while the CM
callback path takes handler_mutex before entering RDS through
rds_conn_create() -> rds_trans_get_preferred() -> down_read(rds_trans_sem),
so lockdep reports a circular locking dependency between the semaphore
and the handler mutex class.

All handler_mutex instances share one lock class and the probe id's mutex
is private to it, so this is a lock class conflict rather than a single
deadlock, but rds_trans_sem should not be held across a call that reaches
into another subsystem's locking.

Take the module reference for the candidate transport under rds_trans_sem,
drop the semaphore, and only then call ->laddr_check().  The module
reference keeps the transport and its callback alive, and rds_trans_sem is
no longer held when handler_mutex is taken.  A transport that fails its
check is put and the scan continues.

The transport is only registered once rds_rdma_init() can no longer fail,
so the reference cannot be taken on a module that is about to be freed.

Reported-by: syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ccdb5058c3df2d94811c
Suggested-by: Allison Henderson <achender@kernel.org>
Link: https://lore.kernel.org/all/d83709308a038467b3a4849d814978b84328d2bc.camel@kernel.org/
Fixes: ec16227e1414 ("RDS/IB: Infiniband transport")
Cc: stable@vger.kernel.org
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 net/rds/transport.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/rds/transport.c b/net/rds/transport.c
index f8001ec80..4e667580f 100644
--- a/net/rds/transport.c
+++ b/net/rds/transport.c
@@ -86,7 +86,6 @@ struct rds_transport *rds_trans_get_preferred(struct net *net,
 					      const struct in6_addr *addr,
 					      __u32 scope_id)
 {
-	struct rds_transport *ret = NULL;
 	struct rds_transport *trans;
 	unsigned int i;
 
@@ -101,15 +100,26 @@ struct rds_transport *rds_trans_get_preferred(struct net *net,
 	for (i = 0; i < RDS_TRANS_COUNT; i++) {
 		trans = transports[i];
 
-		if (trans && (trans->laddr_check(net, addr, scope_id) == 0) &&
-		    (!trans->t_owner || try_module_get(trans->t_owner))) {
-			ret = trans;
-			break;
-		}
+		if (!trans ||
+		    (trans->t_owner && !try_module_get(trans->t_owner)))
+			continue;
+
+		/*
+		 * ->laddr_check() may create an rdma_cm id and take
+		 * rdma_cm's handler_mutex.  Don't hold rds_trans_sem
+		 * across it: the module reference keeps trans alive.
+		 */
+		up_read(&rds_trans_sem);
+
+		if (trans->laddr_check(net, addr, scope_id) == 0)
+			return trans;
+
+		rds_trans_put(trans);
+		down_read(&rds_trans_sem);
 	}
 	up_read(&rds_trans_sem);
 
-	return ret;
+	return NULL;
 }
 
 struct rds_transport *rds_trans_get(int t_type)


