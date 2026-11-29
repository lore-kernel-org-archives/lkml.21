Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795973151;
	b=0obXBdF9zv7wyz+CDVVvl1ISIcbWOS+VkvKbqqAvbqDXFiTfZZaG1T3pWvns3YzWlZqV
	 Zu+2pVZxCS2DcJ2CQp64551EcsPhFI6/ztFxy8P7XRO/0D1Qrnz63u2mhVumcSdIPoZLZ
	 /wtw3LBNZ59QzZlif+4w6lmQNSm6z84bGqg+bwv1HHrA/K6H4ALZ8cfOy8nkv8cuiVlTZ
	 Q457zfCCYSgatvZlaPCsiYDOO/LkRtAFwLmrHzF33VDYnMy0F6N1GuTk5kS16UGhFFlv6
	 bM0WQEytuAVVMGWY6Q/YtN4AdX2pT9KNgpIGXV7Ti2UfFYMKpBj5qZHW0p0RKr7iAAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
	b=Hs11VNveZKdBBov9yFNlEegwJqib0lmKPY6IebuPuuUST0Oroqg/FbGnxvUDjFZg+K3b
	 IO5LjZk6u8c9XJowt+MehfKVY5zrVB47dNwzPJEQVY7cEHQdk0jO+qX7OyTJo6nSKrmEs
	 8XyjN6Az3nmIz0knajCt9XZCkT7nEUDCdMBPaXJnkYkwKYWi9uF+bri6u9VgYGddJumoT
	 zWck/i7IlG8lKe+Vy79gTfFtF651cgfEKc35Ji6SMJcF61lzyW5WU7uDSZ3ihcRXdngwB
	 9eOQofT7g7KMlm9ze50FOz+/5qJ2reaYhwNnpRbTznv4gXRS0tWbH0mJjN/1KLsGC8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bG4zDJwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C47606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C47606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bG4zDJwc
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c40e30c26a4so1885765066b.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795973149; cv=none;
        d=google.com; s=arc-20260327;
        b=HdtRLHuG48Q1PMKwIOWafBu3HQsrHiXy9Uu+5DQEEMtPARbNxvHEhX85wzrYhi/JyR
         lbjfwRbUtODqaPgC0+5lVC4sIIa44PW+oKV5ujtiFO76P6Ef1L2bjd+jq5FWtPm7/OBX
         iefaFNXXNTCZosh5BC+jiQ8eZ5krwnfpdRNkZMexgwz1FQFIr4eOPMVfk6+cGWheWEDX
         LI9wH9Y2pm3Altn3pD6RPhz8ePADHmb74IOwlfc2rIaxEiKfAsNW/dzwnhPfknxU0M/s
         55iGFsyt0m6ggIXLEwwNYt1niXfEDZVpFiqJu3Xk9YjAGsGNGopbZRoEtHLaam6jECZI
         7WmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        fh=4ugOGBN0Nyck4AkjTia2HYXp+3I1EKuLi01A+GK+hOE=;
        b=RoUzco1Hg0FNBWbgct+9o4T6BZLbglm1It5ey9JRuecl7guITLTSFZYg9Umrq+F/zw
         7UfY/xeWJh3222ErB2eQtuPSQp3kPvlk9ql7vCIAmxCmxNinjlxcM43CoqCj9bGj9ba4
         Zcd48df+UIKrJjLkHupuO/jIpUnayLe0Uah02I628gW7ogwjKGHs3SLTv9Zj8v8XnfR4
         lXJCbKh64/9j6AnMaIH/Flj7waAnjx4+bbbwXeSO0N/VAu/dq1/pQn3e7xb6W1bflVe5
         j/CArlHd6IST6rTzq5JqSIz1QItyNCd6OfqDUeYHLGtCYlnIPNXUz0svr3jUaPfpOwKk
         wrAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795973149; x=1796577949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        b=bG4zDJwcyeSIC/NQ0DOOMpjYutphEXICnXp+YheCXjFBdXt0eGzfRiTMDsnfSrkZC1
         91qKClPy8bzCn8DOX+njFT/6bASuRwl3co6Cm/YYb75vnFXz88IYzrWWOZ/8NV1iPvOW
         Vb1k4ukIVdCfFrF0dAuVMs/YL+IwwlrrCJTOLxJ4kiB28V8q4JZOB/PWyOmepwR6NEiM
         Nnxw9e0aW+Xf5mV7mzbf1K0n56Lng8oA/MRwBs80o1KEjAmrqD5yxE5RTWpZmSbv+T8k
         w7c9aBCzt3Bf4zoCWkRBTd378rGke24en4OUfbJxzX9hQmX4nwJERZOG+dQYg2JpZF6Y
         lbAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973149; x=1796577949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XG58G6CKmVTx0Ox4RTTyWtQXpA5N7PnoEElL0HhVAA=;
        b=MdmzFu+o4UPmw+7Sl4oYeS0uXBRmZNsWn1wQVyXHsZXUACIIKrGHZg7fWA99JkFL+O
         6jybFxdaYC1XSw+GZJmz0q33pHK2bsecdm4flKOy+F43Q5A2QEDUq+CL2CPYFISvJuJk
         qKKDPy3QjMkI5uZuv0pv4GteXT7XM5FNZnDH+tBZ5Q1UBcyagoraWSrV0zZQmqCpKwO5
         FyIKq9wM7kOzDdEzuPJ2P47iGUrFkEgXcoUNHsNTET7jVpFilq+LqkjJKujicogNRVf9
         v7NveZ0kurinENF2ilCtYv6djxa/9nVOn3BeXjhqlBTDUznZibX7Zd1dxkPoa4NgjZqE
         XItw==
