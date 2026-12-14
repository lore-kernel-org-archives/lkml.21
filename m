Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236452;
	b=GvsxxAI0pLxuwo5b8o2wt8MEbV0WH+9EII2OCUbsZA0Sa81nSqp8at6ADt9CiXQpc3tY
	 vsXSs+Ktk/5zA7DP50PBAYGnVE/YK79f3MAPB2TMzp6/7/ZVlhTiGKTNgxGbQOGFc94xc
	 8qHimPd1z+psraXnrf0kQ7xdEBXmUm9SxfAU20C/vEVe3FPAdo0k8mom+wI1CQY/Kx4Z7
	 ovgUn9MX6nKfhCeSEU5P5SnZbrtstxR4UB6y8Rz1TYx+H9OwEbCOcSHFvnArMWDRVgzeh
	 3YxOQVoGV5CCgPF/ReknS628GadO3sfiwDk2kShUYPFC9NbFF7SWqQIZIt6ZhEiW7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=HMfZR76B8uYV0v35hX3S+LPlXQltoOPpJU0vaeToO1k=;
	b=DrHMxwD8o9ILr2WdQcr9Kb8FO1xBY9m/TbrB2w6TMRICDUIgd3U8bJGFFu43w+HfmqRS
	 /vxciwZn3+FpK6h82GgF/NuKTw+44DerGcqF4q6l8nEB3U9fD1buPNqVs0f3st6ADUwH0
	 RBzOIw11XOPN01B6W01kXdXAQkZTvd7Kfi49ZG7aR5dtyU1PmP+TmaPBo7RsF5NAK91tU
	 ljnXiK3B6bQN0vHsxvP7dbb38a1C+9xPk3gU+O/PLcDkzNEf8O3keNOngseCEilervaNJ
	 ZDAfWstZCqTPW/b8wTJdGq8XZlJYAnrbwrusYtoksSQb2dZYx+F77q+vzNKtxkkwcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z9ULWIEC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C24D606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C24D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z9ULWIEC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so1657948f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797236451; x=1797841251; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HMfZR76B8uYV0v35hX3S+LPlXQltoOPpJU0vaeToO1k=;
        b=Z9ULWIECcDRnBP26EF448IUlJl2okJScjpqTbpdFMoGAC/3Qge9CJvU3PAE+bNFKQv
         cMYF9KyPGjJGrBxh3Wi1KE6ybI3gpYgV7BLA0sAgfLU9rdHacPKvTsMTJdxxYfDoTY3g
         YJ92Z2E7UYHqEYM0yCjRPXFvWLwPoYN4yg8Fo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236451; x=1797841251;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMfZR76B8uYV0v35hX3S+LPlXQltoOPpJU0vaeToO1k=;
        b=ITieGYWcmDxTDZIpLv4SLsPNjW4uzRsUdSolZjItlCty3h+0AjJB0eJEEAu8IIJ+TZ
         S4vunDZ4A4xAF7tM7fBdWM5sdJD7PmBGJraeY1OBwelrvTpSXhNohIXWHgvv4HxF3fHr
         wyFnp04DYFtu/HvfBFMTOvoy3tQzWKh/Oh44AmLrohOgoM8v+mPni0YMVH7PmLFU1ZgK
         hRgde8dTIkkqzY/84q1EuzZtNvUolfI4UBHHLFFz1Py4mfMTQ8QH6UN2qQ7w+vSG6GUo
         2ONBoPsN8ufFaQYkEn20fFuaL1nHbHdPuBtEthx/oBQ0+Sff23U71oA6GLD6eTqit9YB
         4cdA==
X-Forwarded-Encrypted: i=1; AL+hErHGOcNq5Tnv3cFIkwy++MDmvWOvWRmCwNCxbULlZCffLbwk5JkCV3b9V2tgq8SDL7OcntigFJATPskR7NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz+6jG6yfIcraircV9VuwkHwF05fJYD/d6cGlT6VPlh8/4xVvN
	sit2w4o7yOBWxeo1Zy+M02Ipt1r3/bMpwJHFzOBvsdvkkCP5gdqvwD+zcUd9bTZkKDA=
