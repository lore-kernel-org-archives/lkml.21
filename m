Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998301;
	b=FUMy2sMyLv4H1aRXkzMuTA1uOpFdK510hk9HytlwNJTO396Cuyxotr4PRVZfmG7G9qP7
	 DB3IQlPqwJxdlM/f1RlD66hAq4cBvg0hl5XjtH9C0JTBJKwCdJxCelNDR5MwQ03InSWlb
	 FaTnsz4jE4XobrmwigWDb+qc5xcDgahTc4vqKTUipZWvubiDp9gLcZWcqJ3zBfEr+eUn3
	 2B1anS0AUQwaYiIFYMg4iuJhLa8FcsEEqCdvVTG7+QnOBdEtBJwjFcnN9JmrwSd+YV/RE
	 ScZE8g3rkOzhQttqEfzIZW9wxAQTeetjIF5txdYGA+7GIxY41lhpYJ4JKZDnuiUMpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
	b=Mi25rNZhR2DSk/IMmLDbKjARu4pK9gZBrkX6zUWCYx8SZRMr34u0AH0u0tQO6noc9SOR
	 MAqQyX/4G7uesqmPqdcGpt2txCoPUkMRV65d1YEEbcH/el988fzNH7IfAREHPM5a5GzzU
	 sLZovtm+4JEp6XG4kSkEeruboD9424/QypftQj+0dVpHePeyQt9MQgEA2OrTnukWm7p1H
	 rgPVG5ztgdNYXyXnkPULX03XlJPh9QVKDgz6vRWEK4LWzYkm2rVr61bffz2g3cS2ipkTF
	 D6ukQy4YSZ7ctaKS3zXNgguXcLkJQ5n/WOYzsLCfmRjdhwYfQYzmJRRbLkigABaTGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgqPHLGr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9EF60A2621
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9EF60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgqPHLGr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e47347279so568421f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998299; x=1797603099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
        b=bgqPHLGrkFvlV+tA4zxcWeCopvTPPqtJ4IdmSqQD4TdhSuVSsBnmAGmwU+ED0MI0El
         oaYUCojvq/dzFQLqT1qfd/bym6s8eMLRtvqnsZT66ZuiTUSEipWZzukgO93fPLgvWHvZ
         OInzgz+YbKBWVrUoRPgz1dct3DDIt/q4E7G8bKEFQ3sTv31F4G2YXcvp76bIAgn0FJ2Y
         PlOuZXzUgxmZymOgkHRcp8lu6Dcj5JQog3IHiX6OQ5NtwKdIUz16Or1JvMftP+5UOir6
         vKtO0U4RzGN8ATJfRpdlmLyykYBUU+FUiDEATou+McUz+BTHhOigw9g9ldDRM/N1WiAa
         ZXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998299; x=1797603099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNooAzm9gH8NXvF1tA0tN/qevivkbUvb2uObTf3zrnI=;
        b=FwJ2IoRdnkMMmGrZhFVX5Rl2F1V2K3+Z8WphSCxE85QZSWgCeDZxYOXVxkknKbVEtD
         eXWN+RdCr73hv2Cw1q0YfudtlSmbjtJ4cdN8ov2Qpy+5UzxMXsOchPbfxilwRxVbH1Aw
         ygE7Wzgm86gnVDdNvQFGYdKUybrjr9H5vDayXv4aQHb1RR7us77ET/6gHmNFYvDLpfJ+
         XbOuaorWTY66jHTYWKBeoKYV1p0hVtDwiuVTQ38kvrwbvvZAXsMxPaI6G7N4Zo1Fykzp
         snlF9a2IDCGK941hwLDvbbvPrHRAzBvrU6B0ffJ2E9XwkoteHigf521c/5xbhm75pX48
         KUTQ==
X-Forwarded-Encrypted: i=1; AL+hErG+3QkyenocI7x28lWWmuPJjKI+M0dr7mkgvXri2nHcxY79KjOf4VZGu1wojlO4a3yYHfGBM6shneGNo/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU+gmx/YlNYIsDqdhqz4og+cDdxz+b6eMo+ymLH7gmx1prkKdr
	5YHVouBoajm6Y1X+4WBdxE3bhMGP6/Ts2g72r1MPPbF/szvU8ua9P3e1mZcUl+ZzvvE=
X-Gm-Gg: AZFdTZfJCOyjQEKeN07dM41jWllFh0AdIZMDuRLyhzxRhiCudOvicTp9w1pIrVYYFwX
	gzXKGl052F0rtFEg5BigAjSj+1TqlEwKZySxRKmvOD2xrqDhVGOOcn5hiV/EYckuqfXZlzwvFf1
	QLN7X7Nv7seWJA/3IHfDLbo+W91ShyxvU8Yz/kzY6FJ5n2my3Z1hd3fuuygCzqzotM8wlcEcvkr
	u/LPPLufQAp+NWmDXb3+GiiJ/IAroFRzP9Ek71kUw69vieNBwbu6YoRuyoq2MBJavthHjFPSFAR
	gHrKy5Aroo0BZofRarCVf416OxkZdQuzHKrK1CCHp0dnQwk3oO7HxRDTt9nVZByIr3MKcVkhy8r
	p/0InqyXrR0fje96+1uMRAQdjn4cs76F23oqa/esFcO/gwoKV5u3YWePqQ4pJSqj1H2cDcNOxw7
	63gd4yeKpXW+xPV/1Hi/12irs9RWkQDc96EgOiStH1RJxQL/DuCgsOVNzjqsJACSvozV60FwhIc
	Kwy0iYnQqU5MwgGI1XgsYaw6lHUjcXu8bjp9CjM13h39IHc7nNrBBKKV7KcfzCqg+CbRuA+Yahy
	lSJMIJvxaYpWPHMSOF6d0SBP09U3zJF4RAECPHN2JgYmZQ==
X-Received: by 2002:a5d:5958:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4e3400963f0mr3359870f8f.43.1796998299132;
        Fri, 11 Dec 2026 06:11:39 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:37 -0800 (PST)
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
Subject: [PATCH 10/20 v4] sched/fair: Support not wakeup case in feec()
Date: Fri, 11 Dec 2026 15:11:08 +0100
Message-ID: <20261211141119.1442608-11-vincent.guittot@linaro.org>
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

With push callback mechanism, select_task_rq_fair() can be called for a
task that is already enqueued. Take into account this case when choosing
an energy efficient CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 018e8103a157..00cc24580325 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9633,9 +9633,9 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 		 * The additional check "current == p" is required to further
 		 * reduce the race window.
 		 */
-		if (dst_cpu == cpu)
+		if (add_task || (dst_cpu == cpu && likely(!task_on_rq_queued(p))))
 			util_est += _task_util_est(p);
-		else if (p && unlikely(task_on_rq_queued(p) || current == p))
+		else if (sub_task && unlikely(task_on_rq_queued(p) || current == p))
 			lsub_positive(&util_est, _task_util_est(p));
 
 		util = max(util, util_est);
-- 
2.53.0

