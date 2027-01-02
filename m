Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871066;
	b=AnQnPiwe6HH2OTJr3u/z/XveRANfKkwzhz37KRB4ASMIVaq+EazK9xoRgxXEqo8epQuz
	 sBCPf3xSn/onK6Yl5kBFXDw2E0yZuRmXosKa9SyHP9mjZl0vPleGOiIqOr2oxkFX59j+5
	 kPAqNOyuVSFtA6Ey+nwu67udmWpoawuwvoCt5Nnkudr0CeTsY6qpZ77Efh6dmbmdvqgAf
	 fhNztXfKxxHbfvilJidNS+n2VZ8UWRqIMUTLRQ4skw0Do7XPgqQoRUI0hY3FgBkM5Hi+f
	 /nWdDOzTDeV634iCTjIDfAyeKokHUqKe35mPuCf8J4ecdA1PNz8FYdluIvMrpL8LS9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871066;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/nDeYf1zvFqItoiWDGMokSK7Q0JNrcbuI8Bj96e/pZE=;
	b=GBr/BZrxhPC1VOG0lETiMw5YXH76u/Smml3y55We1NONuIg8nAhLt16iO0JGMAulv4Va
	 RfR8HpgQAWmdlmZ9waASDhb6to071XUi5XBtazhpyq8luPe5ruxZ6lS2exj8RbxC5enRq
	 qrDqgdYwh8+KCfcYXpcATwrcWSoX/dCEDbVyIwlESLeruttErymPZuvSfeNOtYUXRAqOG
	 dQoQqtkP+F5pguqmyZePPrs89Ahel09Gip1GTyjMUAm7OvH96ofT2OKVpgJWvBhnxczff
	 3Fe3DVjQAKA45C5HhbtNZCuWE9g2Gf2zV2Z0vcxDSCfksCcVnCAWQlIsvglVikOBObw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNkLs5Nn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DC0606A688
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNkLs5Nn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871066;
	b=3bGr4tJHdTnrf2/9GhNfiSNPNHSUAuFGoeh5fuzaQzQj/XVm3yaXBG+dhauBBKiTkQ3X
	 VV2nY1cCYvNoYLvKeJ6G0iwesllHshAzrx5xAtbemZsJAqT5Jtinz/Sl72oHa+kzl3cvp
	 ho62tjkFI77aQCe/dEYMrbT3IWWRXO51nPIbF8w4gkvSeHrhMcz5ADgwk/PGU3i8p52Si
	 elyAcTw+f16gLiBLaIk5oF57pbmX5my4vQek3p79pi0yXW6vMlI2oLhFYrOO9ZjlxIYcj
	 6WVpZAo2O4a6zXAcAKJo99y2E+CoY4n0Py+ubfUPtJQzUU/GwK7VOhKSSpl1Im7oLSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871066;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=/nDeYf1zvFqItoiWDGMokSK7Q0JNrcbuI8Bj96e/pZE=;
	b=GgJ1meU5cdTKZTmmo/oQKH+vYdUrO36okBqQllPEeFdlMM9RCLXPPyU85DPt5YZMZaOr
	 NAXm4DavxVVxsSD5Aoe3/fdBktYifLkBMVUqqTWqFDxAXWQy+XSd0bstcWudXqRHwDBEA
	 LK2EBcUtlQbgNPZRvR3ZFgmYScfZayXuq2teyLK1WpQPq0nr039jStwpBgnN12izdxulI
	 ikKtoO0jiIcDXhVxWPrxVb/Wm4CeMeM5RgwokYpWS8BXO/S40s7ioIiN6eLXPMmZGvkkm
	 rDXUCSYTAO7y8H0qUqNiUifUo8P3WlZMP0cZg+Z8Me8MM1qboqmc7gvu1YA/txTTRfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3AFC1F000D2;
	Sat,  2 Jan 2027 06:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871066;
	bh=/nDeYf1zvFqItoiWDGMokSK7Q0JNrcbuI8Bj96e/pZE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SNkLs5NnsutwW+XDbJkxl+C00+Khu/WrS509k6vGvrpdrrTAXAQ5G41hY4PICbPwZ
	 c5WtbZohYLL4X9YRM70yW+a8MR+gxxadvNjD0eAzxC1k2Vd70YjaPgcWjQL9XEmhsx
	 p+I4xyOivi2dRGTxj/9ZIFc+9DdXJI0EtnwGDLntxIjMs1fQlGFJp21PuBHBNLrTKA
	 jrGP7899BbYKneiXaOz3MzX4xoO8Nuhi6/EfxVis9Bxsvs00m10GQXaC/5UpyA6/7z
	 LqO5IuRujR1Maiw9hmI9oikzHq058Igp63zvxGGcN6oW23CBe8zR6PtGHqV7Zl+/ga
	 3uEGlnBsLR2gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5357459499;
	Sat,  2 Jan 2027 06:24:25 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:24:25 -0600