X-Forwarded-Encrypted: i=1; AL+hErEEKaJ1xTzpDo8d1JP40k5KrSMMyQWW+1fo8gKkzxaFsSPuZWDGICLaZt9UsRLfYMcIDsToNMb3Ri/hSNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FkoIRAJMJYdBWlEzdf/2V+1ZtR9O4tTjVON7eRM3X+jyfjjdV
	i+EvZy/XD4ZW5aa0Kue0LwLA1xzYLdL9zDgh+0fRa5UpVdv63giXKmYu5E0GqQYUiFuhkVEkPyM
	RihShpHvHuIUj+UT6FtEoUp2r/8I7Pgw=
X-Gm-Gg: AZFdTZcfGK1uDgd44nHSirI1qG8SgSxFW+I1XcTxfWog4uyuAUAoiy8ZUUbHYeIHFf6
	WNkgtTvrUIpe/egBcEd9DKnam2xUL3OIWS62ytoUwP0oq7Xt3Wb4n8qKlZGq3JJlr2r3/E8Auro
	d3hkAhwyAAk84O04OcBOAt/6WJLo8bmagkx+NpEyPyvz0fRj9LrQtcfRJqdGrxKnYFgOjZPDtD+
	4rXglJGExCifcSE2VGZMh5rvdbxDvMj2ZXeJebdUNOfq1w3bZEQItr9XNgbXaDUBVoBxvoGXEhQ
	as8F0SxWvkuC4g6Z4YJOdrnlmYFqoQiPH6csx2Im/UOnGwNYseLnziLEDXvAVCja1XfhH+gAJSm
	FrK+67Cv47WDjJOV70dDA6xxrPoQpRGoFzx/+r8IbnDJ/XOmFqZmxlCi4jxVXz+JAo9W0y9R4Wf
	dGT714qDm/NS7aylk9
X-Received: by 2002:a17:907:8745:b0:c2e:7fe7:2898 with SMTP id
 a640c23a62f3a-c513a82fa27mr2272432166b.12.1795973149045; Sun, 29 Nov 2026
 09:25:49 -0800 (PST)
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
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
In-Reply-To: <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 01:25:12 +0800
X-Gm-Features: Aa3M54qTZ90ox8-Vzz8q6tqquBl-YHIcCJJs6R4KWXbxoXsCrGlTI4k6IPahK3E
Message-ID: <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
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

