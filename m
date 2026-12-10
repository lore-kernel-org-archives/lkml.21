Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926255;
	b=bqcRhF3Z7mQoZ1qWocvjcU8PDTHeqOhI/y/YR099713nAiTyH8ZFk33XRArmr2TOb9/3
	 NFhFbk22r/dJCau7NJTP/4I9vHg8zuNwMSnjFSXRH0Ic7uncdNQgjvtxf7c1tbUaeTkGP
	 jzkP2bwgwPQO2C0Olrpg0XjkEiI2acDlRjKwSbszKXwae/mNnGkLZzGUw4aUfKf/vn5OK
	 81mTORpd4y6/xe94VEneQ+F78dkculQHRjy2V1WYTWKcbxk7l0JdeVCG/4t79mko1fAsZ
	 qnXE2DmVsQiP8hkdtoVB75hfoR0a/IZIr2JreXQe7FrAmIWeYRFcq2M3kmOFWrReIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=uH/cyN6CPyKwbhz7bwSi786oA3NSCFZA0wdWJKQ1Z/k=;
	b=gdmB5EDXKB1/YrkyFFBRRP0v2dl0cbcMsLoa0QhNG8rHzaodi3d41CZ5U+9M1kU4fsRe
	 jpEuFW5BZyVxc91CQDqhS/a6gTYKb4NaCn58uC6JfzEcwCwBbLNICuIZB+GoBTyGTiKRn
	 2ytZI81shkv2tw/zwRVgg5Azy+2U5Ig+upOWtlMGWUOaPjKMW+PMctIxkV5e/UFuyYMJ2
	 CskbmU9YYQVkQFFuafKuiXvi8UDQzOkb4zqFvTw1LBV0DS5gnE3YkP+k3sAS5CJEtG/wO
	 i9gpWoV/7ap5qTOezB+QZn2tynU8NvMEfK5zHNDwvby057xXxr63YQoJ/w0ejWVnK/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="A+Y5/wQu";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70671606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70671606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=A+Y5/wQu
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f20b304c0so4887185a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796926254; x=1797531054; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uH/cyN6CPyKwbhz7bwSi786oA3NSCFZA0wdWJKQ1Z/k=;
        b=A+Y5/wQukCZvjLjRgYNEa5wvLBUaCfsjWTeRsL2+P1vSqOKeupY5NQN8cHuX8QtLqI
         /We11XLhvpZbmWs8RDBs50jy4EbcNX393/qw1azyqymCb/QgWq7pCKZWZNzVy9lKtLt1
         vboQP/lzsREW7igpB0PxCpD3ZdUzJusPw4SKoOs0SdrWdGxKxdHyJbxnk0b45tiBjnKR
         HITWbppunUSxARJ/BtaeOZ/8hDGdAV7iNh9to3D1P0OVbP4OWPa6a8if1cjPDDgsuR+M
         z3i83ydWj2cDTWJOByduNCegQnb/u4sLttiTK6kovwWv2lIRLSfMq6m2duoeiSe408y3
         nBJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926254; x=1797531054;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH/cyN6CPyKwbhz7bwSi786oA3NSCFZA0wdWJKQ1Z/k=;
        b=RfyOcHCd5wq1ntFNmiZdAX6kJ34s/IgHkNIm5nK+kGxOkepZdUVs9b6PG6sCPOG/zA
         Xj/kwMxHBDgzjmXWPm0KmuQoQx84InkU3jqKm/F8YdzKbRdjs8keWTaiDr8ckztgcCrb
         9hqTen2luzSUAQNffTcoSTEmL9h1YeT19oSUKBlzpOzIxjb1z/32Z5VqxL3yZrohCalQ
         RwolGFRF4vQhHu3gRV7ig0VDPwYWj/fRV7p9nww4/DUlEMtblGovj+iHOYT6kSNHZPQ8
         qUOJal8jm9vIbFJtUd/u3qbqfYoGKI3t+kxbJriALYRwutca1eVZNcY81O0/MlDVKway
         7aNA==
X-Forwarded-Encrypted: i=1; AL+hErHlxqRWy2PNtzQBtdbbg4YueWyYatcxyyn6/f2S7+NQcj5KCjY6e74TIUemyu+1WW068HBhSRrRmQo92qs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9io9jvpvqxfDh4sYaUkgMRhzs50ovZZWssWVcwO6gbla0ImZA5
	wl8GO5fybv2we/rU27K9na0ov5QOmoaqJDcoM/xKsXNxfbZYrxyJNieZNxdfQrvrdSU=
