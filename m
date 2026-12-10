Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919842;
	b=AVscn6eZALerqgolUNGzDA+gB9XOnL0yDFQeB1n3wt1Iwm8w4YGzufnOto/jyEE8fL1U
	 upcdWK6NXyKmD7pJ6BMuax0W5SQRd1qd6Z4YSYbeqCHoLQqJhQ715TNctHYkbY4NOFZYy
	 rKp3cwsn6BWqyL7wgNhi3b88JRzXScaBZWuOOQ272+yYZJnYQOkoYX53b1xi0NiDptrud
	 cbJJy+WFjvl2UGh/Y60EUhQqvoWssuLBbpkKpnzC2S3aznDliRN91/KmyXSMNRL7TJsdG
	 YQsUmJOScLmFRo6uNf0mYaQMJrXxJ2vEdQSy21iUKq1BXfJEtD8xAqTX+sxuymujIag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
	b=JSHOgRJsthKH+LIGM5K+eba+mMkz654WfM4Kh6XseCehscMvr6NDtz7VHYpTA1hePYoI
	 I/tH4Fipdq2Cs6itryiZcri1iChBhVx8pY9j2hKAL4QNujSxG1zUF9jI+Oh4DLNoIc13j
	 /WMC/avtfdZe2IeA5qYfEBBMJec5m4Yx/NrU3x8gvbwi57eSo6eG9Y6B4ih4UWJJlDfRD
	 fzYX/xS6WbayaNkUqlp9BT4qymdSGjuw7vYfQZRwAyrVvBb6xfcIncVf+DDaeKOudOhg+
	 8cyJc/kAUXxxlgUT6upYKNOWmlGPp4lNkr9LiZkBTJiQAwx9uztg8aK8XE53KUOHflA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k0Dsep0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA24606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k0Dsep0y
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c7445cf85so308941cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:24:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919841; cv=none;
        d=google.com; s=arc-20260327;
        b=rE02w7nyA8x0PkZ7vNs1k8Kg80WB/Cua8wkOXe2bxiAYSnnl7yefKsZLaJKQNa052d
         jr4utCIQXkfMIQukOypGMky1tr6UPvVGa9ar1sXAA5MM0zn4dhvVggoTLYfQegmojilb
         QOzf/QdsEnBESzDLDvjbaXnKQnGvhfCyfsq0t1eisMiDUj61qDcFquoZCiuvrjrBfHL0
         L5HIrltRmKT6Qyb8qBDojImW10Aoe83vWk4BkLqnx4ucNZ6UwLdl5vbWI2ccsoIDSkmc
         crZVBjAkkaPQUugemhQzzRFUVPa/YCg/LMbhccaZ/hHnW994gOZqk9e1Z3aXB1pzqpdF
         H+rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        fh=x/YBaGXbpt9nx8n8jXjT5LTbfSiT/EcsD/OlhJUVM3M=;
        b=fGMkLbRlrXVM3aNknbEvjEz7BMF0o4cTz7Lfrkao3+QEAmzRvfj0/AixzAhJPb+N44
         kLlyQjpVmlpNITDnYduqnJeEFZytCT5Nfv96ayiMwuNlahiJI4dG8/Xc688Z+KJvX3Uc
         EUePPNfM59XWTFdPOzDe384QCjzVsLrjacH0Mb46pDhlUDqJI1wYO8spepgj49AUNOjN
         oR6anBtkpY7Vu6b+mZ3OQ4sRvf+RjH8yG9SQ2jtvBsOlXgqXAC2StzTmE0S3RugWZoOo
         yFgJyGld2lyV4BJoWYMnRjk7rrwU2MdizJ+86D8vZ5tnyd5/OxfWpSaCdHJpCNV0K5LJ
         uj7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796919841; x=1797524641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        b=k0Dsep0ylH+4a9V3JmamQbQsmUcQW4l+HpO+Bz3JyyUpNIvUtgYHwPmd4TVVF/9X+s
         sjd35KbFkqrzIll0Vy+RmJ8FOO185qhO9Xeiqzw2f/DaJ8Yu1ZGo5eMyzDo7ewmzCFUR
         uwa+rIHO6Z9Trfi/vdVX0Z8ZFIcjTwql9LoPvv8nU6vlKMoizBnWPlMo2T26SYzc99iz
         P5BejFkV2C2D7Z9/3ceczfjfYvvrPU/syNh+mdqdSmN7MYg9uNcVbCYCKc30kOdRevQq
         zuOObGS5dVadiADcQMKRyK+5E5PNgCqhjmmwJKwCVs7X2PcHddXAUUfthN6FF4SjvTnP
         qzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919841; x=1797524641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        b=iBccD87cm1YCppZH9Fo/cM4V5egPWGzrX01dnn9Oxtz1NuEu4LKj761P3I0ZKRzVwH
         ZO3oM5hESea1P1RpkNeIQktsYs2fjgqJgugWFaXxyfB5Ii81Mf/q576+d2p9lMybZH7x
         DkRKelEBrepFXfTwfOaQKsWcBe7MuWRTjYyHyx5KEUwCuWrvq26ZHmbUt9kQXGePKPyp
         16O5RttbhqfQRBlB69FjLqrKy2BHwd1NdQFRxYOaX2qTySHQg+BcpMM00GsZVNHfUDXU
         jipwfvXgWXgy08yuby4CjTWMmOWVSfBN8lJ0sElCW2Swx8BQjQn4d8bP9ZU9iDru+nnY
         I19A==
