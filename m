Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179262;
	b=zFdOtT+eiyFsvlQ6NAx18ujcyOUs4sS0OnnWBIb94oy/FaW7TYza2MWdmvOzvo4PapNV
	 /+VlIp66Ev+gcYcL+qbVrvGpyEVJsfTde88YTjyrzUBMhZDQvL/e0d+JgIAFf04IZdCPM
	 G2zcIqBig7iJjnuqn8Z6JfpJR428sH/KNkOnpyiAh3rVRPLzrqfWCsCWWBVrIAhvAFBv/
	 eW4TJ4CBDcfKEkD5/JdJqlta5Yoj+EmwG3x2X86oQidlDG+GPxCswA7IENSr2Qm/bDIJz
	 mF4xxQY5HIrlKFhhpW7wwWk5T+GRDAAtRrK1emIFbCCYw9/1GIa0bhP6PRTPlIt4j7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179262;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p2uz76Mw+tyrjkI3sAcpzcwfx3gx/GO2TTSzslRkBrk=;
	b=QGmr2RQZrXOyuN6mOzIPLCG1MzxsGfr++JpSEscbjXzEPH1lsV4KkjRvfNKT69q9L9j0
	 6EqjwPics6H/tSOltyuD7DKI9jMsd+kso3Pr4R5LBPGYrT6x+NXJ+PhW+wbzKII4iHfIT
	 o8jXAacRcJNLjDg0XTADN3SAesmsAoZxpzrrrvKZ7fOAoiQrUg0N491tibd3dOd28NI8U
	 XqgAJT2ye4aQlWYMskIy18+G1DH71nuhmslFKCvaQ8ZA2C/RkM11vBAsco7qt5mXGIme+
	 l0nU8tsD+7R/j4Pgy00vH6ABdnQkr3wWvLXb1nzd++XYSSXh87sIN/DykKCjWaAhJ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=dFdybVEr;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09B5D606A33A;
	Wed,  2 Dec 2026 02:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B5D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=dFdybVEr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=dFdybVErwU88uF1rXjHuf+V3EGqR6E2uv3AQbWNia8zPlcvuXy5ZFkwSkma6ooELxEujOnCZXcUXT
	 AkVIb+DBE0QI+cD7fRM3SHBAS6nuihaatEFbxbhWHBr0WBCfa5CxIZ9FcfikzlYCPKbG25KDlGnaL4
	 4VqdJUobOgfTgMWc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b0f853ab65-2b77e;
	Wed, 02 Dec 2026 10:40:58 +0800 (CST)
X-RM-TRANSID:2ee46b0f853ab65-2b77e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b0f853742e-33f85;
	Wed, 02 Dec 2026 10:40:58 +0800 (CST)
X-RM-TRANSID:2ee86b0f853742e-33f85
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v6 1/2] net/rds: drop rds_trans_sem around laddr_check()
Date: Wed,  2 Dec 2026 10:40:53 +0800
Message-ID: <20261202024054.1945-2-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261202024054.1945-1-chenaibing@cmss.chinamobile.com>
References: <20261202024054.1945-1-chenaibing@cmss.chinamobile.com>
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
temporary rdma_cm id and destroys it again, and rdma_destroy_id() takes
rdma_cm's handler_mutex.  The CM callback path takes handler_mutex before
entering RDS through rds_conn_create(), which ends up in
rds_trans_get_preferred() and takes rds_trans_sem, so lockdep reports a
circular locking dependency between the semaphore and the handler mutex
class.

All handler_mutex instances share one lock class and the probe id's mutex
is private to it, so this is a lock class conflict rather than a single
deadlock, but rds_trans_sem should not be held across a call that reaches
into another subsystem's locking.

Take the module reference for the candidate transport while holding
rds_trans_sem, drop the semaphore, and only then call ->laddr_check().
The module reference keeps the transport and its callback alive, and
rds_trans_sem is no longer held when handler_mutex is taken.  A transport
that fails its check is put and the scan continues.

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
index f8001ec80..904b9351e 100644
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
+		 * ->laddr_check() may create and destroy an rdma_cm id, which
+		 * takes rdma_cm's handler_mutex.  Don't hold rds_trans_sem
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