On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Wed, Nov 25, 2026 at 11:03=E2=80=AFPM Baoquan He <baoquan.he@linux.dev=
> wrote:
> >
> > On 11/22/26 at 08:31am, Nhat Pham wrote:
> > >   - Orthogonal use cases and concerns:
> > >     - Cgroup-level logical memory limits in cgroupv2 (memsw?) - swap
> > > developers will follow up with memcg maintainers.
> > >     - Static sizing: Define the host-sizing formula and decide whethe=
r
> > > another interface is needed.
> > >     - Swap tiering for cgroups: Explore backend selection when a
> > > concrete workload needs it.
> >
> > Youngjun's swap tier comes from concrete use case of his company, it's
> > been v11, he presented this in LSF and LPC.
> >
> > [RFC PATCH v11 0/4] mm/swap: priority-based swap tiers with per-cgroup =
selection
> > https://lore.kernel.org/all/20260916183437.2946306-1-youngjun.park@lge.=
com/T/#u
> >
> > This is xswap road map I shared with you when we discussed about workin=
g
> > together. I also mentioned swap tier in road map because Swap tier is a
> > very important feature we swap developers plan to add.
> >
> > https://lore.kernel.org/all/al8ohWshSSZ64AtT@MiWiFi-R3L-srv/
> >
> > I thought you had read them.
>
> I put this as "orthogonal" because I don't think swap tiering should
> block virtual swap development. It's probably the other way around -
> swap tiering makes a lot less sense without a virtual swap layer.
>
> If you want my opinions on swap tiering, you could search on lore :)
>
> https://lore.kernel.org/linux-mm/CAKEwX=3DO-_OZ8x0UC96a_k+0eZfAE+mWMWDdn6=
8uy1LHRq=3DJC0w@mail.gmail.com/
> https://lore.kernel.org/linux-mm/CAKEwX=3DN2XcMHN1jatppOk6wnmz-Shab5XMtTt=
zgYOzRvU_6YFw@mail.gmail.com/
> https://lore.kernel.org/all/CAKEwX=3DNfSy0XiD_UMsDOHGCwpE7sYmBmhV4Y9vk_cb=
nnr6J6PQ@mail.gmail.com/
> https://lore.kernel.org/all/CAKEwX=3DNfSy0XiD_UMsDOHGCwpE7sYmBmhV4Y9vk_cb=
nnr6J6PQ@mail.gmail.com/
>
> I did review Youngjun's code, pointing out some deficiencies we needed
> to fix eventually, but I did not nack anything.
>
> The problem with that series is that the memcg maintainers are not
> satisfied with the proposed interface, and the lack of writeback
> support (i.e data transfer between tier).
>
> I also raised a similar concern in one of those comments. And it's not
> just a nice-to-have either. We can get into LRU inversion scenario
> because of it.
>
> FWIW, virtual swap IS a step to resolve that problem. It provides an
> indirection layer that allow you to change the backend without having
> to do PT walk to update the backend, or repeating the logic at every
> backend level. The "V" in VFS, so to speak.
>
> Similar with the other items on the list - memsw for e.g. I made a
> best effort attempt at least to make vswap work with memsw, but memsw
> in cgroupv2 is its own conversation.
>
> >
> > I don't know why I couldn't join meeting last time, I tried at 8:05am a=
t
> > my side, kept waiting for people to approve me until 8:30am I was
> > added. Not sure if you guys also talked about this.
>
> Hmm maybe I missed that notifications? Apologies if that's the case -
> I do remember letting you in but I wasn't sure at which time. But you
> were eventually in right? I remember you commenting on some
> overcommiting stuff.

TBH It's unfortunate that Baoquan missed about half of the meeting :(
, a lot of shared context was lost there. We can have another sync to
get everyone back on the same page.

On the tiering topic, we've recently seen an increasing growing demand
for swap tiering, due to LLM sandboxes. This is fairly new to me too,
I mean the underlying tech stack itself is nothing new, but the
requirements are quite different, and tiering fits really well there.

I do hope we can collaborate better on this.
