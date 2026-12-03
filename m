Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335935;
	b=pnzh4WTTXWxXf/mRBYC456edMtwxcg2kxgcECcHpPWXwDPojJfR9dywpw8rFVdfUON26
	 8i/DPyWU+1p7BHiwCewAFrftMiR+ndTE0jBCznCxU9QImyT6GbGszwlUDVBpLejK4rLRR
	 POALUNqJu2npd2h6QjtTu7hlFLnJMyTVBeHLB0hFmgKqccg1HiGoLygDL/OufxCLpcnzG
	 SN2UtoH5/9L4WNomfp6zAUq/hkACYHRNPgLwFNJ+oZtmPvFSNwMd4EczmMz25mJNNfgIF
	 Dnk3GZwfSSExOSeDV6tp0bSQWH2LUJKaRXu5vSVSqJmdek5xtFrqe6/xC77ejmb5fLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
	b=3OqDJnkXTZWiWV6Q4N/zG1G7DcFeQDzaDM18vrvUoH0yOAm5BxDlEjuKMU0K+5Lbauzb
	 Gy+t6DanBsuD3C3CgJyAO5JTTI9+cvyq+wxvobj3LueX//DRFlQViG0pVF8TmWDtV8uJQ
	 Bs8l3tRmxP5Q1CF0UfGLV0Dp7nWlgdsCZcgRda1CPji7L6aR8Z+P7ROk41jz1U/T1DW/v
	 JL4w4EOl97yJ00Qa9AkqdGyufXYTYHpvHucjRatNl4qsk80BnafaO8kTahyUtLrAadeKk
	 +l23gGmXrMisNGSymfJfxpxZZO+YEUG8pQLcIX9qx1JFnlpbwSjhkZmoDLd6bs3auVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eziCpm9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AE1606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eziCpm9+
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso2541041fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:12:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335934; cv=none;
        d=google.com; s=arc-20260327;
        b=jRyEuaxIbZJSo9CwKI9ahpr9dKwJxeLsE/hmvP/eFKLdEzgmSO8sM2iyP8zDtHyKPr
         5XS8OXXjgmCEoQa4rX+UOT65FAxS2hQzufgWNpDC60FC7ppmtDWRvwmUI/uNAc/LMvxX
         JMCFWprDKtWHoZ9JJXV6hJrCnUAtWECyWz2o115eJcJ+sAP2J/kCj7C/7OXeXmZO1WSP
         A1y4/J3NJrxDyn8YsmgwHY2szBGSJm+0fT7uR0DVQpTd1zX1TQEnnD57GHQwhQP/c7bC
         HEKqwC7boJpK7Lrlm1J0SJrkTntiZKdka/y7OAsrBPA50n+cEq7+3sZ9crxaYuqFtQtP
         toWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        fh=Dl+mPaTLhrirN/LIWaZbWe6jv9tfJg4xoGePYw9/4+c=;
        b=DJorpwlfQe3I+bB4DR0qFe1MUHc2HafCdy0BGzU7fnfgp5aNTNEQVhK2NirDzYOYkH
         +ikaXS/MJElWCpPBVYS341Pdf6oo7N8QyuUqTtvscxW891p0hUAUpSyLfixW13VgSL2o
         13sl42C1bBZzAvPTUC0sajMAySNnoaTZ7JZB1mU8Z8dx3wiyExOK5+K1BDVyFZxdLXSH
         QGpFR6gEWxyEHLb15wV+c9p4wzFOLC0Tg2geCXe9Ruy9fqZzSOjHXJdB6/bZ+L4KXoZw
         9KiWD42Q6q6WQDv5FOy4SA8yWtbgqfuKrSw/WZSeToJF50iAOA2YbRjaotNFNFkKnu3G
         f4+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335934; x=1796940734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        b=eziCpm9+C5SSh6mDbwTEWRgP/A1uFwpjJVtT35EmYLiWQ5/nBSBoeToDqt3rRpUpAe
         irFCPiPQUEylJIU1DMexbrWybsmzGWvsgRgZNAJQNueyum8rq06vfKUo7V2xITLzI+xL
         7/sAwdVeQqKR9t2/wp0JYX/bkL8WuLtjYVfN4xka6bdvRLnBVMNXcsIPPV3fklq1ZXzB
         reYyyHWmtyHslcehMPcHhXNxMEglyr7fXzzWk/9lEgc8rLsboMUmJgWFM9BArDSSaktB
         LJK7GEWvIGuQUfCMlytdZp6KDIGQksC7JlhghJuCt6YD8Krbh1NfAgccooQdKj2EhE7O
         wsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335934; x=1796940734;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        b=bsTWZW61LuYBmAwlP+lhq3luyT5KWnKdve8LExsigGhfYTT0OnTVpLzZoS1JUuS2Pe
         EOEXJqJRa2/ty9NPHpNo0M3DyZMJeCIiew/ndqb9pRTVZJTqjMp3oVtc1ghc+J8/KR77
         TCllkxs5yv8Dpvinrg+ZLDJ2QHryjatDPT0zwVHNFGVAGAe0ubcnoG91QMvdfr8V5ibF
         LX2sRjPJbZV+4qumhf3BnNhpxOziTQqddS/7vhZ5LyGf7JdmY//r6gV7e7fmXJls6JQq
         A82ydih+3YCmB8UIi9nl13rKLrZN41uKgulVc3E6IRGzKDaaTV46CTDKkRrAvd6VJdnu
         onnQ==
