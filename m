Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782705;
	b=h3DQS7/qE1KN0gAxLvANIb4Z7IfN2rzb7YUGKRIuUliTUMgfpo+FuLHp8J7ZtzWka7qS
	 ZKafYmdmvIC4p1X/oGfPtji/QRApR5Vzt4f9w23APsfHhRLTB+cQ+6oRE5bqGG6pQ7ord
	 8Pc8lbxgtZ5ZzTimn6Udh1K5ccs+GsrPrSfYW+5AjR2o0qJJcaq4zQltqoZ3kMKVHuUej
	 s0Gmb+2DAi6BNk2wLvP+bc9bmVr7Uz1qIEUJw5YgQKpLLIiUWqQz2AcLj2Ah1fdJ85N3Z
	 SaAQXmQMaTjbgZwk+LKktMqW/72B+ei5PMSl9bZXz8jMzzIDIs2cs1jZKJAf1R0M/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oydv9WnOttYc7Adu2avcAg+FiOnZsV/pGW6WwnWOAq0=;
	b=Ubi8rsWTkE0wTollPWXo3xO7NCCpiQD6Le6vDRtq0lWmp0JE8gDFUJxVijnM2oIorP24
	 5f42EDOIwnJPZNRVj3T2NciiWiHfHpwV/hvCCBwUArkaZ7VFo9MU/meUokXMZQVf2hQ+J
	 LKkPIF0RvhVDdOvc0FzSTnIdMH5xRJGx0nONcS4yeBtfGVsLcLWPlea6APzg0EqtOosQi
	 3O1UIYN4L5VB1E8pZTi183ef1YQiZIS7aJ/boo0nd6iuqbBXlJvo+0Eu207wDU0Uhab//
	 RctFe4Ve8isAKjRn3xFcl2VS1F1DKpE/vbVYSYjeDev0ZHbB739IZF0h5YDgId9Knkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=anconafamily.com;
	spf=pass smtp.mailfrom=anconafamily.com;
	dkim=pass header.d=anconafamily.com header.i=@anconafamily.com header.a=rsa-sha256 header.s=google2 header.b=igg4oJWv;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911CF606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911CF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=anconafamily.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anconafamily.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=anconafamily.com header.i=@anconafamily.com header.a=rsa-sha256 header.s=google2 header.b=igg4oJWv
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9a362aac46aso771602241.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anconafamily.com; s=google2; t=1797782703; x=1798387503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oydv9WnOttYc7Adu2avcAg+FiOnZsV/pGW6WwnWOAq0=;
        b=igg4oJWvbB5Px3sVk5/BGmg36oclXf02lkpIUbyl6Z0aBaSDKz41mF7iIDeNCkUbx8
         aEcgAg0D6K0v+oXUK4ZQBEkmkhOnk7A8Nj2Cz3uabyoKw4Uoay4hyN/k7zbqz1iEueFg
         RKOZ6uqiEfBSsT8aG3i75acATMv9TBg2Ho2A0ofq4ER6cGVOppEX/jLIOlRkHNVnzk1m
         yDnd9hN0KAErDIEuDtUUK0jPCovGgx5wNwfLbR/wofhv2i8b5RCR/8V0dAJYDNZCe6Ax
         ebcSv8YPTQLdwHrbGd2u3zG89eyxFx8A6Mn79+wdKaa6kVp6vGfTmFHRJZX3duv1AEGP
         CQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782703; x=1798387503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oydv9WnOttYc7Adu2avcAg+FiOnZsV/pGW6WwnWOAq0=;
        b=gRpZ5TwoHF8cyvUenrlUYX4PGaQUmX87xHDA7+hBsA0AhJvAcAZaAMOMuxFw6plYTX
         jYPicCbAopwB2mFg90xtbm0g8T+y0n8q5yS/0CkACHpFovrVuzGmJFvqY5XfFlZrAMgV
         7q+5eSkRSdHFF8Z8EJMANVJceUM+lWSqye63uomYcR5toe5iBgPZZ7rpFPOVN+YPeSH2
         9FaBTnvyX2NaesWioJm0T9JLpbc692VEjbD7fUyXQsJUdO16GF8ZiZl2MRe+v1jisB4L
         GfsMS3ZS1KwB1P+qnldXrvreFTeKQlrFQtLig7BbslN76MIzjEJm8UifHCGwU0u8QanS
         DnJQ==
