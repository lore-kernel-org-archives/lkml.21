Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028285;
	b=NYrXG4evpmygdgrVAIQFRG0yQRWc0DNCrDC2V+k8RagUixhmHrBg9jiSckSKdY5oVebu
	 BVrDiBaUvzi8TtM6HA1un4aY/DYU2adHl6ENO+zMtP8QjNQOVcxycmm03iCNF4HUHV1pt
	 Y316lKWy9UzyJwq0gciIGR+DWXX9VEPLNnPcADmZsm/HzcJTdIqLrbNu08GzDbA3RWEJ3
	 Zp+/Mt6Oo2jyzq5qrzgthK+R14phkUcnIxt+6OjhUz54z7P1IxFW7c4zJZ4a4DUebNqc0
	 47h9UXOloIB6cxMP9RUsbMW+gRGeQsan6jzsLHi3eAdXqCOq/88q5NOPvvaqc5bLJZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028285;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ttS+AF9JPXdl+U/1ngPfIoO9vxlmZqSjhpa0oWRN1WI=;
	b=TqqHmEagrKdlEQSaJaST13LC38SSLtAIQVEh9sUgI+2XCXDUMwIValtNFVBa0uNa7J7+
	 t5TVLbExXpZR9xAI7EdrwAcLFshgDUTRxRaC8ypi7PNjfYi/3ZsKvna+ceqATnVsyFyjT
	 SSuUHfi8rpPFmZWKaOzE/1LxD36NfCtXCdjpGGCk9ed1GHMj5C9mhSawpXZJaFrPuNedv
	 btNXXEgFFG3/u/80a1SFJRvMZ6C/dtZWNTfy6o2ESOjH2lHOCo2y6qU0XeF1tcT03c8lz
	 lhAlXxdd8YkoHBD/VKyoa+jZOwlDFUe4mG3cxcn3YIKvv0R2xEtt6Z4LPLmRqBTAW4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MCTygxo4;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFBB606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MCTygxo4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797028284; x=1828564284;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=ttS+AF9JPXdl+U/1ngPfIoO9vxlmZqSjhpa0oWRN1WI=;
  b=MCTygxo4DsfqbErkKivrm5tOFTAMHefNpvhOZ9C21lj6gDGnXYfNfwEm
   XnvCSKeHIxZyqiJcPSqx19h6ML0nC/9MOBJTa6+4Eo9lBwxPKFlcHzBy+
   6iLxpDywwhE4TTHofc3EMM0nMMJavFzN/upWgv0Qp2uv/kML0HRmjrFSC
   s6Udgi2NUBTNTzJuA1OYuZW+XeM+cc6uZVu/ynkWEAZzJQ+20kROrvJYA
   JXKQU+uurkiGGb4w8kwtLusODGWmyfPkL52ibg3PGL1TMcqff02QMKuhu
   b2kUwRtoOMa+dx1zk4O7OE209C6PQDmH/AccL8w4wDg2fBWs+o56XiBlc
   Q==;
X-CSE-ConnectionGUID: +KqjkIl/RWuNIqDzT9UfAg==
X-CSE-MsgGUID: ZT6TUzfUTiCR0VP1SqV4aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6075892"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6075892"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:31:24 -0800
X-CSE-ConnectionGUID: lirxGbFQRzWJUYm5tIhJQQ==
X-CSE-MsgGUID: 2mt4C4omRtmjqKUa2GJXPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15745639"
Received: from schen9-mobl4.amr.corp.intel.com (HELO [10.125.109.142]) ([10.125.109.142])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:31:24 -0800
Message-ID: <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor
 until the second NUMA sweep
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Jirka Hladky <jhladky@redhat.com>, Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak
 <kprateek.nayak@amd.com>, Juri Lelli	 <juri.lelli@redhat.com>, Dietmar
 Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
 Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,  Valentin
 Schneider	 <vschneid@redhat.com>, linux-kernel@vger.kernel.org, Hang
 Zhengyang	 <hang.zhengyang1010@gmail.com>, Jemmy Wong
 <jemmywong512@gmail.com>, Phil Auld	 <pauld@redhat.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>
