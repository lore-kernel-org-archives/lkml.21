Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409060;
	b=VFdeRDkhDqYgTMB6/epp29nOnpMLpZo9bua+u4Jw5aTYEe6B4J12ATUynOu4f8hRHiaB
	 SFSAh5EcpityjAnSgyAsP+qePP73Krqfpez6CWJUZ/DwHoMy5U3zJhrPt04b31vSuZ5m9
	 Sq3vKly4xxeFou9eeL1252DcFma7sENcOED6G9VzXEWuInnGnH1JDwvTU1NNrOUVmBIH2
	 /6E/MmMoxEZVGJ9OMOWczCg0Jw/HdjEYJTyyowIM1LegvSKh9QHFhlTAyZMMnueLgtPdp
	 fCcdGUqwoGUfcaurllaKE2E+N1Q3vjtyPuV4vQzA1Z7hHvVYcjGPFU4LiXpIa3toxDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
	b=yYJn8ayKRcvzEBNy62VxGDZpy4mwi8f4Knl/Sb1Q1WUTv2POKT/LeT7T7gvpn4+4X3PR
	 zNafsLjgtkHRSFJaqwnr3oykQ82/xl+t+q89Ft9n3dDZEAMItpCzRQ8e5OpwjdBR8hUt3
	 CN+D6Fh9nFmFD7RvEpT5jZEzyuFefyNBm8ozk1Kx2Ut4+WU9mLSNvkJXxP7+Qg0JFpuXg
	 3RxwpwJXJyjyCw2PAaCLLAYxqi9FZ3vWIubAn8MIQAEkbMHUfEoSY714Pn9kH9tDpzxVV
	 oHdLguwjYAxCKP2Zelu2QO/7iIEAirvUvbrrMyXNwZbqF6Y22giEKR8IFK7vYx3EBZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RicQt0+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F681606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F681606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RicQt0+o
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1652715f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409058; cv=none;
        d=google.com; s=arc-20260327;
        b=QdQxil3srdXPQWVqQcAR3TXj/U39vWk5tTjhYjDmbP7jkL4SZ50inXPJfGMlw5LQTa
         obXF7iZyWEoH0aODa5tR4it+pDB9v0cCdSeTK3c9ZAs2azkZjxOMHWgIj5NJbjhDwSlx
         uE0lxW01XmtEKJg+yJf+vo79YmtgSCU5+4nQS8Xfc4Fvqc8HgnJPqxldsTL108KHtu4a
         oVNMC/6f/HZ4xxDLmxt8LWknh802qyxrLK8EYIpxcwhzklzCgsKXDvLOzmArs5wVW5yM
         Z42w+HaCSBZ95M0fpnUXY1SnWyZ15xxQV36sJI8HLWv7L7I24ol8Mc+XouaGwMw6vAve
         IhkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        fh=VW80Vji9P/qh66Zd8M4V+j1ZRYj3L/kT05JHXo0kD08=;
        b=a2YHL3VX3gX8PU/YGoS8l0xwq43ahP7J8QYEr7JtOjUaokARJPRO902bc/Uvt61Vfn
         uVE15DAUwnBY9ZFISPcR42md59Tle7aksOdby9m8lnDFNYWH5u6cHgHWnr7dHeX73Y9m
         HD90TFBcFQT7D2A4wnvwz+JjcVRedS0OMWZAUWXiRtTAPiC0XLTtRYGc+zmoPuPZZB/R
         Oged04x1RwORYqCzm32Q50alioaMW4zoGIFTjRf5EQ5AJxjJhnwxDGzZI+cM0pwhGZfi
         8Nsb3XF66CgjFVOtphoovZ1aqsHzmNLOQQTi7vTSsL0GpIDz+4Vqi3C93iZ8o5SCknzi
         VYrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409058; x=1797013858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        b=RicQt0+oxrzzNT5pWq04yYzuqpe1r3I68kBlKFaOUMKEXZfYoTwcXDPC/ay7VWv5pf
         DUX0TXFwJY4RcbYFnhG0opI9OmDttYwDWrz55tkGn7PkUa+rKas7Nx9Y6V+jlsxRwLve
         1O7pmJfV/nF80V+mbpZPJOgQkMEH+Uc7LtHbUTHZ4tdf7XdcCNIGaaaQmnrFnwuAIIrS
         D4gp3sTIeuUibBuroczgjC64xemmZ/gWjBaz/3QfRBrHT/xwbDkBB6dFcXlA7ti7mNrV
         UENUPrv1/lReP5WNTVQ3b6Cirz/t4EmFD54qLp4lwB3bYBjhi4kcM2R+HEh2v4sScdYJ
         HPmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409058; x=1797013858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        b=syp1yd9aydUiW/EDD9Oy0RIEY1yhaZKXH8gaYgG2BeamPMTqnsu04y1a6sqXPk9qW1
         aSYnHj3LtzDu32l89Sy5gfI6fvVfzMJhBk6SAX3wC49M6WGbNE561l1RoRinJ0qmT0hH
         hQ6XqnpriUpp/Ed3eKQnjo4gyfsfHruXNaFeq+fj2kGRIGuSA/hDVAHAkkBs26YrjCFM
         P+m2B31XJzXJVHaW/lWsXS5GMQdqiTLuz5DUxH/KSglojLcmnx5b0P/GCDtxbNznpgNk
         ckb5/aS/grgH/7Lg9IX2HvXnZ94iYceOGSvbQdeP4oByEMhlCBrh4nxethKqND67zlFu
         WDtA==
