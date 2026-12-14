Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288927;
	b=I4JPghmT5zTvG/tu8Imr25d5SPh6XBc08xHYicAUum5Re5Ewjq0r0zHIb+fKFxdpIFYi
	 Cb4heFz/jo7nmPMN7yugGMGElGIreCzGtvB949UHFHSaeeb/hLYoyGo8HNzoNN4XJfSwN
	 vVji6UQya9k4+KG4tcOmaNxMkhQ3vTqIbsSkRbQt0UBGBI/TbtdYCRxhl0ik/EugU9tv2
	 pCymRqZ6Upc1KajeYoiItAeXunhwMGKgozO/rAapFLJv0D9RD1qowlk50w57yywyQiqpd
	 GiuKjStHwBpfCilSN0hzBpDiniQsIqFtfsoWsn4tGW2spCDfFOeG/tiEw5q1OAuqmsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
	b=hZAmMvUC6jWDLzmMqbhkTh6cIdMde7uNVf2RO5aQ5MYXBF4f+XqXM4HQrytLdo+yJIsF
	 /BOlR6Mz/ByCznMiux5+2Ev4sxyKulptV60TsC+FHQvUfX+qvmoDS7liDJQgdEl0F+ge4
	 id2dKwl864o3rc4CTJP2NJqtPYRtk3SalP9N2xWJ3WRcRAIVZTtISZUrqFFJLztUfJPhH
	 sE3L68+bPlfT4eW2HSjwhUqfjxTkuLo7Lx+2KBo5w1E31mPYI6J8tjirCf3G9ib3xdRUz
	 HSfBo4OSLjilCOmGU2DZa+cmxPWuVj1WaZmcJOisEIiuwrJXiOUPJb8XeLmbxSjTA4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=nQbwoESh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54044606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54044606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=nQbwoESh
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-943e8d35f74so14861085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:55:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288926; cv=none;
        d=google.com; s=arc-20260327;
        b=lwkr/KD74xG2/UGTicR0JnW8+R7fZ5ipJwcKmywVRS2rgtp1G2wAHTjuE4ERh8pqNV
         +mzCEDF17LCnEY3JNBl/CxuxT8dqRrj08vOmIa2b7JzNtQTyVdzpAJUz800NY7/IDg6P
         7ByY6va40q/9NrYHTycKqw2asKiHLQA1N04rpAWQjVOh9NvDabCS/qbkPgmS7XlO9SYd
         DKeWbjrY5JJWAXsTYWW6H0BH3sDfNE1ysIjBXGnQmtwd0sMY/J6vND+5anF/hAiYBNPA
         XfXhv3sqWwuax3G15MT1BTEm6WkTZXkdYANiqM7LusbxfzVqTT4b1fKqPlk/BKFqtdO7
         zC5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        fh=tA75lepwCCRl18rL/Xjtlrj7g4Iivej6glSoYeyewMs=;
        b=FTsjptE5hNjqKi18fhxf9Pit8Fij6EKpn9SkoVt5anpbSDVzftD95agQJS9vHauhtf
         2qEuYzXBKl90f/gWwev3tmnur/ihkWSEyS6ABH04bcQeLe1Lx5KSUoppP8wLy2jW6LA4
         FhuiikzrmbOwrJ14eWA/qE6rd6YrAB8jE3Qz91SD3FLtr2bKsx0R2ihSKGX/aRn7dJDj
         +3vaw3oRturs35fKvAICPkny3hNNbD8r9hEjYxG6j87cp83CMfd7HDr/xpVwNSu0VTT7
         zLnUYKzJ6EiuwkiqBzZmE1ICULpqzDoM5WqfIeqypi8M+T53cdF/GbECXfKwpkNe+UcL
         hMUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797288926; x=1797893726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=nQbwoESh3E2F5wrB55ZzlE53j6BAdQ8Kxyqzw74NfF2fxTGtCQ8IA7nUz4+2wZQwYl
         mMWaUqxl0lir9tLY+LALSeV8gIoUZDRjpWT76IWync0ZMFq5ElGo4JvuFVZI7SVceKMd
         T8T2v4k0Yh3fmZ9KWTAMSthdBUrVIUiOYWOTIxo4e0fqmZK860Os5Vg5WmoITuP5IdKr
         51lOqdTiok++KSYkgF0FPuuT7XP2RCTHV4ir7O1VZHqM7V3DGxJiOFhRMQnpg0uwOcz3
         q6a30l8B5zP67pHyDNIeMvMVEhBx6JSIOU3X8+w/VOkm4QS9bQbeujcKnkvFHbd9g4F4
         XFPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288926; x=1797893726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=oOwuVaf1ovJHFM1zx3UPeWIvwBcf1Fejih51SiBiOpa0RgM/EefWMUKxt79iP4NzZ9
         2PXdbLpbzT884Q2g0aGAdAsSfzervFAKO9jzgwfkBNNmeavVOmAA2WGOGSqFfqfRtoLZ
         otxFBf+dXM15KgWUiE3IcmOCC/yAee/rE97E8JKcE7GNQjdQcmAlgZmrGVFVx8HWS3yY
         IEwKET7PARBrHO5gzuMfF+iFI8F07kj1tiEbz7+ONC86YHC5wesefFjJoBTzRKvu2cNI
         CElnKI1rKw4/TAswcuT7CPHjlI1lcD2LaJ1BcmnY0xdfI8v9CQLbQWP8tyW4IqEjcYfl
         yRUw==