Subject: [PATCH] sched/cache: short-circuit account_mm_sched() when
 unassigned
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
Message-Id: <20270102-sched-cache-unassigned-fastpath-v1-1-d7c2af5d83f3@gmail.com>
X-B4-Tracking: v=1; b=H4sIABiYOGsC/x2NywqDQAxFf0WybmAeaIu/UrpIx4yTzSgTKwXx3
 w2uDucs7j1AuQkrjN0BjXdRWaqJf3SQCtWZUSZzCC48nXcBNRWeMJEBf5VUZa4WMum20lZw6Ik
 4+vx9RQZbWRtn+d8P7895XvoHGIhxAAAA
To: peterz@infradead.org, mingo@redhat.com
Cc: yu.c.chen@intel.com, kprateek.nayak@amd.com, juri.lelli@redhat.com, 
 tim.c.chen@linux.intel.com, linux-kernel@vger.kernel.org, 
 vincent.guittot@linaro.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871064; l=1815;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=iNNfszAcY7Zykzt9VCaaNT7Fb/CrK+tORAe1aTlHJZc=;
 b=iojnttDeYaZHKy/klS1jtaUHmK6xP7nyjoA6TTjWTOKL3W9gCiaZL7dfKE14MiYoXncWnWGJu
 DrmWjh2OYhIAG04SM3tf9NWdF38S3lMWskRQw7V9wTzo500BTUSAR+N
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

On every update_se() / update_curr(), account_mm_sched() currently
evaluates invalid_llc_nr() and exceed_llc_capacity() (which enters RCU
and reads cpu_rq(cpu)->sd->llc_bytes and grp->footprint) before checking
if (READ_ONCE(grp->cpu) != -1).

When grp->cpu is already -1 (the common state for single-threaded
processes and groups not assigned a preferred LLC), the entire
invalidation condition is a no-op. Check READ_ONCE(grp->cpu) != -1 first
to skip the epoch, thread-count, and LLC-capacity checks on the hot path.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
sched/cache: short-circuit account_mm_sched() when grp->cpu == -1
---
 kernel/sched/fair.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 580df9545..9d821d380 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1920,12 +1920,11 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
 	 * If this process hasn't hit task_cache_work() for a while invalidate
 	 * its preferred state.
 	 */
-	if ((long)(epoch - READ_ONCE(grp->epoch)) > llc_epoch_affinity_timeout ||
-	    invalid_llc_nr(grp, p, cpu_of(rq)) ||
-	    exceed_llc_capacity(grp, cpu_of(rq))) {
-		if (READ_ONCE(grp->cpu) != -1)
-			WRITE_ONCE(grp->cpu, -1);
-	}
+	if (READ_ONCE(grp->cpu) != -1 &&
+	    ((long)(epoch - READ_ONCE(grp->epoch)) > llc_epoch_affinity_timeout ||
+	     invalid_llc_nr(grp, p, cpu_of(rq)) ||
+	     exceed_llc_capacity(grp, cpu_of(rq))))
+		WRITE_ONCE(grp->cpu, -1);
 
 	mm_sched_llc = get_pref_llc(p, grp);
 

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-sched-cache-unassigned-fastpath-65aae31fb83e

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


