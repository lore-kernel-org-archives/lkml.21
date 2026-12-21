Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869528;
	b=QW3PeEUZ52rsu8vysARr7++MCEEPQzWLu0bwu7CdzjscCm8DBKjaEaZllBcbJLwZKOe9
	 mUCvQTdEOgrWmPAhTa7OLJxjYW7/37T8Rjz8OM3FjUqXkvyEoSw3cTN41ZAZe+blqE/EG
	 xVbVfmSbsmi507W8E3nt6LMqhAEkI5NHxoZmuZ0ZIj+YmIO9g3BjMD8RINUKWWoYPDzQt
	 x2DH9eqLEx67mGJTlQWkW4C1sj7xCbTsjhwYt/m3mfgIj2Q7vJ2Cw7tqC6UuPK017elKm
	 UuI1Uqc5FLmSiL5S1kG4xsHOdPPECtZbvyiUX30SLYIo1YE3xsZCb/28EBoKZiWE2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zqCBunntVyEpN/ixC+1DQTG6ROLThVT1UTllIdoAFj4=;
	b=jpKRFDNltKk288TRMKUKcRct4NGVA8h7NXtYOB5GOLrbWwupgoyT1KFicE42Hh+9Rsns
	 BQ+6Zu5pdb0xvwiOcsijkG798891pj+Ni6CfHwFDaaAnS+imlqEo7ROFwtOxXB/SzaYly
	 hfjzIbwpfmGAUFzZlg0HSzUSls8//2B7+PdIjRRoNWPxKwkJnwQIrTD3shzXonUVVdHHl
	 5cXO9fpMKTCX7kWh7K6iwYFCV2i8CjatoY2/mTnM5QcvTphCHyziN5ipNWOL9uh1gvjfO
	 FUPsIvfP2o61aJEj1J3j+PA7JakzeTgGGwcHlSuBN9lUg4DqYlAGyGFiONydhbIaULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2cKGgj5;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DD1606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DD1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2cKGgj5
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1916252b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869528; x=1798474328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqCBunntVyEpN/ixC+1DQTG6ROLThVT1UTllIdoAFj4=;
        b=i2cKGgj55O43gcJNYpPtsuQWG75mqdirEMiSLDHJwr3qfprC1LRB6bHy1mI8T1YKhj
         aZWFE6Aqjgu/SzH2Pp0xIsDib45kwApZNoSy3me0kagCyymlPrJ4Enb/fp1ZKqm875Ut
         hf1ZncmcyksCYSYPU96sKuD4fyhMic6NXHU/lTGwK0LWPLp00W0FwBgobzagZl16pVtZ
         wHbT6I0dCvlwx8eUD/fIWD5o0r0OZfH4qXa5RJo/11Cd9EM5SeYs+sKh6pmd4LTuAu/D
         FoReVCRSBmW9JBMsOaDw2xcuT3wtZco1hJApJG4oVSBoPOoSxc/5q8Jnq2i1mbwI2miU
         SoTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869528; x=1798474328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zqCBunntVyEpN/ixC+1DQTG6ROLThVT1UTllIdoAFj4=;
        b=aTNAp31SWarymiVmJwSCThzjm5t/G+LqUkcHhyMWCeVnTxbZdSauICGVhxCZlNTAOL
         I4qzhkMQpDBNoaIROW1lzyL+Haoq9dqNUBNNGfAw3OragUBe/Hi7bZmnhTxrkJXnbPt4
         LYPHlKixHUwnwGqMXwcY8kekWzSZd7sSKc2/PDhLhLifrL9b8WP4W84lpL0kJUJKBOWQ
         hGuVoKQJdydOmrvT+G9Y6CXWKA86+8B8Y1+UCNCDWe7NQjAfw3WStUTgfM8ltPdecvLP
         SoTZ6mWmoB2nb9kRymcFyiir1lJNbay+sxU5DpJyu1NALLmUK0bnB+327j4FP6+gQiUw
         nUQA==
X-Forwarded-Encrypted: i=1; AL+hErHGXtsxyib/3u3I38LHyQcxSZd50bSWBbHYTsdPpJmfNepVtN9lrXS1BAxLu7PQqnFkRsQ07zJgXRAVNzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNIeAfvDonIDoGxDJns4JS+va8jIzt6CptTRSk9KlOM9Jas6X6
	sWP4E4OlTDBz7Q86U53hdaOCuI8C0ZhYQmGxFKa1dCYdrKzBvFkrcnFE
