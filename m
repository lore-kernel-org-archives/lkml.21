Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530868;
	b=D9Mfr5x3TPtvxH85yPJYUUqqwzJXO65BavIk9WFLSy6FeOmbX+aBT4kK+9qB653BiGXJ
	 FqeKIZOfJKtAJUMNuxkS1pfooFje/3AghY7Np1KcdXknEVBHZsgPQwnC9fPkcOn1W31Hi
	 aXxtfFEvbYWP/ocCSyTwFtMKo2EXUe5ZZrgvPWm1BNhWUJemqleY/3ezAyvmJwwO0VdE0
	 MLS8CEbNxTK+tNxxTkkX6TKYiVh8xmH6auo0qsYIX4PGcX19KrN0mlWogJJT5BLVgmID5
	 gG3nDhLRtms8uDxEbt2U0w89yKxRwUegpHC2jH7YaRWZGACldj0L0TOQnKBqS+zzGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
	b=Zq6RvzPJ3tUtP2SPru47zXTuzq9sTzlXWNghWnM5Igf+ZveeK/4Bc4MXBvQIkuXhzIcS
	 AMZ6cSbkfApt2VgSChxM6uwPFyrcYdiXow5UY8Uy6T8s3r6Xn0kCLiVgaUMxmhMevIp3U
	 ELUTSNGiPYoyBwT4kj9bVSd0Z18MHpZYLizYRI936xBEkkjy4pMONh0PuV3bwoEGi9VS1
	 1kismMIwpbvn9HGASj8HUD+o9+7cx8W9zbBEp8qwhNX5E0sYgGEerGhF+FF7jswNoU1IX
	 O75zv1kiuW2b5Ntko1k34LM0SAuss+Twh8i36d+hQNSe5td0ZbN6T45TITC5O5LB+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3CNwk4t;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E03B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E03B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3CNwk4t
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1708980c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530867; x=1797135667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
        b=s3CNwk4tB0M0Sg1FwSM1Sv86QnROmUgESCpiXKVNxG6ounP4EB0fIpIJ+S0FPulzxl
         b/htb84/Nzvvgz7cSyfrtZxKLjuvxK75+idlw7KLVMhtC4bPlhuO0jYh1WGH3Zer+OWS
         otIwl8dcpIfWFw2F5p/jMyURJKp9EIF9ufZ593dfJb8DmxlfTe42zMCly3OUj/syXhv9
         XIanGHzHJizBTkhq/Nlue3tuocJPmYa863jszEn+iap3szUEGIr1CNUOzx0MVkCJIGYh
         SQHPnPZmsAT0g05cD90hCmuj9I0ZLdQyoFHBk2xyjZAorbkLNNlxIjxVkeIpX1KE2JRj
         9LYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530867; x=1797135667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lguHIDDFiXARP9KrjfY9d4gSZEsJQGjOXfiB4wiRSQc=;
        b=rUbzS5LUYXyMCkxYhc0+OddI20Tu9Dv1nLMQgZyBMRO1v4JigoJ+tHOLPoJE0NS5s2
         23Mj9xE/NdgqyS2O7Q3U43+lp0XW7BL7uSq2QtK+iD6gJZfYgbQBqEkiq/gYXc8TBcGp
         m+H7HasFS8sqx01q4jZQIZnQvkoBTwA0pH28IMdiYQT3SlDbw3UeGycuQFeZHKVcbiDt
         9ZhW20zlQk+LG79jD+Nhse2TVm0NZxEkIv03gZzNWj+XCJf2a5sghu6M687e9nsBkNDZ
         VmcHQmRGiZPANMpk6TTe8vWEPNw1CC7wsxsHhqnF5I60aOWVJH1ikQVqZfw30KzICnjh
         hLFw==
X-Forwarded-Encrypted: i=1; AL+hErHGVoZbBxaPbPTt2r/yIqvaU8WYbXwHc/ENfHE3LZ46EUZKO/qp7uVxanR5Zpy6+TIR21GgwgWx/6UH++0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzWse/9XBz/oS+Cc7vE1KZNQaIswHdhw79EZp8Uu3qude6WXG1
	R7vIf5wRTafTJuWjq0CYscGA/GZvX57HELdvVDsseQ2Os35eShYsWftchJceQ8Hdd6eanQ==
