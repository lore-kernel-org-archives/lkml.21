Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616473;
	b=DEvgOLYsUkTqIOg4TLLGWuXq1mHVtkwPADMfrtYf1mqlrv73ws9lO+TgEfSMMold9MZC
	 QBpsSwq07ZDa8MliALZs0ZMGbDB4LHeHdlhjvrTpe7Nh4baEZFxIBWyK712Z3J7ThoEo0
	 HmIIEW6bGQWK60yp+20hdSh+L21yaTNd0iCPe7vp/svhqR6j33k1fVejcYYfVBcPYYuLd
	 s/rrP8DrawAhlvFrUzovb5ViGLMohHVayMnFQ3FKEwij9fB6obip1SbZ3Td8Z3vlo2j0t
	 Z8wQZyOy5kt0QyjEHofq0yaU7qTdRUDJjp6EOLBi5quTQHXhHPgjkEGGC3B0HISPmjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616473;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=R2yOVCcV/4PWS70yflw2f8gKvateHAeLFSx2vYX7bg4=;
	b=lQvv44b4YYHnup/wcL/nKHPDnyc/lMQsvCWovUDPXMHHfzm1Hnd/63tLxYP6psXOQepd
	 IfaoTq/G1TSAVRTdhF2zpDdh7dunS0UAZf5+nDiPrUhvfaNvIrvjn/LGXO8sPWti+ofuH
	 c86m7htK30Pjc5u/3Y/AkSPIzD1ARHPJhgC/1iLFZ8DJpz3/tdnYh+9E2gqVSFH7epkB8
	 4JhO/lHuhftUpun87dUttDT4YAcF9Yrw9Ny6O8KqQpgRSRXv92xCBYtYV2nbet4W6R45h
	 uYyZKYNIdpaOsaQwbnAdi26KElzvcNPH0i+9ijT56Vwbf2rPnE0wt5108Z0ogSfJCaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VaSZbnNi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BILHLsBD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D63606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D63606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VaSZbnNi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BILHLsBD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R2yOVCcV/4PWS70yflw2f8gKvateHAeLFSx2vYX7bg4=;
	b=VaSZbnNi9nqzI2Eyzd0Ve0Xd/N733GpsmmFZSddWQ1uILtm7UDgAG0QBlvkPi4oe8yRb36
	0Vz7yfrEIxi90SH6Ak7MG2+dvvZd+CWfgBNGIup6t+uzxSi9q6bUSA/ez6kSu9bJawDoC4
	I/TT0FJwS5COFzqACMjcoI/demGXK8M=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-9VbGthYzOb6qSQrSG38GGw-1; Fri, 18 Dec 2026 17:54:30 +0000
