Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920943;
	b=i6LzJUs0c0oJWzvx7M/8SP2sIMfA/NA2kRqaIcQghQ7lLD52sWSnWwW/bn7M7ltyXPnk
	 ik6h9FDEeG3AOqCR7/MfD6afD61pSme+CHVoqml4O2WXOE92DNl7JJkFmdokNwyQrc0/Z
	 h52GHNNulSttDzmi0Yp/N1+OhLfrYfjm5dbH0CTxTGS3D2/CazAD+aTheyWt0CbmBnN1I
	 QEqtrtSXgsFb+5pPrY1QvujVEv5xeyGVvgCHQP0a4gYt6mlTkc8heNs0U2B3XgKsx9Cu4
	 +S9s+QfkoCLs02ehSvKa4jkh5VWf1EM2T70F+ZKT1ztp8/hOjte2YFAjynyhluS7pZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920943;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uy2l8VkYu4fwt7XRr/XH9fDtsrds6DuJuWPuJXfTePE=;
	b=clXxqvioOnaNx9v3q203cca2A+QGxT6uM6wvgC+JsKH1RzlyI2zu+/cIUTkxS7AB3HM5
	 sZ89qlzYKXWOIW8SCkpNpAjS3a+ZcM7WehGLA+3UJ3WVgaPg+Y2ymZTSApfPvQwCCCX7C
	 fc9DYEsDdN8SuzX8NL6BiHg76YotMK8udAz2+542+uwwiar30rjAt7iEHdqhJSRRBUKNJ
	 2CFDr9HlcHB25Q9bJqkST9R9C/QJ0EgYep+zN1LqLub0RWWhAWy7LcQo658VNHkotwGJM
	 B8z03Z0Vr/W3x2i5fLzwaxUxB6MrNziyQgZF5g7mXvXO3VxV5PEsVR9amjI5gENp70Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="AIrqJ0/j";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JIQPFOD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA75A606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA75A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AIrqJ0/j;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JIQPFOD5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796920941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uy2l8VkYu4fwt7XRr/XH9fDtsrds6DuJuWPuJXfTePE=;
	b=AIrqJ0/j4qtT1833C4Y+pnrCyuGUduhfMZMLdeFD2kVhi9jd1h5HQNUWaupgfJs+hwqLzl
	wA6R+jKJvFsBedYCyDHyCDGLM/2dRYCTvm1sKprMuwPCPj1b/ROvB6nmDMQJ5AHEU09vcA
	EpPfTOdC9LkDIokgQMJKWO/ApqkHTd4=
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-533-DnYbzt1aNU-OjJa04Dm_9g-1; Thu, 10 Dec 2026 16:42:19 +0000
X-MC-Unique: DnYbzt1aNU-OjJa04Dm_9g-1
X-Mimecast-MFC-AGG-ID: DnYbzt1aNU-OjJa04Dm_9g_1796920939
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99859876e19so444774241.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:42:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796920939; cv=none;
        d=google.com; s=arc-20260327;
        b=QNj7fsBsNS1LZCH426tMSTM6av83VCSuUYfQJ2qbCaH9IyjK1BlRJP/diLvmkhlLAJ
         CKMKdtPD0m744U6zC9+Fpp2oYEHR1fG6So+3F8S0fYsQAKDB7Zq3SOrp483f5BJmHF/z
         U8oSiP8m5C8imLiYUfaTjumucFpZCOReqzNJAIs4cxi+3qM4C3fbVqxsxoEJsyK0MTSB
         m3Hs9bqDpMwQmecN0vMYtAXPxtTh6ezGbb5hmwX6SPDIkxh3zvHW/ZxCXrnxyCTcGjmE
         oviMqE7a9Vn33zYkcfycsO6zeN3JM2o/5ExZMitZkpE02miV6KRe4ICPtAUF+IupP0Xt
         Nf8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uy2l8VkYu4fwt7XRr/XH9fDtsrds6DuJuWPuJXfTePE=;
        fh=5skeh6vzFHZuFs+kgqNRWnr8K3Bm2RcwOey4JJ9QMZs=;
        b=qSNyRPxl/gCk9D+fu6f2qfu2dhmApt1psS6IvAPZP4qsZRB9tK5+k/ku4q217xWaCQ
         M+JgCbYW1PM/0uvvpByXKVNwfd8P7C8xwzI/bCVehRH/bqz8P21HdjZnLheqi0gz2fO3
         wvFBiais2B2mII4i/RkYc/6IgKvdtz+eObOa5Kx9cH7cPvrKvFefZCG1eOqf0Zkt9kqK
         pbZtTMXExyg7ohtV4v571n3sTWFJTGxhaR+Tbf3MGFOvAYhaTVjIOyAhycpAb3qfVyS5
         zndMgxOi7NCPS9f/l1gGra+QkjWRX/o4+iNPXKkVJDcDsadw0eSfBQqiS5d6XFnnhQze
         xoEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796920939; x=1797525739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uy2l8VkYu4fwt7XRr/XH9fDtsrds6DuJuWPuJXfTePE=;
        b=JIQPFOD5RFkmJ/Qko7VXzZmdW0nyQLM7TSp6ncYN64c8zDohmqt7zRYwWFu63HF5Ny
         AoN0UwtsbIZAfRH6mqKLHU33cZkViM+YNcsD6gurISo5ipwAe9RRq2Q2YknAE32/LlZJ
         at7SGHkPjJOutUoLZmPHka+/dnUgENAwAaRKaiiOCoxnmQFAUZXezxlQo0XsH8G/h2Mc
         ZdQs3K2CgfaGj/HRP/ibUC9EEJ/DM1W9fu5SAjYWNBvqsBFuiWrSj6ixIUsz4yZSrJx/
         7JNcDKY1cYYgwT9Dr/Dghexk+rNUqb/uXmo/rK/YeZTnH760KO52Ma8RDCmwGn7ZsQ2K
         2fdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920939; x=1797525739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2l8VkYu4fwt7XRr/XH9fDtsrds6DuJuWPuJXfTePE=;
        b=PhWt1csmhPdz207ju/hAY7fnMY4vK6yoB4vM1fDxpB0v32I5hha9wVsTmlgG/Eo/TM
         xy8E4TAEgHLbSI/ZihFCbPUOkATM+q8DqdHghUyMbfQeWLBwgB9PGoNNNpnNiunNh5Dx
         K+35CSGrjuM3sVFerSnLN/yqDgQg1kl/rqVLRZDgYXF5zH8vLncMHAtrDd5UOTyPjej4
         92d7BspUwlLH8kf2em45BhQBIkzLnqVLLMbBcCbfDvBlHiuLVs3tmU6UVFllWvXL6pBX
         9kSwfqBsUQbXpTBNh/vrMzujPWvWdnpfVGR6PN1uJAvU9Y/TPvUkdw7AlezEBPOZZTs9
         +qew==
