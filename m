Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517145;
	b=Mf6YPwYLVUjk2ygvETbZ3O10/8NGmeF0mInVgX6mTSb1fbs3ycKw6GU1S2zUv7ReuHiY
	 Sx1iZc/Z+qSCgh8WUF/GdKS3Hx4h1scXwXpWXeJ+x2n26AF1dYwod+/xO+NcCMiQ6VYZ5
	 cLN+nq6DteRGXrC++xkegihs+IciBCjVtThio/B6hsnSKAeapv1bZP3F8UGcFAxTnlT10
	 Vxb1aiisTPVyWOecyzgZbK1YPPc4Dkccz0iOQugD2bv7oWmXGX3WNGcb5nOLLtxdIz0Z0
	 ZL39naEI0DycHajklYE3IIZWIhgOomTbva3FWk56Ff87FDPs8x7URURZdq1t5O9gLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
	b=hYYYPQ604pP5ZIlTgnNm+556HQtvqbqmYR6n6z2gA4Hg7cxyWlXyxaqtuWt622rZBJkA
	 VO3wICOA8ljZDcRdW2gOlkgmh6fz25pNfSjVSO2UxtyX+RB8NNCdDwTzc7LFThxA/+wmJ
	 DjewdeptbvF7GPqEjPEFpyoGDhrgIN8H/S482+xzte8VClg67nlf2MIPzeOdblIE9kGrC
	 l7SgPRhtqZEsWDdFzgdzsZh3NgGEpb/h3081DKqZlFg5pa4GVQxJkZ+OBr1xf/H+srd80
	 4pGTAdBhJUkDLbNlcRYZq2Hl9LU9o5AWktu2UnaFUCsSOek1NaiZjymC5WuNyeRx4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oQ3QjL;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78837606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78837606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oQ3QjL
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso40496715ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517144; x=1799121944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
        b=G0oQ3QjL65/1BYTaJ/fNkKwZwnVsqLWjpTwZxMKYkwjRf9u6k8K+DWME+CJmd6QO15
         kweeETSaUgj8k6IG+hrps+yvtqtdPKH4Usx9eSugvpJvq5Db1b0Qoef+Okswxn45eWNs
         wc8kUKXw4my8Ykwc/NOdebBx5A/54uPstZuy0Kjt9CvOrzjz7i4kvXnw0e/dfC7LqDKh
         B94YiikB/R513DSHDiuOP15X0k2srr0KmWempds+u2SOaUyOdDOEU9L1YKYu92O/+g6X
         jNJCqgU2dtmrS58phT6+b3n1gIDu+6sW0fZLqs+1ZGzahBECp8I/ty7wnqOVr87HsYQ0
         jR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517144; x=1799121944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
        b=U7vwUHlWtaz4sgAqFzDnKQH5oTByM6G0ZE09u2Lj5hIsIctATgYmE5/IQQC+UGQE7r
         wlV7gAu4j/8w+C1ogP9rxMkCueJyVS44uiONfdw+gx4XVCkHxf7NB+WUpJeR7sHk1E8d
         bD4PX2ls0sTJ93IamO6JeEtjnii6xg1OV9UqcAu5JPmhr6kyg2oRJuA3QRVRaNy1q809
         UjdfW1kmWCvUfm4qGbFh6V53ZTkdQHMPBDO6qE5vXVy2kraGSyscswQRwc+pAao2+hRB
         h0XfPRRktX796t3JX/OYx7J3gE7OfBSdAQpX8yiTlE5wBVGVqitd111KbHkxF9R7xjru
         /Low==
X-Forwarded-Encrypted: i=1; AL+hErHCkVkbj5+dvEvDXBi5gvvZsDJe3buGk6amf4pAz/QcyvJlq7qT4HAgnxZkTORpLcRhHPmn9o9XhoB+3xY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7K3rdbYMhVv4P8YHzg+wikAKxtQ04FT07Gt+4c9Hd8Ag9Mwtb
	98pNKqTAtwi3nQesREkRnAYnDXEcnx96wBTHtdiaK63FM+1XcbbSqJbx
X-Gm-Gg: AZFdTZcr3bcETHIYmzt8ZqDFPtR0mwCKKQ7NznJPVT8fOa5WqExsX1dRy8gfcfWGdar
	/tIE2HBM/laO6aUTTMkiSigwq+yHuQmGZhDGNkx+3S/bwaioKUljLETiWkY+/eJrcYp1eQf1/1r
	0GwBiWOcOZ30tbjSNhE09Cz7SAiiGkskocxrtyQiyVuoD/xQVAHS+2vKITG0hbJqLgzTjiHD8KK
	wU1Y0HqyNhA11zY0gfIvqYl/P5vRhBLjPepn00ViErkc4RbYXHZ752uG51/4J3bQfvQLMlw3BHZ
	WW0FEqkYUtgg5b5EnvgpTQRIw5AR8o6W/PDZL3FgWBK1vVDOU8n5Hk7kzSJvlyDpfMsPza7vEQw
	Zy81nMQuawwSejHmd0g4pQz6Mc/1eHJwLzrWIGyu9SHDLR4Z2FYa67Ppnn/6I30qIhiGD7DiqvW
	BFunI26UvTQnpIqxBd+Tz9HgQVQ7e0iltSQ2WDCj2NmVMypP+FNliHQ0mhULkQtL62GWgOg1OnX
	jBez+waumX7X1sxtDbsmAiPoJtAeABK0cZk84ufDRVaCndOSMzteY3N147opwO0fEEXHa+AnJYC
	+3CFcd7NKSxtGpkZ+vJxlNeHv0LkGmZe8USNII2OdHbz5g/ag31dxHEmfir38ydB338AFQz5isE
	Ch9lU
