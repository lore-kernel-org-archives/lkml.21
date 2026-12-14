Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236448;
	b=hYM7GGGO/1U+v0larUDsAyIa25eM0eQkMK1BWj/QWEcmh+/cqhFjRihOJLmIU/ADutcq
	 taOKo7oYAxwDw2piKoEkF72uPPHv06nFtr5g54ocWQJI/R+oBn54WcQmQG0f1fJZ5CMlc
	 BZ+BHahi++xlgClCZ+L1mG2O2U7uzuEPdiNkgs03C7ToTt1RN9cZRFPiXvKcFqMq7b23r
	 tGg3YRwyLDcum2Pdkn67dTUqwPhxlMjqSWhhzs32Mhg6oVBf6Cm5W0fruQnGEE84BQKRF
	 evUi8YJBdvoPn71rQiB9S+RAwM0t/S6k2Mt88NHJTo5HFjRB7hvDlWYnP8OmlSyzFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AEnfzrF8mEAOYFFn875tA5DLqxUTvOxBgHm1Fb0g0s0=;
	b=zgj5x5imSFdwRhhVeqsBmxpQwBwKJd1skFV19Dj9Pr5HIKUrF/TtHbp9ZhGASAYWHrut
	 SPAx+pPh/iPElaCk2aIEvFOZiIGa6ZCGAzRmStLsotl90yVLHyXC8pbh1QVFW0LH5vUZh
	 MWcXXep2V6xnVhydGKPHfEGOncWL425v2pDFKFQQWWRYzOyqOLt6YG6P4/Z2LOWB3Q71/
	 yF3fLXBSxttnkIx55cl2alvmh7Gq1gcDr5B4UTTxPjWbNTJBUf0c44jydFPDLhmmKo3zm
	 bPj/VUx4/B75zSJP04+Vlw9Csv+5xGDzRnW0y4/uPiM5eAzIW19TDzpkClOEoHwYxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="WC/ycype";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFFD606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WC/ycype
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1627121f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797236446; x=1797841246; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AEnfzrF8mEAOYFFn875tA5DLqxUTvOxBgHm1Fb0g0s0=;
        b=WC/ycypeh8wO61y1gA2DMqLurYMn8IfZxPnZ198hLrTKHtnh5MAZAvb4VXG3jd0FQY
         1IcJR2+P7tq/yh4J+JYyMuliEa7xSAUO359fzkk2i2k4HIWU+x7k7Xx7b7K62Df0qAdX
         cQgyeK8JKNq1lMFHVeB871Whmqet+EqvZaEjw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236446; x=1797841246;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEnfzrF8mEAOYFFn875tA5DLqxUTvOxBgHm1Fb0g0s0=;
        b=mRqWmce5uZdHBdn+SiUFuNSXsZ9aoyrKLsnsXJKvKhT6gLdDujEJh2TAixc0On2IK7
         1/FTm5HyClTuuPCNjKqK+M0/hHSQErdKUrc1Mj5THK9CmCIx+krO/qdEMk3riadIhEED
         srrP3QKou7uuojGvYa/WigZPHMEgWMnQsPBC2/+kGui6Esr3bfXXjVAnNxohr+WLQ2Gm
         GRJGM0yg1eJL1I2J2q2WYJX+fVnMqmO2JtFHwfqBQRPuNengirOEuOy1RorNWI56UkjX
         ZwF0MQvXxyp56GiUkekNyb8DZcUOLD6GpdX4Lw999+A/PP7yugZX1BBCGhCu7ntnGzgR
         2wqw==
X-Forwarded-Encrypted: i=1; AL+hErEjeIThqS0cgg63wfsEMQnJj4dqxudn1Pmz+oOFDv4CeMNckR7/r6e9GelVBge71AN3E/afPMSJznZ08ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq7kvVK3HDVqGy5a/uplojh00jRPEnOXF7/sxAE6Q0+QZqWpld
	VChVvpVucc13c7W8XfaWy+oE4a5VVoVrznmIka9qZgO4TBnRLaDME4rAs5KerBidJeY=