X-Forwarded-Encrypted: i=1; AL+hErEGPbyU6lfzxCmultDmjpdYhHGsuiEZ0NENHCbq5qpzqOGpIGpZ85T4jTCNk3KR9ND0ZuCJlmVu+zSC4K4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAdsDoj/qnDbWsFC8juNFvBwDxtU0U74Au/4kyl5NWdB/zwP88
	dlwdqaOWllZ78vped8voF1PzTNBZ28oH+vENMPVFm9iwMQSh4378zgWa2clD+2cdn1lJAKbWPLt
	xIfBntNZZSG10ISRIE7YhT6NmAF9yebGLWBJxU4LyrA==
X-Gm-Gg: AZFdTZdHPQwEKOkod5Re9yssYu/X/FL3+FUn/pg5HHdfSlXwd3gMmpdHkw5PuS9UhTC
	AKidjahBR8LsbUoh2z2oWqLzavxjgZfJnRH6T5PgHZomRZdZF3m9bVkA/uSAcBiHABPT2FRJfxs
	0orHN3ZEzY50Alc7YEpVnzHTVb6vk8z2dobSPM9zOU/Xb1kPK9V0dEvCqGJsjpO8Id+62OLVWwM
	20jE6A/W0o5dZQMJMuDt8a1cJTFHhpgj60o4Ftt9k2sWZPch+CAsz59nQKrvOfPRzvsZa7k7VQK
	d4rOKJQpWYM/OoM6f1lto0EHXTcH33hjawOgGiDuqSRz3xzEc4n7hWwlSHDiRRhdQ46Q4NhT3b5
	5u1zI1ibv44Gg459PmDlo6hOK8xLHiPeA89/BXfNB28D/rkvy8iZp7+lNJ9riWD9assyZCtGNh/
	3gHtG20626Pe9K5ZgkTrKmT4pDiI8sxK3Ayw==
X-Received: by 2002:ad4:5aad:0:b0:921:e08e:e215 with SMTP id
 6a1803df08f44-92423bef566mr5404416d6.41.1797288926014; Mon, 14 Dec 2026
 14:55:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
 <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com> <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
In-Reply-To: <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Mon, 14 Dec 2026 22:55:13 +0000
X-Gm-Features: Aa3M54oCyD8vgAzPu1Ob67fCGvt-JVs41Rmvd0CfFCH-G6m6QeTm2WGah6SamBQ
Message-ID: <CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:00=E2=80=AFPM Vlastimil Babka (SUSE)
<vbabka@kernel.org> wrote:
>
> On 12/9/26 21:30, Emil Tsalapatis wrote:
> > On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel=
.org> wrote:
> >> >> Which part?
> >> >
> >> > kmalloc_nolock :)
> >>
> >> lol. Agree. I guess it is in some ways :)
> >>
> >> >> I don't see any new concepts of failure modes vs existing code.
> >> >
> >> > I hope we can sort out the rough edges.
> >>
> >> 100%
> >> That's the goal of this diff. It removes one of this rough edges
> >> for user's of kmalloc_nolock().
> >> Today it can return NULL when another CPU holds zone->lock
> >> or n->list_lock. It took long time to debug in production,
> >> since it didn't look like lock contention at all.
> >> With this short diff that rouge edge/corner case goes away
> >> and spurious NULL returns disappear.
> >
> > Following up on this, should we take in the initial BPF-side
> > adjustments and look into modifying
> > kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
>
> Are these BPF-side adjustments as in the original patch here, or differen=
t?
>
> While tracking the context (including being under raw_spin_lock or pi->lo=
ck)
> would be expensive by the kernel code, could bpf figure that out dependin=
g
> on where the given hook is attached, and provide that information from
> there? Or would that still require annotating all kinds of stuff in the c=
ode
> and risk missing something?
>

Sorry for the late reply. Yes, I mean the changes in the original patch I p=
osted
that does exactly that: If the context is sleepable it calls
kmalloc(GFP_KERNEL),
otherwise it calls kmalloc(GFP_NOWAIT) if possible and only resorts to
kmalloc_nolock
when necessary. The logic is completely in kernel/bpf/syscall, with no
changes to the
alloc logic.

From the original patch:

+void *bpf_map_kmalloc_maylock(const struct bpf_map *map, size_t size,
gfp_t flags)
+{
+ const gfp_t nolock_flags =3D __GFP_ACCOUNT | __GFP_ZERO |
+   __GFP_NOWARN | __GFP_NOMEMALLOC;
+ struct mem_cgroup *memcg, *old_memcg;
+ void *ptr =3D NULL;
+
+ bpf_map_memcg_enter(map, &old_memcg, &memcg);
+ if (IS_ENABLED(CONFIG_MEMCG))
+ flags |=3D __GFP_ACCOUNT;
+
+ /* Only try the spinning allocation when preemption disables are tracked.=
 */
+ if (IS_ENABLED(CONFIG_PREEMPT_COUNT) && can_spin_in_alloc() &&
+    size <=3D KMALLOC_MAX_CACHE_SIZE && !(flags & ~nolock_flags))
+ ptr =3D kmalloc(size, flags | GFP_NOWAIT | __GFP_NOMEMALLOC);
+ /* Allocation failed or kmalloc_nolock()-only context. */
+ if (!ptr)
+ ptr =3D kmalloc_nolock(size, flags, NUMA_NO_NODE);
+
+ bpf_map_memcg_exit(old_memcg, memcg);
+ return ptr;
+}

The patch as it is solves the issue for most users since they allocate from=
 a
context that is sleepable or where can_spin_in_alloc() is true.

> > and making kmalloc_nolock
> > more robust are orthogonal. It makes sense to use the least demanding
> > alloc call possible for a
> > given BPF call site imo.
>