X-Forwarded-Encrypted: i=1; AL+hErG078zDQp2EV7MI3ke1s598JeDsqXkGSt9cc+OJWbiHGJZJpbtcAs7zTl8nNexY3f18sErVRxw9k1KRLyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgK9szTBl4T0i4/w7A672IIElm/afkSTamLCbMCbZTXJcj4Qfa
	MnUcRpxEMidEKBU9ANWKZkRD1dy8ag4797iw/KFdT7172LzQkzZgRujnibPmDUTXcvZWG4jKNi1
	3PUsnjDpV0gLA3gACb+Intx2qCsxd++nrntyFj/CE2ywyLNFepALfb+sSOD5LYW9ALb7WJzluFT
	oAbxrWI/HicmSenpgbBH5QPJK8S4+061Ds3kQP5RdI
X-Gm-Gg: AZFdTZcUOzM+wq97rmLiEWABiqxfuYaahhN/AIQxY1utjd4bW77Db/usUdfpDkxHhMC
	Z1jt5GhLi4v7Fka1CHhFea12107T7kkyX4vaUUrSJRQBAyXGYcw9i5WvFZ97sr+5wr9dAXsszT5
	dx9q9tVbv1yzwJu/+hLIC6yF5L3RuB1HtRtFghrZeSfxtjU6ZV7JDEmOkG
