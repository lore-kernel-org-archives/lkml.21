Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925655;
	b=QEMt1l1aVJW+ltpSKUF+T12V5CnmRYAa3bbe47erBJ1vIESqVwlEAQNdZ/yiN95Eqyjh
	 dvtEQSWWDKK7BaIrma4zlpElQG2vVtIjOrLi+f4DI/qrATRsfXpUq4HPH1YWeyaJNuAcb
	 PdHBWP4NRrPBmQ97eDxQdXFmkMBmTltT9hmu3qdh4iJf3OK17C9RwGb9WGjG4YyAGFOqE
	 mDRq0EewXW1VEqHGJoy1hCA5vhNBwxV3ndyR6014Fqma7kBO+ou9x4dSTGlduk3S3lxkL
	 a5/Rz4IJSANdOyCVw4eSgvhxtKXwSl5kTfVIIIcB7xEcYGI0VAtMvQuIGdR5mTnIGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=AscwBvsOzB80Uv5IWus0zG2674kIwNp+jXYBGDsxI2s=;
	b=qdOulYJpYglToYARsgW0MBVtnFJBuxILXZNT0NlD6qQevuFUA5jt2PjoCG39DfGjbNsM
	 HJlA1xr8Li7gqhZwwKlY6FHh75qLSfOTwWHUTNnKs+fA02jvhNOgW6uAkbp+/hj+329d/
	 cBQGDYrpnPMsZOedqlXDS1GVvMqp/IeXubhHNWNgbH4xyXfLg67BdZLqKBzLXaRF7ae0G
	 1acoXE/bXOfoiypdp2H6UidNhsjfCUSTeiizRnNGC1J/bZe0n0kl+3dKc/I2tAhdn63ZG
	 N/sTnVInEzlZ1W4KB/N8fyQ4lfVcqwNxSnPI9uY5fVSNA2xzNOWBbkAa5/P1a5TRUWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJFz0+qX;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265FA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJFz0+qX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796925656; x=1828461656;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=AscwBvsOzB80Uv5IWus0zG2674kIwNp+jXYBGDsxI2s=;
  b=LJFz0+qX3qEFXcpKby6jIIQwjSuSvjWWJAOdEVttw0g86FJbaPAHxDjT
   McWmwTNbwodBQ+UzvlCBpI5Ry75/PT/TpMkO4jFmyY+e1A4IWG74+mkdQ
   202otC1hI4KxvaG14yLcOAcTOLj1P5Yq1IezYZRj+WLxYYzE8RKPlVRmf
   RvyvLrMuzywC8Y2RSEeHb9UN17GHpgCtFE3RP4Ej7YCqc2bqN4kgbPllT
   n8KvLJAvWVHFC6yUZ9b50ttziIRqYHgsL89nRsbol9iQiNwBarnkO+kpy
   SJF+wK68xyzSigspI8gqXib/EfzVSvhmHyUL+PmFh+cBI98YLrRYMlddl
   A==;
