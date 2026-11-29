Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990376;
	b=NicoRSaGnylOpxiE+/L3BTTSDI5/cHNgkkjDkzq7tjz1AqCy575UUN/XfKvCYI6CFXev
	 cK9aiOggZyz10wXNj4+vSdo5CHk/sKALSPlATOnLOfYsxfDa2GrLMRgs5II1BBGhyFh1+
	 SdJ/sY6uJzMszb7TjIjrRPvhEvwpJT6lxX8SOWkxKMNGcd23dJ7QW2KYCOsNrm0eKCSiW
	 O0l8JWE+mWJfS44GESv4f99INxZG6QM5ePLLQG1P/i1KNzOGC9Xn8I7tSA9xsA4brlpOd
	 U73d42wexrP+b4dGwNfwqzPDzzBGpC6//7IVjDJNAAoxkxCyKCQUlJHiqKzOm5eGN+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990376;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2py5Grriz8RKgUnBY+fkVBBh4YEi9cu14eJThwGtTDo=;
	b=rtzTMPduGmJm5kbceDD5UUaL6nCVvK/IocgS00+3RYJ6RPpnl6En91jwEa/WycUUYf9X
	 RepEfrbDhfg0iud9456skfxBSyppLdDnfuehnvMlsz9qbqlOkFoMsnUSg3LmL9sIu7ZMk
	 q6bdA0d8GPe21KbMn/TbMsyqwUsFMx77Rg0HO/wJMLgSDfR6q0pYltwnw8wmabMFn8MDX
	 7FBAJG2IzUebpEUU25kvW4qmyNuDBZNJh0zU/YoaSWr9lHEGjSc8LogKQMUevmgQxn/Vz
	 8jEzMlOgNStUnlduLeyGKlJVHkusFqpL7p9Iik83ApVE8J1y1eP54hHK4/S/2Eetymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2cFrYkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70705606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2cFrYkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3331F0092A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795990376;
	bh=2py5Grriz8RKgUnBY+fkVBBh4YEi9cu14eJThwGtTDo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c2cFrYkSiAoXcZlgbxq5auMA/Ebg3Sgt82aE+LqV8WzVF8ABn9QyU196U2Iz8hBLT
	 J/G4BNJoKq9ahoNc8bQvQUctnr9bWb547h3mb873e/ixTi8js1wzWzP/yFaGPDNd8c
	 FT5NTb+DPAOCTt77gl0Z5p1LUVKkeZn0OnntGT9bVXBWYdml4GUAUuMrz9MeS54HeG
	 lqO7RrwOyFhoxYLr/0NfD23PARff5qpdAVP/DTr8Q2lBH1rjdOf3M9XigTqSG3IyoO
	 6Qgd6P1CCZD5gr5YgvAZOmz2es7+v6gY710IsDdt5ggy4Tp5gSUkEFHsQdXxgWbJb4
	 9mH4BZm6rr2xg==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b596afb4c5so11431304a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:12:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFNU7OlCiF0s45hWEW3DajEuaTuY0N09K0x28sgqzcul7TlXq8K67WgWolA1cl0NEdHwAOFUcvUyc2xi2Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YL+dOvAOl2BYxEoyjm1caZgnNf7pkhMuJJ5eOaMJ0JHhYg6S0
	X6abUTz8tGkCcTlXPg1N3vcLPRhYS3/axFr6PuOaRBFG8CaybmRkRnzgi/a3oKcWlyWXIRtWSck
	neyQKzCFH3X2h8kzqxIGbCyF+XyjP0Ugd1tHRRcRJ/w==
X-Received: by 2002:a17:906:1103:b0:c41:1e13:4ba9 with SMTP id
 a640c23a62f3a-c513a52dc83mr1835465466b.6.1795990374614; Sun, 29 Nov 2026
 14:12:54 -0800 (PST)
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
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
In-Reply-To: <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Sun, 29 Nov 2026 14:12:42 -0800
X-Gmail-Original-Message-ID: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
X-Gm-Features: Aa3M54p4CoYpzCWzttfelWIfC5jkfsYxWoUPiYA9WWfDHsSgcaMxhkmLqxVAbnQ
Message-ID: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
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

On Sun, Nov 29, 2026 at 9:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wro=
te:
> > Hmm maybe I missed that notifications? Apologies if that's the case -
> > I do remember letting you in but I wasn't sure at which time. But you
> > were eventually in right? I remember you commenting on some
> > overcommiting stuff.

He was admitted to the meeting late, and the same thing happened with
his rejoining attempt from the waiting room.

> TBH It's unfortunate that Baoquan missed about half of the meeting :(
> , a lot of shared context was lost there. We can have another sync to
> get everyone back on the same page.

I took the liberty of sending an invite for this coming Thursday
Pacific time. Let's put some discussion there. I would also like to
discuss some other swap-related topics there as well. Sorry for the
repeated event spam. I will set an end date properly next time.

> On the tiering topic, we've recently seen an increasing growing demand
> for swap tiering, due to LLM sandboxes. This is fairly new to me too,
> I mean the underlying tech stack itself is nothing new, but the
> requirements are quite different, and tiering fits really well there.
>
> I do hope we can collaborate better on this.

Yes, the VM usage and the LLM sandboxes are something I am very
interested in supporting as well. Let's see some proposals.

Chris