X-Received: by 2002:a05:6122:17a7:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f05328ae37mr4055268e0c.11.1796920938498;
        Thu, 10 Dec 2026 08:42:18 -0800 (PST)
X-Received: by 2002:a05:6122:17a7:b0:5f0:42e1:d0b3 with SMTP id
 71dfb90a1353d-5f05328ae37mr4055211e0c.11.1796920937806; Thu, 10 Dec 2026
 08:42:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <13d982ce42116f876f01a77bae7f02d3800f08fc.camel@linux.intel.com>
 <avqYbuJPHo4zLDOd@three-body> <CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com>
 <879c23213859f24b12a23530d6ae849bbe504b6b.camel@linux.intel.com>
 <avxDmPs4rs39NC9O@three-body> <avxGoEVvohbK0nUS@three-body>
 <CAE4VaGD2idBi35zDQWCY2ybB0spz+tKEX5=59O5U5tBbjGuYAw@mail.gmail.com>
 <av2tdXOhCjMgLHsq@chenyu-dev> <CAE4VaGBf__ktY48MbL3FkG4TvQaAQDUdhRKphjivPuou_MmhRA@mail.gmail.com>
In-Reply-To: <CAE4VaGBf__ktY48MbL3FkG4TvQaAQDUdhRKphjivPuou_MmhRA@mail.gmail.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Thu, 10 Dec 2026 17:42:05 +0100
X-Gm-Features: Aa3M54qlC78eBgYsLD_ksZkr35zkE1vvf1rOa3RIQZhNhOyEaDDLxuhOj9F1zbE
Message-ID: <CAE4VaGBTfpHyZcFoL=2SvFf9-9tRxqkKUv4zJT_ae-f_SgxkXQ@mail.gmail.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
To: Chen Yu <yu.c.chen@intel.com>
Cc: Chen Yu <chen.yu@linux.dev>, Tim Chen <tim.c.chen@linux.intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, Madadi Vineeth Reddy <vineethr@linux.ibm.com>, 
	Hillf Danton <hdanton@sina.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, 
	Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, 
	Vern Hao <haoxing990@gmail.com>, Len Brown <len.brown@intel.com>, 
	Aubrey Li <aubrey.li@intel.com>, Zhao Liu <zhao1.liu@intel.com>, 
	Chen Yu <yu.chen.surf@gmail.com>, Aaron Lu <ziqianlu@bytedance.com>, 
	Tim Chen <tim.c.chen@intel.com>, Josh Don <joshdon@google.com>, 
	Gavin Guo <gavinguo@igalia.com>, Qais Yousef <qyousef@layalina.io>, 
	Libo Chen <libchen@purestorage.com>, linux-kernel@vger.kernel.org, 
	"Luck, Tony" <tony.luck@intel.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Philip Auld <pauld@redhat.com>, Joe Mario <jmario@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tim, Chen Yu,

Picking this thread back up after the Thanksgiving break: it went quiet
right when the results had converged, so I wanted to check for updates.

Recapping where we landed in November: with Fix 1 (RSS as an upper-bound
gate while no footprint estimate exists) and Fix 2 (within-sweep
accumulation of task_numa_fault() pages) applied together, both reported
regressions are eliminated: NAS MG D 1x64 went from +58% to +0.3%, and
MG C 1x4 from +28% to -0.2%. The VM reproducer, the workload that benefits
from packing, keeps its win at aggr_tolerance=3D4.

From my side nothing is blocking: I am happy to re-test a posted revision
promptly. If it helps move things forward, the remaining refinements
(hysteresis on the grant/withdraw decision, decoupling aggr_tolerance from
the RSS bound, the rss_bound boot race) could also land as follow-ups.

Is anything still missing to post the two fixes as a series? The one
design question that was open when the thread stopped was Peter's take on
using RSS as a permit-side bound.

