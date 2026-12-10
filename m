Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921195;
	b=A7Vd8QLUUlLVTaeKayuxJuyLADURmQ5pjqGgJHt5lOKTfDa9E5y1afxVomfgbSj4xGfi
	 BYhzqmekW8q4Tw6gLkdMItF+LoLHo8szzCiVXjD8JcqAoJlfV3Sc0Pv4+k6YciNEmuGVu
	 mFo5DvSslfsSBBRluIVU0A8RbwHcy97W725QRqTON0n03jx+UFGQXs5OGk4gqHVzXkso8
	 9KTd5OFxAlz6hex6tSNC/dI7vW5ZgEvWm96u6cd5Xu466vphvzkdepm/JurowU9X+j4zu
	 +OKT3YeS9ao6giAR7zAgEqZDpzC9JnbLcv5BEj7ok1hNGwPgGXe6ImKlDJWw+IpgtpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GInzpIRRZbIrVCueEGKje5zFWWBKg79xeXiekIhOcFw=;
	b=MKC5rp59oqcttYGX2DKp+jztoYvh16fwG4oEkmv31GHbvJidRHnI20siSL6PPwZVc9z2
	 VhKxk4FhSpbj9ejyKkzT0Th+nIy9RV/7AXOhdGUMzd3+Ufan/09EWZqhx1TAVmhHllYrW
	 ehWZVEvZVelhwmSjscZ/3BI2I5coAdfNvMqzq3n/uvMgplj81fW30AjmC7RfggHw3N0L0
	 BuTsztjI7u/v4/mzeGoqbay8TVcGVjC9dnrqb8rv40CkJl94CGOxc/yjYybjaDZ8Z5kOk
	 GU83Ew3ozy2pMXLEy1hXQ+17n7ebZZZz4Md9leXFiSWoSHgr4DXQ494PIKEn9jGyTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="un/Eg0b1";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E08606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=un/Eg0b1
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-716c0217635so38554eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921194; x=1797525994; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GInzpIRRZbIrVCueEGKje5zFWWBKg79xeXiekIhOcFw=;
        b=un/Eg0b1kLpITO4mu1l/U7hSSXcf1VGQr9Y2nZ0npxXCayXc/crJkpuB5UWQ90GNYF
         jKRVm/NPaVM4d/jLk4zyaaBGsIlfN42ed+zYVYG4HME/6dwpgmUIz3jfMw+g03QRKx/n
         LlUoyd7+guZ1hOiqdduEeNk9ZOvYJB70XrSbK0auil29caHkbF+MPhYDp0/vJsCKrhMn
         uvBH7Y7iU9pmMl6D7X3bqrJfw9h/VXuUyISrDdbHl3XmefXT2AdoK7ZMDxb+Bh68cD81
         mJaJWDECPEHf4uR28yXBNhzTGN+zJDJPsuRF+w4VsK0RzZ4c1W5pRs43xYz5ZawgwAs2
         Tl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921194; x=1797525994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GInzpIRRZbIrVCueEGKje5zFWWBKg79xeXiekIhOcFw=;
        b=gyZAdrEQZpVGFmZaOrkdZjEYkNsZ8bkS9MuZtOUHP0HpFnwrFu0sGkie+UFxR2hpf4
         iuHsqp74t6dphcjJXQ0saE8bKvbsvSUJukZaH6dIX3Gj5e/VVRsaBxVc0OgahxYjW4fS
         /UlZAvVtR0OcLU+p+2e4Z2/ur0eU2Bfkrd18dJSm1lsy5Lrehb0kFxxF7CrmwPn+MnIS
         CMhTK08TUChj7m8Ds+6RLHztyF6Xpk61BWMJ6IYXYjcc+XxzrEW+YkZz75/ENzJbOyFp
         VdZX/OS44TzLG4eFgWeMWUOssZJvDeREg5kNrURQmIQETN4IhRBE1EcUhd+Aa7NA84g0
         KSxw==
X-Forwarded-Encrypted: i=1; AL+hErGirWIoeb+SNpm2jj/okG9ZUskxysStN6IZMl3P1+ktj/DculcVUs7mJ35mQapYC9NUsm1Zw6fhp/PgIho=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MsirT1UijzAJagqj3jGFRApeiSSys8I6fh0CxzlCrA4nOmTNe
	5y7ycZxTyGMGpwxen4U4wgWDYhwRFPbVtmjmtSQrWttnJvHsnExgYcx6
