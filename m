Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797643711;
	b=rctpTbPgH3HvcO7KKErztRF5fSeHQD6C/HCJmnK1SbWizXsHlwNAjQ6ucw4zJ6NI/qJV
	 WoeoH+BkMjy1W9xh82q2Ps/c5fdETPL7ADL4IlMpVznAGjNNtRCS5YihNxpMAQwu42k1N
	 TnYgi7NpH+0GmXdIkTnnmi0g/bKgeTYlGgkvSOiGHicoeN9HjJ8zMPsiDMRwyf3zDtu7B
	 95zLXpXniJ7eWIJoefwLW3DoyivyIxhFBLGnWWUlVEcGnU1DXKKHk+6jkF6OOOVl3vyoV
	 RxTHV2gjOpUPuRDYUdEsMerf8M3Z3t5zTacgBowfeuChuMhQEzRDivmhkGVjoG1PJ+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
	b=r4csG1lxFM8XdaEafONJfmv5QQ1TyucxtJY52YO9JniVtBbJ3ffUbZeRKbecDG4mAuAu
	 j5gYD8Mw/Iy8vQC4NS27WLo5BmVITo3jZMmDLc0qXIB5UTRNHySOZh7njckMn0MkpWZ1a
	 Jg0bjU7SHzSVdrAlTegT/JonFIprUuhx+/wIe0Yhd1Ny28KABRFZ9olwqLiCW8lUIrfj1
	 7BfwejgGB6L3rvSgW2YbhGNrrjL3DRjlIC8p/NDboufEFlzuMGssKPRzbo+ZZc96vS6fi
	 Hmc1wwGWOg4LacF/FPo1+tvThj1rLvQ5aC7JSZsoblAvxMEWSCrgG7LVcfd0z0nVbcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K4f/bVcg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01628606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01628606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4f/bVcg
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04e3bf46dso17927925ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:28:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797643710; cv=none;
        d=google.com; s=arc-20260327;
        b=o1oVLvStjYsBuYpzNcAgr9buwRKvMHzvpWLar3i1cXHUk4YTpEBfis2smTQbHv8Z26
         lmAZwRDz25TwzmN8wUI58kcKJS7FBUXvFg4me0rs9oPw1NcWpvH9co//gv9Y3dqWQvkD
         JNnFmSUOInFKH8a2gVnZ9OEhZFQmaRkHTogaTaOqg538Wk2XPrczBPxFQTlBqCT4PADH
         pVpYCggA8E3wi4WCz40ZGhM7BYlyOtMVM3PxdApPdISf9gBXzXlVCHRZWLp1J9+/0a1u
         xeTUTAD/oPcEOCtA1eX8ROj4eEMttEuWOa4tpQrmtCT3hDo45tkfQfeWbauTZgF1eWKh
         OhFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        fh=7U8LBu8J9fKzevTVfhfYJraiZSrLKpQCF9KehKjnh28=;
        b=fWziHiTQ/FQU/R1a8e/E3rj573l2yyT04r3Qdf6IuVQ0zVy3jAzUjxzrHLLlRCKrsP
         zhTEfRz9Vrl+3QX7gjlL6bM7yFP0SbY4pXqhFv8NCPRHJix3FOPhL2N55B6u9dk5apec
         QjxjS3D0GjIdUSlqxt9ujvQn4U+N3Pud6YazyPTDsUnW+uI/zx0wfGRfFfkQ08fxg5WK
         oMRO2pFjkDARm43jhOwX273UoBFLuDiykwMvJlm3qTeul3q753jXlbJ/FuJPJsNsrjsy
         0j8u7NUsUdAvqmF+Nwb7F3SYDb+ZBTdd+3oW03SaIvu54bpcr2sJsQdMrb+Q+C1c2rOE
         /zOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643710; x=1798248510; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        b=K4f/bVcgmV/JzBuErHBRgH71dtkCqWz8JxXmBS4O0rxBDVgMlwJVyi7rpM9GEG2Y8a
         QTL2kaG5NzlGaz1fRpfsnoLB+ypCYOa3xkp0OMobcULzlIi0Jb4o+dFB9oTkhfpWGj94
         ZIjBXa+INaL5E4+IVkbqUtzuWGkPajSHpDBCXUGp61ivtRcnM1DnIZaBymQgf7wzlX6D
         BvcltcKS22MeQ6hBXxYdu0T+ycQgX+EVl137VJ6BkabFCH9A0GWln55c5ceTqfM+8p5W
         3MhnMDMuXR3ds+cGsi2HMrGu7wxf/66ixdPQAOo4FPZq7rjymOchl9HNQSp/Me1cuJjA
         9i2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643710; x=1798248510;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbFALKWvfa0WU+aYtdOviyLapI5hB5rudKw7FuUA7Qo=;
        b=J5eAOCxnMmnF0TwZ2b5u0Rd9L4QPc7aDGcMgmbrD/y+o7dHbePM+s4w7zDHEHf3LAV
         Nf2bnoGKd0ejxvlTzJ5z0URYsOjWm8qwFOuKZM1yo7r7UonnAU2xx8aZ8y4WBQACSWa4
         iiy4TXkqu0FOM/2SLqheGF9ZKR7KyF1oc6kkbhQlZVyW4Hi7Vp25fJ9435rxkzCziZvj
         er1Rv6mtulTpdCZUwuYlRGuUpPppjKPCRNtmmdvZrrBF4fxHHsy1HI7+qEsXHHcGobNm
         10ybKejRweJes+oMGARGK9fs4dOJgNsTYpWF4Mbpb+hyz9710fJ1MHRTM6bWj3fOv/o2
         pV+Q==