X-CSE-ConnectionGUID: 3dG2n7L5Scivtav0f9CP4A==
X-CSE-MsgGUID: Vy0lYDeAR3eCox08UzLuKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912275"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5912275"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:00:54 -0800
X-CSE-ConnectionGUID: rK9uYTvrTva6XB+2Xu1tXA==
X-CSE-MsgGUID: zMW2gDYbS5+bYL7wyT5Acg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15544411"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:00:52 -0800
Message-ID: <7179817428fb6bb18878601ac9c6d51c1bbfc7d4.camel@linux.intel.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Jirka Hladky <jhladky@redhat.com>, Chen Yu <yu.c.chen@intel.com>
Cc: Chen Yu <chen.yu@linux.dev>, Peter Zijlstra <peterz@infradead.org>, Ingo
 Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Vincent Guittot	 <vincent.guittot@linaro.org>, Juri Lelli
 <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall	 <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, Valentin Schneider	 <vschneid@redhat.com>, Madadi
 Vineeth Reddy <vineethr@linux.ibm.com>, Hillf Danton <hdanton@sina.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Jianyong Wu	
 <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, Tingyin Duan	
 <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, Vern Hao	
 <haoxing990@gmail.com>, Len Brown <len.brown@intel.com>, Aubrey Li	
 <aubrey.li@intel.com>, Zhao Liu <zhao1.liu@intel.com>, Chen Yu	
 <yu.chen.surf@gmail.com>, Aaron Lu <ziqianlu@bytedance.com>, Tim Chen	
 <tim.c.chen@intel.com>, Josh Don <joshdon@google.com>, Gavin Guo	
 <gavinguo@igalia.com>, Qais Yousef <qyousef@layalina.io>, Libo Chen	
 <libchen@purestorage.com>, linux-kernel@vger.kernel.org, "Luck, Tony"	
 <tony.luck@intel.com>, Reinette Chatre <reinette.chatre@intel.com>, Philip
 Auld	 <pauld@redhat.com>, Joe Mario <jmario@redhat.com>
Date: Thu, 10 Dec 2026 10:00:52 -0800
In-Reply-To: <CAE4VaGBTfpHyZcFoL=2SvFf9-9tRxqkKUv4zJT_ae-f_SgxkXQ@mail.gmail.com>
References: <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
	 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
	 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
	 <13d982ce42116f876f01a77bae7f02d3800f08fc.camel@linux.intel.com>
	 <avqYbuJPHo4zLDOd@three-body>
	 <CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com>
	 <879c23213859f24b12a23530d6ae849bbe504b6b.camel@linux.intel.com>
	 <avxDmPs4rs39NC9O@three-body> <avxGoEVvohbK0nUS@three-body>
	 <CAE4VaGD2idBi35zDQWCY2ybB0spz+tKEX5=59O5U5tBbjGuYAw@mail.gmail.com>
	 <av2tdXOhCjMgLHsq@chenyu-dev>
	 <CAE4VaGBf__ktY48MbL3FkG4TvQaAQDUdhRKphjivPuou_MmhRA@mail.gmail.com>
	 <CAE4VaGBTfpHyZcFoL=2SvFf9-9tRxqkKUv4zJT_ae-f_SgxkXQ@mail.gmail.com>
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

On Thu, 2026-12-10 at 17:42 +0100, Jirka Hladky wrote:
> Hi Tim, Chen Yu,
>=20
> Picking this thread back up after the Thanksgiving break: it went quiet
> right when the results had converged, so I wanted to check for updates.
>=20
> Recapping where we landed in November: with Fix 1 (RSS as an upper-bound
> gate while no footprint estimate exists) and Fix 2 (within-sweep
> accumulation of task_numa_fault() pages) applied together, both reported
> regressions are eliminated: NAS MG D 1x64 went from +58% to +0.3%, and
> MG C 1x4 from +28% to -0.2%. The VM reproducer, the workload that benefit=
s
> from packing, keeps its win at aggr_tolerance=3D4.
>=20
> From my side nothing is blocking: I am happy to re-test a posted revision
> promptly. If it helps move things forward, the remaining refinements
> (hysteresis on the grant/withdraw decision, decoupling aggr_tolerance fro=
m
> the RSS bound, the rss_bound boot race) could also land as follow-ups.
>=20
> Is anything still missing to post the two fixes as a series? The one
> design question that was open when the thread stopped was Peter's take on
> using RSS as a permit-side bound.

We're working on a cleaned up version of the patches.  Will be grouping thi=
s
fix along with other fixes for footprint estimation in a series.

Will cc you when we post the series.

Tim

>=20
> Thanks,
> Jirka
>=20
> On Wed, Nov 18, 2026 at 4:50=E2=80=AFPM Jirka Hladky <jhladky@redhat.com>=
 wrote:
