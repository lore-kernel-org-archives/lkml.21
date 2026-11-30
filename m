Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063230;
	b=K++CDmzgjMh2iuzSipZ0Zj5DxGliagvQx9PicbE1NmNMpKBgLjPtvkLsbcT7n8SqusFJ
	 24av6ip65Zr/5gy5d35g+1JDv1AvlPcKA9vu0sB6UDM8Ji5oQ/h5lcH9i3VehCVUUTwUA
	 igFAkn4pMz7F0BDfrrvjysDMERL4KRnO9f83Q0jydHiErN3Zfx3ZjB0K51Vt3MD69QJc9
	 DyL94EP651wl5QOmnCd8JsAr/lpKvn1gPxzMu+7wie6IPtyakPKhqAZBofYL2NTq6XmIP
	 nkS00PG0W9d0V32HJtiphUNuI9iYTwwKI6htyfs4dRywrEYBuJp5vatT+Bd/CUduCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SqV4Jv6wNfUGVd/YP57RFpsT3eJh+v6vOgo/2e6RqII=;
	b=OhUu2aIjeF27LcY9e/gI/PHf4fPsKIY4gTQTXaJbBjiGTHWVejnAq5bqe4cDcqVnZJ5X
	 onXoIDBTfnazl3UZWJ4Z5E5p32rHhhYsSXylyULetl1fkWx0DMNCvcyGUKBnZduLI8/ai
	 UFxJjSvVIyatQqcXlO51sdIuclWUSCB0j9hbgPFq+i+wfgY5I2x5Zi+oVstsCP+Gt+9dy
	 HKSFXbNLXh22VANuFZGC80dwUr3lk07sOX2vtkmRbjcTMdf2JimX4QAWrMcQ86sKrioQk
	 i4bOiz48aGBZytOczaK5MPA2V01D0yBcPqhZwxmDpOWOEm0wdQhiRvmA4BskLNQLlkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=fKPR60Vp;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E496606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E496606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=fKPR60Vp
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so75510895e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063229; x=1796668029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SqV4Jv6wNfUGVd/YP57RFpsT3eJh+v6vOgo/2e6RqII=;
        b=fKPR60VpfGASxhOKAswrIpr4JOy9CLKuydE6humdjhrOTnrqTcXkPOUN6sDo+k43rz
         5icft/pps7jZnjYN3MgQfqbledGoYLZMnR3JgMM+plhFQkHY0aUmOxCfLPL8/85LQ10g
         8C1dVclWidrlzNTO0DfzsB5VHcvFT6WKhAGN4XWPjtjDzBtO13OKZqiOkuvM3vG1jMEt
         Y+4k/+HCEpzmL0487mqAu3v3xxRQ5NND0ZdINbXbEj6fNy6SdxEORnT3K0G2bdzhpMOJ
         mYD+hrtmdCe5ishIuc6+QtEEfwZWYz27ZFuz/VEyoe3GQNKWAHBz3v7MW1Ragm0GcTud
         vlTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063229; x=1796668029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SqV4Jv6wNfUGVd/YP57RFpsT3eJh+v6vOgo/2e6RqII=;
        b=Rpj0AGUDuKTZFLzknBfiVJish+3j8kBY/Sle4uiLJKd04z1d/GSAsrOH/vq6AOKI81
         T66/p1uF0+WgAsaxfwRHO6jN5taeKzcXPp1u52YIl34S7wHjery+jX7l+aX7WUOwdgI3
         eXMFjsrKM5t3GEKMSaezm+3TGIyPDWg6jGA6d1SWcaLaf+VOxrC4whTWW6t2IBTieuCm
         wD5vC6dBkFb1HFGlqv9AWO37YeTNFdfIaCk3sNxVc4bLrT84QaekBFiHmENHq2OTflYv
         bv4cfy3pk8ZFjalCV6aDmo0osLxSM0lIMoTYu+gBnj5Han5y7FAQGHnE2wMt+BVwKJnS
         FQxQ==
X-Forwarded-Encrypted: i=1; AL+hErHO+0QhXsu/m1mnRqxn2KISHMkl7vglnGAmsPXHGa9E9L8E13grDbGp2CWkQ76DX8XotsPjMu+3lnHsTpA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r0DFaJbb7Q7h0PEXAtmKR0S9213lQRFVxdlbNtRHivr7gQHxl
	AeCbI7QHo8As6VGyeI3vIe/1ntEJmxFC1fkSy25loZ+pYe+IEQ/8UKJwJ7hp8P80tTmz6zOepyM
	hyfmT
