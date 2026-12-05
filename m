Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434152;
	b=n/UZ3M7C8KxOevyLukoNbD6eDn2hp18xcr2H0RXJsqyoCpP8GQJNy4yzFqk3H/rmxZdU
	 fCsRI2O53e3HQemADWBZU8JGdc0t9pndF765RE9FNrVpKy89klFenIQY8sYRsQxKrBegH
	 xFV6pdyNEuT0iJO5hsNCcO3nKCD6uUzg8kTYiNZZbfxDSZSYzn5fP2A14J8wucpte+N/j
	 Oj7ShB/SoQ8P2mBzgwywajAn/sF5L4EgjXhEn7FruhzBrMxabGc0Md5AuVIa8ipcIjxVw
	 MuFjp47//3oE9r6OAH2app5Br9qSDtrB29qw96AxqY3eU85FMHkpZT2ONly5LeA/2ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
	b=vhqdlFVBuzL+h3dgXVZ/2AdTkm9VdwXu6xXebYBIVetehbA5ZcMAuv3xwDpS1hplq1Vq
	 g/ZJExH5hA33P0k90zyvcMBDD43kc+/VGz/0Cqi5QwWkRF2GGpecKLtiJ/BKKftGClvAr
	 vDb1D5YiW3SeFQFd/lXyX0ikyfLRYZO5+jNfOZMVrJUCcNarsNTMcJrClP1GQmvkHluSx
	 W9bea2ZAGsFetE8F7SFxnHTGWqLFSc0WcAO/UQ2oSpFAE5aE4slCz9pAzFuekZgChN8c2
	 sZW6vlWT612hlkvD60UK5H8ERwINTxh4+IjwQW6OD3e1PW+UtE/gjcomESA6lFS6tcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6GMv9Sy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7D7606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7D7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6GMv9Sy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so13575e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796434151; cv=none;
        d=google.com; s=arc-20260327;
        b=VGJTVGF8GSycnHpdpNyL3qi4RgfYVakTkjnKcChZeaG4k+Jqw8/rEh1bI7rf+4LVv1
         DZhrKAXcz4e6keXm7qCgyPy2YZsp5but89HlX+B1Qb5I3h+pOC1bMYAf54fWfV/OGOY8
         Z7qu9F/NZiOqqWsSeb/n9tQRdVHu+7fNYGp09gHdMH8x3jCkVw127ck2GOSdFI/VxU1r
         2hnKNJvUsEnDZdBR1fynJYrMOHSMZpHpsBbCCN2ppe1qpQ8PAup6xrJqKmbTtajR7Px3
         CIkDfqxXiqwfzCtMPW2T1sC3mC6icvDmFmiBdspg85vF0C8tCZCZpZMtOSWAkiSqyrvD
         1OlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
        fh=PVibi+tjt3N9NOI9JKo2CY8xWExvygIbN9nH+XkOmCQ=;
        b=sr1U4lufdPJaerjD3R72wYyC2bvvYajnhBSjoeGXEdQETxzUGaFZf7Hot3qBZcuTXn
         YY8TeDz29gdiX33qsQRwpJjlab51hHSIMcCcQK5/OXtTColDc+ZKRfCkbVr0IqoE1M2R
         +NH2fv8YYn0QBxED7UBp31shMM4LnAUyEmw0jD5AGMS4RHigzLGTPeaYpw0Cg+GK89yc
         HG3jPL8u7i0twoYm9pIIKqPQ9xAKuIu21ALFjoFhTajGv33qNg3Et/L+P0d5giKcR56I
         IHOir97ocXxzJYOGfdsSS9CQmUYV0qSTEdlGJjRJjBS6tWh3WAelw5btfhwz/x9eSI8Y
         PGjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796434151; x=1797038951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
        b=H6GMv9SyJ556PfVg1QZTjahdNUk7wjoXKsd7urbSTe4iRvvOXXzXgnUks5mVVPqsJ/
         mH3kHx50Ly9Cvy3P8zOtPKjx8dVO9ZQPL1vqqdj8LhF4zEbMxYaXdIOO+PY2LU/caRwf
         aKKr76vnd1VnUKQrW8uB7Ahc2/hIvLS9KPimTv7UaC7w28RMjgPSxyNLpzw1ysI5oqnz
         nUa3IczjCsX+qcQ0nv8TKgdGTi1gCx/rp/eTFo8efZV02gZkRhZWDHbdCYvMGIuidvu2
         9BLPufYSqu69vRfUcH5uK5qhsa/+0pHeLH9cRlc4B4u58451OZbgDjRUqYkhYwH8UrXx
         /s9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434151; x=1797038951;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/FXNOo8O6wlkhMktIp0OrYLEETyHrI8c94DqFSB3MQ=;
        b=dNig3VswIHUtFVR75rm2tVbxV84HM7n52oEAkhO2k16eprK48Dcj6ZwBlQ6eXZumSM
         3H/V3wjmeB1jnrJcq2HECvtAyC8g6N42oA347Q1j3t/meHTqIsHF14pKCktPMpnKvSHU
         tOdT8zuZxZhc+VsnsFtghlu80SDek+AaC15/z+brUB+A6Nxtqt98heZrS9Mxl47LfXqL
         egreht1eUUQHO9erqtUEt/7exne9kc0VNl1XdVRonDTrb4CpH1zPf7L53OlBPfQbEpNX
         d5tEW3llzvR2XEN4WB2aLt+C6H+EKYao5BHqu5zXuQWV91KrqgEHSbZu5y5SdqSukJfb
         PJSA==