X-MC-Unique: 9VbGthYzOb6qSQrSG38GGw-1
X-Mimecast-MFC-AGG-ID: 9VbGthYzOb6qSQrSG38GGw_1797616470
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f046bf6c42so2110251e0c.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:54:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616470; cv=none;
        d=google.com; s=arc-20260327;
        b=NAQAmQHEQXyw7zmv4Oskb/31Yu+nA5nRP7XqRX5MsIrOzeSrssfDjfPyfoSzz6qX+q
         y9b17FliaUeGAyhSTMX1Vlc0Vfpof7Fdq1qFxoJ6UFuuecmWjWLKKvY1cFZfUir/eEdX
         UG9hHkBaxS9G4oSLtV3Suq6+MlvhTQts1fH5pwDuG7/6jfsSzdxPulhklqR6wTClb/Mn
         EmfuReWvHPdk7t9HzlQw2ZMUcEe96k2L15yRkS0+V5/Nqd17VGHNxJBXSHH+WgoIxR4/
         aAuihJUqP+CCllNNAB87vuZbCoLSRtK0isHp4tTDbQgluB7KigB9G3WwBdgI6zOwHJGG
         wwvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R2yOVCcV/4PWS70yflw2f8gKvateHAeLFSx2vYX7bg4=;
        fh=q9RgEpsZ5su3uCxxD06JSlDH3zA2bLpUxBTcJ4G6Sg4=;
        b=f2FzOjxbRkBRuGOnxaVPLu1X1paIOaxmVfc1pgPEuZaHuJfiwDtRvvXZ8jSLvjbFW/
         DKe4fPG8xZHATCFJgTCtccZTvsM/c2L6KbmNVSfyq2i5KjVRgDkfMhJrEYrHxqu0ww0o
         JK+SxsT4Pnv9Scg8PsVXrh7/V/XuBpgBlzrxTcGLs8Mth1k643KvToZOIoHAInoIw+T3
         8fFyLSCdYVonkvmlACU2sfto3ddTIQngx+KBL0llLVKM2RXuAtMZ8vvW7LanJVXhyxrW
         0WX3DKC3ZFKu+Gq1eAehpf6QmN2gPaN5a0w0QRzGYFsUI+xtiyCEOtCLv7BoczWkvm30
         sUQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616470; x=1798221270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R2yOVCcV/4PWS70yflw2f8gKvateHAeLFSx2vYX7bg4=;
        b=BILHLsBDJDAhmc1LbiW17pbbX+wG9FTJrQFC/bT/RLMJE6bxgD89Q6aW1dJuk9TcST
         hT/K86YSUbC4sQTmiGmIeybMmuWiWlGh+UDQhKPAtOO2YikqfR1Eiv5pwWh5UzCf2W45
         VUut0DLFYz5SxvWyzGccSndB/zhjWRrOFEKJ7o4NPt61gRQ2MKGq9CzrsnTZeau8V1ln
         Ya3Gja27HAWiIFIOWhdXpMt1FPcplF5R2+/Sj+YeqhwSFWVJriye+AjyPd1Ad9OvFyXd
         ZH3ZXSLpvb3kwaen53m65kYqyKbR1iMEwnB6ts/wHY0YL5nQkuQL4o+k1zM50cgLRxZm
         B6mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616470; x=1798221270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2yOVCcV/4PWS70yflw2f8gKvateHAeLFSx2vYX7bg4=;
        b=l+g6hN1LLCSldRxdi5kQukHXZUodlil/YSrxwp8lixSnq+nSjcLH/5MhkuO55MTF3j
         WrtqqZ3mvyeKvytMxQqNawea2o1OL1E6+rJSSsb7AYvhDWpOFsQYv5PbveAt7mG3BzEb
         iFqugAJO98JhsD47CPCGW937Qu8mOEoCZBJaiYVBnRAzkKqjx9zFttbHiSCm3abJH73x
         mcoMBhCtuogKI5x26+Bo+n7IM9kI0Ofxtoz43efedc+qUar/c6Dmm8zcWT6hn6+vmTNp
         pD2LnRx0QeoFgBSwJjr+gbgmFaeYsPy6BtqzcJk5zy1QFkXkjW9rbxdjyJ4Nm4/agkIZ
         0Vlw==
X-Forwarded-Encrypted: i=1; AL+hErHdAIU/C/OrcFCcxbdNTu2LqyJIC+OpJjRInDVGAuFfl+itkZRplc93sufTUxL7fdCfOq6EltBYuEJKhpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRVjtALSwCaUVR3cKC5uCJv7mlPUxQ43wUEP5w4IWfxBDrIjt6
	HrxiIVHl3D0TNKjUecCA1MxnSqs52vCSnE7i+H9PyT/2gtCSkitYULZF3+C8MOYwEhdz9eczTy5
	JmrqxUu4aX3d0nA99tZNmJdUZlXhoJTLnbCWFrLyZNFVjmnK/PS+z7yEqgbw+E9r8whs3w4j9H9
	aFv2GZydTsZEtT2QP7Q0ujmT4jH9GYVQoWCh1AyA/q
