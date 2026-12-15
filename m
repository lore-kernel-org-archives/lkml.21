Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316823;
	b=NkgFmUQoNiEfEXklgm/pt/thuO8a/hGh3l81MfNKcLEFZpWRQrkiUWh9tgy9RdE9rR0t
	 dWsFyxdu2Ml1VIinp3FSK82IYkgrLkcWzlVMUcRtK9E3TBnEHQpNBxIIsu98dcHYLLJp9
	 wS2Wo05j1KLs/aPc83znPpkOVpc4VQgOQztm/THFTXNu7YuJYsqhkpwkRFm2dAdAxoU2K
	 7f75/GiMUVs4R4NB0frhmlNHVgiN3WPTtyME6/KmxSeHPEnfYZJRAJgN3vY2Pn+ZkvN2Q
	 a2/oh3a9Oh4caPUmUnqwoaRTHejcgXYCS05bQBcUALMuZnkWOY8MY/HfuoCKjxN2wRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316823;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=P1tNBqR+rBbIeRKemmkDu01gSU7fTnkA0dMlS7CZqE8=;
	b=I/EfyChX6ksHT7qpGAy3xIP8i0rLLpk0Z1vaP9PCVyg1acdnPjvB0WjaTGM32EuGRqYh
	 zbNtOtiWCWz4Uiv5eKcmklbMU56FXyKFKzoRRqUrYZcrw4IhpUWUr9iqM0daDMhJbTGeD
	 1Si4rMrV7BY59LT5Z1Z7nA+QP/ooZ+NB3oIQZRqOVxRYsbS7xYu0aYQzOyz/0/myUEV9I
	 FE1SBt2O615/qt0A0Xo9IO+Ha2RWNo5/9DSkIIchpI7spBmleZQJdK1nXseotXMk0Q9VY
	 O5SObhlLxkq0x4/GPxQ90Oy9QE7WkFJO1Op6J07m7+5Whkud43J+AEh7+QpNjX2XwIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vM3uFIjb;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0B9606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0B9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vM3uFIjb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cVswkCK4a7SneuK7kTDKAcHnLNtnlYNx4zNfCxLvv5s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797316820; v=1; x=1797921620;
 b=vM3uFIjbXUwpGPHJOejLYcSg2oWIpKJle+uatvZaghtKP6g0floaw1VomSfyqTfBVqpQZR2g
 01wCdowXicx3d0RPt1nlEO8BOn/n365hcbAW9UvHG552DMfxp5O04PBnCOi2aFzoM9IfafIbTI7
 oyGGRaBLHwQXW/vGJX5J3rps=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 681e4b40d54eabf9;
	Tue, 15 Dec 2026 06:40:19 +0000
X-Mizu-Trace-ID: 681e4b40d54eabf9
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 01:40:03 -0500
Subject: [PATCH v2 1/2] scsi: scsi_debug: free error injection entries with
 kfree_rcu()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat-scsi-host-release-barrier-v2-1-4e18ee0470aa@linux.dev>
References: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Removing a device frees its error injection entries with call_rcu(),
and the callback, sdebug_err_free(), lives in the scsi_debug module
although all it does is kfree().

scsi_debug_exit() has no rcu_barrier() of its own. The callbacks are
only known to have run before the module text goes away because
releasing each SCSI host currently calls rcu_barrier(), which the SCSI
core does for its own callbacks.

Free the entries with kfree_rcu(), which does not call into the module.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/scsi/scsi_debug.c | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aac..d4d24414b97b0 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -998,14 +998,6 @@ static u32 sdebug_get_devsel(struct scsi_device *sdp)
 	return devsel;
 }
 
-static void sdebug_err_free(struct rcu_head *head)
-{
-	struct sdebug_err_inject *inject =
-		container_of(head, typeof(*inject), rcu);
-
-	kfree(inject);
-}
-
 static void sdebug_err_add(struct scsi_device *sdev, struct sdebug_err_inject *new)
 {
 	struct sdebug_dev_info *devip = (struct sdebug_dev_info *)sdev->hostdata;
@@ -1015,7 +1007,7 @@ static void sdebug_err_add(struct scsi_device *sdev, struct sdebug_err_inject *n
 	list_for_each_entry_rcu(err, &devip->inject_err_list, list) {
 		if (err->type == new->type && err->cmd == new->cmd) {
 			list_del_rcu(&err->list);
-			call_rcu(&err->rcu, sdebug_err_free);
+			kfree_rcu(err, rcu);
 		}
 	}
 
@@ -1039,7 +1031,7 @@ static int sdebug_err_remove(struct scsi_device *sdev, const char *buf, size_t c
 	list_for_each_entry_rcu(err, &devip->inject_err_list, list) {
 		if (err->type == type && err->cmd == cmd) {
 			list_del_rcu(&err->list);
-			call_rcu(&err->rcu, sdebug_err_free);
+			kfree_rcu(err, rcu);
 			spin_unlock(&devip->list_lock);
 			kfree(buf);
 			return count;
@@ -7016,7 +7008,7 @@ static void scsi_debug_sdev_destroy(struct scsi_device *sdp)
 	spin_lock(&devip->list_lock);
 	list_for_each_entry_rcu(err, &devip->inject_err_list, list) {
 		list_del_rcu(&err->list);
-		call_rcu(&err->rcu, sdebug_err_free);
+		kfree_rcu(err, rcu);
 	}
 	spin_unlock(&devip->list_lock);
 

-- 
2.43.0