> >=20
> > Hi Phil, Chen Yu,
> >=20
> > Phil, on your question: the VM results were in my mail, but they may
> > have been cut in the quoting. The short version: the patched kernel
> > at the default tolerance loses the VM's 20 percent packing win
> > (22.47 s vs 21.81 s with CAS off), and gets it back at
> > aggr_tolerance=3D4 (17.70 s). That is the one regression the patches
> > introduce, and it was the known cost of the RSS bound. The refusal
> > is also not permanent: the RSS check only governs until the first
> > address-space sweep completes (~16 s for this VM), after which the
> > fault-based estimate takes over and grouping can start again, which
> > I traced on a long-running variant of the VM test. So the worst
> > case for a workload that genuinely should aggregate is a bounded
> > startup delay, not a permanent behavior change.
> >=20
> > On safety elsewhere: with CAS off, the patched kernel matches stock
> > on everything we ran (NAS MG D 26.38 vs 26.45 s, MG C 9.38 vs
> > 9.34 s, VM 21.81 vs 22.12 s, all n=3D5 medians and within noise), so
> > the patches are inert when the feature is off. With CAS on, the
> > behavioral change is confined to processes whose RSS exceeds the
> > LLC (they no longer aggregate) and to the estimate dynamics near
> > the threshold; processes with a small RSS aggregate exactly as
> > before.
> >=20
> > Chen Yu, on your questions:
> >=20
> > > Actually what I mean was if the RSS (not footprint accumulation
> > > during numa page fault) is used as the last resort if the
> > > footprint is 0, will this change fix the issue anyway? I guess
> > > the answer is yes, because you mentioned that the major fix is
> > > from the RSS gating.
> >=20
> > Yes, confirmed with numbers. That is exactly the configuration I
> > tested (Tim's second patch falls back to the RSS when the history
> > is 0). NAS runtimes, n=3D5 medians:
> >=20
> >   workload      stock OFF  stock ON   patched OFF  patched ON
> >   NAS MG D 1x64  26.45 s    41.78 s    26.38 s      26.47 s
> >   NAS MG C 1x4    9.34 s    11.99 s     9.38 s       9.36 s
> >=20
> > The gate refuses within ~0.1 s of the allocation phase, so the
> > CAS-on runtime matches the CAS-off runtime on the patched kernel.
> > The RSS fallback alone eliminates the reported regressions; your
> > sketch's accumulation is what makes the decision correct
> > afterward, not what stops the damage.
> >=20
> > > The test code is a single process with several threads just doing
> > > a while(1) loop, without waking up each other. First, bind all
> > > threads to LLC0 (socket0), then release their CPU affinity, and
> > > watch how they are spread to LLC1.
> >=20
> > I replicated your test on our 288-CPU box (64 spinning threads,
> > bound to LLC0, affinity released, placement sampled at 10 Hz).
> > With CAS off, the mean interval between threads reaching LLC1 is
> > 1.59 s, against your model's 1.44 s for this CPU count: within 10
> > percent, so the model holds. It also matches the re-spread rate I
> > measured on the MG workload (~2 s per thread in the main window),
> > which supports your reading of my trace: the wake placement is
> > expected wake_affine behavior, and the load balancer's pace is the
> > rate limiter. My "wake placement plus conservative balancing"
> > should really read "conservative balancing, with wake placement
> > doing what it always does".
> >=20
> > For completeness, I also ran it with CAS on: only 5 of 64 threads
> > reached LLC1 in 240 s. The spinning threads form a cache group
> > with a zero footprint (they never fault), so the group holds them
> > on LLC0.
> >=20
> > On the numa_group idea: one caution from our two workloads. Both
> > qemu (which benefits from packing) and NAS MG (which loses 58%)
> > are single processes whose threads share one mm, so group or mm
> > membership alone does not separate them; what separates them is
> > the hot-set-to-LLC ratio. So I agree the sharing signal is the
> > right thing to look for, but it likely has to come from userspace
> > via prctl, or from a signal that tracks the actual sharing
> > fraction, rather than from grouping alone.