X-Forwarded-Encrypted: i=1; AL+hErEn9WKE4gWuBoHG6J+62n/lx7Dq7SI3nULabltluXRJbnNm/ckkQPniXQM8MTu6/bFGQOAtdj6ce4l8/rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6phS7eCgHwnrnBHk6jedYTvcj9gZpYNa72tr9dwPwiXeck3Tn
	9VgSZVO83xnFDVWm55VjL2dufA7IZcLvBeUS+HkvcWK4WWYhBaBs+pwMtqbHmX+jC9o=
X-Gm-Gg: AZFdTZcl447Ev+7cntXhXy4CCwMzRfViPtNVxyho5j8LdNNPZ2U2JStlzpYR7rnRrjP
	8Sb2Fv7hvSE6IC5dHZHLvTRCg7No6mcl8mvfkP7LyTm1uArAYutiqpz5vcbDJvjzZIhxYMVlflS
	u6qAKqWwbW54J0eBUPeL7x6MFlClGQx4KRoX7e+xwKhDwvCm3RZDK9T7GgVguS2oAAy5hy76IBz
	hiLZ7ewEvdMVBO6bvUVlBb3qtTLDzkATQTz3gP5Snrq9GYbg7Rg/sej3nRqsOH+bToLbVLUvn3O
	/IF2HkE9HrhKIvXg6cI4fDqJx8kuKOdlS/YH7VXwauIPdp3DYxFs7xVm62VOr18rUgzVdJAJnZr
	P+eb1KniEPgdV8mWksX7/6XnRi1vdSiNWpONhHvpMDmx6J4nsxu7YMQ145JessAnxOT5t64Ye7l
	kShjCIQ55HgNhXfWLborv9wwbgW7SlstxMCxFhngsRXaX7LH+b+wYeTV2jwxLfWtYzFYxgTsm4u
	dtiF+cxfUqsU2WhgkBVEUVL2FozRPOK98VpPhLaPDDdivgwKcy4bsSaoRPEWBP2kKvwckaOB4Zd
	wEPZntZ6/5Y1gDolxRUgys9w/ttFQi38r+HDOWKuz+KygocxF5d6fsL695YCSqtKnlqm6yqdI/E
	HIKXbGxsJqfTIbtOJOPnZGEGtSdc0OnwJAYZ4FAGyDJuCI/rl7HXkWGm6mvUIY/YiC9ZnFvdNTz
	pH5aUCcMxMcPtThZ5lQGFx8s5/pqDEHNNundFjBsw//1ouPNV0Juxrz6cePA==
X-Received: by 2002:a05:6122:3676:b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1d4b38d72mr1058394e0c.6.1797782703438;
        Sun, 20 Dec 2026 08:05:03 -0800 (PST)
Received: from jim-mbair.home.anconafamily.com ([71.181.76.200])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm25554056d6.19.2026.12.20.08.05.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 08:05:02 -0800 (PST)
From: Jim Ancona <jim@anconafamily.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Jim Ancona <jim@anconafamily.com>,
	stable@vger.kernel.org
Subject: [PATCH] sched/fair: Fix 32-bit overflow in group shares calculation
Date: Sun, 20 Dec 2026 11:04:36 -0500
Message-ID: <20261220160436.49345-1-jim@anconafamily.com>
X-Mailer: git-send-email 2.50.1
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

__calc_smp_shares() computes the weight of a group's sched_entity as

  tg_shares * load / tg_weight

using 'long' for the intermediate product. On 32-bit, scale_load() is a
no-op and 'load' is the sum of the weights of the runnable tasks, so the
product exceeds LONG_MAX with ordinary values. For example, at nice -15
the weight is 29154. With that as the group's shares and three runnable
nice -15 tasks:

  29154 * (3 * 29154) = 2549867148 > 2147483647