X-Forwarded-Encrypted: i=1; AL+hErGUG82ygJgZNuJEjI20btaDSrVTd8ZBKDXgQ22kyASAQHXJkV4JYQhS2U1zCro7GWjnY3rDHA+/nDtHlwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4ZSV1hknWM8oGFsdp9FCWy7g7nFK6Px6obIel4lVJ1bej2zkY
	lLhkntzNPZ+9hdJuPiaGZLK9yGyHw+jn82eGaZDYUEAGzboWKeFNHdQ1zMDL7exUm3ILk01FdgS
	p8INsuZyJgq1pt6SWIVHB/5UAUn+L32I=
X-Gm-Gg: AZFdTZc2QFsh445LSqQNkaZVo1hsROU8iFL/LJCpGY1fkkNaf3PN9jCqS1JqpmxqUqo
	Dtg4Tx0OUosi55jiZjMXsPgeKVbYSZHQnBI+3ZA5PPhmYBfW4DvdXE8kw4R7RtKwyKxMNNtsQ++
	BMO6OFtmd7cwnumRofUpGscju5M4VYjyhHpsoNgF2BEwS659pWJKsIHvEtMmn1rbPsC/dvy99u4
	ZRecfiAm66yOcG+vSxcPQHfkpquzfPv8SqpYepLM72df46iZO1TPkPvOn3weHUtTNA4nifRs9fW
	AS/Ys80E+5K2JVdpkhF+k9JVfkgC/dEihY9x9Hdimn3fSNmoFqrN8xNpYpak82/l3o4KSZW50jI
	sLx18tuGwiMmYpfWz8Bc5+iczXk7UM81a+AO/r1FqtlnshsQkqMWQMRkfK4ExQRUWXDkC69S+UU
	22nS+q9RcyshTrSJzBr/WkZxt52JhOX9fPxzEHMLxI06Vw7SGwMpAVr8S+SmH5+ClsauzE8g==
X-Received: by 2002:a05:6000:2dc5:b0:4a8:f1a5:efbb with SMTP id
 ffacd0b85a97d-4d1ea1d26a3mr6632274f8f.12.1796409058271; Fri, 04 Dec 2026
 10:30:58 -0800 (PST)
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
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
 <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com> <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
In-Reply-To: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 11:30:46 -0700
X-Gm-Features: Aa3M54rUmAZJDWMkl3v8Us2QAIxMOb6eehL9pHO6gvVOXrBI4yBsUF0gSisHHhc
Message-ID: <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Baoquan He <baoquan.he@linux.dev>, 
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

On Tue, Dec 1, 2026 at 10:27=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wro=
te:
> > Ah I see. It's logical footprint, but enforced on an allocation/used
> > basis rather than mapping (i.e address space reservation, which
> > existing vm.overcommit modes regulate).
> >
> > I think swap sizing is still the wrong interface for this. IMHO, it's
> > a crude emulation, with some downsides:
> >
> > Say the desired logical memory limit is 4GB. We have 2GB of physical
> > memory limit, so we emulate that by setting swap size to 2GB. Now say
> > I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> > allowed, but you'd thrash prematurely or OOM because you can only
>
> I think you and Kairui have different requirement and assumption in mind.
> You seem to want the maximum compression. (Max memory savings).
> Kairui's usage case cares about the consistency serving quality by
> limiting the total amount of swap (a bounded performance penalty
> caused by swap). My read is that, page faults have a much higher
> access latency than RAM. He is trading less memory saving for more
> consistent run time behavior. The compression ratio is determined by
> the workload, which lacks consistency from a job scheduling
> perspective; he does not want a high compression ratio if it causes
> too many page faults in the worst-case scenario, which would impact
> serving performance. It is OK to OOM there, because if you have too
> much swap, your worst-case performance is trashed anyway. In this case
> the solution is to increase RAM not increase the swap limit.
>
> Both requirements can be valid use cases.

Yes, my personal use case is closer to the second one (maximum
compression), but I'm actually describing both use cases here, and I
think static sizing interface seems wrong for both.

For the first use case, gating phys mem and gating swap size
separately is not the same as gating "logical memory footprint". It's
essentially the equivalent of using memory.max and memory.swap.max to
simulate memsw. It's not quite accurate tbh. That's is my point. The
user is only still using 4GB, logically speaking (1GB file and 3GB of
anon). We're violating that guarantee, because we give the host 2GB of
memory and 2G of offload capability, which fails to serve 4GB because
we incorrectly predict the split.

>
> > offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> > 1GB of file cache does not fit in that 2GB limit. If we can just
> > compressed a bit more all would be good, but this requires knowing
> > apriori compression ratio to properly set this limit right.
> >
> > It also limits the offloading potential of the system. On a system
>
> Yes, that is the desired behavior for him because you two have
> different constraints.
>
> > that relies on proactive guest-side reclaim to overcommit VMs, we
> > could have offloaded 3GB, but instead had to stop at 2. This adds up.
> >
> > Unironically host-wide memsw is correct semantics here: physical
> > memory usage + anon offloaded ("swap"), but irregardless of split. I
> > think this calls for a new interface. If we're going to design
> > interfaces, why not go for the right one?
>
> I see different usage requirements; there is no right or wrong there.

Ideally we should support both use case. I'm trying to think if there
is a better interface than swap sizing that can work for both.

Anyway, as I've said before - adding interface is easy. Removing
interface (whether because it's the wrong thing to do, or if there's a
better thing to do and that better thing might not be coherent with
the old knob), is way harder. We should be more conservative, and
expose as few knobs as possible in the beginning, then gradually
expose knobs on a careful consideration basis.
