Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230335;
	b=AhFjb7upWu/3nev1OId/ChNFhLwGNJ1vmX43959yQK3uQHsL2DnZWLKOWhQpfRtyqcH4
	 LDAFdS0tAwJmOjt8j4OLeRIxO2f2f3xN7UuSRqn9Kfid8WKXl8glNkq9AdEjDhJesSek1
	 vHqrTc/upAKTpKk0yATqvzU6m4+ktrL5Ky6bTkn3NmekeLT2Nd5UYu9zMiQM/HffZBq2p
	 DQoJnqTS1unnaxcWYSXEUG2t5ojrges7M87sWKbJXLCvnA10GAcUwMYCPL8HioV9AmPLz
	 7GzlKjZ0QjL85Ocqm1nWWpBgyVvKKZqpKi9m4rTZlOmuXOgWWsofJBBbyHv1zDxDQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230335;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wOjSNu5aULdDchOBxjSnoyADg+kkLWao2sHykN+li6k=;
	b=QahoLzdjIWpDmmDw1dWiw/uPWEsA6LfUevpamn+cYb5Vzlq2kuFoQa10irKx2YUZsB70
	 LXAaqgxo16Wv7xOsYqMSwxF+kQrQNxwWJ+b5cEQeCCJ8aGM3jvV4bsV953hSkNx6yrek6
	 q1zj3YPpZW3+0f3Q3ke+xt1tu77EG5JmaX/WcK+k4zo6pp4kNhNDJPpHFvaDvmj7/pP/e
	 L94SCUUgaXAdeKqQXtBVNAd9gpc5DlTI5t27aVfF+UBg2gw6g1zyGNGMNxvgMjxoWiLAt
	 lcmYTGm1bbAWMsjTxULLijHtr/Cfc/oLYTZW7uX6g3ZyDcbOl3pYb901VQBOftyfwMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iNEUidiw;
	arc=none smtp.remote-ip=95.215.58.145
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D2A606A6BE
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D2A606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iNEUidiw
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZxfStNIRN28sZTgYFpGeeNsEWrwslcdtJJ8JdG32QRw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797230328; v=1; x=1797835128;
 b=iNEUidiw47igvqQPifFxnd10izeW0vASl5Y3i2lON/WCuqw0nbW11bHkhPOmtpe51/qIkW34
 W40NNSOohr0hZE2G1ndqzC6eOMCaJEZlLpwJWJoqG3x7uTy7y3OVJthAVYMXR88V/45hUGlVQc8
 /KHX+F76Kz8HKVKsJJV8L9KE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1953665a1e93fe3;
	Mon, 14 Dec 2026 06:38:48 +0000
X-Mizu-Trace-ID: e1953665a1e93fe3
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 01:38:36 -0500
Subject: [PATCH 1/2] scsi: scsi_debug: wait for error injection RCU
 callbacks on exit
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
Message-Id: <20261214-feat-scsi-host-release-barrier-v1-1-439a35c3899f@linux.dev>
References: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
In-Reply-To: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Removing a device frees its error injection entries with call_rcu(),
and the callback, sdebug_err_free(), lives in the scsi_debug module.

scsi_debug_exit() has no rcu_barrier() of its own. The callbacks are
only known to have run because releasing each SCSI host currently
calls rcu_barrier(), which the SCSI core does for its own callbacks.

Call rcu_barrier() at the end of scsi_debug_exit().

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/scsi/scsi_debug.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aac..f46f712d0f3f5 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -9055,6 +9055,9 @@ static void __exit scsi_debug_exit(void)
 	xa_destroy(per_store_ap);
 	async_synchronize_full_domain(&sdebug_async_domain);
 	debugfs_remove(sdebug_debugfs_root);
+
+	/* Wait for sdebug_err_free() before the module text goes away */
+	rcu_barrier();
 }
 
 device_initcall(scsi_debug_init);

-- 
2.43.0