X-Gm-Gg: AZFdTZcXAWENVBcFeHdWJWTsr88/hd84duke6ogY04AafA6IvNMjyavytYuHriz+r4f
	OXEUGQ6IRvFY73noQ3ygziexVUgn6kEG5mo2JQMV/XdnRj5j888ehhAieuXzfFzqzWpj8dwa9jU
	eA3L/vYB4sT+FraKQuPlTzLzDhhf5o33lg1/06gm80nTnQ1bJ0+EH+2O5oqSRg5ShmMMaHMhGgc
	fHv50u/oazWAnokjGA9wryHjFGNG37mbV92uL2vizb44m4bn4kvyuhr1foZRExMSj51PdKqIsGt
	t8zxZLXx2J09xboO/41eP10VrCgdMgeXPatx/EKKVtqBe1LfYy9AU4mRoD35KR1FMsNkJriWKnE
	PPyZpXhq4/YqRZLaqshzKKMNQzhtEZShhNMCUtee6hWN394jDdJ6qY95frwWz3/atUSwvxn6FiV
	1u9MnsN69e1YXQtaMhzn3oeuNm9i+m2u83JBSTP/giQ6xVg+DhrKVuTaIw6OPQLOoeQ3Jmi/jWc
	yfB9Pch6T62BaFaX2YoYB5qF+2M8G7NWGwBDFG9F0Efa7mcPG7PX0Jx0L/EA48PKcBkCC/PzGU3
	7K20hx+bYlItnuC0WfDamhdg5P06QI1yNXhv3DkwdJAF2S60DWmiyY86
X-Received: by 2002:a05:6820:3510:10b0:6cd:3fdc:2668 with SMTP id 006d021491bc7-71c37cbc3e7mr1522989eaf.41.1796921194011;
        Thu, 10 Dec 2026 08:46:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4b0a311asm46774eaf.9.2026.12.10.08.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:46:33 -0800 (PST)
Date: Thu, 10 Dec 2026 08:46:33 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>

On Thu, Dec 10, 2026 at 11:11:16AM -0500, Zi Yan wrote:
> On 8 Dec 2026, at 7:14, Joshua Hahn wrote:
> 
> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> > nodes and only swaps out the ones it fails to demote. This is so that
> > limit reclaim participates in the cross-node LRU aging process.
> >
> > But demoted folios still stay charged, so it does not bring the memcg
> > closer to the limit. It still counts towards reclaim progress though:
> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
> >   the pages are not swapped out.
> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >   are not used up.
> >
> > When toptier nodes have room, this is the undercommit case that commit
> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> > describes at the end. A memcg at its limit keeps demoting its own memory
> > to the lower tier with no bound, as long as demotion target nodes have
> > capacity to take the demotions. This leads to memcg-limit bound
> > workloads on otherwise empty machines to run mostly out of the lower
> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> > churn against promotion that then brings those pages back to DRAM.
> >
> > This has been observed in Meta production workloads, where we see
> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> > continuously being hammered while DRAM still has 60% of its memory free.
> >
> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> > node whose free pages are above WMARK_PROMO plus a watermark step, as
> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> > tiering mode. The extra step keeps a node that kswapd has just balanced
> > from immediately counting as having room.
> >
> > The tradeoff is that while the toptier node has room, cold pages that
> > the memcg already has on the lower tier (e.g. from proactive reclaim
> > or earlier pressure on the node) can stay resident while warmer toptier
> > pages get swapped out first.
> 
> This approach looks like a hack to me. A proper solution should make
> memcg memory tiering aware and use a proper policy, e.g., counting
> lower tier memory usage as N% of the actual memory size. With that,
> demoting actually reducing the memory usage below the memory limit.

Hi Zi, thanks for your feedback!

Hmm, are you suggesting that we have a weighted charging system where
a gigabyte of real memory footprint usage in a lower tier is only
charged a fraction of the memory footprint?

This to me seems like a pretty big change to a lot of things, most
importantly interpretability for users in terms of their workload's
total memory footprint, among other things.

> Otherwise, someone in the future will come up with a patch trying to
> work around this tradeoff and the code is going to be a mess.

Obviously I am biased ; -) but I think the tradeoff here is bounded,
since cold pages that are already in CXL get the same reclaim pressure
as before (see my reply to Ying [2]) and what this patch does instead is
just stops adding to them.

What do you think? Thanks again for your review, I hope you have a great
day Zi!
Joshua

[1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/20261210133942.3155944-14-joshua.hahnjy@gmail.com/
