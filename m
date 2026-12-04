Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389918;
	b=T/Gw1+84wtsq7kKRVe/DEedC/8dELju61KY5WsREt2QSc8TQhF9/CuZZhmeaSA8H5ki4
	 26Ow/jlB1eNfagyDZSJvPZS8W0d7ujV1LvgPTrD0x3GfHiR09YaoM6RXWnMys6UNra25a
	 +jxcqkTyWN/lByHShAdBOeCJFwdp17xZm6Jco9ny/3BCbXnc7uYVLUqfgkl2xcaml7lrT
	 ym/mAzp9IgHPDl3BMjRqpf40n3mObZRwGgSeZitQwkEWLpkxwP3a22gJQJPNy/5ngdhVz
	 7UAlsly2mg1E+P52BhraFtaa4YrARuNrSxsWhq+4k9A8EiuaxAFoO099mkCkhJ0iOEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
	b=V+WyST1wnlWmpjKZN5NPZAPYROgcG2B3cRxG5ALilXge5vrErC+mXLj/YgE2W0syvgew
	 Zejecsm3JWoGjX9NaLZ4qiRWeaiHjFSYnkBjxiib9yclg3GO7ab+ouVtwSSCowfAIu49p
	 6uaU0UaZspl13HSn+26UiPMbOY8oORy17TGeNw4Vf6uxVxlob705P0fnJEFK8H4UMP1As
	 hD5AfNkzrsuI3+ZitHx9FZvu79BsGAjAOKHWu4J1pd5xUhIUq22ETK/mTM3xgunwqwoA9
	 va3v/BsLupMORD+v45ILCEbAlCCCG53bkfClQk/4ODJJWwyRyuYnPWBbcZynSSocWww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sThhCK+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965F3606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sThhCK+M
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so377415666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389916; cv=none;
        d=google.com; s=arc-20260327;
        b=nms/lCRNg7gXvxoRAXM0LVQKGRMb4tnmcyDaASzu65EpHDnB365NZvQsMKOVHT5wMo
         sSxII0FIu6a5rlTaYPCkFY0GZjCDKn0bGngY5vXuIQR4mpD9/MAfMN5OMvxxGoCpS+HJ
         vttAIYlexWwQBv0FyZX7lYFCYbpZDjIzB1Tcs9G2D9PWI8zHAZ/NP0Rd0u7h0RMyyYck
         S3HIc9DW9WTGJWGjJOGMQFi7BHrVJa6ewm2Ax4T7W+zcG/caOdG9Xx3QHNh9rstWpHCV
         lOvZPu4BGZEQXvbzE/UjwCGGWOK2GsuV47+XRck58aOc74ZhHVaM9FPBleYS/TeWQH2k
         FlzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        fh=rlEzOpWQcbV+KPSuCPfbCDYyq5ZfUEQJWJJojxBRpIg=;
        b=Vb6SPO0bT6rZvwqz9ngHOfM2i92MIAkxjsamK17RgWN7KzhvLdnQnbH40P9ZBSLdhM
         hQj7LIJqBOt6HW7tWT2E5APYylby713Ad9J+RTDjcePdYfBny1y3ZZ3zqbPfvzoo/BGI
         6MQQZYHotfjAX0mHbbPStikC/A/yae6YzmNHBcYDEjBas8zxaMAq7sJ6flVCmVwjjxyf
         5+Cjks91W/wCWWijPA664/RgLtbaV/AMt/HVxiEuLBPEbesg9rrGmgJe2mde98jkW5i9
         jmztgyKL5VLdY3Q4PuOANspUKyKUr8sEsE2n8lLNKJw5wwAlIsU1qD0ZRb0qpH3mUCJa
         Thdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389916; x=1796994716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=sThhCK+MWZs1rqS45kDr5AZV8Ddw3bPXxcuVS4QPLsvQ0KsRqscssKtkvtH3EK9ZMQ
         8Am84vHsMMWsubnJy1YKCh+ObkaCucGJvkQb02JQqe1wsul5tZchcSw6i0QcWKImN7Wl
         gaWWRQrF12PNiDpL1jhrSR5DFdV++aAiK0JOTv7eohw0cz4LH7w9Nr835XgrSO2hYvt9
         cvl5IwvF/6orQnMBf4q4unDEScX7kgk1brpMd+JstCUx4Mr5nJF1FVC6gMLha7Ka4IQq
         qeqF0F4S68TBPrhq3jnA4H6FpoVjmksgOzj7f7N/s7oxGAZ19diQsRCkkiF8OqCUr6Na
         wokg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389916; x=1796994716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=mV04Q1fg43fNFy2+keejuNveUgx/PnRnU8t/TYArlFk56YqT3LwuVqiigdlLyDhsCg
         fog/RrxE52EW7xdtFX0NXzgi9afLMDX1XbwqhYkPOqzqv0ax50680AiADsjkWv5hYlVG
         RJZxnfizVHo7oCvTCndr+FEzg18LP5IpZwcMzvkaQLrrx2fc4VOo90ZNlDQ340TYEGF0
         HaUupnsTp7fg7aHTFxC02Z89J+VQZhBTL5HK/PMBKA8kfBQHWKMuboxDuLPlXWJhl62W
         p80KYIijo8/GmpuifRQOCZ+I40LpAfmo8/FaccuL9w2UbK+lvheWObv+j8VTYB+/HKVt
         hz9w==