X-Gm-Gg: AZFdTZeL2NQcki8uCgZMm3xZ8MOAuzoyoQJbk3BfYW63cpja6QH8tJpLYR475KtmOcD
	0WmynwkE2k63PYPCZH3NahOGsFyF9s7k2kmRY6ug78IuOXK7n7HgKd1e6JhL+MKj5DCTZRvTiIO
	HikrViy9m1v3rsjv8zzNn0hpg8YMyNgJP6u4A/3iXPP4eUeCqYIIIdBkO6EixbV9vw/xHor0rP6
	1EtVx4o5HL7Qx1hIpU+2gWn+6hCAycQ45xPJLwXviEQZv/CzbBMHi8lnjWNbKp8n7n1x33kAfDZ
	bHR828j3ULC1vAgS673rg4bfIJT54+vdqSpm3pJM4om9VtKSNDStNaBtE7CpHDp8SebVK10nPYa
	TtQd3jjuF2YdtfbEMnTztsHze2HpQRgJmVI1gJKW2qH1ROv4qmZ4loP/7MGJ4oX9YoG3pz0D/I4
	Dx6I5un1RH9RILosHIvE4vd6/IIOFb78DrZYh06t5I1U8O3jmtOL+3D/l6R02QqX52jWK8hTVz7
	rkKEYNtwf4EhO0x0crk2f+FonD6tQbi6LBjC1xk6lqplU1sZmZkUrrgYQBIVCyXsbWtpf6VXNPL
	zTFxFNrjXgD88cQO1NybQClXuwPU+R7YKyG55J8q4jjbu+yTlVRCI6Po3OqvlJf2Vv2TPluxLhu
	cWohRcHEtTKqdvCr0KqRxTI3Dgq7xx77uR+UUxsQQBUczIv1vW4x0n7YwDr/slZ8TdMGBDy7CMr
	aO0khBs42WmTxV072pixdzihGD6coJR3p5SZvbzuVSlyGTus1FkKrRO8U=
X-Received: by 2002:a5d:64c3:0:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4e557c7fd09mr9026931f8f.17.1797236446493;
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d16cf51sm8009085f8f.45.2026.12.14.00.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:45 -0800 (PST)
Date: Mon, 14 Dec 2026 08:20:43 +0000
Message-ID: <41471f8579793fbccc090038c49cbe848c533a76.1797236338.git.chris@chrisdown.name>
In-Reply-To: <cover.1797236338.git.chris@chrisdown.name>
References: <cover.1797236338.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/3] sched/psi: Save IRQ accounting a trip to the clock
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

psi_account_irqtime() runs on every tick and context switch. If IRQ time
has passed since it last ran, it reads cpu_clock() and calls
record_times() on every level of the hierarchy before adding the delta
to PSI_IRQ_FULL. This is a pretty important path, as we can see from the
prod numbers and attempt to improve this in commit b0bc1c75f304
("sched/psi: skip irqtime accounting when no new irq time has elapsed").

But as it happens, the IRQ delta comes from irq_time_read() and goes
straight into PSI_IRQ_FULL. Or that is, the call to record_times() only
moves the elapsed time for active task states into their buckets a
little earlier, and get_recent_times() already adds any elapsed time
that hasn't been recorded yet.

As such let's drop the clock read and the call to record_times().

With two tasks pinned to one CPU passing a UDP datagram back and forth
over loopback, each in a cgroup five levels deep, the median round trip
on an i9-14900HX went from 5215 ns to 5112 ns.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/psi.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..1201b947e130 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -1004,7 +1004,6 @@ void psi_account_irqtime(struct rq *rq, struct task_struct *curr, struct task_st
 	struct psi_group_cpu *groupc;
 	s64 delta;
 	u64 irq;
-	u64 now;
 
 	if (static_branch_likely(&psi_disabled) || !irqtime_enabled())
 		return;
@@ -1023,15 +1022,11 @@ void psi_account_irqtime(struct rq *rq, struct task_struct *curr, struct task_st
 	rq->psi_irq_time = irq;
 
 	psi_write_begin(cpu);
-	now = cpu_clock(cpu);
-
 	for_each_group(group, task_psi_group(curr)) {
 		if (!group->enabled)
 			continue;
 
 		groupc = per_cpu_ptr(group->pcpu, cpu);
-
-		record_times(groupc, now);
 		groupc->times[PSI_IRQ_FULL] += delta;
 
 		if (group->rtpoll_states & (1 << PSI_IRQ_FULL))
-- 
2.56.1

