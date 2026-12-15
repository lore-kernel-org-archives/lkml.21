Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371287;
	b=nwHSZx1HBsefEuJzf7SnaKePjZIVHq7Pq/AngBEUT9zl6Y9fyj6IRVVkLc3aBiRfn+HU
	 wfDnwXbYQ55paZCXah7CM5UVS9ObcLMivcuVlL4XWpbNbqzZ3GOZs1wnqtGzmx/cYoQRi
	 iNQe43M4t7/zhEmiYGAveQEJ72EeNETET/rPIugJB3Vip/Vxyh59nVuJ60eL5LMoI3bSP
	 0KANtjQB4wH7uR6kEPLVStgFQMQgEv6xShIUYx11HMOSFGsykP13mRZeOR4NfvApjuO6g
	 Ie1dTiIFYL3RgAszGep7xeMET+pwKt9XIAHMsbiTCgFBsCjz+TGo9ELNIiFGxvD07Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
	b=Mgyi2CL3rzLBGAffbOwRZwfkw/rn/RPMBvebioX9d1cB8NsFWs3Jwl0lU8onGLcwEngM
	 IQKHK0PB7UXAxm822moN/eyrg9vsO+B1yl9b25R2nTfBPzFDtToCZm8sumive0GJA0Crf
	 247iZav0iDZ9qMRv8NtStWNitsTgtiDQIjstuxOg8Yhz1Lvg4YIdAdQcs0QWTPbiavEaq
	 U32Hpj1DsNPd2r349k2wEh3VjOemfNo0i9GkpW3KsjzT98e22V2BKI04ydUP83fwAWIC0
	 ZWOxf5sRUNOXTXq0zrsW4/4FrV/nBitooAy/hfLRwQ0nRtB0pcVCxcfm2oXVR3nr9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=k8+ugP6Q;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A59606A6AB
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A59606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=k8+ugP6Q
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so140784285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797371280; x=1797976080; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
        b=k8+ugP6Q+kroOokcPxjv76ERdJXZ7kSWE2QFW2LIUL5KmbuXogIlxhF4B41uYUHpQm
         AmbvWdjb5+QhVgvQNP7NUMLHwj3Zz+641bqEfmEHaINLn95SBLF8Jx2EQ6egV6WZzTXH
         vnkaIoX83Z2yteF927+iQpTl3/z2yvpiH0ybQEU1mPleXQwxF1lRpGl5/VMOtz6GwiDJ
         7x0FbPZ9FQWMduEe5fKqj7BB9u0nJtjG+x+iYh94cVqgjLrBoPjV17foOQZeandUGJKO
         ONsz/gwHD4AId6TgwujZ8+Xyt6AFPHwLMtsns0pY2Zu6ZpA4DJUh5lkaCyjNF/5hwRV4
         RE2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371280; x=1797976080;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
        b=U30g1n4YYL1FkUpdwFtCVbgeDQz2a/neZ7APunnbihzsU6JucVy6xdl1X2xhdy+0Y2
         oM4xd7emGkurkizOyZfdUneavdI/E2DgyfbwWsWBlyWQyBwg5BZkFt+sDVgmClT2k7Kb
         whsFKskdxQ/ObXc/WX5bKJ4Tk+WbNGMwEqPXMXnmg4axg1Jgshf4gzJgNdej94mrPeoF
         wL2yPRHBHFCchziLzx5HxzykU2DtbD3ImPbOhedYc3pT+gq5pxofx5u1/zmRs8fmHWUq
         Dycvr6Vb3DE+1cLXwvcLRSIPE2jfsqSK27TPjTzLKGpCzFmAdTyeWUjslBib1ODhfcij
         E0UQ==
X-Forwarded-Encrypted: i=1; AL+hErEhW3eO2E07NHcWyhyYTt1fHDJQrElnsnojVRyuNTV6vmDO6UlmiE2wwPq8+fCTbCZARCgZ7ldgiBxs4n8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMPwN4ilsG8N6N4m3I4VHKEpmLtYt4iDntHAQKysnjhXD9Nhng
	myazspJzES9w0lBESLK02SxNGjsFpEvv3PmB6P1QEPH9NsLR4KDqlN4zn8SbAAjXuI9DzHxD3Pc
	VJhuG
X-Gm-Gg: AZFdTZfVOcuDQm6o2uPNMgCFfyLMm6MlY3B8Sh9BInP6V5yeXRO5ftuiRZ3diT0mhXs
	vWLwfrx47onC+TTSdIkk8A1/tFApBBnDz0AFVujFMajUymKT50Tft+33FA73MfbZDp0oIbd3gkA
	MIksck9i7fyC1uTabK12rGtQ8N6Nir5FgAZ6kxOf2yCXJVCnIz0dzsLi/hVfIN6Aej3zey/oLWA
	UUcnrPEx2nj0qgD7fMJnc7fwy3RIsWxI3vaW/YY1AwC7q3C2+nYLDNgbldtQe9AskHSUhj+EMLh
	lDuq50uTl9V872LqGdUKI8tQ8Bc2xgdzkhVszGhPoVnsLKnCDZlpIY/xXiJjUKmYLasGfzG0NFj
	kbmaVlN/wqSUQXQqRMnedyX4OheG94Gksx/kvit7GvJKjXH/ejYn9bsK0qEBpvkzO3La/1IiPQY
	cJaPiBrctIJMdCliFr9tRjC0VsvpFwIMdc0KD6LDE75wQqlprO43CHb7aHvEH+TbUZZF4SqiuLE
	QI5vbdYhNuxZXLgmLQA2jZ4C3r9xIKDFBVfO0eY4fRElMbqicTTw+ER0UEvRzjnmHxIudAU/Avh
	X/ZnZ8/sCCO0mAJsKzJbTrYhKMEOZfoCCQRGX/G6lLGvvShgU/yy714V8M4BFAyIx31/yqWWf0n
	vVbI11APxK54Tp8IvjG3lws9EWe8=
X-Received: by 2002:a05:620a:a808:b0:94c:9152:66c2 with SMTP id af79cd13be357-94d49342b79mr84008885a.57.1797371280081;
        Tue, 15 Dec 2026 13:48:00 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm41593685a.18.2026.12.15.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:47:59 -0800 (PST)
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
Subject: Re: [PATCH 4/4] fs/proc/task_mmu: do not read young/dirty bits of
 non-present PMDs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 16:47:58 -0500
Message-Id: <179737127894.1830275.15131915959803548290.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> smaps_pmd_entry() handles both present huge PMD entries and non-present
> ones such as migration entries, but invokes pmd_young() and pmd_dirty()
> unconditionally.
> 
> For a non-present entry these bits are not meaningful, so the referenced,
> dirty and lazyfree statistics reported in /proc/$pid/smaps[_rollup] may be
> incorrect.
> 
> Fix this by only reading these bits if the entry is present, as
> smaps_pte_entry() already does.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: c94b6923fa0a ("/proc/PID/smaps: Add PMD migration entry parsing")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
