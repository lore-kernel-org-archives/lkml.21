Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072831;
	b=XlG7Rq0EThY27YbnbBzjODMqPIASg0kxykn9gDZq1rFj/R94fpDMak5rI4fC7LXBObEa
	 cAhfXEM2qPL/j8GQV59iuOOdQJ6ysbJgMhLSp5ojkE+m6CVKg8FBuK7w8ZYnDyKPISrJf
	 C7Wr6yclbdG5vtH3aSjl5m/UEdj++l47objZYncp7Shg2zOBh/QCvx9jSbsl1EZ9fWYCN
	 xgLBcr5j3Rm6FUYNZuI831hlDLIT5F/cmIzj/FslEtUQBRU9NR2jkOqVsjkBX4GL8TDcI
	 4oFn7ZuHOeJbNE9+oduc5NIrDGfxNNY0DLWfDcABF5knbmi7/HOgSaXuRU2xQ1aUNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072831;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=mgFcGKCwgPlqCAzhd4xHuiPTGZGFUEhaIPrR2NJBc1A=;
	b=1sU0O+mjbKJd62AVYMNT+CEWyCv6f3P+NHLnuKtwkY714dcJUJNYyk/k4PWa9Lc/ieQM
	 IQDgqf1N4c+1rlHAapXjhZXgSsriK9XjLTqqrNz8wBv/iW3Eq3ANk6GDpSPm+86IeilLX
	 zeNuoyulMt8eL/IJZPjwFEHvD/ECrJfFzsZdo6jq7GjEtv8jZQgQQwZri9PxCq6YUteJT
	 vqjToZaP9DxrcYG6dLdfnyW1sVSmWwyg5IuB9RVzXhOgm00QXY+5XRw8XfB9e8/0oAisl
	 Xe1tg1aRzkZ/1H2aWj8sM9bA4RA7nEyNtiR/Ek66/El4eT2yOtP5rVizG1coZo7xYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="jkuzC/vy";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pAqOmQVf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB22606A33C;
	Mon, 30 Nov 2026 21:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB22606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jkuzC/vy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pAqOmQVf
Date: Mon, 30 Nov 2026 21:07:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796072829;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mgFcGKCwgPlqCAzhd4xHuiPTGZGFUEhaIPrR2NJBc1A=;
	b=jkuzC/vyLrNpteX1vfT4OdEueIaVQOIfb4rKyolHHKTTUR/gLD5p9xEwCWW7RKRp42y1mb
	VpHPLx4AQXqQ45+Hz1tnuzwy6l01o9VyQJroKfnkMnvdM0x+Qvd7Cb0PACSGzCoMPFJ45s
	1VRV1ekssRIBhmcQIP7j3uUYackahuMPFloOje0hsSh2EdWSBdfVcslVD0hSi97/JxXl7W
	mPRB6Jrl8qtT09LTxtNupzrCTkZLKaZTphAGSCTj9PlfSBGvFE6XHs5/Lw5inS2TrUec6G
	pYuzj/kbAmknFV/zoQBIMi2TuK9zJX2/YwStHnU6EpsIE1bTnsUNgE6FSh2K3w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796072829;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mgFcGKCwgPlqCAzhd4xHuiPTGZGFUEhaIPrR2NJBc1A=;
	b=pAqOmQVfDd66x7o/gTT4j03z8HKsuzPXyuc4+RqQYXPdf4cWGhD8kNjHM6/ndaiVoMVUXx
	hfQlLX/rEqISziAQ==
From: "tip-bot2 for Karl Mehltretter" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: locking/futex] futex: Fix futex_do_wait() reference in kernel-doc
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20260911215655.6557-1-kmehltretter@gmail.com>
References: <20260911215655.6557-1-kmehltretter@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607282762.1190409.10142142474018464700.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/futex branch of tip:

Commit-ID:     3059893782e40a95b9918ddbc65055a61b5807ee
Gitweb:        https://git.kernel.org/tip/3059893782e40a95b9918ddbc65055a61b5=
807ee
Author:        Karl Mehltretter <kmehltretter@gmail.com>
AuthorDate:    Fri, 11 Sep 2026 23:56:54 +02:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 22:03:34 +01:00

futex: Fix futex_do_wait() reference in kernel-doc

The kernel-doc comment of futex_wait_requeue_pi() refers to
futex_wait_queue, which was renamed to futex_do_wait. Say futex_do_wait.

Fixes: 93f1b6d79a73 ("futex: Move futex_queue() into futex_wait_setup()")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Link: https://patch.msgid.link/20260911215655.6557-1-kmehltretter@gmail.com
---
 kernel/futex/requeue.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/futex/requeue.c b/kernel/futex/requeue.c
index 842d852..77d837b 100644
--- a/kernel/futex/requeue.c
+++ b/kernel/futex/requeue.c
@@ -768,7 +768,7 @@ int handle_early_requeue_pi_wakeup(struct futex_hash_buck=
et *hb,
  * without one, the pi logic would not know which task to boost/deboost, if
  * there was a need to.
  *
- * We call schedule in futex_wait_queue() when we enqueue and return there
+ * We call schedule in futex_do_wait() when we enqueue and return there
  * via the following--
  * 1) wakeup on uaddr2 after an atomic lock acquisition by futex_requeue()
  * 2) wakeup on uaddr2 after a requeue