X-Gm-Gg: AZFdTZd937O2g2UtDgKoPNqcl5XorAej4bGz57TIWSCJgtbz6Qp8RrOmgFp3RVai5er
	lqckGTlEcScc79c8rxcsIeCxqhM9Q8A0nyLZWKhOlXSPGjTrzFij7SnVH0oAhABZ8x3R9ONyLPJ
	ou7QQcnuZdagru2BAos5fu1auAA+z4svbx2wljMSVy+l8rMQiITSiETHk+JEDxCCwtlOf9jfYYj
	vQqfiVHwvVXbHCgF8WTpI3B2IVSFoNHomZUm1O8IpjpdEmxS+X3xpyrJIqr+LXQqkreP2wFUWie
	Xoa9NVGN2FYKn9ild3biIwMQF8XfZn96D7YrEe9SB8IXWgW7oi1p/YmKXLZoEd1ScqcvI8XMk0f
	PT8Sg0ld2Z4CwMA4Af7Pfg0m1zDyMM2IZs52nGSCJk1CDz7l0r90mMmFvdk8iEav+O/3w9PC4x5
	6Jc0djy0e1q9INsRhx5hJgNhnr2x0kDzkW1yMe9CzizmT59kMe0MwUQ/JBurb/9ejvHG3HSL8uT
	61fhOo/YJSi7M4977nI+s49yKO3HV2GmyCsnKx3DMOrApLbgpdUraAnmqA06mUEoMAiBXXej0+y
	CNtWz52+oXrFa0+h5lX+RoYJI0LHR8ujHapb+mSh3PgAeVaYfDjIBKEP8DsBJJSiTg==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr6718536eec.39.1796530866997;
        Sat, 05 Dec 2026 20:21:06 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm25908248eec.12.2026.12.05.20.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:06 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/futex: don't fail a cancelled futexv wait that got woken
Date: Sun,  6 Dec 2026 04:21:01 +0000
Message-ID: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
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

Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
wait") marks the request failed in __io_futex_cancel(). Since
commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
of its futexes woken after the cancel has claimed the request, and
io_futexv_complete() then replaces -ECANCELED with the index of that
futex. The request completes with that index but is still marked
failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
success CQE is posted while the CQEs of the links are not.

Mark the request failed when it completes, based on the final result.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a wait")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on io_uring-7.4 in a KVM guest, with a FUTEX_WAITV linked to a
NOP, then a cancel of the wait and a wake of its futex in one submit:
the wait posts 0 and the NOP -ECANCELED without this patch, in 5 of 5
runs, and both post 0 with it. A cancel without a wake still cancels
the NOP. The full liburing suite shows no new failures against the
unpatched kernel. I'll send a liburing test separately.

6.12.y and 6.18.y have 9a7cbe50dd95 but not 7faaa6812aba, so a wakeup
there doesn't mark the futex and they aren't affected; 7.3.7 has both
(from reading the code; I haven't tested 7.3.7).

 io_uring/futex.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..10cd09712b5e 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -47,7 +47,12 @@ void io_futex_cache_free(struct io_ring_ctx *ctx)
 
 static void __io_futex_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 {
-	hlist_del_init(&tw_req.req->hash_node);
+	struct io_kiocb *req = tw_req.req;
+
+	/* a cancelled futexv may still complete as woken */
+	if (req->cqe.res < 0)
+		req_set_fail(req);
+	hlist_del_init(&req->hash_node);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -107,7 +112,6 @@ static bool __io_futex_cancel(struct io_kiocb *req)
 	}
 
 	hlist_del_init(&req->hash_node);
-	req_set_fail(req);
 	io_req_set_res(req, -ECANCELED, 0);
 	io_req_task_work_add(req);
 	return true;

base-commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b
-- 
2.53.0

