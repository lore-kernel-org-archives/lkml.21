Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797563012;
	b=irifjE21gQBeU7jrC3jURqhpomeZNvLwNeuSHpVXT4a2EIfiAJyoc+I7blLiQiPQ+aOq
	 7RTv6BPY7Z/8vOKk5+kEVwY9gguI/psArDV0aDXM5TQ7if7wP3aSlgo0EnfFLLj5Qyvf9
	 EUsqtrkL1tL6GQNkaTSxVn72f7DZxvxz5GIFIn44oDwYAmtqZaZV3/G1gDWJqx/QzMuev
	 pSS3x/uPEVyRI7j8E2n47YoqOREqXPLXDEuq0xd74yPLkv2+deAqrqwoVc14lPvQRPynn
	 UOgWeAclZRzzWvjP05eIDqGEEpUqqDtejfXiLydbaYp+fOBp8jJHOZSs/qFDk7Pg5tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563012;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=YB+k8d3bKz5PhC+eQPmVtQLOdP3EdpMdjCqk+ZOFmi0=;
	b=afVJynS25w3W9WOdeuyEI3WMBOWY7ZR3IqNVdxxjdm2WoHc2/zolyNp3h9J3vn8O8+a/
	 FrP7zMdOqy08olesUB3lcsPmNDDl8WeKqRkyvURQ8k8E7ZnVUrKmDrZVzIT0EramcYxmv
	 n7VnheIInLTeYeRIPpI0X/YXHd4dCfneBCr/badov8P7frbASHIM9euOtEiBqRwOztTk2
	 RqyP1MmDnPgXIWJ0jmwO7zkKNTFNAxsW+Bb+dp/8hx8kEsiMW+QlFr93J21v5hSbS7hio
	 XLCYh6FOJGxY/DwwNYJO9Yn1foRBbNYNU+BlDCtWyE3GpqwfG1scIDXbIvpkEIEgn1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZujNfAT7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mqHI4s1o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC3C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZujNfAT7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mqHI4s1o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797563010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YB+k8d3bKz5PhC+eQPmVtQLOdP3EdpMdjCqk+ZOFmi0=;
	b=ZujNfAT7eYDKD/fKDqxjsXH724H1hDz+80lb/baHgxiDbdKXZoRJHFvRXKAXPZiY73hPva
	xQLN4FlS9RxeBArldBIQj6WAC1Fz4fLkDod2UhSGXnOaw1AAdJzucm6EeOYCzY96LmDb+V
	iVXgNDMW/75nBr4IvOMhBIoz0Wk1LD4=
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-xwUfdwjuNCicQbdQW7Hfvw-1; Fri, 18 Dec 2026 03:03:29 +0000
X-MC-Unique: xwUfdwjuNCicQbdQW7Hfvw-1
X-Mimecast-MFC-AGG-ID: xwUfdwjuNCicQbdQW7Hfvw_1797563009
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a18b54d56bso242871241.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:03:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797563009; cv=none;
        d=google.com; s=arc-20260327;
        b=NwFJ4OJU9tUjIZFoXM8a1Ot6R/5CESHRNrnoiNKm9+EgvjEZrsTqHdIXr7mtFVLmVx
         bmA0cw20a0h5QiIVeYjH7qVISkIcHBeQt8Gs5L/XoGhIM54DCiJvR6FE6sh5PorQhop8
         YuylQxMUr5iSFMIgDst9zmTmLohrINQv0L3pidqDdiES8GejT7gHczOWCsQGscBgtSE0
         ayHDued5oF+uHBDGx5+lYGj8fY1ywNz4L6w/FpGSrN1m4wB/xRSYX7Ah9gT2Mm22yKOP
         2Ng361z8mj1p1m1yCr1Sq0iSMPJsYQmzNAZmfzGSEnGJzHuBo7p+wCm+x/dSNZoHdDHA
         mawA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YB+k8d3bKz5PhC+eQPmVtQLOdP3EdpMdjCqk+ZOFmi0=;
        fh=fBZ0ZTdWF3nkQiC79R6AVKyuacvvZKLC52z7jeOtsPU=;
        b=sqZFWKOjBQAS12wZ5ZBFQ0SpsKtjOYNEmmswtL7RwwHK5Yieb1+nhEzI6Y67PnqNvU
         2EoA6KvU9cAjVVVlghAAxUfKEcvnKiivS9urzrDTu11jYtuc+/jYvjev/V9RgOBSBBlD
         i0U+kYK82g1JHDD5A97qlJ8XLarFo9/+ZdvrUUhj4U4kEz5frzndj13/j56IDF4N5eIT
         0UqHecEN4PUck/9bZhdIphBuj9JicEZo3Hrv5yEfenaPzkVTBFgX5bo89i0vK3r3JGBh
         iX/GQpF21m9X4RIdTHT2u54HcetpI6QMWYuTQy2x/2TxYjCYYO8XYjQu0I1t9jUXIIzH
         zKng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797563009; x=1798167809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YB+k8d3bKz5PhC+eQPmVtQLOdP3EdpMdjCqk+ZOFmi0=;
        b=mqHI4s1oxPkt68YNlm8GiomYOPGnEg7h/xXCpSnzSgHPyp5Uo4H3qGXmA8BEEDI/kA
         oniEi2vZRqGy+RUXBAlhIDv6GU9ks8Q874yEZta8nBXQK1Ug03N91SPbUBK9cRImLmeQ
         CXmmSlzMyVoEiDs58cF02y585z03dSSeYfFMlrzkLQnf7QdsrxWrim1aAvzvYpy9CcJX
         2E9HKWpQ0jGDOXWFGQC2+6vZBxSboYThS9klrSUERKzzFJkJ0TlEKg9DtmtozSWjm9V/
         31M3FZHdO12kQ86cYw0dIacijHfIfZNFnt7mb+/3f7pPycp54IYim1GAB/PHDX5CTXy9
         b8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563009; x=1798167809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YB+k8d3bKz5PhC+eQPmVtQLOdP3EdpMdjCqk+ZOFmi0=;
        b=PSAhsFNE8bY+s/kR8edjoIpcqUNxfl01VdmtOvLkBc1cv4UyavY2ue2aHgR88oUtRO
         LkiEtWQtIImeD1/2+uJhxR96xYwhezIJI1qLCFcnUei5lkzuHIVncQZ/DdbOEvnUlcz1
         FjJaWi8gD9KEvmCYKIu20BucO9Mg4LGyM5dnzS3Cs2lzWSKQTNL6NsM703crVUM8HanG
         J74ARSBi74+lWNPsDgqxPSK7xpALmYf/h00YMH8IcwjHF6xyhuLe9QzIF4V9tOoZxTCl
         2uK5n4F5e3qRcYDTrbOMua7mzHf7xUvHVninnL8v+fOLjdLdOAgfeqWUF2rRrASbTa8S
         G76Q==
