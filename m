Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557430;
	b=gkc+Kqw/DgvBD1hYn7eREhzwhKTaVNhIpFF+K7iwEHDqUSUXa7el6lC+ko4wcRGM6Dyy
	 mX8iJ6Nhfx80zE/KjcUo4R4s3mfo4rnM0YFFUeg92DEdwRpNcfCKBD98IIKSPWHt9mIIt
	 jDJzJk5rsLzY26ar3TBb8ErbmKvMrDxN5nDXqjdCgSeR5jX0jq+FCSgU+7h7mu2akjkXE
	 rCqUfrvJECUqVWeby0iB8CDQvLrmzGVPPj2OezopvKwtQEgmshrpc5QAB50CYtfPnvpXt
	 1GsJr5ch8mcpiqbTsR3uWp/wR0nKZlar7fHMHDy0onZR+OrmL1iMGJTllAbGmeSL3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gfDEnLuu7CiXfQiQQa0DfNZ2JZZ3YPidWnbJs/zD0zc=;
	b=fy9mVeyc4ig3NpLQjCTglAamMPnZi++LiLAQyWAwklS3p63jpi4u4SVyjV13j0N5r2EP
	 5N8OIeNPI2LfSNZYnGMR26KtHCXPTKXRwwJc4z8b2y01p41zxNdyGhj4kJ7+vk3BwaP+S
	 sajMfJWrRXQBdRMTb13tyCYMz+PQNZshgz/TxFaIK97V8jQf/6CJJzo/J3AAixwDy3FXj
	 sfRQDOE9N/Ud0VYdBLcmgeuCsYpg+S64KdPQ8QwC7kuD8UBTkuwKxnUf4BeKqlPnT5HXz
	 RTpEPXWRf8cNmRe7qRv26EWW0mQf+GAKk/5WJLX65ayvDzLsFoc9NsAZMh+mvqVIzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOGXLBy0;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D381606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D381606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOGXLBy0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4212114a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557429; x=1799162229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfDEnLuu7CiXfQiQQa0DfNZ2JZZ3YPidWnbJs/zD0zc=;
        b=MOGXLBy0cmKFoV0So4QpW5BcHSM43f2hEa35/bWIcx4PfOBy/51ZgRmA5ZDmWnHKOh
         2LdkXkDaNrJBdiLUKUWId32gTQETC9TLCcuexNBPdK11XV9IE1KkHRhoycBCv6MUB/ag
         f5kbqdrk/zK07pMYJsi8V2PWXJhec5fKBtv+zw1muc1NAsn95UhIEo4lEBi61FWjE8kw
         hO/Ne9Fx0WXb0oCNJNb5cc/LM0w+RkhZ120Rb9NNW7LdochwAQS+8eNuQtfj9ygTboVw
         qd5kNxjGigROzjKgxDZf+ilGDTg0GfcwrxVxyBYRSYVEo8QobCjWI2pRUN3eHde/FMNT
         QYDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557429; x=1799162229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfDEnLuu7CiXfQiQQa0DfNZ2JZZ3YPidWnbJs/zD0zc=;
        b=YYQt+80816ryfaUBIih9DfYjXW6bPLC1dzktYkCsw59WFBuPy8UTnGu0qw+D++3ncY
         +A43OK+4AMhjgoxcVEKPIHhnfAO7qPn1DR82pNeFZ1+SwkuDNDTgDcOQr9Hnz03FITKn
         gr4LmajBEtTf6QOqJ4bMuzEf9T8HhlRJ4B7OVreh+H8o2EAtRNcWwajqFvFANgbHoPzU
         TvCSmqrIzFlxR0hevsmAg57Gl6AiDFC1Nd4W2OazPRZ6GJX4mxfpYxVaEU0SGfadAoMJ
         A6UBmEv0AGHk15lri7uoQX+R369vpESjErXhrWTWpWCbHQ2tVBOSQSddMEpJnXpbKXpL
         PUGg==
X-Gm-Message-State: AB4q+uHSdemWcuT4IZBse5Z1ZneVdBeyvEoCY1luAKzVmijpiAsHyUO5
	SzeFsQEf9p/PAHTNTOXi70GmhVqfJml2Ib4JYOiCUZi5N0yxgjiLhI3eazglyNvbqho=
