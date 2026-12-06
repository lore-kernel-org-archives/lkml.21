Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541059;
	b=y6fXYyIPNJpKjgn1gzMyxenMlFj9ph0OilSUEhZnYC2viLJaYrFF8m3M+LxFSC2g7AyB
	 cNZdnoPcujvj4LBY8YiqwjCXWqcYVOTL98iWOAbO39M46e/F3otAnThKLsARB/LJt4CUa
	 KSGWo1BAgiZdeMjCCVHibYH559YBDsXgxzghucUVL6KoIm23ZWp+iVXQ+bYa7sMO/e7Uq
	 qGxaxp9Lg27iieL8VrODwQ2rP0oSAyDkExafqBtYzUXNZJlV4/1MLCSxoBhk4aASFKcP7
	 gszYNx0WWs2pd7vrLYgmRyxvARP5XpH44mXdt9AgZ/f1I1ImiqcbeRS8JA8vIPO4aoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wUgCOtz5qIbVqIjdTeZcyPGKovtlFuaDPG5BiHp9ss=;
	b=lIeYGDaeSNeDubybmbhMG/7bVn8QivmFILGMKFz5DBuDYtPZSHupjvAnEUDVaq5+fQ0B
	 eL1GNRckIw7DH130PZwZLLtuCdgY1dLCSblh5SdQ92Y1KnjLs1Yoy4u0awdFuUQQZlmNJ
	 vPHvaYi3G5MTi3hE4wqPG1tnEJ4TPX5rMYXjjwC61NhhHC6uRi5iCR57zfDh9GyfIoviB
	 5BxwJP7kT1YWhSDuxW9eqhhhgrvM9ISbDl8vTmTiPdceR8pjKp8fdAeduSWCZ5Qzqziim
	 3eo7yK1478BSoMUL/h7+2I9UYce3V2G3+ES0V6aunZ0iGvyPNnzHIwvaAtBhku6nyLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkfXtR3s;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB85606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB85606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkfXtR3s
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so14348915e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541057; x=1797145857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wUgCOtz5qIbVqIjdTeZcyPGKovtlFuaDPG5BiHp9ss=;
        b=pkfXtR3sVEQpZSKkJUwbbb2jc/nKzcKM87u+JFba8SLDsf/PweRVt3jrDJv2r6TNFA
         LnYFYMtgEji/cxuS5tHbo//dPmGT7uBHl2PvuHXpaBDozFWI2so5G7iF4owypTJBzdX4
         j4ukWXZmUgdcoT173yufozejPSpYBZR++omgoQmkS1GabI1W8yFj6Bup/KOPg8a/jJRX
         pyQMHwob8R3KWg6FhVTgfffxtPdKJ1yRNHLwq+KZ3SgHONQnmCMS8EdwUWhYJrsz+dYY
         BWs+WaKA6GJ5Ut6favrggwx24fRPmOA34redK81a/EdmMPw08D87ZJoBok/ynIJkrVJV
         GLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541057; x=1797145857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wUgCOtz5qIbVqIjdTeZcyPGKovtlFuaDPG5BiHp9ss=;
        b=X0xmjC6iT6rrOE9y0Z+WEAmdeboZTIQR51XH8Z2yjBk+xBJAl/JNCXTQaM2EhIexKj
         u3ecdcLQu9uNjXomOrF168zhiRWlBa8iedcIzxZ7NLrlQ8MFOgI7zCt5Inl4NfNdgfdI
         GVcIL0oY3uQkpdHeFR1zSzhe8qMF5TpcuBRSkd9AUmEwnj+HqoeAfyNK1xjCQzq+YQRu
         n1bHqDNjvas/+6qb4yvLfCGuBfIRTIA2Q9Rv2BW67SWF7lY6NflWt0fuetVRqoxTAG7r
         +HqaIiQoj6UqLpcs8UlzrRW2D9yoDR9L8v8h8hynhsth66o647jC/aUM5destOfGQAQz
         2Tqw==
X-Forwarded-Encrypted: i=1; AL+hErE5kV4F4iKR7w1P9zm1FMF3//aruN4jTbQVyYJYGknSmiBKc5rblVruysVCsXLV/Z1LYG7MNszOnOuriKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nwtuCmUwcmgpzRAFj4BA9tw/VeEY/7tU8T9LVMl/Cp10iwlyp
	T81Y6mzFde0hoWNazb505yXyDJm/4JeAuXeIqHc0dGWZp3TMLDC4aDOV
X-Gm-Gg: AZFdTZdYeK3aMgg9kczbpbh0Rz3hhWPkZLwifa9M6pdwHeqnNfVljWW9COM+2F6VK55
	67KU65avD06BFjlvBHwGlYm2bCy8H3OnH1wR5sVqYbq1SEPpu/nQELYJREvYtVEu3+mnjDwipla
	c+KdPHaP+Cr8/MxxNI2PTTTfonbwW8yoNURSYUSVvpd7cqjRZeO5lG54GF8m2ddHoMkzADNOb/M
	Cs3TY8GY4ckmbow23XMR9G1lXRkUeKMV5ajMWSLPsOPA/il54+SUCnV5MzhrUz4nD9Y8LSW1yEQ
	bxm3RoPNSqEYrZuMphdWcu4CN6/EiD35/KG0raMBKIU0sANSOtkD/4VE2RonqPxV8YDB2NxwODF
	aRt1o8mF7Nvy9mfPFmEUBYegMCLNSLry0KVqtFg+tPXK2VVgTBduS9t0p4IfY2juaiJSCL4QySp
	p5iJTu89fAmzcxMRTr5rgcS9dLbwJar9Yo1Fj2Hxf81KzZWfaTmw7JUuqKgMm4Hii0ipfWqx+fU
	4YCr+kO5nw4qAtDy3vSxXbPcWTf6qsUuIeDMItHxp0Xj8Id/wGU/sOPhU2ToOhGYOrdxZQc5Nr8
	mUJ2gLxBgVN++zpIHf6jdJoJC9p0GPOnkx/na1yaTGRK+CSvfo9A2BEjb50fdSj/pZ+nYDlWT5I
	+Y0wRz8eBrn3+/HXyR+OrHxzVQaziauvSCwOzSxFFW2LLk5PlWBYzw9PyN1LZnCIeuA/AJsQDaM
	8Aepe2dslDY2hP
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr137652125e9.5.1796541057290;
        Sat, 05 Dec 2026 23:10:57 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:57 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: [RFC PATCH 1/3] NTB: ntb_transport: Run a pending link cleanup before the next link setup
