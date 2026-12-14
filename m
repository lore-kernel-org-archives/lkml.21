Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236450;
	b=TUqSS+aJckdGQxh+D2ylhCXHqiKz7mfT+UIfmcGgG+e5vVLmQkR+8tgArztQzR/vMFnI
	 FRqMCOwyTd5WX/ZmIyBKYVO548+jPMKYECtkrX0SgB/tktcjhtphhzASJUryO+Ca6WMr/
	 Pzf2MbYCsjOKbh07PePwGFIEi1hMMndptmmfI7JCx73bY7Wn0yVn0ajTowtYQILG8gyiY
	 X8uNRT8tteEY6WUIVM8vJYpj5dHjVdVYxrfZ+S/x1JAl+Hrmshct0/CEHod7FJMOGzIyc
	 kp/GgZ9wixd3MJIeH/DS/EQzaStr1Ww4AQ/U/QGyyDAbdUMVopBPMhuJzfgxFrLd4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AUtX93h6SmSyrtOF77sUizP1FwDiFTS4dQkB4pGz610=;
	b=pTID7GWjdHThs/LidF7pk+5Oi6JeytMvYbfB/kJeXFNpts/XdzD8vmgwrGCLXIrlMBzb
	 m27iIWt9qNXJ0np4mj5cyaldoWqwAEtMrvOZYw+oMxwARQSYapwotJOzVrYCzqAKjxW1S
	 wyamhQv3aY9tQMcqHUe2PeDx4PjOZ/n+cnoxXUjCJt4bcnWu8rgPBjQCL+7CWlbMGRieh
	 PNJbmhrkyLp/4VtjKAvojogX4gy/wiYQAYID8WK8s2TYbj/DpDevDkF2okbjactq+qiaq
	 +xjrt4bs3uKLUmqllE7EKXv+VEMObYlerlWd8JuC6/j16S6SMhVqIFvqY7JeRTgmEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=q51qDtom;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D1606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372D1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=q51qDtom
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so37166095e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797236448; x=1797841248; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUtX93h6SmSyrtOF77sUizP1FwDiFTS4dQkB4pGz610=;
        b=q51qDtomGkB++E8tPvFcHuWZvl4UhHVt8/MNDSgB0+oah3gRwrPEegmeojLsf17ZZc
         z8rlgWk9FK7Ab6f0DCSsJoYaMKLyj78hhRbk8vOxNbIhgKamOGx3eJ0p6pJpz0sH1BzR
         jKgGDqcHcC7bFSK2Rrkg/Kp6ABL/weyRWowhs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236448; x=1797841248;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUtX93h6SmSyrtOF77sUizP1FwDiFTS4dQkB4pGz610=;
        b=oiMGaX6jRDN5xAv8v8qVtPSmmyIZPERCGrSbii9UvrnV2qTdevlWIx1oHIUelmK7I8
         bX/8p4BnekQcl//ASd+tAw1E6vgKqcjjK9JowGZKfF7Y/fwSlXXbij+3C1Cc3c01yExZ
         adFjn+1gfwo9cC+PPLm0+XHyE06n0c18HkKv0XR8MUHenUeTk84oJyEc52aP7NcHBS+E
         x6BUuvAKpFF8JV2f6QRA3BtcED49KhPKXiq7DZClV+4tmI1hD5b51i3tLHWwhfCcVETx
         WadzBlcBO4V/Uy7D8PXv5vzyCllxip4h7cDo/vNlgsNRwYZeTWwlsedYdRgI3wrj8j5q
         LHNg==
X-Forwarded-Encrypted: i=1; AL+hErExyS9llD5UqpmyGm3IeeRQG+2ViloPiGvObayDI8wHBRKXk5zfkbv//RG2b3sTxB+fOGoe5pUfQGO66Ik=@vger.kernel.org
X-Gm-Message-State: APuU4Z9un46WswTB3AaOusa8fdmllnfxWdfz54kDQ6rXPIpXpRrd56GF
	i1BaA+q8/HNssaSqo1st55BPLgJhpEQVTftiQH22bLQ01JFbTUexfQiueUWlsCqfoyU=