X-Forwarded-Encrypted: i=1; AL+hErE3xhdZQCP/oU1CX+h2QdyRzEi5DstjdUD7BtRMfpqqadmV5jKFWd1BcjyTLbdvgjrbBM9+8+hHYtAMATQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z90SHo4T4seajCbhqzRYcMRgRpIAUZSvBAYgzwDpe4oUP/vCwuT
	SfNiqg1KZ5KiHRQBcyy1/O1iWq0vPvdu+PBY0qQMh0xGOiYUG5A+5maBQ484ks17qBRslHrMDMT
	CcaK8asTYS6MvyRkpKf1mP3N5CKlEbFsYQ5pJwa3+
X-Gm-Gg: AZFdTZcpADFtyUkGlaV//fRYQQKeKEGTELqDcJilySkrfPupy9mpJMKexEyGJii+bAd
	LZsFGCuVJQL808FNfneumC1fRsWUSJXflqtMv/V/dvJiPMzejnYodSe8FPazYOQEpuvPOlOCnKt
	9kWsDIY3cMLi5qpxS7rRxzoOiN8scjRu73yNtPbZyCb6Eb8aAxUH1VP3utjCuRXSbiGvD3ACKoZ
	L746HATWdVoLzxicZwZOV31rwUrGpiim7q4JtWMvPTriLz4r9JOsthBhKk9HvtV9ipBBxnCCjhq
	FuEJwrGz1I8jU2vAbM13QaP4E3hS1RdRUEZqSwwmu0k/kE6YC/rM/7qcLQwknGWVSp5p4um+T8s
	9e0yDisEISyN3sgGtXZxKmjruOWKBaueShlLe9jesbSHNWTwyr4pbYEDG0unK18rxTHc=
X-Received: by 2002:a05:600d:12:b0:4bb:ead7:3ddd with SMTP id
 5b1f17b1804b1-4bbf27a46c3mr158485e9.17.1796434150372; Fri, 04 Dec 2026
 17:29:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110053331.2708996-1-jiaqiyan@google.com> <20261110053331.2708996-3-jiaqiyan@google.com>
 <b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org>
In-Reply-To: <b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Fri, 4 Dec 2026 17:28:58 -0800
X-Gm-Features: Aa3M54qjH4OiKYGvvKjeWhijvpJyDIecA_rL-AWHyiXl1sXDE4RXqgrO-xmWJO0
Message-ID: <CACw3F51bUogV8JuJ==9x-Uo0Muina389H=2P_EOWaOCsU5h4zQ@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linmiaohe@huawei.com, vbabka@kernel.org, osalvador@kernel.org, 
	ljs@kernel.org, ziy@nvidia.com, harry.yoo@oracle.com, willy@infradead.org, 
	osalvador@suse.de, hannes@cmpxchg.org, nao.horiguchi@gmail.com, 
	william.roche@oracle.com, tony.luck@intel.com, wangkefeng.wang@huawei.com, 
	akpm@linux-foundation.org, muchun.song@linux.dev, liam@infradead.org, 
	rientjes@google.com, duenwen@google.com, jthoughton@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, vbabka@suse.cz, 
	rppt@kernel.org, shuah@kernel.org, surenb@google.com, mhocko@suse.com, 
	boudewijn@delta-utec.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:54=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/10/26 06:33, Jiaqi Yan wrote:
