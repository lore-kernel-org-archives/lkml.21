Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013993;
	b=kanxA20hokbi8fIFq7OEGDvmDpKts+r1X+gNWHDY9R2U4KuXXr0abCwztdL3A2z+U5xe
	 GoWlr47fwXOAx2fKlTSzgwAy+I9zQAdFM9O/TruRwqUfICpTE4UzOowC/W0hNbFCLjRIb
	 h8sTNi5/Iz0DK6iPmW0K9WgXEdGFuKXea9H+BjMbFZnNPu9fWd1D2TMIivV+JOyjH072/
	 2h41ieaVRiUmb36WDhwYZemNDnTrmwu0qemDAgvezS3OLJZFBJy6lmTpGqsCggeZCDZgi
	 Q5ZouIcwuWl8SBnnbNY91FpRlta4dg0PsECe6LBdqE2dJZIss9azV5zNRuZzgXsXJ3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=5cWcgQNcTKHiiYnm2HlBWhVDv8Tq9G0Bf9XaefGIkrI=;
	b=J/c+3dCF58LWFTrC0D9ertCVKXoJDV6HnBK8+n4uSG1mes9r3givTBGtbI30O4AAetrd
	 pETZDjinhyfzSZjRmMI71zLDk9Zd7BsFlLzj59Ui63jSoEGNKT8vE1oGTeX71iwYA/c7k
	 eX6KHRYVU+F8jbhKstQWWAZuPO+WTu8sD5BDQgZd6AecHSFKEJnxQlpPcpb1EBJ4KpZ5t
	 BGDr6D+IJuD1O0+99zDwnN/zXlWzU9+mMRlLuU81GXFUCgxuE49VHSIm8ai3k9UOZu2G8
	 j+6BEyvoYYQB+aL8fB0WMMPpPyDa3qOXP1aF21DBs7FrjHxqCEEl+9HYgROQciLxj4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UP7QAjlz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Mbg/Dh3V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C09606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C09606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UP7QAjlz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mbg/Dh3V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797013992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5cWcgQNcTKHiiYnm2HlBWhVDv8Tq9G0Bf9XaefGIkrI=;
	b=UP7QAjlz4KkJgNBpQ4DEC4jhZ39IBXFFnOwbg+nQytffRq4MW6kPw4qkSnLTaeddWFq3oZ
	ThCDzAQXWhjewxKpF1kLF1pfqjmGiIDBT5bQnDba4bntuxskfxukyPbZa2RAuH4YRNJbLI
	+C2g7vzVOVgKoah9BnuZDecCoKSaQKA=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-180-CnAfzeI3OAahGGLVLL543g-1; Fri, 11 Dec 2026 18:33:09 +0000