X-Gm-Gg: AZFdTZfdGXpUViRgTJXPIle5AVUcYDqTjTMowdLPNVJxz/iUH80uniAkdWRJ9cSzJW0
	eBh6n7m5qCIHx44Vvfl7xJXoTn+swq1Y4sD5w+fEbtVUrzNNPr0X4pJ6C8b6J62kfiBsgegze47
	ESVS62N6VhpjfyhfKusAigD/CWIvNrczGXZtYgFwdiVQQMwgmPF8J+V7C6XFqZ6eiOB98=
X-Received: by 2002:ac5:c98e:0:b0:5f1:c5e3:9ce2 with SMTP id 71dfb90a1353d-5f1c5e3c2f9mr2374773e0c.18.1797616469560;
        Fri, 18 Dec 2026 09:54:29 -0800 (PST)
X-Received: by 2002:ac5:c98e:0:b0:5f1:c5e3:9ce2 with SMTP id
 71dfb90a1353d-5f1c5e3c2f9mr2374759e0c.18.1797616469040; Fri, 18 Dec 2026
 09:54:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796981894.git.yu.c.chen@intel.com> <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com> <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev> <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev> <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev>
In-Reply-To: <ayVEYKSx7ZYzgVNi@chenyu-dev>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 18 Dec 2026 18:54:15 +0100
X-Gm-Features: Aa3M54qr9X_E_BfW4tzVVkCgoYPk9am8I2Xc0kt_lN5j0XQ2UIKBV6x5Rdf1-b0
Message-ID: <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until
 the second NUMA sweep
To: Chen Yu <yu.c.chen@intel.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>, Tim Chen <tim.c.chen@linux.intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Jianyong Wu <wujianyong@hygon.cn>, 
	Jemmy Wong <jemmywong512@gmail.com>, Phil Auld <pauld@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen Yu,

On Fri, Dec 18, 2026 at 3:45=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wrote=
:
> Good point. This could be another fix, would you mind if I
> add the following patch with your authorship in next version?
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index a8f9602ad64f..426a9475d06d 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -11020,9 +11020,9 @@ static bool fits_llc_capacity(unsigned long util,=
 unsigned long max)
>          * threshold to accommodate more tasks.
>          */
>         if (cpu_smt_num_threads =3D=3D 1)
> -               aggr_pct =3D (aggr_pct * 3 / 2);
> +               return util * 100 * 2 < max * aggr_pct * 3;
>
> -       return util * 100 < max * aggr_pct;
> +       return util * 100 * cpu_smt_num_threads < max * aggr_pct * 2;
>  }

Yes, please go ahead, thank you. Your version is also exact on SMT8
(12.5%), where my sketch rounded down. For the commit message: an
SMT4 LLC on the IC922 is two cores, so 50% allowed two busy threads
per core, and one stress-ng sem instance loses 31% when its two
threads share a core instead of using the two cores of the LLC. On the
IC922, the patch equals overaggr_pct=3D25, which removed the core sharing
at 4 instances and cut the loss at 8 instances from -15% to -5%.

  Signed-off-by: Jirka Hladky <jhladky@redhat.com>


> This seems to be a trade-off. Jianyong is proposing to encourage NUMA
> node aggregation[1], because on their platform the cross-node latency is
> the bottleneck and NUMA locality is their first choice.

Agreed, and I don't think the two conflict. Jianyong's series
aggregates a group's threads starting from its preferred node and
spills to the nearest node once that node is saturated. The sem
processes are independent of each other: moving a whole process to
node 8 keeps its two threads together with their memory, so no
locality is lost. The open point for SMT4 is how saturation is
counted: in cores, node 0 of the IC922 is full at 20 busy threads,
which is exactly where our loss starts; in CPUs it looks full only at
80.