Thanks,
Jirka

On Wed, Nov 18, 2026 at 4:50=E2=80=AFPM Jirka Hladky <jhladky@redhat.com> w=
rote:
>
> Hi Phil, Chen Yu,
>
> Phil, on your question: the VM results were in my mail, but they may
> have been cut in the quoting. The short version: the patched kernel
> at the default tolerance loses the VM's 20 percent packing win
> (22.47 s vs 21.81 s with CAS off), and gets it back at
> aggr_tolerance=3D4 (17.70 s). That is the one regression the patches
> introduce, and it was the known cost of the RSS bound. The refusal
> is also not permanent: the RSS check only governs until the first
> address-space sweep completes (~16 s for this VM), after which the
> fault-based estimate takes over and grouping can start again, which
> I traced on a long-running variant of the VM test. So the worst
> case for a workload that genuinely should aggregate is a bounded
> startup delay, not a permanent behavior change.
>
> On safety elsewhere: with CAS off, the patched kernel matches stock
> on everything we ran (NAS MG D 26.38 vs 26.45 s, MG C 9.38 vs
> 9.34 s, VM 21.81 vs 22.12 s, all n=3D5 medians and within noise), so
> the patches are inert when the feature is off. With CAS on, the
> behavioral change is confined to processes whose RSS exceeds the
> LLC (they no longer aggregate) and to the estimate dynamics near
> the threshold; processes with a small RSS aggregate exactly as
> before.
>
> Chen Yu, on your questions:
>
> > Actually what I mean was if the RSS (not footprint accumulation
> > during numa page fault) is used as the last resort if the
> > footprint is 0, will this change fix the issue anyway? I guess
> > the answer is yes, because you mentioned that the major fix is
> > from the RSS gating.
>
> Yes, confirmed with numbers. That is exactly the configuration I
> tested (Tim's second patch falls back to the RSS when the history
> is 0). NAS runtimes, n=3D5 medians:
>
>   workload      stock OFF  stock ON   patched OFF  patched ON
>   NAS MG D 1x64  26.45 s    41.78 s    26.38 s      26.47 s
>   NAS MG C 1x4    9.34 s    11.99 s     9.38 s       9.36 s
>
> The gate refuses within ~0.1 s of the allocation phase, so the
> CAS-on runtime matches the CAS-off runtime on the patched kernel.
> The RSS fallback alone eliminates the reported regressions; your
> sketch's accumulation is what makes the decision correct
> afterward, not what stops the damage.
>
> > The test code is a single process with several threads just doing
> > a while(1) loop, without waking up each other. First, bind all
> > threads to LLC0 (socket0), then release their CPU affinity, and
> > watch how they are spread to LLC1.
>
> I replicated your test on our 288-CPU box (64 spinning threads,
> bound to LLC0, affinity released, placement sampled at 10 Hz).
> With CAS off, the mean interval between threads reaching LLC1 is
> 1.59 s, against your model's 1.44 s for this CPU count: within 10
> percent, so the model holds. It also matches the re-spread rate I
> measured on the MG workload (~2 s per thread in the main window),
> which supports your reading of my trace: the wake placement is
> expected wake_affine behavior, and the load balancer's pace is the
> rate limiter. My "wake placement plus conservative balancing"
> should really read "conservative balancing, with wake placement
> doing what it always does".
>
> For completeness, I also ran it with CAS on: only 5 of 64 threads
> reached LLC1 in 240 s. The spinning threads form a cache group
> with a zero footprint (they never fault), so the group holds them
> on LLC0.
>
> On the numa_group idea: one caution from our two workloads. Both
> qemu (which benefits from packing) and NAS MG (which loses 58%)
> are single processes whose threads share one mm, so group or mm
> membership alone does not separate them; what separates them is
> the hot-set-to-LLC ratio. So I agree the sharing signal is the
> right thing to look for, but it likely has to come from userspace
> via prctl, or from a signal that tracks the actual sharing
> fraction, rather than from grouping alone.