X-Gm-Gg: AZFdTZeZmLxGzw+mx0v7dFzkKHuyehBnD8L/nPrG5S1hXNCru+4UqMgn8GDJ4gYlXq+
	sdW33ckBcyIYUXgaIaufYMY4xmtWmFvcJoHHNbR9ZTv1x968vuq9/zB7oEVpkCyCspyPfdtrsry
	zRI+LOEkfThV77PQ5fV2prKetX0M7PrZwz8hUdssw706tb6SZLSiMrIa9DpZKPcA4jCN1RfsQT7
	p8m7ASP7K1H3YyJtkvhBhykEVa2KKxXit70K17FrvrniQwl+nQe9vgJS+N4hZRrhPBolwk1IKkg
	clq+/OMjvrcjXin67Uq9yaVpl6EaP5peuYisUHEK2U4iAB0D6oqMpPaSIflCPkK34MWEli1l7xe
	ThP7BYovf62svXJQ9mWfIaQL4ugGXqx/yp4F74AwrvCfdhTaQjKFq4iaipJLp23BaFUMZ8PZlxT
	My3yhZyjwijsaSjjJurmfe7clLVefSvNHByuOf8P5RKz+dXxwy2zU4byBA6lcHVi9IbpFZHZkZ7
	JUOU2uK2lFmzolz7irG6mrULuYmBjYZSNiEEz4Tctgy+K0njZ9y5DZWJ9UGXAcplCXejn8leVl4
	gcFoYMjJ6NfCwA0P6zJlVJtUbVDzcAQQRJEI+xZavin167mK
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr699983065e9.28.1796063228724;
        Mon, 30 Nov 2026 10:27:08 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:08 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 2/3] dm era: refuse metadata rpcs once the target is suspended
Date: Mon, 30 Nov 2026 19:27:02 +0100
Message-ID: <20261130182704.2728591-3-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

An rpc reaches the worker in two steps: the caller puts it on the rpc
list, then wake_worker() queues the work unless the target is
suspended. stop_worker() raises that flag and drains the workqueue with
no ordering against either step, so an rpc can land on both sides of
the drain.

An rpc queued before the flag is raised, whose wake_worker() runs after
it, is never served. The caller waits for a completion that only the
next resume can deliver, and it waits holding the table srcu, so a
reload blocks in dm_swap_table() and the device can no longer be
reloaded or removed.

An rpc whose wake_worker() read the flag as clear can instead queue the
work after drain_workqueue() has returned. The worker then commits the
metadata beside the commit era_postsuspend() runs in its own thread.
Both commits allocate from the same space map and take the same block,
which corrupts it, and every commit after that fails:

  device-mapper: space map common: unable to decrement block
  device-mapper: era: metadata_commit: pre commit failed

Add the rpc and queue the work under the rpc lock, take that lock to
raise the flag, and refuse an rpc that arrives once it is raised. An
rpc that made it onto the list is then queued before the drain waits
for it.

Userspace sees one change. A status query on a suspended era device
used to block until the device was resumed, and now reports the target
in error.

Fixes: eec40579d848 ("dm: add era target")
Cc: stable@vger.kernel.org
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/dm-era-target.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-era-target.c b/drivers/md/dm-era-target.c
index ea499adca4ce..29b0602e7849 100644
--- a/drivers/md/dm-era-target.c
+++ b/drivers/md/dm-era-target.c
@@ -1389,10 +1389,14 @@ static int perform_rpc(struct era *era, struct rpc *rpc)
 	init_completion(&rpc->complete);
 
 	spin_lock(&era->rpc_lock);
+	if (atomic_read(&era->suspended)) {
+		spin_unlock(&era->rpc_lock);
+		return -EBUSY;
+	}
 	list_add(&rpc->list, &era->rpc_calls);
+	queue_work(era->wq, &era->worker);
 	spin_unlock(&era->rpc_lock);
 
-	wake_worker(era);
 	wait_for_completion(&rpc->complete);
 
 	return rpc->result;
@@ -1427,7 +1431,10 @@ static void start_worker(struct era *era)
 
 static void stop_worker(struct era *era)
 {
+	spin_lock(&era->rpc_lock);
 	atomic_set(&era->suspended, 1);
+	spin_unlock(&era->rpc_lock);
+
 	drain_workqueue(era->wq);
 }
 
-- 
2.55.0

