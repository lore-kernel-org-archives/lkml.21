Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179263;
	b=krTQdwQkXCR8gad2BEuisAl3BqpSQdrhUPWfd9SvZ2hLW8HQkWfwFGPdq7goLbfs6pie
	 /zPnzPwoG/TKo81S1fJ3WAvlypY9jPkCYRUSm8XZF8V63Xms8Pi1WjM5b68sXcOoXFIHI
	 62hmlh+ESXx9qV1cwPRGhibtIb9w17R2XhJELwx72kawBWUj9DJVIA1k6xI3xzZ20TBh9
	 dEs9g/JmvBG0gqqkTlH5OamFwLuP/thnr61/a01Brg4q8MMk2HMyXu+eItyGggOvl2g8K
	 n6+U+djYIg5ooVqmxBp8EDYcYEm3AM2bPL96DKJbUMDuR8adD//cBQC0zVPQhubhBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179263;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5Qc8KLlE9f9XjRhin4tvhYdl37QTvkqEkwHJtg621U=;
	b=VcgCUXG3PWO2uobLAzpbGV+ZOodfwon5Ub1VxIoBqj520x+nLG6cDldyTj+ixg9E9eUJ
	 3CUqKi8pjVPoLCyA8OTv/Dagwt0xVlYx6dTUor4mqbMFChyg47+mhYlOeUFhHKGg7g20n
	 QZFydP9iZXiyewvgM0g9i4XEJpue3DHhRIY7mbXguny+99de0MKGn2NvbPjhRZ6SIKmv8
	 RN1wdbPcNw7hz101BDWT3mUjK6FjDsG55dro3m0zGHBWHhKcglK40IBpJeOyDZC6nmLWB
	 Yrp6WusPKoa12MgIxEv0R+RSze6kh+Q9kxFfWReYHRoiy4cIFgMbrjzBO6cPaKlCetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Wu92hdMs;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68E1F606A688;
	Wed,  2 Dec 2026 02:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E1F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Wu92hdMs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Wu92hdMsMNepUnXutyYPVaGz9vFBYP+F6lPt84CtzMp2neHpPJfs4WyLnxnD8WaCrLFMg48547fa5
	 f4XGlwbpb3jLMFgSJwM0n/jLX5EZsE0Cfkx4yk90iJvDJR/iV+XZElMjWBCaWhEGzfEbNXFF2fLWEW
	 hn+tuXWQRIfWr0mA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0f853ae97-880d5;
	Wed, 02 Dec 2026 10:40:59 +0800 (CST)
X-RM-TRANSID:2ee56b0f853ae97-880d5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b0f853742e-33f88;
	Wed, 02 Dec 2026 10:40:59 +0800 (CST)
X-RM-TRANSID:2ee86b0f853742e-33f88
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v6 2/2] net/rds: defer the probe cm_id destroy to rds_wq
Date: Wed,  2 Dec 2026 10:40:54 +0800
Message-ID: <20261202024054.1945-3-chenaibing@cmss.chinamobile.com>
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

rds_ib_laddr_check() is called from rds_trans_get_preferred(), which runs
both on the bind path and from the passive connection path, where
rdma_cm's handler_mutex is already held:

  cma_ib_req_handler()
    rds_ib_cm_handle_connect()
      rds_conn_create()
        rds_trans_get_preferred()
          rds_ib_laddr_check()
            rdma_destroy_id()
              mutex_lock(&id_priv->handler_mutex)

rdma_destroy_id() takes the handler mutex of the probe id, which is a
different instance of the same lock class, so lockdep reports a
recursive locking dependency as soon as a connection is established.

Destroy the probe id from rds_wq instead.  The work item is allocated
before rdma_create_id(), so an allocation failure fails the address check
instead of falling back to the synchronous destroy, and the number of
pending destroys is bounded by RDS_IB_MAX_PROBE_PENDING (64); above the
bound the check fails with -ENOMEM rather than returning a value that
would make rds_trans_get_preferred() fall back to another transport.

rds_ib_exit() flushes rds_wq after unregistering the transport, so a
queued destroy cannot run after the module text is gone.

