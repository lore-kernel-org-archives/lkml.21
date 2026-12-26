Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278539;
	b=Y35zxoPL7HDrY+8Zz3UOBuce6EET7zBqzyJvVpZKUnCI9zsCFdSUaM79fzM5sZNY1Vid
	 Vlx7ig5OK6MR5C9hnhFQbqYPdEdMozdkrwuuBFSgHl3fh4W7Djp4pw8vm41TfggZg7vNz
	 SYF89eMA0BO+zxCRNkREptGVOfO7MbXc/xtCqDUucomS+JP7oOgLXb8l4VMjzimGhmC2T
	 ZivXXXScRzumLbypxkegWTzmf/wrhp91T88xUXabfinvmJW2OffMr32UlQHQAp9vy+cdv
	 6zhhsp7wgpUFo3C71lxwnnBitzOHOYPdvpC/u92v9tjNUafNZf7jXyQwKIgT9c+LH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
	b=hR3gtWdPY0KueEOoTWQK6ukuwmtclmjo4kYvfki+9jS5gXVkd7vspNo+goSfuLaY6emz
	 Hykdi1fT7PhXNMx5UauY3hlBiZIw11x73qpJke0EfCE/4zgALb62+/999IcSXEesxpcq+
	 SKQRPHt18eOVTIOXVdr/1lOpQHMawXDODAyWNF4kk0iCHCJTuoH3ivZlRKih9ykwemkwA
	 sq69OmBYaAEx+aFcyuuabVdVQ0RD53cgAyV0tDUgA6D3bts/W156hxBPAFxpOtai2xFez
	 hTv+GxXofmJ8aaBJStLix0LALZTENGZrFN48OJakKUMMFb5fEylVPrRV0ZfiqDoRopw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O9DG/V/q";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99965606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99965606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9DG/V/q
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f71d900664so35323845ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278538; x=1798883338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=O9DG/V/qHX9m3+kWEAop4QugXOiVjOVd4zCa72DKIFERGG6OrFnGd+s187x2UU8pxg
         7//0r3LRspCoy1L7kVe8CuwycxHZ5BbASAEatpAVeCUfmupAMDx9mryDWmdwiIHlwXv/
         novkR5ASmiaHrtoFKKI/q6jPF28tixMtMl26BTrsF3N02OhGK3S9mSl1+DN68uKJNnEm
         tz1utMLuvgcVKuqMObhBLhP90LP6xWoNt8RjljdMXOxFZ5TPzGWi4wAoI8EKZhf7rsYT
         hq7ZF9DlbB6woxeTeFjRxJi/TpwiJdYzZ9pFdvyewVvKozk97zjNDGJ8ZqZj7RWpGBwA
         U12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278538; x=1798883338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=XxGzBFJk2RVFYhTAmWI7b6tgwHrBWjTzq+s/3pTlwRY+8l4JQf4gcmNUazVzYHDiOb
         DYF8bIybp0IIZaQk1cZ3YGsO2Vv9FAV6ykSINw1nk8L3FhnJ7sOlS/nuYrOFgYvBzkvg
         nMcDsOZAlQyreiphquqdz3ehq3kkiuiSgSDIdL/1wMQnV4YiREDe1tF4baZQnaFSCEuo
         paysgTjFUZUNUPOdpCQlk3NaZZuEfFg0sP4lXwEXgMFCXoBp1M4b33HDhgb2ag3XAMxH
         v8gKVpGJJJ7ipprJzUW84FLSJJd1XvDeqheiOERikStHOTpFytJ+UONBuFKfb8eIWiTs
         yYIg==
X-Forwarded-Encrypted: i=1; AL+hErFXvDlT4pmbhyqFWlrRhOffcFdHFPAHlXwWhAxArVCvsVq4LDUWfXVtzCgTSIJszOOo4NBeZk+hDQkB2ZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFADZtZQq82ZxRoGRX3imPZxFifF6XvstOVPXs0FOS8m4eSA7j9
	s+QsZmeFy4WaX80SzduZfrrrFWO5YWLUoVGujT4terevHg9oO3yTuZHA
X-Gm-Gg: AZFdTZdv6CiBrmKMQfdLi2GMQ1cto6GXYA5novxb5zMtd0tvC4BPK43xJowdxHAhkIJ
	s/ynNKbjmx9XiVltVLt+AmjTAntwgqYpfxhbCigyqN+fKx1czMLH8DyPU54hy5rOsnuIH96CcmX
	LUfgaNMs6wiIlJuUog5uB91Vcttk3YcDuBopSJJsIeDYjbGkgHgeqf5+lOilYM/NiwsugDlHX2b
	R7kB30d5OrGUV9Zy81U13/y27O7ckykTC7wn2cMjZQVDwK99IZekzijeF5wbV1DBfHhX+on9+f6
	L+foGdoNiypHvHLmIQz2X37veSB07z5xUpHNk6uWKPJwk0DYyBiBJNv2ZE9bqyU0/BGCkFwy92R
	8Ii6Pn87u25ghj96nc4DLww7nTHt2KMMOlw8N2whnJ4d9T9omCR7LllTYpM2nG9km+dAK+Odx3z
	wAs6e8ea65JPwqEUgKwGE++161ugDblOCq6dai5HnZpqbh3ybPJ2NqxvgYUNT6Pq4mv14uSKeRA
	Dl5UVUxyPJ2u04TBQSkk7YKDWwU0XNAfVGGz41xj9KB8+x+cu0igkF5OqO2b2PnVWt4uQ9RU92d
	cP+3hxBQEE9wU2BoP0PPTooyImYdlrVihUxGHU/XQsNsX3rIoZqeVwVIxI1x/HquwI7oAYA9+52
	ppnPba79dtnRbU5YMx6cfGEnFNb673ZpcbArkDq7okivnWydr9fMU/Io0tLCOTjNm
X-Received: by 2002:a17:902:cec9:b0:2f7:2bd5:6df8 with SMTP id d9443c01a7336-2f772392652mr129864105ad.59.1798278538054;
        Sat, 26 Dec 2026 01:48:58 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:57 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 08/17] rcutorture: Emit the version with the statistics prefix
Date: Sat, 26 Dec 2026 17:47:56 +0800
Message-ID: <20261226094805.1081268-6-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Fixes: eea203fea348 ("rcu: Use pr_alert/pr_cont for printing logs")
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Add a Fixes tag for the commit that split the statistics prefix
    from the version. No code change.

 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc102..397220ed70643 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3342,16 +3342,15 @@ rcu_torture_stats_print(void)
 			break;
 	} // Same for "j", for the readers in NMI.
 
-	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_cont("rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
-		rtcp,
-		rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		rcu_torture_current_version,
-		list_empty(&rcu_torture_freelist),
-		atomic_read(&n_rcu_torture_alloc),
-		atomic_read(&n_rcu_torture_alloc_fail),
-		atomic_read(&n_rcu_torture_free));
+	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+		 torture_type, TORTURE_FLAG, rtcp,
+		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
+		 rcu_torture_current_version,
+		 list_empty(&rcu_torture_freelist),
+		 atomic_read(&n_rcu_torture_alloc),
+		 atomic_read(&n_rcu_torture_alloc_fail),
+		 atomic_read(&n_rcu_torture_free));
 	pr_cont("rtmbe: %d rtmbkf: %d/%d rtbe: %ld rtbke: %ld ",
 		atomic_read(&n_rcu_torture_mberror),
 		atomic_read(&n_rcu_torture_mbchk_fail), atomic_read(&n_rcu_torture_mbchk_tries),
-- 
2.43.0