X-Forwarded-Encrypted: i=1; AL+hErH9wpoWpsW2SbBIJv3V3Mw15o0A6L0DHXaqkUD2pZRSaq2m0O49Kg80CLivuKEIsm2l8JaeXwgAVwdpqkQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8A4peXv6CZ4bjGpp/oVvOYn41xtjvYp9SR6sPL4f3P394eJn39
	gfWJlHpIfr7LPRCnlpOV1rzOAIeoj+HKtn42CUCkisv2GObudpY5zAAe6ATfby7Rmz70XlvnXlE
	dAFLkxjqEe70sHuYRjwly3AcMtpHZXuE=
X-Gm-Gg: AZFdTZfnP7RhjewPYgzmPSi5bmFdQaGjAz4qCZ2XRrESJGUlLPk/wyK3Bgy7QxSCKzG
	mg2UYYYteRmBPE0caGE/k9gOVziOY1DRDWqDrWLOyDtYMums9iuq4invmy65xjbdwNBCQeXHrN8
	DOe6QrfI5daBUQrr9XJVTJ4HGKqBkzrPBMQXFsCzzRxt0BWv80Ivl2ni39J9boUByzTh18HsH45
	P18A1piUJxnZ3mfTCqvGJkNjZ6jgZrm3cTgt+F6SYzxMCLUZh2G/CK16GtVTUpQ7ql1/P/ixr+O
	5wDg/GdL97HQX1kaPLai9helN013oF3nSZmxRsebcE2nqpOVraKE+Ydy9HXRlBUuYPT2XLxBe4g
	7u7dNgTR1650z3yqN0E9Vd0ptaD52v5IXIgB4cqeO28hS7f27IggbylukQR1VnMN7iFG9Hy8=
X-Received: by 2002:a17:906:4fd3:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c52624a4bf3mr135822166b.18.1796389915760; Fri, 04 Dec 2026
 05:11:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com> <axKudfuJamQd_i0G@gremlin>
In-Reply-To: <axKudfuJamQd_i0G@gremlin>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 21:11:19 +0800
X-Gm-Features: Aa3M54pR5pfgRMySiedf1Px3VZKM0TAYxcYquQCrfsEIjrxldzlHG5L2JDRXuLE
Message-ID: <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:19=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 01:02:45AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> It'd be nice for us to figure out a way eventually to make this modular r=
e:
> reclaim backends.

Don't worry, anything that looks not so nice here won't stay for too long :=
-D

> The implementation looks sensible and you're breaking things out sensibly=
 also
> so not objecting to it though :)
>
> Also hopefully Gregory's rework of the cold/pageout bits can make this ev=
en
> nicer (I realise I owe review on that, swamped etc. :)

Totally understandable :), BTW, any spoiler available for that rework?
I have quite a few ambitious plans for maybe related parts, mostly
included in the cover letter and previous discussions, hopefully,
there won't be too many conflicts.