Fixes: ec16227e1414 ("RDS/IB: Infiniband transport")
Cc: stable@vger.kernel.org
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 net/rds/ib.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/net/rds/ib.c b/net/rds/ib.c
index 4ea9838d0..624374ecf 100644
--- a/net/rds/ib.c
+++ b/net/rds/ib.c
@@ -391,6 +391,31 @@ static void rds6_ib_ic_info(struct socket *sock, unsigned int len,
 }
 #endif
 
+/*
+ * The probe cm_id must not be destroyed from the caller's context:
+ * rds_ib_laddr_check() runs it while rdma_cm's handler_mutex is held
+ * (the passive connection path) or while rds_trans_get_preferred() holds
+ * rds_trans_sem, and rdma_destroy_id() takes handler_mutex again.  Queue
+ * the destruction on rds_wq, which runs without either lock.
+ */
+struct rds_ib_probe_work {
+	struct work_struct work;
+	struct rdma_cm_id *cm_id;
+};
+
+static atomic_t rds_ib_probe_pending = ATOMIC_INIT(0);
+#define RDS_IB_MAX_PROBE_PENDING 64
+
+static void rds_ib_probe_work_fn(struct work_struct *work)
+{
+	struct rds_ib_probe_work *pw =
+		container_of(work, struct rds_ib_probe_work, work);
+
+	rdma_destroy_id(pw->cm_id);
+	kfree(pw);
+	atomic_dec(&rds_ib_probe_pending);
+}
+
 /*
  * Early RDS/IB was built to only bind to an address if there is an IPoIB
  * device with that address set.
@@ -406,6 +431,7 @@ static int rds_ib_laddr_check_cm(struct net *net, const struct in6_addr *addr,
 {
 	int ret;
 	struct rdma_cm_id *cm_id;
+	struct rds_ib_probe_work *pw;
 #if IS_ENABLED(CONFIG_IPV6)
 	struct sockaddr_in6 sin6;
 #endif
@@ -414,11 +440,25 @@ static int rds_ib_laddr_check_cm(struct net *net, const struct in6_addr *addr,
 	bool isv4;
 
 	isv4 = ipv6_addr_v4mapped(addr);
+
+	pw = kzalloc_obj(*pw);
+	if (!pw)
+		return -ENOMEM;
+
+	if (atomic_inc_return(&rds_ib_probe_pending) > RDS_IB_MAX_PROBE_PENDING) {
+		atomic_dec(&rds_ib_probe_pending);
+		kfree(pw);
+		return -ENOMEM;
+	}
+
 	/* Create a CMA ID restricted to IB devices and try to bind it. */
 	cm_id = rdma_create_id(&init_net, rds_rdma_cm_event_handler,
 			       NULL, RDMA_PS_TCP, IB_QPT_RC);
-	if (IS_ERR(cm_id))
+	if (IS_ERR(cm_id)) {
+		kfree(pw);
+		atomic_dec(&rds_ib_probe_pending);
 		return PTR_ERR(cm_id);
+	}
 	ret = rdma_restrict_node_type(cm_id, RDMA_NODE_IB_CA);
 	if (ret)
 		goto out;
@@ -484,7 +524,9 @@ static int rds_ib_laddr_check_cm(struct net *net, const struct in6_addr *addr,
 		 cm_id->device ? cm_id->device->node_type : -1);
 
 out:
-	rdma_destroy_id(cm_id);
+	INIT_WORK(&pw->work, rds_ib_probe_work_fn);
+	pw->cm_id = cm_id;
+	queue_work(rds_wq, &pw->work);
 
 	return ret;
 }
@@ -542,6 +584,12 @@ void rds_ib_exit(void)
 	rds_ib_sysctl_exit();
 	rds_ib_recv_exit();
 	rds_trans_unregister(&rds_ib_transport);
+
+	/*
+	 * rds_ib_laddr_check_cm() may have queued a probe destroy on rds_wq;
+	 * wait for it before the module text goes away.
+	 */
+	flush_workqueue(rds_wq);
 	rds_ib_mr_exit();
 }
 


