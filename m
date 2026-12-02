Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203266;
	b=CVMbH8BDxPBgC8Ez99muUy/TT20mNu8KnlubTDDFy5Yx/+Cub6U1YTTpjOwZSBqcBwW7
	 Su7cTATeSiFLNQNEj2WmYSlUToCv2gAmYZIQ2gK0YioOGaKmiSjpSkXeEiCIrJLYaGK0+
	 aBYLdqpzb51MYkX4pKq8erSEUJTq/zpXs2WBDwexQZutq6zHVMuae4/mZHbekAp6DPOhK
	 /xsixhlbG9Q21tKZqw8o8GDUG+1Y+AmaRVVuPimOm+Fr2iGxB/BojBZSFIl+4kItzmJLZ
	 vtzmO1VpeVuAgQE1A67sF7Gpw4sDZQ4EkbI6/v/+oz3hvY7tFHiMWlZHLDnR8+qTDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203266;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=44Yy5c7JMTvjOG1LCFzwfvROgFKuf9Yo9LV0sjEVsq4=;
	b=4yelv7vQMiguN8gPVR3hAXZ0PzulRQkVMgAUhfANzmxYAmhtvO2Spl1m+RwgFbJOq+qO
	 HTY4RCoji8GpEoN7AWQgprPNHzUZTKu6+HGF9n6WvFbm33NVHTi1CkUH6/oV0ffzVtrVx
	 3UO6UKQSnnUIRbKyyBcoDcZi7jbpMss5tnvGiLwDZSGAOQrLfzT1fdl2KZfwBg8XKdrga
	 qh+K95deahdLvqlu0GTSMFWMHBv3pVIK5yqwFte0PpLiXiG7CQKPxnNZoxzcBIj6DQaAn
	 cqu6kaDYKEpvebvw2upazwKmUHARVHfmHT62mlB2n0jcIxf9bT5g5MThNaEnUuhdfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HEmkduyY;
	arc=none smtp.remote-ip=95.215.58.157
Received: from mta1.migadu.com (out-157.mta1.migadu.com [95.215.58.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415A0606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HEmkduyY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2vUcRoHIxs3fBt794KXFN6K+kjVOyJtYl1TD0xSQnqc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203263; v=1; x=1796808063;
 b=HEmkduyYylglz6yoLLF9BQtLntxQNVJlOHJ7eUsW2ty1AAZVtPXgmXowrOzx3UiXl+7j+jH8
 hxUMke5ZYpSbGNe2stMUxd6rODpgcZr3Ba/1im6FYD2V8l4Gk3bJ3Lt1iNgBFmg82BlJMovITzK
 hENrmsyxeYKK6oIfI7zVYwFg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9944c39c56df28c0;
	Wed, 02 Dec 2026 09:21:02 +0000
X-Mizu-Trace-ID: 9944c39c56df28c0
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcuscale: Drain kfree_call_rcu() callbacks before module unload
Date: Wed,  2 Dec 2026 17:20:56 +0800
Message-Id: <20261202092056.18334-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

With kfree_rcu_test=1 and kfree_by_call_rcu=1, the kfree-scale threads
queue kfree_call_rcu() callbacks via call_rcu(), and kfree_call_rcu()
lives in module text, kfree_scale_cleanup() stops the threads but not
wait already-queued callbacks, so module unload can free the text while
RCU core still holds references to it. this commit therefore invoke
rcu_barrier() after stopping the threads.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcuscale.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/rcu/rcuscale.c b/kernel/rcu/rcuscale.c
index 681f08e644cc..2cf0bc071aa1 100644
--- a/kernel/rcu/rcuscale.c
+++ b/kernel/rcu/rcuscale.c
@@ -906,6 +906,8 @@ kfree_scale_cleanup(void)
 		kfree_reader_tasks = NULL;
 	}
 
+	if (kfree_by_call_rcu)
+		rcu_barrier();
 	torture_cleanup_end();
 }
 
@@ -955,12 +957,14 @@ kfree_scale_init(void)
 
 		if (WARN_ON_ONCE(jiffies_at_lazy_cb - jif_start < 2 * HZ)) {
 			pr_alert("ERROR: call_rcu() CBs are not being lazy as expected!\n");
+			kfree_by_call_rcu = 0;
 			firsterr = -1;
 			goto unwind;
 		}
 
 		if (WARN_ON_ONCE(jiffies_at_lazy_cb - jif_start > 3 * HZ)) {
 			pr_alert("ERROR: call_rcu() CBs are being too lazy!\n");
+			kfree_by_call_rcu = 0;
 			firsterr = -1;
 			goto unwind;
 		}
-- 
2.17.1

