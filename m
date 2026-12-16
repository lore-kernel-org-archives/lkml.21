Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386344;
	b=RYCdQTK200LRIWAaEZg+fJyMgehKS0Z0U28JQMqJH6xYqSVBCdZPOTKY5sUkKDg30TTb
	 NGrzMPnrrazXMaRtjOPswNymt55u1TYedDphr0TtGkVpXAbKLe482tgu64+H4U9RpNcky
	 Al0WtUHjGnIHSXGyz9rexJKOq+GZ9jU55ZgWuD8mxWGQojKP1vjQhWgkUxJMU4WDWL96i
	 2qjxTW0oBEeKf76qYYSmOdmlJrYfeD7BX/yVEVO7lMSL4uxDoXqTC8oei+niaYqgT9zSA
	 vkXYlg4LqB5UCykoe+oTThEtPqagxwuETmpEcpNlAC6VpwMJ0ofh2wr29MK9KXEk6xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386344;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=9yjQ8xaCRnEnbJj5gj59iw9z4flDsB6HBqGyxtQaCnc=;
	b=fffchy8hFojwr3I5EsLH79461xadnak76fSa5FqrsctNzCwOGA8NGCQCGcap6IFyFAeV
	 iixHttH14xcevaRF+Oe7rcMggyBbBLBs9fgpOCvBh1JDIeiwyABqi7gc9SXVjjD+DcA8D
	 PhlAnYLgzM9k5QvjHdYSqS4xNMUdx25N+rUu8gZUyHo1n+SL3QaqbDlauj5PUSUSiYUCN
	 67YL6edoZ3+io6JYWEcQ2F5q3BvP4qd+f6/F+S+szWDTQHqHKc+lOZDQTYsDZNMwo/ND2
	 gjBfE3x0gf0vwIrGYlMg1lXd1K1AeF/9A667MOQtNjJthXxuo+/qEfQjMot3Ob0KUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YzNB1Gaq;
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08EB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YzNB1Gaq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HrPJ+4Raw2sxy/yhBKrn1qGiTZASl9DD8cw4EU+IM60=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797386341; v=1; x=1797991141;
 b=YzNB1GaqI0d69t2VyZvzbKgi0JFJrf9ZSblLOneDS2DGz9oykmC+Q9BH4dHTTYfWNyUUgmGK
 MaQG0ThGmnYGTsiqOOJ5DC5/qO8UJfhCrFRobv80J6X8hMq/YfYVW9tYbVM0qxyvamytF/Rxtqb
 zkN+CTmTMKQ8i9NZH+f22f38=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18468bad932f2a65;
	Wed, 16 Dec 2026 01:59:01 +0000
X-Mizu-Trace-ID: 18468bad932f2a65
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 20:58:47 -0500
Subject: [PATCH v3 1/2] scsi: scsi_debug: free error injection entries with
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
Message-Id: <20261215-feat-scsi-host-release-barrier-v3-1-f25d7211b71e@linux.dev>
References: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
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

Fixes: a9996d722b11 ("scsi: scsi_debug: Add interface to manage error injection for a single device")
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