X-Forwarded-Encrypted: i=1; AL+hErELyniWzMVvGNuP8ir8C/iNgOkV8sHuiyTFE8yeOrbD2j3qJBE1oG0fuxUv/7IpyBDNXrcVHi5sDWGhHW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O+L+aD+eR9AKKEcp0JdoN49FOz2lBSq6T6eF8BQZ7wPhBPJip
	/ToGiVL2skO2lsbXi15helA4riPHZPS4y52K5akKBup1GWEs+0yijIDUee+cN427fFiG8HPiWFe
	GqnJUexq0ely1H1h6HfUoq9COqkDRE9tyDmTeO9gF
X-Gm-Gg: AZFdTZdbx9ARtGJ7CeeQHlYAEn5++mPpxkfdUjtQDh17ZmoJLg2cdsQRghQMEqLj0cS
	JNcGyun8uL3rL0VO1T3JX7R8f/0ZqB7Sy5K7V98sWdKHYqbL3xG6LUsvPSe19HahubyExTHHs7Q
	ZY4o16xrh/yJmsU+n1cHwZgtp4hTAQf0eOVbVvQ6WbJ31OoOBsExoaP/0v86Ywx8RocZBYzauHH
	HsRDKWND3wMw51ao5R34ia87uNQB56PfGYF6y2LAKtWlZqiiB5vL1PXuvmQkOTdpF9jjEMbZKNI
	d5X6QwerEFZNxoMzzGCZbtovgY4cKfRXsyhNjyV13hqikhDAxG5YBlgtwfRCnB528YDFKuzzqrt
	iUMA+DAODJYCZ4Y9543y5X19hR0LJGwhzTCLh9K6Nocipo/X7hEnIbuLaR3o81g8+oV7K6G1PgR
	PXNhoTqb1noUG3E35NNM4beqaj0tqi5Y+4Xev2MLNFJci6or+n+zDmK6UZQCRV7tL8Op8rjQ==
X-Received: by 2002:a05:622a:4813:b0:55e:36a1:3b1 with SMTP id
 d75a77b69052e-55e8c145018mr10863211cf.17.1796919839662; Thu, 10 Dec 2026
 08:23:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com> <axq9PthA3hlN6G3V@tiehlicka>
 <axrLO5LMv8ayfgR5@kernel.org> <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