The product wraps, usually to a negative value, which clamp_t() turns into
MIN_SHARES. The group then competes with a weight of 2 instead of 29154,
so raising its priority starves it. As the starved tasks stay runnable,
the load stays high and the group doesn't recover while there is
competition.

UP kernels used tg->shares directly until SMP was made unconditional,
which exposed them to the overflow. It was noticed on a single-core
Raspberry Pi Zero W, where a service started by OpenRC's supervise-daemon
with --nicelevel -15, which sets both the task nice and the autogroup nice
value, got about 1% of the CPU against one nice 0 busy loop.

Group A runs busy loops against one nice 0 busy loop in group B. Group A's
share of the CPU on a 32-bit ARM UP machine (versatilepb in QEMU):

 group A                             v6.16   v6.17   v6.18  before  after
 autogroup -15, 2 tasks, nice -15    96.6%   96.6%   96.6%   96.6%  96.6%
 autogroup -15, 3 tasks, nice -15    96.6%    0.2%    0.2%    0.6%  96.6%
 autogroup -20, 1 task,  nice -20    98.8%    0.3%    0.4%    0.2%  98.8%
 cpu.weight 10000, 16 tasks, nice 0  98.9%   98.9%   99.0%   99.0%  99.0%
 cpu.weight 10000, 24 tasks, nice 0  98.9%    0.7%    1.0%   13.6%  99.0%

Compute the product in 64 bits. The quotient never exceeds tg_shares,
because load <= tg_weight, so it still fits in a long. On 64-bit, s64 and
long have the same width and the result doesn't change.

The cause was found, and this patch, its changelog and the reproducer were
written, with the help of an AI coding assistant (Claude Opus 5.5).

Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Jim Ancona <jim@anconafamily.com>
---
"before" and "after" are mainline at the base commit below, without and
with this patch.

To reproduce on a 32-bit UP machine, as root:

  setsid sh -c 'echo -20 > /proc/self/autogroup
                renice -n -20 -p $$; while :; do :; done' &
  setsid sh -c 'while :; do :; done' &
  top

The first loop should get nearly all of the CPU, and gets nearly none. I
can post the C program used for the table if that's useful.

The same multiplication was reported overflowing on 64-bit in 2019, from a
UBSAN splat. That patch made the variables unsigned long, which wouldn't be
enough here, as the product can also exceed 32 bits:
https://lore.kernel.org/all/20190413033234.30002-1-cj.chengjian@huawei.com/

Not covered:

 - 32-bit SMP. It has had the same multiplication since long before the
   Fixes commit, so by inspection it can overflow when enough of a group's
   load is on one CPU. I haven't tested it.
 - 64-bit kernels haven't been built or booted with this patch.
 - Debug options weren't enabled in the test kernels.
 - v6.17 and v6.18 need a small backport, as the function was named
   calc_group_shares() then. The backport hasn't been tested.

The assistance was one long interactive session. It started from a service
that missed deadlines on the Zero W, and went on to measure the starvation,
read the scheduler source, build and boot the kernels above, and write and
test this fix. The table was produced by its test program in QEMU.

 kernel/sched/fair.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 96e6a3b1b..326d0a517 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -5054,7 +5054,8 @@ static inline int throttled_hierarchy(struct cfs_rq *cfs_rq);
 static long __calc_smp_shares(struct cfs_rq *cfs_rq, long tg_shares, long shares_max)
 {
 	struct task_group *tg = cfs_rq->tg;
-	long tg_weight, load, shares;
+	long tg_weight, load;
+	s64 shares;
 
 	load = max(scale_load_down(cfs_rq->load.weight), cfs_rq->avg.load_avg);
 
@@ -5064,9 +5065,9 @@ static long __calc_smp_shares(struct cfs_rq *cfs_rq, long tg_shares, long shares
 	tg_weight -= cfs_rq->tg_load_avg_contrib;
 	tg_weight += load;
 
-	shares = (tg_shares * load);
+	shares = (s64)tg_shares * load;
 	if (tg_weight)
-		shares /= tg_weight;
+		shares = div64_long(shares, tg_weight);
 
 	/*
 	 * MIN_SHARES has to be unscaled here to support per-CPU partitioning

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
