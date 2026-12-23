Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014526;
	b=T6qq0W0eC5c13CO5oEGLc3czGB9YmLxTmVosAPy/oOWSfzWb6WQ0HikVuJ9Tla2m5P3n
	 H9i1NvXvgkV0mbOQ8+yaIcCTogJ4jAcsXZ3RSOqiq9lA8lMYsWJbKKh6+zGEKlHLJmhYu
	 Q6LtDgFioKEZ7CeBXOOoHYb0W01/4Y/wKzg0BGIAgOvTbnPF3owkBcF7+B/in3iCSVbg3
	 ewE7oJPf+60Ad1xYYRBLreMzZb6nnk1ucgOIgD7lgWwrIBXLktXg2G7+do3Dl6iMD6JMv
	 eXd/C776jMdD1mzRr6My6C8E2QNHjBhJMu+j/UE/5QHgTcGJVb6l1u0YhoOfRKy0ojA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
	b=s0uea0nnX4LTSChpueCHS5oDKwqlklNseTCYBV9NdZODWD2kzNGhJSCyRQq0ald3cILT
	 oImNm/EeUkwQzd0XNjMqfEtG6bSZc2UTpL5hloEQRV/wqsmXzAiZL/sT+l/8FNF9GWsuK
	 eqbRPHJQGMADdKXuDw2JMgPhE708Zz1MBgrvwKExm+1cyub1/xasv4B8qjf6nTKy4mcyl
	 1bMfiCfVlNbdnnvgVFLQRwzhiHHH3rxAq/J6AP48ceFtYCiHxZBM4lKQu++W2WifuXM2l
	 1pSo1OGfEn+T9TG09An36lxofGbhmoS9QHBY8Oy4DEdyqGID8FnzK6sOiC2NvRtNa9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4Ndhj8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23561606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23561606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4Ndhj8x
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1039818f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014524; cv=none;
        d=google.com; s=arc-20260327;
        b=GG9UJAQvYfe9Kyfg+10flf8USqkFya91jBls5NR9vXopbnbIY60WvLAXjSg1RIkLF6
         9Nh86WEu3BU7q84U9jJNO7UlBg/SQvcCmhJistpayyk5Ts3ZbTwXklOftZ3SgRYv0K8S
         KhTCZqmDAC4FazZnK1M1LPkXgF9IbI7lgGigW3yBdHLB4Qa7ZUxc/DJzTsKbBM3fo9Xw
         mQwAWV9vKpBpgLcZzYS+gSPV2Ggnht1vtM9rD46U2OHIkow8Slv7U9ox6YD91NXDIcAi
         ajN9ywE2/e3uVqsNBjbYZia/mHg3ZqRNY8nQyrpwhIQNEHMz8ABSQ7JjipQtk6PVw7pd
         +rsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
        fh=/G+q4pqMwCB0CcZKbON+4MRfqB55CDYiWmSLha2oOy4=;
        b=duDFe7WsUAUuTixklhrqd3pRZp9R+eeUhnBzi5ULYych+VrzPErp0VhdP6dnU1ujIL
         KhcLQLEwDqKZpV+nVUMTdu4sOjtBoUB8CVTa3ZC4nLC7IvyG0LgPDAMDVnKStRNSTq8t
         +yAdCWw3XrfIM7QSWJlTpErAymQA2x4FQh0hlVKQiUrdCqB/0y1pnL5U3XnMeKb+YC9A
         NsI7Nva2a8KEDw+oeNnS/tOtIhaOYCKUs381Uf03Ae0qFavlhjHVZA2onmV/qY27v0fW
         XCRVRWauvVeQ29Ji/jL0HxTlt2qE+MjAgtN7VNLazbk1T8ZxF0f6LQuoLri/BT3j5ZXt
         UTOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014524; x=1798619324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
        b=p4Ndhj8xk55vE8TudD4pFVy9OXGIvLP8FcP1Oky9eALo7DPYE/ztwxzuDAAf3cA8Pn
         7uKCYWiDGN+uetwF6Z3OafpjaDrQePJB5MHSSsm0L6pvLP76ivKN2rYOCijuNYmSNcXs
         0FVu7C5gdh9Afpm0Ft78hPGEvHCH+19Jd9KHLsjiQ0AJ4FsLv8azqWUB9CbnqBRajAol
         4eBsVCOZciWXNlXbM5zkOP92KyiJ2KXzE9Ee1202g7oms5+YLqpoEMrZIX/fmrWufRsP
         fBcE+MwFTtaEVH+5eSrttGB9lI31jPmRS2Sedgyv0R5w9JiGpUVk4eoBwpfYWDnxvbQQ
         EJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014524; x=1798619324;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkecIJPZYn4fAce/pnJUgKl5MZHJdff87twBWJBH+w8=;
        b=lrgSBtL378I5SaJ2dPZXZtgAq7oFdFBb7OsEHWdW0vBpsD7C0f2tC5ogSttl0wPZ2N
         /0sr5Wd1Kj+HaedvknCopcTCjoEaPR2WGFj77nU1YNPu4k/VP/POL71x9BKaH0QVLz7I
         F4OyumbgW0r4s1F1gS13DlXI4OjOQfJ3T6UjDgLZ9ujdh3IHeNQ+veHv3vOYMSN/yoU1
         /fIC16FOy0k2RJ+ASXolluKG7MTHhWTFFX6oDY+xv8lZhXU4sUkhTrO5yu9pZZB+TSDG
         1lHpm+UxpPgpyuJIUzio1YpfZh7tZa7cQJ3xWWo3LSTtGwo+eKhoymI1H+MdJmK5QIv5
         o84w==