Date: Fri, 11 Dec 2026 14:31:23 -0800
In-Reply-To: <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
References: <cover.1796981894.git.yu.c.chen@intel.com>
		 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
	 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.1 (3.58.1-1.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 19:32 +0100, Jirka Hladky wrote:
> Hi Chen Yu,
>=20
> On Fri, Dec 11, 2026 at 6:19=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wro=
te:
> >=20
> > From: Tim Chen <tim.c.chen@linux.intel.com>
> >=20
> > Problem Statement:
> > Jirka Hladky reported that NAS MG Class D ran 65% slower with
> > Cache-Aware Scheduling on a two-socket Sierra Forest system.
> > Proposal:
> > Use RSS if the NUMA-fault-based footprint is unavailable, because
> > RSS reacts much faster to the workload's memory footprint.
>=20
> While checking this series we found that the RSS floor also closes a
> PowerPC hole that may be worth stating explicitly, because on POWER9
> the current code aggregates workloads that the "disabled on PowerPC
> for now" comment in kernel/sched/topology.c says it should not:
>=20
>     /*
>      * Note: get_effective_llc_bytes() returns 0 on PowerPC.
>      * thus cache aware scheduling is disabled on PowerPC for
>      * now. PowerPC does not use the generic cacheinfo framework --
>      * it has its own cacheinfo with a separate struct cache hierarchy
>      * and does not populates the per-CPU struct cpu_cacheinfo array
>      * that get_cpu_cacheinfo_llc() reads.
>      */
>=20

Perhaps we should add an explicit check for cache size to be 0 in
exceed_llc_capacity() to actually do what the comment says.

Shrikanth is working on patch series to allow Power PC to properly
report LLC size in cache info.  So this issue should be gone after
that series landed.
See: https://lore.kernel.org/all/20261209141544.388107-1-sshegde@linux.ibm.=
com/

Tim

> The setup: IBM ic922, 2-socket POWER9, SMT4, RHEL 9 development kernel
> with the CAS series backported (the code paths in question match v7.2
> through current mainline).
>=20
> stress-ng sem regresses 29% on this machine, starting at the build
> whose only kernel change is CONFIG_SCHED_CACHE=3Dy. Turning CAS off via
> /sys/kernel/debug/sched/llc_balancing/enabled on the same boot recovers
> it fully. Reproducer:
>=20
>   stress-ng --sem 16 --verbose --oomable --metrics-brief --no-rand-seed -=
t 23
>=20
>   34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
>=20
> The runs aggregate all sem processes onto node 0 and about half the
> physical cores, so with SMT4 the processes end up sharing cores.
>=20
> > +static unsigned long sched_cache_early_rss(struct task_struct *p)
> > +{
> > + struct mm_struct *mm =3D p->mm;
> > +
> > + /*
> > + * The RSS is only used until the NUMA balancing footprint can be
> > + * trusted. ...
> > + */
> > + if (!mm || READ_ONCE(mm->numa_scan_seq) >=3D 2)
> > + return 0;
>=20
> The reason the current code fails open on PowerPC: llc_bytes stays 0
> because PowerPC does not use the generic cacheinfo framework, and a
> zero llc_bytes does not by itself disable anything. The capacity check
> is
>=20
>   llc_bytes * scale < footprint * PAGE_SIZE
>=20
> and with llc_bytes =3D=3D 0 it is true (aggregation refused) whenever the
> footprint is nonzero, but false (aggregation allowed) when the
> footprint is zero. A task that never takes NUMA faults never
> accumulates a footprint, so for it the comparison is 0 < 0 and
> aggregation goes ahead; stress-ng sem is such a workload during the
> runs. The same fail-open shape exists on x86 for zero-fault tasks,
> PowerPC just makes the zero-estimate window permanent, and SMT4 makes
> the damage large.
>=20
> With the RSS floor in exceed_llc_capacity() every resident process
> presents a positive footprint against the zero-sized LLC, aggregation
> is refused, and CAS becomes effectively off on PowerPC, which happens
> to match the "for now" intent. Two questions:
>=20
> 1. Is effective-off the desired end state for POWER until PowerPC
>    fills in the generic cacheinfo LLC data? If so, would it be worth
>    making it explicit in the capacity check (an "if (!llc) return
>    true" would document it and also cover the residual case of a
>    zero-footprint, already-scanned mm where the floor has expired),
>    or in the documentation?
>=20
> 2. Would POWER9 numbers for this series be useful? We have ic922 in
>    the lab and can report test results alongside the x86 testing we
>    are doing.
>=20
> [1] https://lore.kernel.org/lkml/cover.1796981894.git.yu.c.chen@intel.com=
/
> [2] https://lore.kernel.org/all/CAE4VaGAZavgRWDf=3Dukaj_EJvOO52hTpAYKPe1J=
EtUE3E2q0y0w@mail.gmail.com/T/#u
>=20
> Jirka Hladky
> Red Hat