In-Reply-To: <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:23:48 -0800
X-Gm-Features: Aa3M54rG5kUOTe-ra8VxIsWCc6xQVgXMZYP-F7ggOKbmhZuy6tWOcPd03Lg7tTo
Message-ID: <CAJuCfpHHkf5qHkgvfFnYnYOz_xzGRFVXWe5Y1p8gapcHNzBCeA@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: Zi Yan <ziy@nvidia.com>
Cc: Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, tarunsahu@google.com, 
	linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:01=E2=80=AFAM Zi Yan <ziy@nvidia.com> wrote:
>
> On 10 Dec 2026, at 10:54, Mike Rapoport wrote:
>
> > On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
> >> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> >>> Michal Hocko <mhocko@suse.com> writes:
> >>>
> >>> Hi Michal,
> >>>
> >>> I have tried responding to your both comments in one big comment belo=
w.
> >>> Please take a look.
> >>>
> >>>> Sorry for cutting your message somehow aggressively but I suspect th=
at
> >>>> with the current CMA semantics there is not really much you can do a=
bout
> >>>> your problem. You have reservations and expect you size them to your
> >>>> known users. From that POV you are effectively creating a restricted
> >>>> resource (similar to 32b low/high mem situation). You can (ab)use CM=
A
> >>>> ranges for movable allocations as an optimization but at the end of =
the
> >>>> day those need to be migrateable away to preserve the original inten=
tion
> >>>> for the CMA.
> >>>>
> >>>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> >>>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no p=
ath
> >>>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into =
free
> >>>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or befor=
e
> >>>>>    swap-out makes progress), the zone is declared all_unreclaimable=
 and
> >>>>>    the OOM killer fires despite large free_cma.
> >>>>
> >>>> So what happens when you have your real CMA user to request the rese=
rved
> >>>> CMA and it is occupied by movable allocation that simply cannot be m=
oved
> >>>> because there is no target to move it.
> >>>>
> >>>> In other words isn't this just moving the problem around?
> >>>
> >>> Not necessarily.
> >>>
> >>> Ther is a CMA user that does not need CMA till the end of kernel
> >>> life. They use it only just before kernel performs kexec. This is KHO=
.
> >>> and KHO reserve CMA at the beginning of the boot and this CMA memory
> >>> remains till the end of the kernel life.
> >>
> >> OK, this is similar to crashdump kernel cma reservation.
> >>
> >>> CMA area currently anyway are used for movable pages. It is just
> >>> allocated based on some conditional rules. What I am proposing is to
> >>> conditionally enable (which will also be configurable) [0] the migrat=
ion of
> >>> movable pages to CMA area. This will utilize the memory properly and
> >>> avoid unnecessary OOM caused by non-movable pages when certain CMA ar=
ea
> >>> never going to be used till the end of the kernel lifetime.
> >>
> >> So essentially you would like to consider (some) CMAs as a memory tier
> >> and allow demotion to them, right?
> >>
> >> Whether that is a viable plan I cannot tell. It seems that kho and kdu=
mp
> >> are mostly piggy backing on CMA just because it is an existing mechani=
ms
> >> to have a reusable memory with some constrains.
> >
> > Well, yeah :)
> >
> > In older kernels kdump just reserved a chunk of memory at boot and that=
 was
> > completely unusable in runtime.
> >
> > With CMA, the memory that kdump/kho will use during kexec has usage
> > constraints but it's still available during runtime.
>
> Time to consider guaranteed CMA[1] again?

Yah, I kinda fropped the ball on this one with all the other
AI-related craze going on. Happy to pick it up once I have some
breathing room again.

>
> [1] https://lwn.net/Articles/1016844/
>
> >
> >> Anyway I would look into
> >> how/whether memory tiering approach could be leveraged for this purpos=
e
> >> first rather than inventing a copletely new approach.
> >> --
> >> Michal Hocko
> >> SUSE Labs
> >
> > --
> > Sincerely yours,
> > Mike.
>
>
> Best Regards,
> Yan, Zi
