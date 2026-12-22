Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973351;
	b=ZQCqRROtSbVuSq9PLKVSDDnh08M5513J2Tt6RxY/ajIjshvCQq3lZ1gs+RzygwtH7dPH
	 WrCHNQccbjL9/UjEhovyvYopKH0u7VAVw0xJ7wjePsabsGHxMwSTawrvd6UcHwrYJz/jp
	 /267hXTYkLA4XCmiq1Eb/BqIDCpnhjVvkZzHNNdH2vUVknie/7/sNzcWuS5o9mLriembB
	 ak5jE45aYtarW8UxVYoOfo8OSKPnYlrlRBzvuRtzoUVMEFs6PEjH2zacC28D9Tx0e1P5y
	 6o4sInKcQqUpSBblTGk+YdPvEiKWig+oQVJfHKP8mlRdPLOxjow8yCbbJOSo+3f5IOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973351;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AGpYNZ3E5IY28WCTOC1JhEFqWN3dJMTCiND8aZXW4T8=;
	b=AYY4/8QA3M/UC6f+5obe58F7y++aX1l5A6Yy4EM9YZfWLCP2En76tQBXDooHIX3kJ/0D
	 Y9kQ8ComHlZFfQ7fvL0zYjIj5xq2oe4s5eIU7o9S2GAUMflOm5AyBTAAmYjPvH2UvLk6c
	 FyJRQxwoRiVyhl9ZmZ1VcQ199HH4u1fFl+gmU3hdyoZVVf8EPJPkAypeUdXWQIOIMTPUz
	 Ws8/5QdhLxWGKDea3tCL1/bhoOSs1MGkdVHVxEpv7L75DnD0frAw0IG24pYBfRDSEFsmu
	 Izdw5qjwWmRct2Yvmm+EtvgRoxdT2i0b5SuPqxJtgY296SwZVBe6kx+OnEqCEV1Y4DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLyXADMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA98606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLyXADMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D4A1F008B4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973350;
	bh=AGpYNZ3E5IY28WCTOC1JhEFqWN3dJMTCiND8aZXW4T8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VLyXADMDu6UOKj16U67aOWnDkz2ECC4Z3ABg0u/sHw8PXkt/e09NBYw1vXlbX04mb
	 fYXmnQgVHapd6WeLh8K4tGKOCEQJ6eGG3YS6r54QOmlWRJk+WWCU12Q6TAYwNbW+yD
	 WPv69L/utoNOEfS5o5/IbpxQ3IRErNWSyqOBp9pYiBzMLpP5TIidMSm7hmYdvuNlw/
	 BKHrRJVUSc/ihq8v1WXmpsJ+sUQTj2zcPRzpAk8f/2AGosmYZZ85pVhL3PzudEflLE
	 UE7oR+yUh94UA0Lm5m8mPcfh0pwjKFx3jE52rI1N8QweapvIHuBbts2QarHbeKSsvk
	 UgV+xB1YNGi2g==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c3441515fso132460385a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:02:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPyrRYhmVeL8WGZXMs/ELZR5RTEy07syyU0JjS4cI3WjmRoRPXva+ni6tx7pFadzg0nbL8eRVxSC7nTFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUo9GRMrX6hpT1oAQGb/n1kq5erBtIBqDnKkI3ZyQ0ck5brrHJ
	A0hHUI1IJ8cDaeN2FcgW4YqJ6gN8vOKWRtoRwqhzyIeR1kxvxEGnkso5yBJsDJFYQr0q+qe2WPa
	tAIZnwb1BeztF6KMysJdqF9skZVyIndM=
X-Received: by 2002:a05:620a:4042:b0:949:5cb8:6bd8 with SMTP id
 af79cd13be357-9562be121fdmr601995885a.22.1797973350246; Tue, 22 Dec 2026
 13:02:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797540904.git.chris@chrisdown.name> <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name> <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
 <ayrHA6xJEcxwqcbu@linux.dev>
In-Reply-To: <ayrHA6xJEcxwqcbu@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 05:02:19 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
X-Gm-Features: Aa3M54qhNYDhDe_FXtPntU_kzTWPteVXlQtaKaIa7Lld5St1_T9lVNHbU6epxL8
Message-ID: <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton <akpm@linux-foundation.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Stevens <stevensd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Thomas Andersson <thomas.andersson@gmail.com>, Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:01=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> On Tue, Dec 22, 2026 at 06:25:25PM +0800, Barry Song wrote:
> [...]
> > Hi Chris,
> >
> > We've seen complaints about classic LRU on Android with the per-PID
> > memcg model, where a single phone can have around 1,000 memcgs.
> > To ensure fairness, a full walk continues scanning all memcgs even
> > after the reclaim target has been met, which has been a significant
> > source of long reclaim latencies.
> >
> > We'd therefore prefer not to reintroduce into MGLRU the very latency
> > issues we've been trying to move away from with classic LRU.
> >
>
> Just to be clear, this "preference" does not matter in the face of a brok=
en
> user-visible feature, i.e. memory.low. So, let's continue to work on a mu=
tually
> agreeable solution, but ultimately, fixing memory.low takes precedence ov=
er a
> possible regression.
>

I don't think we disagree on the need to fix memory.low.

My preference here is motivated by a real latency concern. In fact,
the long reclaim latencies associated with full memcg scans are one
of the reasons Android-18 is pushing to move away from classic LRU.

While we certainly need to fix memory.low, I don't think we need to
rush into adopting a particular solution. I'd rather spend some more
time exploring an approach that addresses both concerns.
