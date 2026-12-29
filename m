Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519888;
	b=Wa1LIT5HlxF4TwyP8NptBuMEqu8dVvgfU59RvayjNrs6Vncdb4aOpcusytnFxhdtvySg
	 Kbqj3U0xj0uTMi0Ca+3iKgiL2uIp6brEmUh+U46tSvPfNKCOxaIY+5x889M4GZDzEECAl
	 ouoXeZcyoDHxh4B9JVAS9WsVlVKZc9NQWT+1u18gT2rmCA4PqSWIcmS66ZbUTqPMo8aqL
	 FhN/JbV+NEQ+7hzCCGXDbe2M6QR3ZaLM0v5oV7+6orKDNDrCGzjlaoIB7TRBH2xee3wyj
	 xf9Fipu9t1uaW21N7E0eDazl/ZZ1u06uo2Z1hGL8h3afghdxiLESkDRAmZ7wxyDlQSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519888;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iu1sfhu6LQW6NSOo+qII79HI0eCsuHaqpqVxPtTa7dU=;
	b=iLYPOGL43hmXA+PrlduJzt/mwOedzxBpNlElxsaYjQktanPnSmx5gWb7mNmsXdpGa53P
	 8zx6PNCuAoX+IYSouW1vacMUSjlWxrycWPxe3+vxUe4VontuiRYbntuKDNLbUBhgAk+me
	 J5FjjjLpxa+r18ZFQufYpgnvAA+RUVc/TACPQSqyQU1hm6wwVMfZYeNiqco1SObTMVckc
	 HHdVO/gGxKpbPAQFX4F796jRMeG2vFgslPzDeNZK5z2YEkLWAo4g2bGdA9QND3ZZGsJ5w
	 kWyY1bdeXhJ5yI0Hz7/pvrbSHGykjI6kcb4lc3Ydl0iU+hUeUHkYNUm8qM0AeuDLvTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUVoLYLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2BF606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUVoLYLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1D31F000E7
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798519888;
	bh=iu1sfhu6LQW6NSOo+qII79HI0eCsuHaqpqVxPtTa7dU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VUVoLYLRhznsGbC57mGsMMeEKCSKaDpG9chKCPxhRdVM2HarveB14nIK7roMpRRW0
	 ThpzKjS2USeKmCOwvo2jFmMTpCYodZiGdECTndD7u7WkHo0jdzamMd5ctV7TbCprJ2
	 x9q8ySnnA2Cne4YsHPf/XJ4q7zKbcSoQA+sWfJsw+7mLjjMfCKZpbJvbLeI09YAZQj
	 PMamD9gl92Rcw47PIzq/fbigg6xccp3r8Dr4Sivp0MFxO8UpyqFx2tT3fTAsZbheNP
	 jfkN/a3TMdspRMIsUoo33IugExBZ1oZBJfvAOTfV6GXCWydSifMLBOcN8fbMmjxMJi
	 lV5tvYPZDE3BQ==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c9138f7edso751715385a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:51:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEw3CH2+5SH3lx+vNpNT9XeV+n3lBk7lA2tJV94y71w3P/CG0FRxbc5cTsm+hCkQKJIoIRHvxGrc1EMEWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT4SxvhRMucwLJ/wvt6J4liSfPtdxiE03OV8ic5Ko1l/izRCmV
	lrYH83/oLpCJxmYFlftHo8acm1wV0zW+JC146wm2CeJ9fW5h360RoS1Gvz7WdZhci97soy7VTNj
	tpOyFrEnMFSszhqTOo4x5OVuVIR0Zl+w=
X-Received: by 2002:a05:620a:4443:b0:953:de73:4571 with SMTP id
 af79cd13be357-9562be12249mr4072022985a.52.1798519887795; Mon, 28 Dec 2026
 20:51:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
 <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
 <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
In-Reply-To: <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 12:51:16 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
X-Gm-Features: Aa3M54oib3_3L8hCwyK5b-s28oJch-ch94DhW0AqXUGKu4AbRwNaiNBx-lzXsF0
Message-ID: <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Rik van Riel <riel@surriel.com>
Cc: Matthias Goergens <matthias.goergens@gmail.com>, akpm@linux-foundation.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 9:34=E2=80=AFAM Rik van Riel <riel@surriel.com> wro=
te:
>
> On Tue, 2026-12-29 at 08:35 +0800, Barry Song wrote:
> >
> > That said, I think we might want to avoid adding a
> > current_is_kswapd() check as well. It may not be worth the extra
> > complexity for such an extreme case,
>
> I suspect we might actually need that one.
>
> The rwc->try_lock field also controls whether page
> reclaim waits on the mapping->i_mmap_rwsem(), which
> could conceivably be held by some task waiting on
> kswapd?

That might be another reason why we want to use sc->priority =3D=3D 0=EF=BC=
=9F
as kswapd won't get to priority 0:

static int balance_pgdat(pg_data_t *pgdat, int order, int highest_zoneidx)
{
        ...
        do {
                ...
        } while (sc.priority >=3D 1);
        ...
}

Thanks,
Barry