X-Gm-Gg: AZFdTZeUcvZJJ22RBuolwg9/Uu0rMYrAsjO81tNuNT4N38tPpyB9eTCnYzlUv2VuLNv
	Dn+/JnsDM0ZwaR97n1xHsfcpFUtWjIuCzFaXciNkxcOjnx0WhSFJVlfuB8Cg/jSTdsdIk719vhg
	j9TholeSTQ7ipDJUE/Xh3CVHdFA33e0xrYidZ1TeK6XkCkWGFJ5ZlndnJczdGQTqlCikCasYJtN
	H+VAkqjV+GbN3Md3p9jhUnp9h7sxPLAGsA0TO2VOvh1eIJE7jaP+xfvNiTXs84ZBHgkk+pJTHfx
	6YqsMk09xm3lcda+OmVZWF291+AdNkpV1aBZ9aLA5jkxhXNGx6IoCOCClswcDK3wAa9fGZynDl5
	79EwnFpMuoa1EloruZkSdTV2rWO/IneJVKv4sg+kgOi4LX8hsa5Q/omgEJUrzZkuQhDGAahfJbY
	9wTH3ILJclCkricqfVoDO8UHf7tClw/ipjOcJSXhyCYuSv7LXGgL6GaOkopehEGt6NXKts0y683
	AGcba6e7WB2tLQPmLYfpsQ0Tx12i977cs96uIP13v5V7jPCEyGinFVUUPFdnLhEXxd5fi+Dq3ov
	eayQDEJkuVRlND4a5g3L/1eS9MeShnoo09RqmcgOyZGk2U903KBryhhQH+rw7STJoni1Zxq1hhe
	tW5v5HfBnlnhIs4voq+RhUzeNxugPzmpjiXROEOBfYfCCTzHuq9bSlknS2d0j9hLxYwO5avQpdE
	KMTrq2uAPAwAsR+/cmguM+I26pkCOtxA0xPPgohJjvjZLckuRV7+G6DzRUZJADtw==
X-Received: by 2002:aa7:88c1:0:b0:8e0:a101:9fe5 with SMTP id d2e1a72fcca58-8f2460e8556mr5742012b3a.14.1797869527627;
        Mon, 21 Dec 2026 08:12:07 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:07 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 5/9] hazptrtorture: Require a completed writer synchronization
Date: Tue, 22 Dec 2026 00:11:19 +0800
Message-ID: <20261221161123.1111643-6-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

A one-second writer-only run reported SUCCESS after publishing
just one object.  The first publication has no old object to wait
for, so the writer never called ->sync().

Record whether ->sync() returned at least once.  After stopping
the writer, fail the test if a writer was enabled but completed
no waits.  This also covers writer-only runs.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 09d2910512f9..1c145257b477 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -58,6 +58,7 @@ MODULE_PARM_DESC(torture_type, "Type of hazard pointers to torture (hazptr, ...)
 
 static int nrealreaders;
 static struct task_struct *writer_task;
+static bool writer_did_sync;
 static struct task_struct *preempt_task;
 static struct task_struct **reader_tasks;
 static struct task_struct *do_pending_task;
@@ -340,6 +341,7 @@ hazptr_torture_writer(void *arg)
 
 			hazptr_torture_writer_state = HTWS_SYNC;
 			cur_ops->sync((void *)old_rp);
+			writer_did_sync = true;
 			hazptr_torture_pipe_update(old_rp);
 		}
 
@@ -824,6 +826,12 @@ hazptr_torture_cleanup(void)
 		cur_ops->cleanup();
 
 	hazptr_torture_stats_print();  /* -After- the stats thread is stopped! */
+	if (nwriters && !atomic_read(&n_hazptr_torture_error)) {
+		if (!writer_did_sync) {
+			TOROUT_STRING("writer completed no synchronization");
+			atomic_inc(&n_hazptr_torture_error);
+		}
+	}
 	if (atomic_read(&n_hazptr_torture_error))
 		hazptr_torture_print_module_parms(cur_ops, "End of test: FAILURE");
 	else if (torture_onoff_failures())
@@ -881,6 +889,7 @@ static int __init hazptr_torture_init(void)
 
 	hazptr_torture_current = NULL;
 	hazptr_torture_current_version = 0;
+	writer_did_sync = false;
 	atomic_set(&n_hazptr_torture_alloc, 0);
 	atomic_set(&n_hazptr_torture_alloc_fail, 0);
 	atomic_set(&n_hazptr_torture_free, 0);
-- 
2.43.0