X-MC-Unique: CnAfzeI3OAahGGLVLL543g-1
X-Mimecast-MFC-AGG-ID: CnAfzeI3OAahGGLVLL543g_1797013989
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso1875165eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013988; cv=none;
        d=google.com; s=arc-20260327;
        b=rklCcAbZKU1wCZ3HyRZLjIyvxzx/Nkw2sgJKQlSRoJ8TXDK8vLdwUIqW35OJ7yPfJr
         Mbh9ICwrz2sf4QbD87R/T6kFL0EwIu9MDypT6EcEOXbCAD4s2V/NaRe1lEZ7xZRvlNtN
         FTKQ5SUdDHy1n/lvR6YAmYHPpSNXI5coPnUG2CB97QFQgadoKKGUWttE2PFsBxEPvXK8
         mAROOIH9cLJBpzKjxeh2h56Uw6EP4Tr4NWlQzcUTRn/8eWw506fWgKHdGojugFyyqyXG
         nv2N0z5xiwE9qmfAYc0BSS8ysUCFSBwXhzz4cIN0eiAiwswn/GC++IBsdeKesgsU3kh3
         x6LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5cWcgQNcTKHiiYnm2HlBWhVDv8Tq9G0Bf9XaefGIkrI=;
        fh=/79/+5i+Hqji1FDkDY7apzrhq9JAeBQRtd99ztUFkcw=;
        b=nGFmKkGp3y8suN88cneFgQaBb/eteuR4vDG9I8Hn7r07Rb4g+k9i875APohMrzBEO1
         V/cRs6Bvs9Ie2x4HelnlN1uNLrJ1Yxf0PPIn+0ALmIt6SipXWt84pdCZZxz4tuLGvLI7
         hTXD0zxsktFl803JXCRMBfnRcK/CfVXod5LfQWUDCv5nSkvutPX4GMhGUDkrrbaxFIHy
         x/ji7NmbmcAeu6jTGoXUdlwBz0amXyIr6HUgxyIBNNauePlH0a9s+/I1j2wGZKx0kbxu
         759ZHUQJaJqLqpRqTyeg5QZGy+aAVDRsZA+lI/JBygS9hcH5fOEY6n3pFWRc74J0WOmP
         ULJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797013988; x=1797618788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5cWcgQNcTKHiiYnm2HlBWhVDv8Tq9G0Bf9XaefGIkrI=;
        b=Mbg/Dh3VaenWjiH+N2wSsMqCVPAoJ46OP9UJxc3SPdYC4gk8GrBFOEgObysKWidGjV
         FkD/SL5b73f8sXRhGnC2P3BXEDU1fb7R5qnp6QN656x3lnJtq4yB3QFV4aUkMHl5t/4r
         43YsXq2oo24tnXjV6gez2Zn+Ub0tjtuHfZ+UeDi4GzOLWai3ELMSL4MeOv4KrC2QnyI2
         hslZQWQl/d4vcMuM/gk5dhdxrH1cnEe8QgMVF6x0apfguHX4eoK+o4KSITKLIooYPC53
         hlTfyBfuYk6QAhbMxZMDqie1gqntJ0rhoiKWs2X2o9qH8fVO/OH9jJCJ8z4Ku7Ac2BB5
         B/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013988; x=1797618788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5cWcgQNcTKHiiYnm2HlBWhVDv8Tq9G0Bf9XaefGIkrI=;
        b=Z3TYhyfIE2hAwAbHTHJeNVdKdozFPJU+YSvuYD6yEXXBZ7L/Phf9Edig8WQIY4rRU4
         IupIx9saRvo8pSM/wXysuUMP1vEYf3tF7n/If+BOmHP9lGaiaHUoTd+BwniU1weDohCj
         bCHsKjOdPtFWzyRMgWMNT2RY1Si0Yq8r9qtYXT7w2BTmKq6MRUW6SaBtnO1Eh62opqUt
         5Ie8uhvGABaQfK6gX9LfNKZF/OgZ9ElF4E1xjzcb8UsVP/gwTCEw7KnJWEP2JOZcFrJU
         cjJu8ncMcUEIj2H7NSzcllljau4s2oAsJNU3V0AfkKeem0C4LbuQHQN3q/Eh+sWbS1Gw
         eDsQ==
X-Forwarded-Encrypted: i=1; AL+hErESOiPCtqe4tX8CPXAgTbH0zaKWP0yt6EF+SQ7BhG4bu+gP8GCaYd0yeAPKc1lnCbBF7ALKMyEXqIP2dz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3p/bFIo4TieaDbuEJp41S1xe1sFJj/TSDqsWaVkpqc8E9HPSN
	cdSKAVNyqVry5u9RUqmKASQcd3hHE90nC0qef5SkH1zSNEKXW3rnUJJu9bacVr6wPK/9eIOeBSm
	VxNMqW+JoJFArisw83MbvmO1zE36kFnXHz3isw394c8HBAQ3Y93G6RB33pP7gL4OjLshbUNokns
	TVlo6T7pzx40XIjvPVP3UQKIxWDPwO0ara5l0dsuq9
X-Gm-Gg: AZFdTZeeMuGO82drM97sOJnxYC1X4xurGG4x/kcOLqyhsJ862nDKNivOjE41SCIltw0
	9jTmQqVsCwaGzqegcKVhMfbB8mHw96tq12lYCSu499MtpuPjx1k1kavfEXJGGzMjNoC/RAC5Bo4
	SOBdD5vnO3qTq8rjq3GdZQJ32S/GhWSVr0cFgMg7AMfUITUID5z8C4rEoK51geC6QvRAg=
X-Received: by 2002:a05:7300:862c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-389e35db5c1mr3013382eec.19.1797013988272;
        Fri, 11 Dec 2026 10:33:08 -0800 (PST)
