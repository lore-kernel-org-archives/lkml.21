Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864170;
	b=gPK0i1HFmQ2mT9YT7CYwaLqPqDAl0AR2u4u/lxpsULRC0hm7yX/gnggKr8wwNJaOK+6E
	 2YLg7T0lL4v/Fsv5rJiy4mAvDIGH0uDjmz5kaCEZThQtosy/PqVud2+l5By/o+8aNjan+
	 pxLVFOgWrmzKIFFS5KzO+y1QYBUpWtrt+KpDEA7kU1+CuKjXiQ+qAPlGN7vh/GTj7p5Lf
	 hw0gmgTPBxQWD33gTcXQW99PmQwR/6WLiuVJtIVYf3UyO0S5duYolWk1FEGmVqN3Qu3KE
	 FZcVlMdMPGIpy8RHBiEE7Px6mp+1mNQgWsRUhz1KoBJJ60p2oTZc+0p991ryi1+D1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=YY/WhKTD0uW5KHs64ME+L7p+RfWzuewaEHgeA3rLKvE=;
	b=DAk1A6hMFAMSwvaTgUUGSyST7bGaBxDXwvLaZZch05yUCbQg8wWqP87pstjh5wD27od8
	 WavJknVFQAVc2ne3tGKMjkfqaNVi2Bf1MoWm4zJpZRGF3nsFipKGbOL1yA7Ov/IPVY5MD
	 wa+V7NQXlBhorhRYTWWapnoxmMCf/rcImmaozSD3lONbyTfclxaYxBPSg4SoRV9uUhl+m
	 jkFzLWJ42rw1/VUz9zgtn2wmyw2vLeecl1wop09IJbh4b3sF7UdmDtHXbM5FaT66EkcsG
	 lgbw1R61h/wXpyyhVkLHhBYCAXr7Uc7/qepplw9oVO8h0K+V+acs1X1h3l+f8pLw0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Og38Wvvl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80065606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80065606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Og38Wvvl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2574114f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864169; x=1798468969; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YY/WhKTD0uW5KHs64ME+L7p+RfWzuewaEHgeA3rLKvE=;
        b=Og38WvvlI03ZJbGa2MP8lVVFUIK9ZECPVSaBrz2l+dQPBqR6DisNjrAEdpSyvuR0Lz
         wWxZCPq0faq+M/11g+LF0pDUC2GW8vf7TMpHqFaSVFqNFbXeI7YPInkL5rU14esywB33
         qCnUJkY1ZZ99eZEBeUm2hZ77nKy+M4RsrPh50=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864169; x=1798468969;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YY/WhKTD0uW5KHs64ME+L7p+RfWzuewaEHgeA3rLKvE=;
        b=V4W6rXVqmRBn0yu36Yg/bW9lTGSqBp/tfN2vXLVQ03WHF40SQWcLv4bY4Qmi7Stn2y
         7gTXFgGi7WEsqxpiLobXgDA+ZqDF/CE09qPnTZsL1jyfFAHipLSRWaHVqWx79gx5jwhm
         buoqyPr7G5tAzMOnliWeFNFByZe7olEX4BW2moTeGuW1OWlPCuEmOd1CregoC64fLoRN
         ZtlirgPgwwUo8flo26vozO69DxY2kq0um0Yvw/znGIz6/15nuMKdX44zbIAwOAUwW3OR
         3YnNH1CsPZjo3b1iZ3+CkQQBSb0l9wncl2eDsbADlez9+m2XsI3WdOTWJsWIOl1aniM2
         qXOQ==
X-Forwarded-Encrypted: i=1; AL+hErHIEYvmSJvq4sK3uDO8k9nAsd9ZZdhIZhdvcuKhk1vyldGCFmq5lrICj5wA7gp2j8OFUVcI+GfwsTgkgio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFInVilsUH4G2LJclrXGS+HgBIJVNfaaCSjEoynX4VPYj3tF7em
	3RTxGZC0j1ZDT1rGZi01BGHRiE+ghbs5oR6Cgh9LiX9FjIIRx5hFNAylicWjgPeDlek=
