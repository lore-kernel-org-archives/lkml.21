Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796186451;
	b=2sdYOXxafdgD/LicwnZlnYAYXCNvrguo+hdhGQHTyVWjU89ooEyg58028am0KJp9uqCi
	 LN/BGlaDaGkpZYuiWXer6b0lbPnyJNZRXcg5FiHWdZSx3Vpy6POkZp+55hivDK+zt9Cc8
	 FjgvP0m3JAz4eIWCNFVCmrYNK8V3r+XnvMdLtZlxUxnbCFUi5QGVvVB2ChSnEYfbacn0T
	 tZZkXZsgHuv44bjSgHmwdax77iKHD6cugVHkQZXTzDbF3aMq4bnGV0E7H+lijYLJR6nH0
	 Nj3mJqW3vveDs8ATTZEmTjgO8yC/S91XB8vcILmu+OkEif7S1nwfiAe7r5/kXuZZtYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
	b=nx8qi92Q+MIDDKmBsvWL5s04Y4MQ8Bp9CfLXqJMWzTSAaJ+uB9ZQXH2nGwmqXV6Bqhtc
	 uF0hqcR5yEP6akVK4offV3t8LUoc4hw75VhqNCP9swlgSNbybH18VY1l4Pa3zrOV+zgJd
	 vSjLwdol7b/DLwQwMPM8kiVE/rIDYT/mVdf+b9eB5N4/WhfflfX+qQOGEqblmhEb9PTx5
	 vTlg1GxM9Kq8NHx/vhXmjtY1u8XMpDcZIZb4tvekH+I1erRVucCc3fOOQgoBFFoMHQKS7
	 5zAOyxDiszQwZvM3Wt8kMmxcI3pfICtS1JeOeQgi++GfNjB8CDojZpTRBTZdRgASmpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDJf+pqC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8005606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8005606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDJf+pqC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9603783f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:40:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796186449; cv=none;
        d=google.com; s=arc-20260327;
        b=mM+C64EvEt5Yl7ykAWCSBX2e2lIbH9dVFCpUtVot+1Wzx3YD10oPYkhRrh7X+A7oF2
         a+HbhFKf7i8iZDPpGWZ2aXBh45SN47QBwV70b4U8QXdnMOJVdrn5p+9U3GBWJzi9SVQN
         yFsZjt0yAo0hlktko3R/T3qKpOQys5EW+et2W6b6VxGG5ND8n53W8WKIjItHoVdxPzUx
         +E1gu0trOgbVK/BcYSS+snjD+LW+4ghxBZS61zFwzPo0xt2WN+P1Ot+XucrsdO05S24o
         +xXWMe6FLATgNY1YHPRvu1gGqdGM1dtDMfXNKa/XRbtsqW42maqezHYQpkuOocetahM+
         J1aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
        fh=OQRf0HMbPwV/IFUbXEOKv+zxtabyJVBwb/+1obCOTPY=;
        b=bECR07EhhaB+0mQvIEnHW1dgsMTf1Mqq9rU9CAUqY8aWWnNc/qgOHH0kJ/QSXOcluh
         IwLCUcI+jQg9413aaVB39hJEywi8fFzcbg+9Rh1Qtu9CC5MEL3HFKmlo1kgdaE4QlK3C
         fJYZ5f1cX92KpDHIfMTLa2Ye4VlspiM5tWntJ/2NVzvqg1d+FdhLbMafWFwAP27BA7rv
         5SUnWul9HPBdZ6ZiqAPIyGbSjVb2GvV1xVZTxzToIuNr7Pgpnxyab2P5Kjauw0RpOhu1
         Q4GkLShMXUhGOIzdGCantWfzDolI3n10y4Jh3RFpuuXpeiGn9rFlSus6s+U3JtBD3IcV
         1ycA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796186449; x=1796791249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
        b=ZDJf+pqC5cEsSmrYqY3MVC3oQrH+wNkTSNwHq0c6vdkPziPAY/ynbSe5JmYw7dg70l
         VF9whGLYFExUU/BMZoLcYIRy+gspW/ecOFliSO5dHo3JoyeVot2+/cdsCfos+nPUX3YL
         MKN08lexGmQfkX3sQBvWs1dqg1aJnK5hWsYRtliUZrmmaqo7YFbDYuQtHBwRLyHLBeKt
         AufC8ImWAux8OzC7445KpLVIgG6yam2yyEqXHWSSV59hYCyZy8WZmPXWmFBRae8uWF7v
         AeYNELGznkmU7uvUdwy/Bf3qOJxJk/6GAOYjEHu97PWBrpp8h8Tz52GnBk6ytt1zLWP1
         9WCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186449; x=1796791249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
        b=KFF3LFv2kZyJ12bPK7uYqGudaF7j6W4ddsFVbPQGFLJztm+njPCvZHHAf1oLtaUd0C
         xODr4r8cW26ZcVaD6xYo5pA+LnI7uMEHyrmen5iCf0/X+7LOiWB/pZZla3ae5xkyEFau
         M4oGXOTFdJuoUt3PtDHSALEDdIGowsj9zQEXEbf9LgbtZicuY4pR++9zcO8v8avLX5rY
         koLZf+/1crCbtJNvTD4xcNsyL0Wizdj7hlkl9UtCyJrsElUq8WK4dN1aH+9MiF4TJhKx
         7bYM8bssO1J/YZhlRA4/gwAoZWJ4GD0BfNv+7rztshtTYxqAeaLerTqvFjhjjGKmmJls
         yEEw==
