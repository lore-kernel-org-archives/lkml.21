Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350977;
	b=mY/lA18MSjZb5CkUO52533GWyOY6j+vly5ErvxG5BJ0EhN11P4cYakEnadlogIDzogrN
	 X5UqrQMfsD+uiKnpFm7Nbuf+ird7HcNNGwpxdoZQkYXwNWRhMaRyZWldOSLgTdu/xmIk0
	 RmIaS2JkXZawMzOqVfSHp2K5zu1/4EV660UjqitozgBtowzMqBnb/W4o8GW6DwKXJdG29
	 XK4GFMAa63pwbcnj1vRfTtePUQI6aVKlaLOSx4davPe8wr1wRgkinwq0oqXjSS9ygn3Uf
	 hE8z/lnomMk5GDSinTaujaKykcNpzE+1iyIEnnQaQ2ugLLkTJKI6gWJUywHK1qbQqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350977;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U6GZmFEn4oyh70wICvRcUIZN9DAss06Av8zV8sO+CLE=;
	b=gtvUHO4We03Kx1Gy6qSVrPG6Gcbx5sZHDNH6uHq+juPuB89wqZEgNtKVz85UajvcvrJ6
	 9dYzLTHHpqEYri4BIU7kpvrzUjLu3l0ucA/glnjGXZSWw54f8ejI6c/5bCTzTLMK73id7
	 WfClNy88q0JTH7YEf1nqM0gRzwPiBrqIWZWDCDoTYDkh2LTj3Yy7GZSUFzWlwR4M8sgnH
	 82Fayb8JTdOqMQdBuEnrXT5W44/khx/y66g4Jzk028M5i0uErJ70KLciBodLHY0vA58Dv
	 fk6DB5w0u8a5qejJY4qdI4FBaZ44vl5cHAzOhTBcW4OxLb+qQ6wcWrrpiy3ERLwJvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xK0UHgac;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EBF0606A33D;
	Fri,  4 Dec 2026 02:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBF0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xK0UHgac
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=xK0UHgacYP2esmn8yPt64h1shpkmcdpLQ6EYoc+zyzuXTRXPYfAwBalpwaDvq/LrboeFAGFMqUWCe
	 dua/DYfyO0ORMxF22abadPgQ9qhTpTkJxqiJaROfYt2yfx1iEYtF7XXuE7Y+JtZA5Go1nlW+0G+Iso
	 X/dpVgbrjiqTH1r4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1223f8c45-3fc50;
	Fri, 04 Dec 2026 10:22:49 +0800 (CST)
X-RM-TRANSID:2ee86b1223f8c45-3fc50
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b1223f64fe-846cc;
	Fri, 04 Dec 2026 10:22:49 +0800 (CST)
X-RM-TRANSID:2ee16b1223f64fe-846cc
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v7 1/3] net/rds: register the IB transport last
Date: Fri,  4 Dec 2026 10:22:42 +0800
Message-ID: <20261204022245.381-2-chenaibing@cmss.chinamobile.com>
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

rds_rdma_init() calls rds_ib_init(), which registers rds_ib_transport,
and only then creates the RDMA CM listener.  If the listener setup fails,
rds_ib_exit() unregisters the transport again.  Between the two calls the
transport is visible to rds_trans_get_preferred() while the module is
still being initialized, and try_module_get() succeeds for a module in
MODULE_STATE_COMING.  A bind() that races with a failed initialization
can then run ->laddr_check() after do_init_module() freed the module.

Register the transport only once the listener is up, so that it is never
reachable from a module that can still fail to initialize, and unregister
it in rds_rdma_exit() before the transport is torn down.

Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 net/rds/ib.c             | 3 ---
 net/rds/rdma_transport.c | 7 ++++++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/rds/ib.c b/net/rds/ib.c
index 4ea9838d0..784d358fe 100644
--- a/net/rds/ib.c
+++ b/net/rds/ib.c
@@ -541,7 +541,6 @@ void rds_ib_exit(void)
 	rds_ib_destroy_nodev_conns();
 	rds_ib_sysctl_exit();
 	rds_ib_recv_exit();
-	rds_trans_unregister(&rds_ib_transport);
 	rds_ib_mr_exit();
 }
 
@@ -605,8 +604,6 @@ int rds_ib_init(void)
 	if (ret)
 		goto out_sysctl;
 
-	rds_trans_register(&rds_ib_transport);
-
 	rds_info_register_func(RDS_INFO_IB_CONNECTIONS, rds_ib_ic_info);
 #if IS_ENABLED(CONFIG_IPV6)
 	rds_info_register_func(RDS6_INFO_IB_CONNECTIONS, rds6_ib_ic_info);
diff --git a/net/rds/rdma_transport.c b/net/rds/rdma_transport.c
index 75532734c..690b8a211 100644
--- a/net/rds/rdma_transport.c
+++ b/net/rds/rdma_transport.c
@@ -344,8 +344,12 @@ static int __init rds_rdma_init(void)
 		goto out;
 
 	ret = rds_rdma_listen_init();
-	if (ret)
+	if (ret) {
 		rds_ib_exit();
+		goto out;
+	}
+
+	rds_trans_register(&rds_ib_transport);
 out:
 	return ret;
 }
@@ -355,6 +359,7 @@ static void __exit rds_rdma_exit(void)
 {
 	/* stop listening first to ensure no new connections are attempted */
 	rds_rdma_listen_stop();
+	rds_trans_unregister(&rds_ib_transport);
 	rds_ib_exit();
 }
 module_exit(rds_rdma_exit);