X-Gm-Gg: AZFdTZc3hnRPy7qW26xEc8yYy4h+ukL5Gi70L9xHA83I17/jg9GsSKuzaOMIchKS8Dp
	bEx6NbOfxvl2Neg1VGyK3Foz7JhAsNhvRFH7GYKAV63CcArd6AMEenK6Uql3Ataqxr5oOBPvmMa
	sHVidyl4AyZOiU9IJ+kIpGc3Ox4l0yqr72aUB2wKCeF33J4HYHxV+GUC9+yqJE600+5hYqhOHdd
	rFcdup+GAwVBpwzlZlcdj3E1Nk4Wl4Kv6DHr+X+g0AQKbOQPvAmNv/DGJsyB7jzWR2kEAjAGoJD
	lr0e+fBTrD54ucufsKLdk1HYRbaiTtnX8JmDoK/JslJIc7D22c6tqSaw+89NzJ4hk/cbS7SV3J5
	JH1dIORjG+05TazSdaUN844sojgCVdaNyRsjVADg+RYrjr2Viqvk87RJ7MdywSbfbznmo2y8WNX
	dXDxfdkaYKpbZdGY5oRNrJwgzn3c/Ym6DFGsSGNrCJDC9Z3OQX0FEd/cjDvELHG/Q2exweeUPe1
	fylQKzODIU2i+GhAixEUnEqFDJuCLn5ztRlIV/QIPebbimraRXsDlQNQExBGMAoQxasbGcPvSSG
	kkqDQ2WKwOn+WzXFazDrxylsRJNeTeWcCptDWXY1Qjqu25tQFJAG3SBqrqiUJCR4IUf3yQPlw2s
	9PUMbu4WrG6GNm0gdZUg4Q7lyE9roddsksiO08PM1RA04U/N82b679lZYiU7V+0DMxOkxZOfyJG
	fE9CVE+YtJOxbbD15qQ0XCii0HdUWZSh9DpqPVfgA15kN4SAXKSjPfQ6g=
X-Received: by 2002:a05:600c:6748:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd84497fbdmr20779875e9.28.1797236448560;
        Mon, 14 Dec 2026 00:20:48 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm340412545e9.8.2026.12.14.00.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:47 -0800 (PST)
Date: Mon, 14 Dec 2026 08:20:45 +0000
Message-ID: <7c7782c0c86b54ae2259f5833c52ab08e36a0f76.1797236338.git.chris@chrisdown.name>
In-Reply-To: <cover.1797236338.git.chris@chrisdown.name>
References: <cover.1797236338.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/3] sched/psi: Mind cachelines when laying out psi_group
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

During psi_group_change() we read parent, pcpu and enabled from the
first cacheline of struct psi_group, the pending bit of avgs_work from
the second and rtpoll_states from the eleventh. The first one also holds
avgs_lock.

Let's keep fields the scheduler will access in the first cacheline by
moving pcpu, enabled, rtpoll_states and avgs_work up behind parent:

    struct psi_group *         parent;               /*     0     8 */
    struct psi_group_cpu *     pcpu;                 /*     8     8 */
    bool                       enabled;              /*    16     1 */
    u32                        rtpoll_states;        /*    20     4 */
    u64                        rtpoll_min_period;    /*    24     8 */
    struct delayed_work        avgs_work;            /*    32    88 */
    struct mutex               avgs_lock;            /*   120    24 */

rtpoll_min_period also comes along so that avgs_work is split in the
right place, because its work_struct, which has the pending bit, ends
the first cacheline and its timer starts the second. The timer wheel
writes to the list pointers of a pending timer when a neighbour is
removed, which would otherwise dirty the cacheline for every CPU.

Struct size overall in practice remains the same (at 768 bytes) on my
system.

To see the difference the groups have to be cold, so I had one task wake
1500 others in turn through pipes on one CPU, each of them in a cgroup
of its own nine levels deep. On my i9-14900HX, the median round trip
went from 5815 ns to 5622 ns.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/psi_types.h | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/include/linux/psi_types.h b/include/linux/psi_types.h
index dd10c22299ab..3ca9aafcb127 100644
--- a/include/linux/psi_types.h
+++ b/include/linux/psi_types.h
@@ -158,23 +158,33 @@ struct psi_trigger {
 };
 
 struct psi_group {
-	struct psi_group *parent;
-	bool enabled;
+	/* 1st cacheline read by the scheduler on every task state change */
 
-	/* Protects data used by the aggregator */
-	struct mutex avgs_lock;
+	struct psi_group *parent ____cacheline_aligned_in_smp;
 
 	/* Per-cpu task state & time tracking */
 	struct psi_group_cpu __percpu *pcpu;
 
+	bool enabled;
+
+	u32 rtpoll_states;
+	u64 rtpoll_min_period;
+
+	/*
+	 * Aggregator work control. The scheduler checks whether the work
+	 * is pending. Keep its timer out of the 1st cacheline, as the
+	 * timer wheel writes to it when other timers come and go.
+	 */
+	struct delayed_work avgs_work;
+
+	/* Protects data used by the aggregator */
+	struct mutex avgs_lock;
+
 	/* Running pressure averages */
 	u64 avg_total[NR_PSI_STATES - 1];
 	u64 avg_last_update;
 	u64 avg_next_update;
 
-	/* Aggregator work control */
-	struct delayed_work avgs_work;
-
 	/* Unprivileged triggers against N*PSI_FREQ windows */
 	struct list_head avg_triggers;
 	u32 avg_nr_triggers[NR_PSI_STATES - 1];
@@ -196,8 +206,6 @@ struct psi_group {
 	/* Configured RT polling triggers */
 	struct list_head rtpoll_triggers;
 	u32 rtpoll_nr_triggers[NR_PSI_STATES - 1];
-	u32 rtpoll_states;
-	u64 rtpoll_min_period;
 
 	/* Total stall times at the start of RT polling monitor activation */
 	u64 rtpoll_total[NR_PSI_STATES - 1];
-- 
2.56.1