X-Gm-Gg: AZFdTZeyn6vb/7g3oqSCCY9OeVD5sHj6HijzvbBRL3fevx+J5RXrLZJqdFwwwdtWVlu
	BWvR+PhdIVtZ4M3GY3mSs8rtCc4YOhLRjkIhLfr/Ec4wEXctJXIiWBaTi6DinucFm+BWrBSjEdT
	BVbnJCCO9vMVxd0hHbNlWBqabeZhyNoyWgDkl28hKsF/CP03xel+jpt76dp4v5v9N6hch6fGW6/
	ERtoD8lWWMxzYiImmpxgPA/oSM7zg+LsoXzF75nki+APahFvFqNcEt0kIOVBu/P2FiWte4K3GvB
	iix60aD04FbK1+UveVcOvC7S1bn5E0pMZ30gW0P/pR7CrigQsThkJBdwmF/YosnPJ2sa72+orui
	VUFuyEZTZJUDIezffOMwPFkh92RGYNK+UMnNSlRt1L0wT5a6ha3eMaIjH/OnJzOgfO6Oa4qzhSg
	GrsCfz1+alrVdqMdor5I34SQKKVyU1flST2V4A0AutWPAWdlWqdDLtm/gShuppALmPZieEkm1kH
	dIpcz1BM7uWneX62HVMVTc9CBPusNWzVwsifFIkV2cfn+bHJgaPVSb4iuE8zo2FhB5iL8DRHsm/
	lhBi7g7jRImo/jlAjwi3gXdWBpTORmP28CmrOkhSi0Pfk6lET2EfCJh1w+M7UcuTTVyBviF20+1
	mIgYZ1ho=
X-Received: by 2002:a05:620a:4510:b0:949:569a:a3ed with SMTP id af79cd13be357-94ac2ebf635mr1199174385a.1.1796926254289;
        Thu, 10 Dec 2026 10:10:54 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f31a8sm20056785a.34.2026.12.10.10.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:10:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote
 partial slabs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrea Righi <arighi@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Vlastimil Babka <vbabka@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Quan Liu <qualiu@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
 Seth Forshee <sforshee@nvidia.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axq5d65aEZqFoiWs@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <179519202192.412063.10960263756664574511.b4-reply@b4>
 <axpWoaMu4f2TbPHV@gpd4>
 <179689504791.3270528.16745644462893659237.b4-reply@b4>
 <axq5d65aEZqFoiWs@gpd4>
Date: Thu, 10 Dec 2026 13:10:52 -0500
Message-Id: <179692625292.3270528.7214820295321107161.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-10 15:38 +0100, Andrea Righi wrote:
> On Thu, Dec 10, 2026 at 04:30:47AM -0500, Gregory Price (Meta) wrote:
> > > 
> > > Whether this should be default for MPOL_BIND in general or only with
> > > slab_strict_numa is the open question from Harry's reply, I'll follow
> > > up there.
> > > 
> > 
> > this all seems reasonable to me, but i sort of hate the interaction
> > set_mempolicy() creates here.  At the very least we're externalizing
> > fallback logic from the page allocator to now slub.
> 
> The ordering between partial slabs and new slabs can only be decided in
> slub, since the page allocator doesn't know anything about partials.

This is a fair point.  I think don't worry too much about trying to
solve my gripe here, I just thinking about how to avoid 10 different
fallback solutions showing up in the future.

I've been finding similar issues with zonelist walks elsewhere, and
the answer might be addressing it at the zonelist level.  This doesn't
need to hold up your fix.

> the "try the preferred nodes without reclaim, then fall back" part could
> live in mempolicy.c, next to alloc_pages_preferred_many(), and slub
> would just call it. That would keep the policy/fallback logic in one
> place. Do you think this could be a reasonable compromise?
> 

Eh the fallback logic is really in page_alloc so i don't think that
makes it much better.  

> Also, this was reported using numactl --membind, which is what most
> users rely on to keep a workload local, so it'd be nice if that worked
> for kernel objects too (when possible).
> 

Maybe for SLAB_ACCOUNT / __GFP_ACCOUNT?  That can probably be handled
in page_alloc.  for non-accounted objects, we most likely do not want
to use the task mempolicy.

-- 
~Gregory

