Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998286;
	b=WHnk5XjqmYW05/oeCZTGMh+j6pm92JOexOF5OOBDmt6Vgg7v4j9tPRerf6gPWr/2tGKl
	 P3qjQFS05yd/ObpjqkR3Skryb5egfdpRVp8ok7D8bkTJ6RdufAm9U51TZrzB4n1Yd/5DK
	 /9lHqwDRbOmaz8deyjc/iDd09LbDgOsG33PJpuGVGDGM7+IwC5SS8m6R2wfFtQVwDeQYa
	 ZVJJs6kh9DOx5FbFGoScfbrvX8hbVOFae5PpNV0hW1a8/WuHiqBgp17veLa1spQqf5ckQ
	 OBY+iG96hT3veqmwnJPxFZ7BS/8dmIDioDd7p7yYgbkiiwX8l9Iq1qZprSl6ako1OIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
	b=LAr11JbE3y1cxGmk+JWN6SCSGswHNazgb/raaHq6mHApzXu3BjqbSv7LXBEZoOFyxcCq
	 Rq0RoSpHjUWtAL7zGgMOyL8s9f07AC4Xm21F+92w52v5A3VcYeu0GW72MK7/mgO8wcgOY
	 +vMlZ+x1DexLEoBVqS/sdF3xTJLSa83g6yKtkTM2OPHgDQm3EBR8MPzmZQptHftH/bJBy
	 Tu8el6LRC6L8Km+nmM0Bq4xTwgmJDui5mbcYJoaOlYStwMKf6mMQxuEvWSwSlJKQO63Ks
	 KERqVYzfZi0ZGB6ERG6N9BjayJROzm2x57aYl/iS5KIhR9IMh9f2N5zk3K2/eX5RZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qDJpmKHZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FC0606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qDJpmKHZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7019395e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998284; x=1797603084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
        b=qDJpmKHZlU7gtjg00oQpNkwwtOgK+UwmBfoV1Q+OZdVcx1DV72pO/F6tXYAljb/bcd
         QMpH6gHctkcpTOwULkLqTBKqI478Eq/UD4oG44YkDIPcLbpQ99tUTIsbUw1cRQH+Q3bw
         bZt7neVq/DXEz5splhQ4eVAvxYud8Pec+6y2KOU3OPk1dH4jDTMGu1InrAgU37rCnsf9
         6ZygxDYoW+bi9Aw8BDZhoCIhJp5r0w6YwHUloBke1EMiOeRWCEGiE4lmLdUn3iVkJmeS
         R8z4cnrRU1crxJA8vnFpCvBvAK50Y3gNCTuUHJHo+YwP0/Cv1GUaaX4LGtK+HgrpBZKP
         FfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998284; x=1797603084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
        b=wD/gM3wjL+bNEfh5oWoM651zCamTz45jK/pLqYT5X5ojwImUq1y+fOgf8cZLVh2G3+
         sxWSMRnZNJ8GiT6b0T3Ef+v9VV0JIhTt/XijgwkHZFomtz/ETbSZkorGHfvfDau//bGH
         eBuf0ojbKoEp6UoBdN/7Cp+tEyBY13SZ3N517pUFiKiYmRrG+RLqqNsaPFbJaKHk5VKr
         SR7n6GQNRLlQqls/5QFgS7hSdqBwrS6ERlXhdi72YMeyrL3gS2/vU0dsJIXI+MUlTm01
         TP2Pkl7yjnTyLvs2rTLVUahD5N5Ds7XZeJXM2w5S/lRucufmbv4GQ+Pnz7U/mpdJTZf0
         hfKw==
X-Forwarded-Encrypted: i=1; AL+hErGna+wNJT6CxwCAar4rb7NZNrCQalvh7hHq3HUWTKw/Fe63vENIAOV4qYVdaNMpiIQn7wzmLB1Hhz+1zKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ryQ7sqYbDg9ikMvA3UE/OxEusiCQwpB7V2fujZzMsJlkU3IBU
	EFdkvKDHbd2H51AilDneE5AhNcEvdGeMv1b3/ljLpH7FlH0dzeoRQnPJ6IMcBOgcP0M=
X-Gm-Gg: AZFdTZfYmY6xLY9gCMlJl3IsxJ1HuMhpwqPV+5r6v5o4NAPUGr+9ZIjvJH5GIryEsMw
	CeQBWvGLzPA/wbl7Q/aZvcz7DXvt4baoJ+0d5HvhTZgp63LmVcGwPq9iJ5SFIY41XKves4hS2FO
	N1t8KyRLFdtab/mWu+6KPSBuqRuD7/JkMhioprg+fOWWXxJlNjwML/KrpM2KAcrsWw2RwyJriul
	aGQ41mnRG511UjtH9r1tpbkTPPVLFRuq7sfCKy43eqSx/TGbqhM3kLcww1UVPnBXOX+iV1gwLkq
	KCpiFKTvuUf8VR9lUMXcPWrZRux0PdGVYKnmTSAZgcQMdRBVU0uGcn1I4HYWzRYrmaG7OYXJpvu
	KaJArBznXxCtVX9lSDlmfNYVzphvG8Fw6vx59bV6klzsWzHZd0D7b018dayQv8kMw3xFvSofkYn
	/OTlziQkaLKK6sknvGpSqXTAwQpgzXh9uaHa6YgaLfkBY8Z03Reem0xfOPI/226hNbQd3tS7gUS
	Bi8j/c2hy3DEU3fSISomgLnwFLCl7Wdz4U9n1rYUSOVAsG1AcrqNfLrPGEX6cC0OS9sje4vTBBR
	9rdlYPrdotGlt8g/NW5DgsGvjWWFNBk6gGNd5gmiTO+ZPA==
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50934885e9.31.1796998284174;
        Fri, 11 Dec 2026 06:11:24 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:23 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
Date: Fri, 11 Dec 2026 15:10:59 +0100
Message-ID: <20261211141119.1442608-2-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

Make sure that se->exec_start is always cleared when task migrates even
when migrating on a throttled cfs.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..f36aa3f31ddf 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 
 	account_entity_enqueue(cfs_rq, se);
 
-	/* Entity has migrated, no longer consider this task hot */
-	if (flags & ENQUEUE_MIGRATED)
-		se->exec_start = 0;
-
 	check_schedstat_required();
 	update_stats_enqueue_fair(cfs_rq, se, flags);
 	se->on_rq = 1;
@@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	unsigned long weight;
 	bool curr;
 
+	/* Always clear exec_start when task migrated even for throttled one */
+	if (flags & ENQUEUE_MIGRATED)
+		se->exec_start = 0;
+
 	if (task_is_throttled(p) && enqueue_throttled_task(p))
 		return;
 
-- 
2.53.0

