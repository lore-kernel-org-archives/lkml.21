Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406721;
	b=DoWFpOU5Go93tUwTAPeQU1O5nIlYWFevLbk56xGwLZPCUeQpc7LpUAiKh7fVZEdNjBEX
	 B/QKPajioe698wWzd2V82NFyo+y5ShqrB6MCdN3iINShdwNVxw9+4L77O7UAtoJxKaF0h
	 BwLV/FpaS0XYIXqFgoNWD+FwElWzA3F6Ffx/FNsodIJSx7eH0fwmVhNk/LLbVYfLCgLP+
	 n8BElkoHufS2u+O6oGcyeqwrdmZMjlXM9NZrDYTN+9Evq/Vp7jRE+L0Yp1C2SYvc6Yarw
	 MXoorc6jdXcGkyc+oEKawZbS4pl08WF4o01SUP2e4iPnWoJnZFtpmdjo1KogPJUPa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406721;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=AHGvip00wonZq0NaiBsMuEV1Hj8y6nMj9PwDTUp2J5w=;
	b=EKkaHUyY9c/+WZryn3/gNhBtmHLbYeWjhUo0XvmCFz4zzHa6WCmyOoixqeiU/EQn5noY
	 +JTN3I30fkkXJxoQJcfGUIz7ZgLBYtnXha9CGtEWip5TPx5TuC/4VnpvOKk2poNZFW+Y/
	 P5aZH3nu0h4M8Apg/t/4VeQNPB9GhtpqF98CRIBAFju65ZEw11p0vizEyKD7xNZN2RxRx
	 umF664zwACPXUeVB7h6XOZL2GN5PCI1oxhdOesR5vkoznIqVgR8SFN+2sFXYAjCHkeJHk
	 jUFTx/Kk2mF6v4yUrSvgxkNzjodF7PrC3gJIZGNR0CvQVVCod3rk0L/Ywf+APFn+hfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l3PQH6DQ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E075606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E075606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l3PQH6DQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=AHGvip00wonZq0NaiBsMuEV1Hj8y6nMj9PwDTUp2J5w=; b=l3PQH6DQyxAYxWpY5LYb829CzQ
	TpSoyT5jwLqCpQPj1BLMJq+IHAqfQXjV9nrNvpBQO/DfOxrsF645HsvEeGBVgphLrB1vPDxjNhPQz
	9uwqy0GoH54Nwz7EZ9a17IMra/aaBBiX9XOUCL7YA5XyMRGzW6CMrpf4xiDjTQaUodNEKSKvSMHt8
	gssDYf5KjKO7r2ytqHK2mYPEYFW5Mbj+EqcpS27EhRsDCzFKGZkKLU//ihf+HqyjQI2yJYgYY7FoT
	15cWJm5+udkkvdnRCtbQNbXJZnuji7pQG8rBkcVd2kRBQ+zMxNLKYGC76QXjY3+MpEPjwLQ1PH1TP
	+pBS8ogg==;
Received: from [2a02:8108:9781:7300:7c08:be4b:c4cc:c822] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjax-0000000CqJs-2twy;
	Wed, 16 Dec 2026 07:38:40 +0000
From: Christoph Hellwig <hch@lst.de>
To: tj@kernel.org
Cc: jiangshanlai@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH, resend] workqueue: improve the draining/destroying warning in __queue_work
Date: Wed, 16 Dec 2026 08:38:31 +0100
Message-ID: <20261216073837.818978-1-hch@lst.de>
X-Mailer: git-send-email 2.53.0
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Tell which of the two conditions hit.  And to avoid makign the code even
harder to read, move the WARN_ONCE out of the condition triggering it.

Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 kernel/workqueue.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index ad16a1ce62f3..68d893c499aa 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -2444,15 +2444,19 @@ static void __queue_work(int cpu, struct workqueue_struct *wq,
 	lockdep_assert_irqs_disabled();
 
 	/*
-	 * For a draining wq, only works from the same workqueue are
-	 * allowed. The __WQ_DESTROYING helps to spot the issue that
-	 * queues a new work item to a wq after destroy_workqueue(wq).
+	 * For a draining wq, only works from the same workqueue are allowed.
+	 * The __WQ_DESTROYING helps to spot the issue that queues a new work
+	 * item to a wq after destroy_workqueue(wq).
 	 */
 	if (unlikely(wq->flags & (__WQ_DESTROYING | __WQ_DRAINING) &&
-		     WARN_ONCE(!is_chained_work(wq), "workqueue: cannot queue %ps on wq %s\n",
-			       work->func, wq->name))) {
+			!is_chained_work(wq))) {
 		struct work_offq_data offqd;
 
+		WARN_ONCE(1, "workqueue: cannot queue %ps on %s wq %s\n",
+			work->func, (wq->flags & __WQ_DESTROYING) ?
+				"destroying" : "draining",
+			wq->name);
+
 		/*
 		 * State on entry: PENDING is set, work is off-queue (no
 		 * insert_work() has run).
-- 
2.53.0