X-Received: by 2002:a05:7300:862c:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-389e35db5c1mr3013350eec.19.1797013987592; Fri, 11 Dec 2026
 10:33:07 -0800 (PST)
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
In-Reply-To: <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 11 Dec 2026 19:32:52 +0100
X-Gm-Features: Aa3M54qL_Ah35HbhHkzEVB-lSZzSGC4890qWrHFr6GTscGpR_6TQHYHBbuTHFsQ
Message-ID: <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until
 the second NUMA sweep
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

On Fri, Dec 11, 2026 at 6:19=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wrote=
:
>
> From: Tim Chen <tim.c.chen@linux.intel.com>
>
> Problem Statement:
> Jirka Hladky reported that NAS MG Class D ran 65% slower with
> Cache-Aware Scheduling on a two-socket Sierra Forest system.
> Proposal:
> Use RSS if the NUMA-fault-based footprint is unavailable, because
> RSS reacts much faster to the workload's memory footprint.

While checking this series we found that the RSS floor also closes a
PowerPC hole that may be worth stating explicitly, because on POWER9
the current code aggregates workloads that the "disabled on PowerPC
for now" comment in kernel/sched/topology.c says it should not:

    /*
     * Note: get_effective_llc_bytes() returns 0 on PowerPC.
     * thus cache aware scheduling is disabled on PowerPC for
     * now. PowerPC does not use the generic cacheinfo framework --
     * it has its own cacheinfo with a separate struct cache hierarchy
     * and does not populates the per-CPU struct cpu_cacheinfo array
     * that get_cpu_cacheinfo_llc() reads.
     */

The setup: IBM ic922, 2-socket POWER9, SMT4, RHEL 9 development kernel
with the CAS series backported (the code paths in question match v7.2
through current mainline).

stress-ng sem regresses 29% on this machine, starting at the build
whose only kernel change is CONFIG_SCHED_CACHE=3Dy. Turning CAS off via
/sys/kernel/debug/sched/llc_balancing/enabled on the same boot recovers
it fully. Reproducer:

  stress-ng --sem 16 --verbose --oomable --metrics-brief --no-rand-seed -t =
23

  34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)

The runs aggregate all sem processes onto node 0 and about half the
physical cores, so with SMT4 the processes end up sharing cores.

> +static unsigned long sched_cache_early_rss(struct task_struct *p)
> +{
> + struct mm_struct *mm =3D p->mm;
> +
> + /*
> + * The RSS is only used until the NUMA balancing footprint can be
> + * trusted. ...
> + */
> + if (!mm || READ_ONCE(mm->numa_scan_seq) >=3D 2)
> + return 0;

The reason the current code fails open on PowerPC: llc_bytes stays 0
because PowerPC does not use the generic cacheinfo framework, and a
zero llc_bytes does not by itself disable anything. The capacity check
is

  llc_bytes * scale < footprint * PAGE_SIZE

and with llc_bytes =3D=3D 0 it is true (aggregation refused) whenever the
footprint is nonzero, but false (aggregation allowed) when the
footprint is zero. A task that never takes NUMA faults never
accumulates a footprint, so for it the comparison is 0 < 0 and
aggregation goes ahead; stress-ng sem is such a workload during the
runs. The same fail-open shape exists on x86 for zero-fault tasks,
PowerPC just makes the zero-estimate window permanent, and SMT4 makes
the damage large.

With the RSS floor in exceed_llc_capacity() every resident process
presents a positive footprint against the zero-sized LLC, aggregation
is refused, and CAS becomes effectively off on PowerPC, which happens
to match the "for now" intent. Two questions:

1. Is effective-off the desired end state for POWER until PowerPC
   fills in the generic cacheinfo LLC data? If so, would it be worth
   making it explicit in the capacity check (an "if (!llc) return
   true" would document it and also cover the residual case of a
   zero-footprint, already-scanned mm where the floor has expired),
   or in the documentation?

2. Would POWER9 numbers for this series be useful? We have ic922 in
   the lab and can report test results alongside the x86 testing we
   are doing.

[1] https://lore.kernel.org/lkml/cover.1796981894.git.yu.c.chen@intel.com/
[2] https://lore.kernel.org/all/CAE4VaGAZavgRWDf=3Dukaj_EJvOO52hTpAYKPe1JEt=
UE3E2q0y0w@mail.gmail.com/T/#u

Jirka Hladky
Red Hat