X-Forwarded-Encrypted: i=1; AL+hErF/E0VKbW8yrwam4j+XECC59F4ans14tuzKsfBdGWdaLUnCFRZVGNd/Op9BlUITC/3SumnGq6PzHjvrcbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PXrrxc1keg1K8w6gYv7+rfKrA0VqDgrs8c6mzHJ+bvWY4dRt4
	lKRCIAd9aqWUUKmnYgBryFRxA7TG1sVrG/1uVQg6likaySQxvHtvyBy8CgtFKBB5tl+gXBj4nUm
	hHO1qrBUOz1z8equYXTJ/4A1JMr2p95A=
X-Gm-Gg: AZFdTZf/j1XrpTfF/zIj5PEMIeWQPJY8es+vJhzV8fCW1CsP/wZmLJ3JuPaqc4lmuji
	L2iLZJUY+CA7D4gB7ZoL4sKpWJbc/vyTW37axuCMxkGwW9MH96+gnlO1nzyMJAeUB8EjWZeKfAF
	52qix3n8dCQUxVCWcXKOOMu6A7CVdy1Fgf0ewra+ODss8GaVHpey2MhqXIw+TGNartupdxSMgrh
	3n5civnjCMrplwW/DvGxSM6b4lrv7UIjJHUPb/TwItpKPGlO2+VjOnIzGY+TMqMIzITdMS2+Z1J
	9Q/OOj4tgaDFOJQsTGrhHJijbugTVPf7tzno5tksLAvzw3uG+bokZJL+uj4TYub85CUdaRifuhS
	OfH1bKvTBHRTJV+49SPBUfJ0lMbWC5NSPFO1yc95conUdL6uSJxm1+9FhM36x+BeCgvn+skkKqi
	ktw4Ng7GOuoasTgoTH73BDWo0Fnc4L8j8HwLnjxB8+IeiWg7e3VMLM
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4abaab6344bmr76190328f8f.2.1796186448787; Tue, 01 Dec 2026
 20:40:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com> <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
In-Reply-To: <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 21:40:36 -0700
X-Gm-Features: Aa3M54ohj_RBtdOzTq9JILdfwE1DRJXmOxN39apmIoVh5je7kEZOKGoXLTmuIYQ
Message-ID: <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:33=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> > >
> > > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr=
> wrote:
> > > >
> > > > When an anonymous folio is reclaimed, workingset_eviction() stores =
a
> > > > "shadow" (the eviction cookie) in the swap slot so that a later swa=
p-in
> > > > can be recognised as a refault and, if the refault distance is shor=
t
> > > > enough, the page can be re-activated. This is how anon workingset/r=
efault
> > > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > > workingset detection for anonymous LRU").
> > > >
> > > > zswap writeback breaks this in two independent ways:
> > > >
> > > >   - Over-count at writeback: the shrinker allocates a buffer folio =
in the
> > > >     swap cache, and the allocation path counts that folio as a refa=
ult.
> > > >
> > > >   - Lost eviction cookie at reclaim: adding the buffer to the swap =
cache
> > > >     overwrites the slot's shadow, so the original cookie is lost; w=
hen the
> > > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is=
 minted
> > > >     in its place.
> > > >
> > > > This series preserves the shadow within zswap itself, without any n=
ew
> > > > swap-table or swap-slot state. At writeback, instead of erasing the=
 freed
> > > > zswap entry, the captured shadow is parked in the zswap tree in its=
 place,
> > > > so it outlives the writeback buffer folio.
> > > >
> > > > Finally, the refault evaluation is moved out of the swap-cache allo=
cator
> > > > into the swap-in callers, so allocating the writeback buffer is no =
longer
> > > > miscounted as a refault.
> > >
> > > I admittedly did not look at the individual patches yet, but this
> > > seems to be too invasive. I also wonder how this would interact with
> > > incoming vswap and swap tiering work. Seems like it would become a
> > > generic problem whenever we need to move a page between swap tiers, w=
e
> > > have to allocate a folio in the swap cache, but we want to keep the
> > > shadow intact and avoid reactivation.
> >
> > Yep. We rely on swap cache as the synchronization point, so
> > unfortunately it will be a problem for all form of backend transfer
> > down the line.
> >
> > >
> > > Seems like both problems can be fixed if we can teach the swap cache
> > > about a folio being added for paths other than swapin? Patch 1 reads
> > > like it does this, but seems like we still need patch 3 to keep the
> > > shadow alive inside zswap on writeback. I think patch 1 only moved th=
e
> > > refault out of the swap cache but kept allocating a new shadow?
> > >
> > > I wonder if both problems can be tackled at once if we handle this
> > > within the swap cache, and if the implementation would be simpler.
> >
> > Porting this solution to vswap kind of gives you the generic solution
> > that you're interested in.
> >
> > In vswap world, we add a per-swap-cluster array for the backend. So
> > instead of moving the shadow to the zswap tree during writeback, we
> > will move the shadow to that array instead (and everything else in
> > this patch series stay the same). That is plenty generic - it will
> > work for all form of backend transfer mechanisms that rely on swap
> > cache as the synchronization point.
> >
> > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > might have to add a type field for that setup).
> >
> > So basically, this is another reason that you kind of need vswap for
> > efficient and sound backend transfer :)
>
> I agree that vswap provides a better place for this, but I honestly
> don't like shoving the shadow into the zswap entry in the meantime.
> Would this be cleaner / more generic if it's done within the
> swapcache? We can always move it to vswap later as needed.

What do you mean by "within the swap cache"? The swap table slot that
used to hold the shadow now carries the swap cache folio, so we can't
really store it there. I guess we can tinker with the folio's fields?
Not sure if that's cleaner though...