X-Forwarded-Encrypted: i=1; AL+hErHA5PLjLqTyfRGX2ieJEt7CGkXBkgWQEJZ6y1up5vxEzOtI44/jXudC3t+xER2UdV6d6+9qT4t6TMwgTOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+kNHWUxd3Qfw7lDcoa7WULk0P1JHlsdqS5mVP/kXfhfrp3Zil
	UyIrJ9VQxkgSlb57bi0LQfwvbsjab+J/0qJVDE+nX8GXA69NMdr4APaXx4cOFQnIoH5mGksz1tX
	rZziXQCxJq4lb6mTqRwpWBX1sgvhv7bQ=
X-Gm-Gg: AZFdTZcJK9vlQGTOSLn861TzNl26ycYN3K4QnTXA8hNiQRTHGgT3aJ3RMR0O3Fnro5h
	/APcyCuqp3qTSeYVTquWVlHuHLABifAPLuaSiD/k0/lsms/Z0c0dpKS0Ai9WnUkQ/r5Po1V/JMR
	aPEwl9ERWHt6WB1636LpDqG91NMQE5KJFfY/pRWBh+y4/t4m36iXeeWDlM+/DiNvFuB94h8I8BC
	KzmmHJn2V8OGOJNJoQaur2eCAqe4zUjKYxy8XvnvAc4Gb9IRc5JNw6hCHAcvhBk9aqBVh3G3dTT
	puYon7BGGXduHGuG31IePMs6AU5cGclIFPj4QIT+tbLdBcpe+j9gIFF4P/leDYsfYP1tBiaJO56
	ybHHzJbaGZKo+mzuJEtGji75Xi6GHoQhMHjI7WRhWCoZJoScdoSp6V1iEtSCZ0moEIfYeTBp8a3
	wk6xcPL5277iMpUA==
X-Received: by 2002:a17:903:1b44:b0:2e9:6333:fbb8 with SMTP id
 d9443c01a7336-2f58cfc84ccmr1967085ad.12.1797643710223; Fri, 18 Dec 2026
 17:28:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200145.99303-1-alizademhdi@gmail.com> <20261216200145.99303-3-alizademhdi@gmail.com>
 <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
In-Reply-To: <6385bf21-cc24-413a-86d5-217580ec8144@linux.dev>
From: Mahdi Alizadeh <alizademhdi@gmail.com>
Date: Fri, 18 Dec 2026 17:27:54 -0800
X-Gm-Features: Aa3M54qN4QtZ4c2GAuVXk9gXunV-eRaqxN-0cKEqk9az2xnGsuaRkEi8sWVOOwc
Message-ID: <CANes_h+4pHW2pZxe03CLntVjqhFHaC4x2QoycBz0Jhi9UbSNsw@mail.gmail.com>
Subject: Re: [PATCH 2/2] tools/sched_ext: scx_flatcg: Free the stashed
 cgv_node on cgroup exit
To: Tao Cui <cui.tao@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Justin Suess <utilityemal77@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alexei Starovoitov <ast@kernel.org>, Josh Don <joshdon@google.com>, 
	Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, sched-ext@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tao,

> What prevents try_pick_next_cgroup() from putting the old node back
> after fcg_cgroup_init() has installed the new one?
>
> If the stash element has already been reused by another cgroup, the
> xchg would replace the new node with the old one and still hit the
> "unexpected !NULL cgv_node stash" error.
>
> I checked that disabling the CPU controller succeeds while flatcg is
> running, so the cgroup itself can still be around when
> fcg_cgroup_exit() runs.
>
> I haven't reproduced this race, though, and it appears to predate
> the patch. Am I missing some synchronization that rules it out?

You're right, nothing rules it out. cgv_node_stash is preallocated, so
a deleted element goes straight back onto the free list, and the next
bpf_map_update_elem() can hand it to another cgroup while
try_pick_next_cgroup() still holds the pointer it looked up. The
fcg_cgroup_init() change only covers the order where the dispatcher's
xchg comes first. If fcg_cgroup_init() installs its node first, the
dispatcher gets that node back and flatcg stops with "unexpected !NULL
cgv_node stash" in try_pick_next_cgroup(), as you describe.

The window is narrow. The dispatcher has to find the cgroup's DSQ still
there and empty (once fcg_cgroup_exit() has destroyed it,
scx_bpf_dsq_nr_queued() returns -ENOENT and the node goes back on the
tree instead), and then stall until another CPU has run
fcg_cgroup_init() up to its xchg on the recycled element. It also
predates this patch: before a3a81d247651 the element was recycled the
same way, only with the node freed first.

In v2 I'll fix the commit message so that it doesn't claim more than
the patch does, and add a comment at the xchg in try_pick_next_cgroup()
about the remaining race. Closing it would mean keeping the node
somewhere that can't be handed to another cgroup, for example in the
cgroup's local storage instead of a hash map. I can look into that as a
follow-up if it's wanted, but since flatcg is an example scheduler, a
comment may be enough.

> I also tested the mkdir/rmdir reproducer with empty cgroups. Stock
> flatcg exited within seconds. With the series applied, it was still
> running after 1200 cycles.

Thanks for testing it, and for the review.
Mahdi