X-Gm-Gg: AZFdTZcEiGZjGEkt2fpCCBl19FfgjY12cYOWYDbM0Navxp8R36+r5JC0XKVKN3xyYAB
	0933b/YZ+WgCc1v270RQjfXWPwUCfazdLIdZIIcI8UXCxd4+JfqCwg5Bg/ZBiP7kVB52OeYi5YE
	1AcG9jvkv/aA3W4dsnx8hj4JtLdlL86XPgBr3W3AlXRe0//5S9y4kgAjZydDNjy+VJwKYZa+4S1
	naoMc9A18wQFzuvQf1ta48DSPz/g7LCSeenj9a9j4AsoLfqeUlnJ2RkoBgdR81jKw2KRabY9BtR
	jPUHQZaDo0zzX/5NhhdMcyK2t1LRzHdm3d8hZ8sambdjx2ro94tSoe2k31ZIBZAg37hBo4/Clni
	Y+PTIFUfsqUlcRfKc8V34d9mYwy+mZLGi85PpLpUmQfSw2fkYd0J4bN3OtO7goCcy+CX8etdYaQ
	ImzVMXo7wJS/D4RRvY/WJmgeI6KaxleDKpRTPI1hI0pdysV6FuB7P5/oyGgYKuFjiWRyLuZONdN
	tIMrt1oRAMLuX9kjMEdHS0tA+tLhk0A3GAv4cbXr4/TMFMB0FnoZwT93xXKxB+f3K7ugnSB/B0m
	NgUoFiDVMS07I27TRVLwF1PPlL2Wi8W2w9fUajY5SAdlB5n9evmXGmorIrJ68T9aS1HItPobwYq
	9D4twVaLlMvsa8K1bjzGqZukasiN+VvMN7HCz7NeTmhBjM6iJVfsFTwZVXMbcUvQcAMcXi4bzC1
	YkFdFwbfmeGHSC/vR2vntdhgLPSrXurWXHvZmzN4eaHOyomkjPmpTmSx4D2kdLzin6fHNlkT/Gk
	WN9ARQd6w==
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr5394847f8f.29.1797864168505;
        Mon, 21 Dec 2026 06:42:48 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm4626249f8f.31.2026.12.21.06.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:47 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:44 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayk65K650irphmo8@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Barry,

Thanks for reviewing!

Barry Song writes:
>I'd prefer to avoid introducing shrink_all(), as it could hurt the
>tail latency of direct reclaim. The current memcg LRU is designed to
>reduce reclaim latency while maintaining fairness across memcgs.

Hmm, shrink_all() only runs once do_try_to_free_pages() has been through
every priority without reclaiming a page, which is also where the classic
LRU switches to a full walk. kswapd, and direct reclaim which gets anything
on its first attempt, still only use the memcg LRU. Maybe you could clarify
your concerns a little?

>So I'm not quite sure how reclaim could get stuck with an empty old
>generation. Could you elaborate on the scenario where this happens?

Sure, it can happen in this case:

1. shrink_many() only walks the generation it saw on entry. With patch 2,
   other reclaimers move each memcg below low to the young generation as
   they find it, so the overriding attempt can finish without reaching the
   memcg which has the memory.
2. The walk is lockless, so while lru_gen_rotate_memcg() has the last old
   memcg off its list and hasn't advanced memcg_lru.seq, it finds nothing.
   Then nothing is skipped and try_to_free_pages() returns 0.

In terms of actual user visible effects, if one only applies patch 2 on an
8G/4 core host with a reader per CPU in a cgroup with memory.low=max, in my
tests, around 150 of 360000 direct reclaims failed and 4 of 14 boots OOMed.
With patch 1 applied as well this does not happen.

>Does the problem still occur with David's series applied?

Yes, albeit less visibly. With that applied we still have shrink_one()'s
behaviour around skipping a memcg below low once and reclaiming it the next
time.

I did a test with that patch (rebased on mm-new). Even with it, I still see
low events in runs when on MGLRU whereas classic LRU has none.

Thanks,

Chris
