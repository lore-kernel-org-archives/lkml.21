Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339663;
	b=UPVPdekxVS+iJ1K75hDWzY0YDVNbR3wDxnn1GeMi9o1Hc2Wc5qGI9bb12NsdoA9aCC9u
	 UmWJV0B/o5YzZH/DkizMkEbf+b9JwZjYJrgdn/YsdJgRrRXwY+bUijQmqKr/3hbgGw6/q
	 sI2RfxfSKG4qPSpcL3RKaJSKS/Gd5xYdYKuqZUaTfmgT6RuqBIvvWayXDiav4BmN/G/PO
	 SaY3OOED6MECH+KjNWI2ak9Ba1BMrypqZaYIaycbtlQRV8DYGhXpVXJFNIG4gybbcBx15
	 /fKwTVi98VBgm/v3Is2aFl24duflm7ZgPhCAovvK5TsJKXn35G1TZw0amwV3yG/xplw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
	b=33+pFcBCSqlvuehDe9hxPrxTudlZtvLtTw4xT0up1fEzomZNOOUPI2pjopIJWnp5HWXG
	 5SCOLoKF/MqHkyYCsKitbAK8wGmgwWV8SfP/WCj5J0PX01BkhrnUUyfTuCAEcRjSLkYeX
	 6UzIHvaoe3cS5wFatsmj6ZRR04XAfS63mDWLsvJJwoVXIGkXPqEWwCBITckrx3GfCI7mp
	 LwQd07OsoQZISkrRkllbB2AJ3A7dVRrSl6jVSkg4agk79Vyj3KCBP8ZBD3x8YJL2K4mRJ
	 wZmdbvCs5uYal+9R+2476rswfC1t4pKS1jkZAcRbsnrxsu3n7boump1vm1Z/YGH21wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giBxcuMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4982D606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4982D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giBxcuMA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso3370655e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339662; cv=none;
        d=google.com; s=arc-20260327;
        b=shAVW32nQQN+/6fJz+z5RKov2fN6spsjuEpc6bHUWmE9USL0571SKtO+GXJEdJpN8M
         tG+uvVqaO2zwooughupQrJckKkws+uvuW0vdo8/raRpubS803ja6Eb3iYD2JXK0sKD+i
         SPO/0sZ0url52XlJzv/BtiATOFWLgHp0hJJqz8XsT6FnqyVphDERGZJK+M1CSNOHFuQ5
         acoNX1cyihVaPGTyVM8qK6EwzJfpSbNbtqU1g89AVIypVj2eCq/JNGs/oFrfbVbfFF66
         VijOlqDBpYlA/HPsMERXsuQ02zbS/qFKLkmbpTMqW8mZOm5sUo4xDITzuCdHSRiee3/n
         8XIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        fh=24oY21wH1aXj3+MYb/+SigVVywODW7TlYeqD0Hk/j2A=;
        b=d7cRIFfUm7G3tzz0ExZv/GXpFiV4auUqa2gZ9QESwLB8dUe3vJ55pa8A6xpFbUBDIG
         PF3bVIneBU3VsYy9Z84FieqHKSMrE4JUEy2Y10/EGgb67KdlqA82Tqlf3v65Z/5fKg2y
         BIXWnCAv+sN1oweDs/l56Vq7zPUZOLijS22b2xNfOhvLbBt+zX0jxMDmpTe3Vardk0qm
         QmrtD4PYi+uR2yFfHGo8wiiT9kFOr10xUKXzpEB2ShMkPFWsYCEQAJJLvPuSEK42SHnF
         c7Jdo7CKeUM35lICfFEbXBnw0pHI2XpWGAzVK15aZtMxp0AmRq2Q69+vNA9kM3GRT84/
         21GQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339662; x=1796944462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=giBxcuMAHIeHzQ2ysprtHB+8LO/8Hb3HULN39mm7qllZXTx3Hwd+pFMxhuwwAM99GI
         ZTDCPneQJnY0qkFTliFP8FpiQ5ckyv2x/X3iLN79fW/5k7jkOraDuB0BbOi5E3ide3tU
         9ttcYFsfvBp8jxZkjTneO9poYfiY6WTaD/LTfx8fftyuplXLciT4q3hN4IWuX4cQkaKS
         0UZ+1YUVBMdtBz/gT6YFBJTxWpEeN8reM9ih4WJ5BDkvLznTRpJ4DUfBsdIDSMq59OBC
         hrd2FKIuY11+4EfPzfzkrTxgrLfyeSSDGXKObyypeTiB63ACUsBQCfAKMRswXSfxWelJ
         GDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339662; x=1796944462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=bVceTJXSfzo0RR0AL9W9O6sGjPrPUxoKIeM+bDIh1+w/HLyXczDdJLt8eJnDUjVFhY
         yoxQLXAMLbLgUYycWVx2T9U996jlH/toOVAkzBTdeBtDhZBWkhQ0rPX6Qc8oNAOY41Qa
         CCvAgGNdPyk9of/yj8K3sMecSLwlvz8T2B7YSjY0UXSEtu+qmHwZjcpUxVc2gkjF8zee
         13O1p3X9gf5srGQT3mLf0M/G35G0vQWUUL3rDC+xUKevh59chiivHtBb2hmCBwy+8caM
         uYBXZT35iVDdYOT+PTMrnrjRqzPGsYLkkK2lWwjJUnbMGfH2MgYsNdCx7Xo3dp1Eoauj
         vkgA==