X-Received: by 2002:a17:902:e5c7:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f7720fd023mr186864045ad.5.1798517144083;
        Mon, 28 Dec 2026 20:05:44 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ff1855sm12807465ad.51.2026.12.28.20.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:05:43 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Baowen Zheng <baowen.zheng@corigine.com>,
	Louis Peens <louis.peens@corigine.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net v2] nfp: flower: fix qos_stats_work deadlock
Date: Tue, 29 Dec 2026 12:05:38 +0800
Message-Id: <20261229040538.185120-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

nfp_flower_setup_meter_entry() holds meter_stats_lock while
nfp_flower_del_meter_entry() calls cancel_delayed_work_sync() on
qos_stats_work when qos_rate_limiters drops to zero. If
update_stats_cache() is running and waiting for meter_stats_lock,
deletion deadlocks waiting for the worker.

Synchronous cancellation is not needed on deletion (meter table walks
and removals use meter_stats_lock, VF representors use RCU, and removals
while other limiters remain already race with stats requests), while
nfp_flower_qos_cleanup() still drains the work on teardown. Since VF and
meter paths update qos_rate_limiters under different locks, switch both
to cancel_delayed_work() and protect qos_rate_limiters and the workqueue
start/stop/rearm under qos_stats_lock so an in-flight worker cannot
rearm while the count is zero.

Found by static analysis and verified with lockdep in QEMU using a
synthetic driver harness, which reproduced the deadlock before the fix.
Not tested on physical NFP hardware.

Fixes: 776178a5cc67 ("nfp: add process to get action stats from hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
Changes in v2:
- Switch deletion to cancel_delayed_work() instead of dropping
  meter_stats_lock (Jakub Kicinski), and protect qos_rate_limiters and
  workqueue start/stop/rearm under qos_stats_lock.
- Fix Fixes: tag to 776178a5cc67, add testing details, and Cc blamed
  commit authors.

v1: https://lore.kernel.org/netdev/20261218060909.55086-1-xyangxi5@gmail.com/

 .../ethernet/netronome/nfp/flower/qos_conf.c  | 43 ++++++++++++-------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
index 8c7d838..ccaf3a3 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
@@ -161,6 +161,25 @@ static int nfp_policer_validate(const struct flow_action *action,
 	return 0;
 }
 
+static void nfp_flower_qos_stats_get(struct nfp_flower_priv *fl_priv)
+{
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	fl_priv->qos_rate_limiters++;
+	if (fl_priv->qos_rate_limiters == 1)
+		schedule_delayed_work(&fl_priv->qos_stats_work,
+				      NFP_FL_QOS_UPDATE);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
+}
+
+static void nfp_flower_qos_stats_put(struct nfp_flower_priv *fl_priv)
+{
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	fl_priv->qos_rate_limiters--;
+	if (!fl_priv->qos_rate_limiters)
+		cancel_delayed_work(&fl_priv->qos_stats_work);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
+}
+
 static int
 nfp_flower_install_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 				struct tc_cls_matchall_offload *flow,
@@ -277,10 +296,7 @@ nfp_flower_install_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 		}
 	}
 	repr_priv->qos_table.netdev_port_id = netdev_port_id;
-	fl_priv->qos_rate_limiters++;
-	if (fl_priv->qos_rate_limiters == 1)
-		schedule_delayed_work(&fl_priv->qos_stats_work,
-				      NFP_FL_QOS_UPDATE);
+	nfp_flower_qos_stats_get(fl_priv);
 
 	return 0;
 }
@@ -314,9 +330,7 @@ nfp_flower_remove_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 	}
 
 	memset(&repr_priv->qos_table, 0, sizeof(struct nfp_fl_qos));
-	fl_priv->qos_rate_limiters--;
-	if (!fl_priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&fl_priv->qos_stats_work);
+	nfp_flower_qos_stats_put(fl_priv);
 	for (i = 0 ; i < NFP_FL_QOS_TYPE_MAX; i++) {
 		if (i == NFP_FL_QOS_TYPE_PPS && !pps_support)
 			break;
@@ -458,7 +472,11 @@ static void update_stats_cache(struct work_struct *work)
 	nfp_flower_stats_rlim_request_all(fl_priv);
 	nfp_flower_stats_meter_request_all(fl_priv);
 
-	schedule_delayed_work(&fl_priv->qos_stats_work, NFP_FL_QOS_UPDATE);
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	if (fl_priv->qos_rate_limiters)
+		schedule_delayed_work(&fl_priv->qos_stats_work,
+				      NFP_FL_QOS_UPDATE);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
 }
 
 static int
@@ -591,10 +609,7 @@ nfp_flower_add_meter_entry(struct nfp_app *app, u32 meter_id)
 		return NULL;
 	}
 
-	priv->qos_rate_limiters++;
-	if (priv->qos_rate_limiters == 1)
-		schedule_delayed_work(&priv->qos_stats_work,
-				      NFP_FL_QOS_UPDATE);
+	nfp_flower_qos_stats_get(priv);
 
 	return meter_entry;
 }
@@ -613,9 +628,7 @@ static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 			       &meter_entry->ht_node,
 			       stats_meter_table_params);
 	kfree(meter_entry);
-	priv->qos_rate_limiters--;
-	if (!priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&priv->qos_stats_work);
+	nfp_flower_qos_stats_put(priv);
 }
 
 int nfp_flower_setup_meter_entry(struct nfp_app *app,
-- 
2.34.1