X-Forwarded-Encrypted: i=1; AL+hErFcEXYYDVq79P+CgofQC3GIi76W9CFugX8APs2BsKdFIcKtG20DzPVtjvFvfQn9vnRFmlefFh8nJZIuHwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ1kFlxt3XDyKZFc5ma7a0VRlHgcyWtUXiQ8rcwSsWqaUw+xhH
	w1Uh/VldPu+m378oBjupcrdt/RNOHjs7kbo24jlTHTx3LFoqwbFDLJrWnGC0ZWwY9F2RMRlyD+M
	H8LkV6JEVlvk+dlE0/6lzoLF4+OPRIn4=
X-Gm-Gg: AZFdTZd87eOLOwoPNIQwF0MgFUi0Q/3I6mNkewQHg9pwX6OBg3YxXgBk8US7sTVIW+n
	6kNb0oqHFZgD4MTMf5ySB2FCNQwdUqH5o7EboMIX1vo/6EaY51/kQL/+EXwyYhB/XR3DpywrHdZ
	DjAsMGytcA+OBHFHO18GpjfOAf52QjJUYmsw6LgeujnbMqWK6Q7CxaZH1GehWT0F3xYEyFiwzbv
	98nB97Vro8iS8Hk0MBXELMHiSgJeJNR1ZbdtGOtrXfs4nF91BXCAAyvnoXpKqbMbpBek4VElrn8
	EojPvcYwdmlUtJTC3PYVXI+d2knOAhqdMBGKc2XB8Q992QQ7lzFcQChW+fg3fmGRwcgw9iLEwe9
	3kMli+9oQgfCujuZAPHlPpmcVa6bGjHg09v6oSBSj71jNr+VytdFSOH0RWBYMeKUt2g2YLz+LXh
	Beg8BieEEtzUBUYLZT3PP1t7aBNYOSesVV3Au4RHxLsCNMHFBIE5Ls+6pm+Ey0HEkCNTtqnfIgc
	VDu
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id
 5b1f17b1804b1-4bdcf8ed148mr87400045e9.34.1798014524391; Wed, 23 Dec 2026
 00:28:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev> <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev> <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
In-Reply-To: <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 23 Dec 2026 15:28:32 +0700
X-Gm-Features: Aa3M54rXYyzOFrG9xdeZY882G8olSBq5Pfc5uzXljxC7DxRvD6q-2cvJnypIeYQ
Message-ID: <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Kairui Song <ryncsn@gmail.com>
Cc: Usama Arif <usama.arif@linux.dev>, Yosry Ahmed <yosry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, 
	hannes@cmpxchg.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 1:07=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Wed, Dec 23, 2026 at 1:49=E2=80=AFAM Usama Arif <usama.arif@linux.dev>=
 wrote:
