Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999156;
	b=v1da+lDcgUcHKmZbZkbajVChuW75YytrK1EkJqQDnGarefob80Qkz/7/+wGscgSOzWuQ
	 nAFZfn9evu7HNAP5awgTsn+924HKAjn8I46MnF0N65YyohDL9bJIS89y4bfUO3d3AcKZA
	 npB8jZzQ7GxG7zJkhMayACbELyq1OrG9GiCjAdCC+E3p9UG1RLAbYAdEF7sRvzciTexLT
	 0qZGPfFsZMABtcg6H9VJV6oZyJiQFCwFq6+TUp6Ou4mcCMUXJxq8CBIvrIIaDOAVrpo3B
	 CUqKVthyTKFof/BihFVJFdc5f92K0Kp2IG2h3TbBvao2IAgoWrgFEZGHlvYwDjsKJtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
	b=CF8K/rXfhhppDu9Yk20g0kCsYqFGxqRSeh3SEFE+xrclBovbJ5gibOQY3xd3YMEjL0vj
	 U8Uwynz30+J4b5lf9AeBxs1UjIokuw590kHuwLoa8L+SgMC19a0ZXqfmTMdgyvPFqVUoK
	 ettgk7XEwQG/TFOUcHxMNoaoA6cvkI41bQwQOnRDR4/am6YGsOuPQzvvofX31YTb10QjC
	 ckGwoET9DYVqmKJVSMtkP85480Sj7Rgrk6DLW/3ZAMPKFn7mtiuqWuRkxFzNMV9PsAaLB
	 +uAJ1vpHDK7pOK5Wcg6Dt5pWi+ZuNZ3mJ64VL3lyuWtdSuEoyZtXhbsCm4r2q5DCSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0Pn4wZ2/";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631F1606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Pn4wZ2/
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71bec1453ddso1085164eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999155; x=1797603955; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
        b=0Pn4wZ2/Wf6F4sDjwTEiOY8NTAwM4x9YbgTOfObbCCUCiPMI59vLHr0fhNOIGjaCW6
         4uYREm7by0RfkCd27OzCuleZjRiVqGNN8PdWWKkPyqKX66mW1LcEAOoUeVq9SpDi7C9u
         yi/TTbcgIKAf7Zcj0dySilrAJ+B7o1+gyl90bCUvFudBm7xUIqQUFJ1wxHvI1EznfhZ1
         Js9XjQaSoZYV6r7FBs91BefwhedayLrb/ppOgOpUjcbnGC9h3DveXeSllijofCOr2soS
         U1zuxfA2ASf68LiUoa6tUwH+BTnfCODsIU8e1zfxU4XDsoUi69KGXZ7rCAKq6ZVYtrpY
         1gMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999155; x=1797603955;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
        b=Y9vZNXYQhjBBIXoc3n7TMqzBDlDUD1mvuI/VnPnCv2WuHFVJbYkYdobb3jlI1ePEBG
         Mq/wL5J5eWYOxEAmPGr/ynZkVmFC+2npODq7CtiOjph3/qQRsSyeOWamSgswZnX3et3z
         kZsEm/YS1y3SwYksy3rJqW+iJFIUhb8FYoWzEs6ujREespiGJOYjTpRPKIIac/S7Hv7/
         4JPvn+Pp/VIzpHhi/s56sg/RAm9BJ4Dbk2QrYAdT0hvOj/hmzLGvCND92lqBznLa3kJk
         rC16xlvbi7oyKs1RJBB6v9i/qwM4VhfuXZVDf7xGv67OC5vVHNbcZRzQPE484M41ovOj
         3ogg==
X-Forwarded-Encrypted: i=1; AL+hErEabVlONea44BGu4o1Ttf+ghVzol9wWu2cbEj9Q6zknWICF2XYtJ32O4mmOktHAX4NmoTDfwYANVwUQfD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MnrJbLZT3UpMkqh7C4iEg/iG3pIj5BYGDTcdHRi8EFrmOQ/e1
	2Kik56NqOzTsO5XkGS7gN20e6aCKA+3P5oWabhb2ThFldhak4Q3iyuFf
X-Gm-Gg: AZFdTZfD2R5w4sRakXe21PFbipjZu3jFv4DELi64n7+RBvtvyhrHDHDDQavQ4QG925r
	bC405sqb6vYQ3T8J/hKuIVBfhhbK77Hsso+Y7VZtIOyKTDd/4urPRv5K8qDFSh14Z+iidiMonfz
	ZQz5bO+7cT794zm2yW0A7CjhM9kZkymDA7De4Pjimp7UYf9Q1uJNRbrqzHpfTq1xybTlUp2RtZF
	zf3huCo8mHtHtmcr3ylTT5V4/ai68NYhXjGAg18SrvaifSIke5FdieH8hgQrvC8DR5mpNaIDTGs
	Lfi152rmQqczYH2Btge/NG58Fh9eOoaq0rygxxemvf/eSp9EtakP37gCPiRxRdjWVQuQa/iPYID
	WyTRAQjfWSATAxZO2DRGBgXFqX0qftQ4Z36bswdj2xPHzHZlG/BlrFKm7BZY12XiW8ON6D1qfoC
	Od6CVyxVn9AgYmm+rw58VV/RqJQZeKiTGGVY4Mj0r40rTiXQjGPobyfRoYXuk9MSu6iOEb8usqE
	io/SqRGCTwZMXxA/4PvaIq9O1ekD8DRVk3KDPT6QoHp+Tv76aDeZgGL6cdroOUjzkmrwSGUvf3O
	32cRsMHxQ6uunsYstr3poAgjclOR4wkrkSV5eynSKdVoBUk8yI/EI4M49elM
X-Received: by 2002:a05:6820:4d0b:b0:71b:1653:93cf with SMTP id 006d021491bc7-71c4cf503dbmr1928288eaf.51.1796999155256;
        Fri, 11 Dec 2026 06:25:55 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507e74bcsm1981482eaf.14.2026.12.11.06.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:54 -0800 (PST)
Date: Fri, 11 Dec 2026 06:25:54 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
Message-ID: <20261211142527.3155944-20-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
 <axuIm4UC2XZLBcc0@chrisdown.name>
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
In-Reply-To: <axuIm4UC2XZLBcc0@chrisdown.name>

On Fri, Dec 11, 2026 at 12:22:35AM -0500, Chris Down wrote:
> Hi Joshua,
> 
> Thanks, this looks cracking. I tested the semantics under KASAN and lockdep
> and all looks good.
> 
> As such feel free to add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Wow, thanks a lot for testing the code. I really appreciate that!
I hope you have a great day Chris!!!
Joshua

> Thanks!
> 
> Chris