X-Gm-Gg: AZFdTZcJ83mOxA4fbknx4BGJKr7u7eMaptRn12RqXLKxz9BdBQpnuwFQzja/ttYPIw8
	xnyMVdDOiUfsoj6RMKZEcp88Wnr+TjYMtyHqhBexm2iOAZsrvQ98LiJsNpyyuzUmy8PHGWTflr8
	rNBPDSgp20PsHKNDNHf3nEXYZUQvo56t722DUzgKucGeH8HI14Pr1fkovrND8Yo3YiKCxqz5Ym/
	/QlDz0igQ0D+6DW92quamllGgoswl6R1TOQcuyOBKxQmMVCXnd4Y9zHj6lO3pKwFuOrmghPhwfQ
	H2+jKrSuF3kZRcV6aemJJkm0/NlSkRjhjaQ2rla5VD/DaaJWz0TohraNHEXRqRjk8TcIIi2x7wf
	O5+x1qp8m0WDdDmZ6bbKcD0d/L5knIqVASf1RzBqsLaYD83qt+LWOXFw515X1asY/SW1uuhm2Xv
	pT5k4hHiHihfSHR7hDG5A/mG7/Tp8F+EBuNIJdWUsvaX3Z5YDw9tLTm3rXoFKvlllhd+X0BEntN
	vwyMUTwTMWSc/6O0ovYUW5/qjZs5TZyYZJoKEslCiMcDwyfm5dVho/9XoojgnaYYn+pbGewxLxs
	HsHSypZf/vEbdAeThIprj9OO86fIshq9dZf03KQdLy3teorkLpk8/US4566wwNCgGZpfYW5n+IT
	obDJ+D4D6dce1gAdTY4N799Rg+u+euQdB3Um2Xl8aIXbbDgz8nL66kecLulC1M73cYJqaOBVNYk
	nTwbD95773mrias/cWlizQkMCnU20nKq4FR3exTfRqR7vvjLD+wCaYNPM=
X-Received: by 2002:a05:6000:27dc:b0:4dc:aa9a:aedb with SMTP id ffacd0b85a97d-4e4e68ac920mr7070197f8f.52.1797236450619;
        Mon, 14 Dec 2026 00:20:50 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1528b3sm8835179f8f.4.2026.12.14.00.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:50 -0800 (PST)
Date: Mon, 14 Dec 2026 08:20:47 +0000
Message-ID: <f5ba3a23fceb81df08a3fad2db5ab987cfd96e48.1797236338.git.chris@chrisdown.name>
In-Reply-To: <cover.1797236338.git.chris@chrisdown.name>
References: <cover.1797236338.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 3/3] sched/psi: Inline psi_group_change()
To: Johannes Weiner <hannes@cmpxchg.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Ingo Molnar <mingo@redhat.com>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    linux-kernel@vger.kernel.org,
    Usama Arif <usama.arif@linux.dev>,
    Chengming Zhou <chengming.zhou@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

psi_task_change() and psi_task_switch() call psi_group_change() for each
level of the hierarchy affected by a task state change.

Force psi_group_change() inline so GCC can specialise it for each
caller. For example, when psi_task_switch() sets TSK_ONCPU for the
incoming task, the clear and set masks are known at compile time and GCC
can eliminate both loops over their bits.

GCC keeps the helper out of line with a plain inline because it is
relatively large and has five call sites. This is called pretty
frequently, so small savings here add up a lot.

This costs about 1.3k of text. From bloat-o-meter on
kernel/sched/build_utility.o on x86_64 with GCC 16.2.1, without the
string constants which only moved:

    Function                                     old     new   delta
    psi_task_switch                              730    1707    +977
    psi_task_change                              256     760    +504
    psi_cgroup_restart                           283     567    +284
    test_states                                    -     201    +201
    psi_task_switch.cold                           -     171    +171
    psi_task_change.cold                           -      82     +82
    psi_trigger_destroy                          585     601     +16
    prepare_to_wait_event                        355     339     -16
    collect_percpu_times                         980     948     -32
    psi_group_change.cold                         88       -     -88
    psi_group_change                             727       -    -727
    Total: Before=164409, After=165766, chg +0.83%

With clang 23.1.5 the same three functions grow by about 2.0k.

On my i9-14900HX with both tasks pinned to one CPU, each in a cgroup
five levels deep, the median went from 1864 ns to 1815 ns for "perf
bench sched pipe -l 500000 -G <cgroup>,<cgroup>".

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/psi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 1201b947e130..1a2333cda8ff 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -788,9 +788,9 @@ static void record_times(struct psi_group_cpu *groupc, u64 now)
 #define for_each_group(iter, group) \
 	for (typeof(group) iter = group; iter; iter = iter->parent)
 
-static void psi_group_change(struct psi_group *group, int cpu,
-			     unsigned int clear, unsigned int set,
-			     u64 now, bool wake_clock)
+static __always_inline void psi_group_change(struct psi_group *group, int cpu,
+					     unsigned int clear, unsigned int set,
+					     u64 now, bool wake_clock)
 {
 	struct psi_group_cpu *groupc;
 	unsigned int t, m;
-- 
2.56.1