Date: Sun,  6 Dec 2026 10:09:57 +0300
Message-Id: <20261206070959.8519-2-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport_event_callback() queues link_cleanup when the link is down
and link_work when it is up. The two are separate work items, so after a
link-down event followed by a link-up event they can run in either
order:

- link_cleanup runs first and finds nt->link_is_up false, so it cancels
  the link_work the link-up event queued. Nothing queues it again.
- link_work runs first and sets the link up, then link_cleanup tears it
  down again.

Either way the transport link stays down until the next link event. It
happens when ntb_transport probes shortly before the peer enables its
link: the event at probe time sees the link down and queues a cleanup,
and the peer's link-up arrives before that cleanup has run.

Set a link_down_pending flag in the event callback before queueing the
cleanup, and have link_work do nothing while it is set. The cleanup
clears the flag under link_event_lock before its teardown, and queues
link_work at the end if the link is up. A cleanup that finds the flag
already clear was queued for an event an earlier cleanup has handled,
and leaves the link alone. link_work also does nothing if the link is
already up, so the requeue cannot set up a live link a second time.
ntb_transport_free() disables both works before it runs the cleanup
itself, so nothing is queued during removal.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb),
with a test-only 200 ms delay of the cleanup work to force the order.
In 100 rounds the cleanup ran after the link-up event in all 100, and
with this patch and the next two the link came up in all of them;
without them it came up in none of the 10 such rounds out of 30.

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: 7b4f2d3c3b82 ("NTB: No sleeping in interrupt context")
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 39 ++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 3cf2d778b..31c214d14 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -253,6 +253,8 @@ struct ntb_transport_ctx {
 	u64 msi_db_mask;
 
 	atomic_t link_is_up;
+	/* Set on a link-down event, cleared when its cleanup runs */
+	atomic_t link_down_pending;
 	struct delayed_work link_work;
 	struct work_struct link_cleanup;
 
@@ -1016,7 +1018,8 @@ static void ntb_qp_link_down(struct ntb_transport_qp *qp)
 	schedule_work(&qp->link_cleanup);
 }
 
-static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
+static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt,
+				       bool for_event)
 {
 	struct ntb_transport_qp *qp;
 	u64 qp_bitmap_alloc;
@@ -1027,6 +1030,14 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 
 	guard(mutex)(&nt->link_event_lock);
 
+	/*
+	 * Clear the flag before the teardown: a link-down event that arrives
+	 * while it runs sets it again and queues another cleanup. If it is
+	 * already clear, an earlier cleanup has handled this event and the
+	 * link may be up again: leave it.
+	 */
+	if (for_event && !atomic_xchg(&nt->link_down_pending, 0))
+		return;
 	atomic_set(&nt->link_is_up, false);
 
 	qp_bitmap_alloc = nt->qp_bitmap & ~nt->qp_bitmap_free;
@@ -1057,17 +1068,27 @@ static void ntb_transport_link_cleanup_work(struct work_struct *work)
 	struct ntb_transport_ctx *nt =
 		container_of(work, struct ntb_transport_ctx, link_cleanup);
 
-	ntb_transport_link_cleanup(nt);
+	ntb_transport_link_cleanup(nt, true);
+
+	/*
+	 * ntb_transport_link_work() does nothing while a cleanup is pending,
+	 * and the cleanup may have cancelled it: set the link up now if the
+	 * link came back.
+	 */
+	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1)
+		schedule_delayed_work(&nt->link_work, 0);
 }
 
 static void ntb_transport_event_callback(void *data)
 {
 	struct ntb_transport_ctx *nt = data;
 
-	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1)
+	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1) {
 		schedule_delayed_work(&nt->link_work, 0);
-	else
+	} else {
+		atomic_set(&nt->link_down_pending, 1);
 		schedule_work(&nt->link_cleanup);
+	}
 }
 
 static void ntb_transport_link_work(struct work_struct *work)
@@ -1082,6 +1103,14 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	guard(mutex)(&nt->link_event_lock);
 
+	/*
+	 * The cleanup of an earlier link-down must run first: it frees the MWs
+	 * and clears the scratchpads this would set up. It queues this work
+	 * again when it is done. A link that is already up needs no setup.
+	 */
+	if (atomic_read(&nt->link_down_pending) || atomic_read(&nt->link_is_up))
+		return;
+
 	/* send the local info, in the opposite order of the way we read it */
 
 	if (nt->use_msi) {
@@ -1500,7 +1529,7 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 			ntb_transport_free_queue(qp);
 	}
 
-	ntb_transport_link_cleanup(nt);
+	ntb_transport_link_cleanup(nt, false);
 	ntb_link_disable(ndev);
 	ntb_clear_ctx(ndev);
 
-- 
2.34.1