X-Forwarded-Encrypted: i=1; AL+hErGCHvtEecCwZs4QFi42f+y33oTc5HgCYi8woVIzFXoerfw7FT97WOhDWGNOoVkWVjpVhN4KefIn0CQlrNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GxhY7bm8biLJBxbWbWjdD4nlzsnr/yUMd1ngxHQjy1Z9RqyRF
	IlaPBLodfAJO2oSgM++Q6rUwipT71h07Zcgy307B7YncurGidjQgrPQzw4iSRlvYqOw+DDJen/1
	Thra8obgK8GsRDZIr3wTlB/W1xuYXD8I=
X-Gm-Gg: AZFdTZe1IFd1VgZsrlGo9QqkzXFX5U+I0zO8a7zJNSvuYiSY6SR0OC9H79j7tDCDScY
	3CUj6vGU3fYhwYHE2MPVhDkbHau5uC1xyLIsROFt+XrUKnUbhK1VMWwAuu9wdTbxSXdMt29HhTN
	ljthTGTyJZgDeiHFTSoZ1L34ny8e44C0xIP1UvXKyqFQR8PzdjzjvTu0IVldi9rAPq7ekhZKxZX
	oQRf38Wdf6+pcCn7L3XlvM6vcfFl8GvXRT2nGHRhhIjyA/l9frw56KY2POUF/WSnEb07J9ID5sv
	C5r6Ylqz/2PR2ULG0OUF1475cx9zWdTvyI70kRpKlQrh2R2SWYwqEFv/+OfcMLAIL2vHq8Iwo7s
	0E6fLMo0ZONohWuS4EwD0poeH4Bsj4uT5pnQpHWHIB+suFeUyPxQECbQTzNEuemuP6gUyQwTPRi
	CTXTXrQ6JV+PMSQupBNzXxkCa2i86zCt8RtwiuAIGTvcTNIxJVzKKA
X-Received: by 2002:a05:651c:1b97:b0:3ac:e24f:aa11 with SMTP id
 38308e7fff4ca-3b0043bd7bemr512961fa.7.1796335933411; Thu, 03 Dec 2026
 14:12:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
In-Reply-To: <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 15:12:00 -0700
X-Gm-Features: Aa3M54rA7buOoyOSs-DLcdVneYkzDYdzlsc2s2aVWKimHxbMbByAQ1MPXluKu0Q
Message-ID: <CAKEwX=Phs=ymb2pEyTfKUUZWPaS-nH59ba1CDm7Hsxf+cHPXww@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Kairui Song <ryncsn@gmail.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 22, 2026 at 8:31=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Hi folks,
> >
>
> Hi folks - thanks everyone for attending. :)
>
> I summarized the points we discussed below - please let me know if I
> missed anything or misunderstood a point.
>
> * Control interface: Google is interested in a knob to cease zswapping
> (which already exists and will still work in vswap world). Kairui has
> a use case for remapping all swapped-out pages.
>
> Vswap currently bypassed when zswap is off; per-cgroup selection could
> be added as concrete use case arises (for e.g migration/compaction).
>
> David objected that a virtual swap abstraction should not carry a
> swapoff interface per se. Folks also asked whether making vswap a
> mandatory layer would make the implementation cleaner (Nhat will
> explore this direction and follow up on this).

As promised, I gave this a shot: I took my vswap patch series, and
build on top of it a couple more patches to make vswap mandatory and
rip out all the shared path. It massively cut down on the amount of
vswap checks (the only ones remained are allocator path, for the most
part), and has a -500 delta LoC overall"

https://lore.kernel.org/all/20261203220010.1302207-1-nphamcs@gmail.com/

I then run 4 benchmarks x 4 different kinds of swap backend (zswap,
zswap shrinker, SSD swap, zram). Numbers are in the cover letter.