X-Gm-Gg: AZFdTZdOGAbv9E4kAjxlTZYnAgaI718NmAhvjj46JN6eRH4cdvcM4jI/Kgk5FkstKAE
	lQzkqtSsLZyYC2RjO1ZINc+unkpXWUghsMAssG+4GM4+PNvltL7EJZ6ZYhonUYTxiFQyyN0Mn0H
	NgxP2NiM+ML+gcVZzUn7sVkWTq5S5UxLPcW7e7IFnId5Bk0ZIQKygWycWCLE9Lop4Aa+iWFpnVT
	JtQF2fN0IE+3r5amYLvSthrP4lZU849CUwlvh2ElSP5kDut+6fGSZqkUMA9xlenImu46+Ksaz+9
	ngJVCTpn69dO/XKkOgbZ3wXY9p0v6FB6K6wjLB+eirdCAdcOODsiJPQqt6EsCyvV/7Ez90JQD2m
	F4LlKPZGBTUV+ngch3/8wFhFWae4ZrESqY8GMSB5Q+bgCcuvB5wk92405/yV9pCOLUVh9FwtLWW
	ZauCZj9ATeShoRNBkgs68wmx1hf+VUf+4KoaVRSAUhgPe54NKk0gHvNz9Otof2N5uCXJYbDZ4Cj
	nQTKpRCWD3eaovxlZyCXgS8XB2sk0V9kUPtEzQSV4G05r7wRtN6Ac9H3QjkIMBhVWsM1+Jqi8fa
	2KIe/dpj6aAgxhlhP5JcvSG4CEZYPkFO9PlxSbw2/4nouXHb4GFbX7CKB6CtYaHnoEfQ7SPCbwl
	JP7pJVFk=
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr18567074a91.51.1798557429319;
        Tue, 29 Dec 2026 07:17:09 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.58])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm51188961a91.9.2026.12.29.07.17.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 07:17:08 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: jassisinghbrar@gmail.com
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] mailbox: Do not use the client of a channel that was freed
Date: Tue, 29 Dec 2026 23:17:04 +0800
Message-ID: <20261229151704.28566-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

tx_tick() completes a message under chan->lock, but then reads chan->cl
several times without it. mbox_clean_and_put_channel() clears chan->cl
under the lock, but nothing stops the timer that polls the controller:

  CPU0 					   CPU1
  txdone_hrtimer()         mbox_clean_and_put_channel()
  if (chan->active_req != 
     MBOX_NO_MSG && chan->cl)
    tx_tick(chan, 0)
      mssg = chan->active_req
	  							scoped_guard(spinlock_irqsave, &chan->lock)
								chan->cl = NULL;
								chan->active_req = MBOX_NO_MSG;
		if (chan->cl->tx_done)        
		-> NULL pointer dereference

This patch fixes the problem by checking chan->cl under the lock and skip
the callbacks if there is none. msg_submit() has the similar problem 
because it only checks the state of the active_req without checking the 
validity of chan->cl. This patch fixes that too.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The 
bug was examined through source-code inspection.

Fixes: 2b6d83e2b8b7 ("mailbox: Introduce framework for mailbox")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/mailbox/mailbox.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
--- a/drivers/mailbox/mailbox.c
+++ b/drivers/mailbox/mailbox.c
@@ -52,7 +52,7 @@ static void msg_submit(struct mbox_chan *chan)
 	int err = -EBUSY;
 
 	scoped_guard(spinlock_irqsave, &chan->lock) {
-		if (!chan->msg_count || chan->active_req != MBOX_NO_MSG)
+		if (!chan->cl || !chan->msg_count || chan->active_req != MBOX_NO_MSG)
 			break;
 
 		count = chan->msg_count;
@@ -83,24 +83,26 @@ static void msg_submit(struct mbox_chan *chan)
 
 static void tx_tick(struct mbox_chan *chan, int r)
 {
+	struct mbox_client *cl;
 	void *mssg;
 
 	scoped_guard(spinlock_irqsave, &chan->lock) {
 		mssg = chan->active_req;
 		chan->active_req = MBOX_NO_MSG;
+		cl = chan->cl;
 	}
 
 	/* Submit next message */
 	msg_submit(chan);
 
-	if (mssg == MBOX_NO_MSG)
+	if (mssg == MBOX_NO_MSG || !cl)
 		return;
 
 	/* Notify the client */
-	if (chan->cl->tx_done)
-		chan->cl->tx_done(chan->cl, mssg, r);
+	if (cl->tx_done)
+		cl->tx_done(cl, mssg, r);
 
-	if (r != -ETIME && chan->cl->tx_block) {
+	if (r != -ETIME && cl->tx_block) {
 		chan->tx_status = r;
 		complete(&chan->tx_complete);
 	}
@@ -347,6 +349,9 @@ static void mbox_clean_and_put_channel(struct mbox_chan *chan)
 			chan->txdone_method = MBOX_TXDONE_BY_POLL;
 	}
 
+	/* Wait for a tx_tick() that still uses the client */
+	synchronize_rcu();
+
 	module_put(chan->mbox->dev->driver->owner);
 }
 
-- 
2.46.0