X-Forwarded-Encrypted: i=1; AL+hErEPTh6RAjCQJoXwd87Khok8k2s2mpOSy1r7oZGqxlnYj1zHPKsebt+Iqc8bqcW+kIa+3ylUqWKbZSji1vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECqRxQpJWOgZKjH06dbpIWqD+M9YMfpA9uVhbdrhQKm6xh3Irz
	EFDtEuHxnivYzNBljzQARW8+fFrxfTHbNRryP9J0A8AUWwSatH/wGHqufoEWVUsYyoU/8Wr7uj9
	cbHU9Yg7/IoKA3O4q/pDvcrl3ZRfHqJcZsshuwMJVS3yX92MROcMylfrgve0Tpod5Xz4QTW/DUn
	jCTiaio3L2U5OjukKk9R+ijNyITWQcYRZixaHqRfQM
X-Gm-Gg: AZFdTZfpMbZPn0AZPQ3HMK+dqYnD0EJmw7G/+oK6iG5qRdmXu7yGI4S4Gg8hWuoviLY
	g10BYUQ8hpluW6hm4vJ/7i8IGQytKLGsn36vp37iWPsjkBe1v3wfsuqoXlq+5MI5mYpPwwTxeYV
	t5m5t93HkQYpCFsLjcPL37Wp6eHc9fBMY2arNg/qMZ0TOIttfcsM7BVZrGp8u4FbpcZAE=
X-Received: by 2002:a05:6122:3407:b0:5f1:9b67:9115 with SMTP id 71dfb90a1353d-5f1bfb8b060mr1720606e0c.20.1797563008622;
        Thu, 17 Dec 2026 19:03:28 -0800 (PST)
X-Received: by 2002:a05:6122:3407:b0:5f1:9b67:9115 with SMTP id
 71dfb90a1353d-5f1bfb8b060mr1720601e0c.20.1797563008149; Thu, 17 Dec 2026
 19:03:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796981894.git.yu.c.chen@intel.com>