> On the other hand, you mentioned that nr_running_avg remains 1 for a
> 2-thread sem due to the division by 2, and we lose 1 during each EWMA upd=
ate.
> I think adjusting the step a little bit during each EWMA update would
> mitigate the lost-step issue, something like:
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 3047288661f8..a8f9602ad64f 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -2110,6 +2110,7 @@ static inline void update_avg_scale(u64 *avg, u64 s=
ample)
>         int factor =3D per_cpu(sd_llc_size, raw_smp_processor_id());
>         s64 diff =3D sample - *avg;
>         u32 divisor;
> +       s64 step;
>
>         /*
>          * Scale the divisor based on the number of CPUs contained
> @@ -2120,7 +2121,11 @@ static inline void update_avg_scale(u64 *avg, u64 =
sample)
>          * factor of EWMA in update_avg().
>          */
>         divisor =3D clamp_t(u32, (factor >> 2), 2, 8);
> -       *avg +=3D div64_s64(diff, divisor);
> +       step =3D div64_s64(diff, divisor);
> +       if (!step && diff)
> +               step =3D diff > 0 ? 1 : -1;
> +
> +       *avg +=3D step;
>  }
>
> Each time we move at least 1 step closer to the latest number of active
> threads, if the old value does not equal to the latest number.
> So in the powerpc sem case, the nr_running_avg for each stress-ng
> sem instance is 2, and it is refused by exceed_llc_nr() and aggregation
> will be stopped. What do you think?

Makes sense to me. The integer step (sample - avg) / d is 0 whenever
the gap is smaller than d, so the average stops up to d-1 away from
the real count. On the IC922 (d =3D 2) a 2-thread process stays at 1.
On an LLC with 32 or more CPUs (d =3D 8), a 16-thread process climbing
from 0 stays at 9, and one that drops from 16 to 2 busy threads also
stays at 9. Your change removes both cases.

On the IC922, 2 threads x 4 CPUs plus the 25% margin no longer fit an
8-CPU LLC, so every 2-thread sem process should be refused. With every
process refused (aggr_tolerance=3D0) we measured sem within about 5% of
CAS off at N=3D16, with the threads spread like CAS off, so that is what
I would expect here.

Two side effects to keep in mind: on the IC922 almost no process with
two or more busy threads will pass the thread check any more, which
matches the small co-location gain we measured there (+5%); and on all
platforms the check now sees the real thread count, so processes that
were undercounted while climbing are refused more often, while
processes that went idle are accepted sooner.

We tested both diffs on the IC922 (RHEL 9 backport, on top of
everything tested so far), stress-ng sem, CAS on vs off on the same
boot, median of 3:

   N  threads  before  with both diffs  CAS on placement node0/node8
   4      8      +2%         -3%                 6/2
   8     16     -15%         -6%                 9/7
  10     20      -8%         -4%                11/9
  16     32     -20%         -5%                20/12
  20     40     -24%         -5%                29/11
  40     80     -20%        -14%                72/8

The threads now spread over both nodes like with CAS off, and up to
N=3D20 the loss is at the aggr_tolerance=3D0 level we measured before
(-5%). NAS MG class C stays neutral.

N=3D40 depends on where the processes start: started on node 0, CAS on
loses 16%; started on node 8, it gains 6%. Either way CAS moves about
5 more threads to node 0. Tracing task_cache_work() shows two causes:

1. The thread count is a snapshot of rq->curr over the scanned CPUs.
   With the new step, one snapshot that misses the sibling (blocked
   in sem_wait, preempted, or on a node outside the scan mask) drops
   nr_running_avg from 2 to 1, so the process passes the check. That
   happens in 4-13% of the samples, and every sem process gets a
   preferred LLC at least once within 12 seconds.

2. The refusal resets grp->cpu to -1, so each new choice runs with
   curr_m_a_occ =3D 0 and the 2x hysteresis does not apply. With one
   fully busy thread on each node the two LLC occupancies are about
   equal, and the strict comparison in CPU order favours the first
   LLC: cross-node choices go to node 0 5 to 10 times more often than
   to node 8.

Smoothing the sample (let it fall more slowly than it rises, or count
the CPUs where the group has occupancy instead of rq->curr), and
keeping the previous preferred LLC as the tie-breaker, would probably
address both.

Thanks,
Jirka