X-Forwarded-Encrypted: i=1; AL+hErEcTXs7yTHCEyzh4oYeBbg0L0uG3hM0pm6yh/k511Jl2QC3zQ+Occ8lqqH1NfBI1gvVZTrS+eEA6zE+nPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s4DvLpvmoBEaNs/gk7leuT/jmK8CoiopJN8IY5DGFJkyN+Sov
	it7L5Wm5+XkqkQF0zMdCAaNSBVxkafqzGrmlOZwdBWIfltlTMaFJ3BZNmC70YEHdjmklCdP4WcP
	EL7MgjRiU94KWvYE8RthBWmeWw7SOMnw=
X-Gm-Gg: AZFdTZe0n91Y1MzlTdPG4uXDx2IkGU47aPCb9oMeeNmtICAHQQxH9z9dADOFqFl16O/
	Az9UM2XwBHLne8MQLYVKVIeKz9VbYmZjTmxcJf3t0ZLrOPoUcd00G4FVfgZbJr8Q8GaEobQhQ4B
	jP0hcxpax8H6tYvs1Ry4bOc4CNNldNAi5REpwgR7tLFrFa9RIskPMf7i123sFp8rH3/UfM6sY8j
	lxCBs9gWNJlt1xb0infvdR/vYqVCBPWAtpjh2SvHss4syexfB5zXPlhMTWIKy5TIwd4r+a1PFJt
	KzeHCYYn0blgYeBDk0ZYoyfs/RRKUwEGQuZmyFo63e2WW62V2JkVb7/2BH76fLEhpV42n8ECadi
	/5vneeNoo76RXDGavdeREyMqMQw9X3mTKZu2Yco+tK6whGlGDN7nlto21E86rczezNPWMP1zJRV
	VvUqKsXYMjcS1Y1cZFbB8HeExMJ+YCpVgrPWfng+A1mEctKSpu6UQgFO/mouGSYJTJ206UcYOZw
	g==
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id
 5b1f17b1804b1-4bbeb879e24mr2897985e9.13.1796339661800; Thu, 03 Dec 2026
 15:14:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com> <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
 <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com> <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
In-Reply-To: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:14:08 -0700
X-Gm-Features: Aa3M54pwlo55isSsEnNsikiEsnNgQE1gmbUbf_2F6xltIF6sNu2kg4SnnjElpQA
Message-ID: <CAKEwX=P6CY9W0dRqRDc-o-jy3SHPztSL-aMjiQWkVAccY_+hgA@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Yosry Ahmed <yosry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> > > > II. Design
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > Patches 1-15 build the optional vswap implementation, roughly equiv=
alent
> > > > to v6 in functionality. Patches 16-20 then make it the common layer=
 for
> > > > ordinary swapping.
> > >
> > > I assume that if we decide to go this route we will fold these patche=
s
> > > into the series (i.e. start with always-on vswap to begin with)?
> >
> >
> > Let me try that one first. If it's easier to review then I certainly
> > can give it a shot.
>
> I would expect/hope so. Thanks!
>
> > > > III. Mandatory vswap
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > In the v6 version, vswap keeps separate virtual and direct physical=
 swap
> > > > paths.
> > > >
> > > > At the last vswap sync, we discussed making vswap mandatory to simp=
lify
> > > > the implementation. Patches 16-20 apply this conversion after the
> > > > optional vswap implementation.
> > > > Anonymous and shmem swapping use virtual entries throughout, with s=
wap
> > > > counts, swapcache and cgroup ownership held at the virtual slot.
> > > >
> > > > Physical swap supplies disk backing and raw hibernation slots. Its =
swap
> > > > table records reverse mappings to virtual slots, so backing reclaim=
 can
> > > > find the owner directly. Compressed zswap entries live in the vtabl=
e,
> > > > removing per-device zswap trees. Initialize vswap automatically whe=
n
> > > > CONFIG_SWAP is enabled, and move virtual-only fields out of physica=
l
> > > > clusters.
> > >
> > > This section should call out the extra memory overhead when zswap is
> > > not used. More generally, I think the cover letter should call out th=
e
> > > memory overhead for zswap and non-zswap cases (I believe the former i=
s
> > > 0?).
> >
> > Yeah the former is 0.
> >
> > For non-zswap backend, it's 16 bytes per entry! For the forward and
> > reverse map. We can get rid of the reverse map, if we can get rid of
> > cluster readahead, and implement a different scheme to do
> > swap-cache-only freeing. We can do it as a follow-up.
>
> This is per used swapped out entry, not for the entire swapfile size, rig=
ht?

Yup. Per-used entry only. The reverse map uses swap table
infrastructure, which is dynamically allocated (i.e on demand).