> > On 18/12/2026 07:56, Yosry Ahmed wrote:
> > >>>>> zswap_pool_reached_full is transient, unlike the rest of the item=
s we
> > >>>>> check here. It could be a sign that zswap is heavily used, and ev=
en if
> > >>>>> it goes below the limit it may hit it again soon, but it's all ve=
ry
> > >>>>> hand wavy tbh.
> > >>>>>
> > >>>>
> > >>>> It's transient, but while it's set zswap_store() rejects every fol=
io
> > >>>> until usage drops to the accept threshold, so those folios go to t=
he
> > >>>> device at swapout, and shrink_worker writes back stored entries at=
 the
> > >>>> same time. The flag can stay set after usage drops, but only until=
 the
> > >>>> next store rechecks it. In a VM with the pool always full, a cgrou=
p
> > >>>> writing 192M to swap needed 244 write requests with free-first and
> > >>>> 19,623 without this check. With a small pool that fills and drains=
,
> > >>>> the check removed a third to a half of the extra requests.
> > >>>
> > >>> But do we often hit the pool limit in practice? I wonder if we shou=
ld
> > >>> just only check the shrinker.
> > >>>
> > >>
> > >> Not often: on a given day about 0.4% of our zswap hosts hit it. But
> > >> the ones that do usually hit it thousands of times a day, across a m=
ix
> > >> of workloads, and about half of their device swap writes happen whil=
e
> > >> the pool is full. They run with the shrinker off, so a shrinker-only
> > >> check would put those writes in nonfull clusters, which is what
> > >> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case fr=
om
> > >> my last mail, so I'd rather keep it, but I can drop it if you feel
> > >> strongly.
> > >
> > > Yeah let's keep it if we have data to back it up. I thought you just
> > > included that check for completeness.
> > >
> > >>>>> I am generally not a big fan of this heuristic, but IIUC this is =
just
> > >>>>> temporary until vswap lands, so it's probably fine, as long as we=
 come
> > >>>>> up with something reasonable and not too tailed for a specific
> > >>>>> situation.
> > >>>>
> > >>>> Yes, it's meant to hold until vswap. Once that lands, we won't nee=
d
> > >>>> this.
> > >>>>
> > >>>> Until then, hosts that only use zswap regress memory usage as soon=
 as
> > >>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result i=
n
> > >>>> increased memory usage of ~180M without this patch within 2 hours
> > >>>> of running one of Meta's big workloads.
> > >>>
> > >>> I was gonna say let's revert 2ec6ad932675 instead, but apparently t=
hat
> > >>> fixes a regression from 9a42aed48421, so we'd need to revert both. =
Not
> > >>> sure how people would feel about that.
> > >>
> > >> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42ae=
d48421
> > >> every device was free-first, which is what 2ec6ad932675 gives non-sy=
nchronous
> > >> devices now, and it would bring back the zram mTHP swapout fallbacks
> > >> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
> > >> Alexandre's regression for disk swap. zswap needs nonfull-first for
> > >> the folios it keeps, on a device that stays free-first for the ones =
it
> > >> writes.
> > >
> > > Yeah, it seems like we are stuck between a rock and a hard place, and
> > > the heuristic is probably the easiest way out of it. So I am not
> > > objecting to that.
> > >
> > > I am curious though, when did all of this start? The swap table
> > > rework? Or were we always doing something similar and it's just that
> > > new workloads started hitting that problem?
> >
> > The swap table rework. Before 6.18, swap_map and the swap cgroup array
> > were allocated for the whole device at swapon, so slot placement
> > didn't matter. Now the tables are per cluster and freed only when the
> > cluster is empty, so spreading slots costs memory: a fully populated
> > 256G swapfile needs 640M of tables, against 192M for the old arrays.
> >
> > 9a42aed48421 made allocation nonfull-first in the same release, so
> > free-first and per-cluster tables didn't meet until 2ec6ad932675.

Just to be clear, before swap table rework, it's *always bad*, i.e
either way we're paying the full metadata cost, which is statically
allocated.

After the swap table rework, we get to be smart with the allocation strateg=
y :)

>
> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
> also good? I have a series for that (discussed about that many
> times... plus the recent objcg_map) but considering the load of
> ongoing works in swap I deferred that swap table shrinking series on
> propose to avoid more conflict, and pushed on other parts first.

Always good to reduce metadata overhead (to save it for something else
*hint hint*).

>
> But anyway, having a smarter swap_prefer_free_cluster looks good to me
> at the moment, we can always simplify it later.

But yeah I agree. I think this patch is small, works out of the box,
and is backportable. This will unblock real deployments.

Let's just land this now? :)