> > At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> > becomes non-HugeTLB, and it is released to buddy allocator as a
> > high-order folio, e.g. a folio that contains 262144 pages if the
> > folio was a 1G HugeTLB hugepage.
> >
> > This is problematic if the HugeTLB hugepage contained HWPoison
> > subpages. In that case, since buddy allocator does not check
> > HWPoison for non-zero-order folio, the raw HWPoison page can be
> > given out with its buddy page and be re-used by either kernel or
> > userspace.
> >
> > Memory failure recovery (MFR) in kernel does attempt to take raw
> > HWPoison page off buddy allocator after
> > dissolve_free_hugetlb_folio(). However, there is always a time
> > window between dissolve_free_hugetlb_folio() frees a HWPoison
> > high-order folio to buddy allocator and MFR takes HWPoison raw page
> > off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
> > be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
> > and then nobody takes its HWPoison pages off buddy allocator.
> >
> > Another similar situation is when a transparent huge page (THP)
> > runs into memory failure but splitting failed. Such THP will
> > eventually be released to buddy allocator when owning userspace
> > processes are gone, but with certain subpages having HWPoison.
> >
> > One obvious way to avoid these problems is to always check
> > PageHWPoison() when allocating pages, which check_new_pages() only
> > does if page sanity checks are enabled. However, it is against the
> > past efforts to reduce sanity check overhead [1,2,3].
> >
> > Instead, keep HWPoison pages out of buddy allocator when freeing a
> > high-order folio. __free_pages_prepare() already walks through all
> > tail pages of a high-order folio to check and clear their flags, so
> > counting PageHWPoison() pages in that loop is cheap, as pointed out
> > by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> > maintained for THP, this catches HWPoison pages in any high-order
> > folio, including dissolved HugeTLB folios.
>
> So thinking about this again (and hating the diffstat with passion) I thi=
nk a
> better temporary approach (until we sort this all out properly, eventuall=
y, ...
> :) ) would be to set PG_has_hwpoisoned also for hugetlb.
>
> I think your previous patches did that for dissolved hugetlb folios ...
>
> Didn't Willy have some patches to do it properly for hugetlb? Yes indeed:
>
> https://lore.kernel.org/all/20260805210557.1118966-9-willy@infradead.org/
>
> Likely we could do it more minimally for the purpose of this stuff here b=
y just
> setting the flag?
>
> Then, as a quick, less intrusive fix, exclude the entire thing from the b=
uddy.
> Don't free individual pages. Just stop that memory from reuse for now.
>
> Of course, we might also be able to do that with PageHWPoison, but
> PG_has_hwpoisoned would be a lot cleaner.
>
> I don't think we want all that complicated "free parts of a broken folio"=
 in a
> commit that actually fixes something real (using hugetlb folios and handi=
ng them
> back out again).

Thanks David, that makes sense to me. I will split the "fix" from the
"free healthy pages" part, and send the fix as a new, standalone
series: when a high-order folio with any HWPoison page is freed,
__free_pages_prepare() rejects the whole folio.

The cost is leaking the whole folio, e.g. 1G per memory error for a
1G hugepage. That is intended: reusing a HWPoison page is argubably
worse than losing the memory. Recycling the healthy pages can come as
a separate series on top later, which is where I will rework what v7
did.

For detecting the HWPoison pages, I went with PageHWPoison instead of
PG_has_hwpoisoned, at least for now. __free_pages_prepare() already walks
every tail page of a high-order folio, so it is pretty cheap to just
"has_hwpoisoned |=3D PageHWPoison(page)" in that loop, which you suggested
earlier.

PG_has_hwpoisoned is only defined with CONFIG_TRANSPARENT_HUGEPAGE
today. Willy's series [1] relaxes that with CONFIG_LARGE_FOLIO, but
it is not merged yet. Besides, for a dissolved HugeTLB folio, the flag
would have to survive until the folio is freed. However, [1] clears
has_hwpoisoned in folio_clear_hugetlb_hwpoison() when moving the error
flags to the raw pages (which is the right thing for his series). So I'd
rather not depend on it, or conflict with it.

Once [1] lands, switching to has_hwpoisoned should be straightforward
if we prefer it.

[1] https://lore.kernel.org/all/20260805210557.1118966-9-willy@infradead.or=
g/

Thanks,
Jiaqi

>
> --
> Cheers,
>
> David