In-Reply-To: <cover.1796981894.git.yu.c.chen@intel.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 18 Dec 2026 04:03:16 +0100
X-Gm-Features: Aa3M54pYDtpZoVHauR_PyJNS8jkbWaCe5WN3_k7dxFq0jhlhYxae4dGE8n4DyDk
Message-ID: <CAE4VaGCDoY8fU74NnPT=Wf-BkA7FiSUA=YRAgS1g_ssweWWLuA@mail.gmail.com>
Subject: Re: [PATCH 0/6] sched/cache: Fixes for Cache-Aware Scheduling scan
 and footprint
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, 
	Phil Auld <pauld@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen Yu,

On Fri, Dec 11, 2026 at 6:18=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wrote=
:
>
> This patch set is a series of fixes for the recently reported issue
> with Cache-Aware Scheduling. It includes one active-thread calculation
> fix and two memory-footprint fixes.
>
> 1. Fix the scan of active threads in task_cache_work() (patch 1).
>
>    This fix greatly reduces the run-to-run variance when the number of
>    threads equals the number of CPUs in a LLC. Tested on an Intel server
>    with multiple LLCs, hackbench -g 1 --threads --pipe -s 100 -f 20, run
>    time normalized to the mean of the patched runs(the CoV has been
>    reduced a lot):
>
>                   before                    after
>      long run     0.96x - 9.35x (CoV 70%)   0.98x - 1.03x (CoV 3%)
>      short run    1.00x - 1.54x (CoV 16%)   0.95x - 1.03x (CoV 3%)
>
> 2. Fix the footprint missing on exec reported by Jemmy Wong (patch 4).
>
> 3. Fix the footprint calculation issue reported by Jirka Hladky when
>    running the NAS workload (patch 5 and patch 6).
>
> Patch 2 and patch 3 prepare the footprint for these fixes and for the
> prctl-based Cache-Aware Scheduling: the footprint shared by all threads
> of the process is made atomic, and it is written once per NUMA
> placement to keep the contention low. Although the footprint becomes atom=
ic,
> it is not written often. A task updates it from task_numa_placement() onl=
y
> after the NUMA scanner has finished a full sweep of the VMAs, so the writ=
e
> rate is bounded by both the NUMA balancing scan interval and the sweep ti=
me.
> Hackbench/redis tests on Intel servers with 4 LLCs per NUMA node show no
> noticeable difference with/without atomic patch applied.
>
> The patch series is applied on top of sched/core, based on commit
> 5be296f11133 ("sched/numa: Only pick a fair task as a swap partner").
>
> Thanks in advance for any comments, reviews, and testing of these patches=
.
>
> Chen Yu (2):
>   sched/cache: Make the cache group footprint atomic
>   sched/cache: Update the cache group footprint once per NUMA placement
>
> Hang Zhengyang (1):
>   sched/cache: Update nr_running_avg before testing it in
>     task_cache_work()
>
> Jemmy Wong (1):
>   sched/cache: Remove the task's footprint from the old group on exec
>
> Tim Chen (2):
>   sched/cache: Account hint faults to the footprint as they arrive
>   sched/cache: Use the RSS as the footprint floor until the second NUMA
>     sweep
>
>  include/linux/sched.h |  16 ++-
>  kernel/sched/fair.c   | 252 ++++++++++++++++++++++++++++++++----------
>  2 files changed, 210 insertions(+), 58 deletions(-)
>
>
> base-commit: 5be296f11133622dccca142e3261bffe19db1603
> --
> 2.25.1
>
>

Tested on four x86 hosts (Xeon 8558 2S, Xeon 6740P 2S, Xeon 6960E+ 2S
with Clearwater Forest E-cores, EPYC 9754 1S), comparing 7.4-rc6
based kernels with and without the series, CAS on vs off on the same
boot, 8 runs each. The NAS MG class C regressions with CAS on (up to
67% slower without the series) are gone on all four hosts. MG class D
with 16 threads improves clearly; whether a small residual remains is
not settled yet. Also tested on a POWER9 IC922 as a RHEL 9 backport
together with Shrikanth's cacheinfo series. Details are in the 6/6
thread.

Tested-by: Jirka Hladky <jhladky@redhat.com>

Thanks,
Jirka Hladky
Red Hat
