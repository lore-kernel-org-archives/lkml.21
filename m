Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864179;
	b=Q3joJqWLDbsOL1/VV7rYOeuhE2FEqmNr6XP4dBJa13YjmvlxdIic0pEhl+eHIv3rPeAf
	 +HDoAGMiAES8FG/Rq+KgJRZb7ZOQR58GTh+SO/03H7yDdGAQ+e9HYC8czKtijIsB99X7b
	 A5i2NHEdESaP06qwdVSBA+RRrGe9RfM08b/WdWlrm9BS5mprfQtrd/sob/GOj9EGFafgj
	 s4FtcnJzm4CMyKeEbYyMYz05vm6wyDSd/x3OeX4uZ79A3N3dECKo7WfnNk3M+sxepi+GP
	 ViioeVfkTfXSbPrknry0hziFcvxs1NcGPxiVfGyVe9mzGkA6CI10JvCw02fpe1h2pDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=FDyvu2YOmcQX+rfNMhcS3qL/EPDEEu964smOBTdcdFc=;
	b=0d4vG7/httUN2HOFQ6G2KKyyjIv14Ibl9/Ff5R03nJLLCRZo5VyaYcBJI+KfDM1scH4v
	 QHttAT3cFHz1oRt3MP5ML15JOUC0VUEe50FEiU1YCp3JKIDW+Q12SgjCQkd2035Derevg
	 tPjHSXbnCJbt07gIRAaAC8Y75k1zHrpMPeHFxOVIKjlz+G11b8kU5PqCZvy+EYtZ20l3W
	 ODKLFcsrJXJloafSIEsy8w70xILn48YESkTlza317z1ZV5bihMIDHfI2NN56um4C55a8a
	 fpSi8hFC9nYy092mPP5pT5GCx1osNQ6mflmvN6GwnrO5QDJB8ojYd+lxWkF0TLSDedQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M38hiTrz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3430606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3430606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M38hiTrz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24759485e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864177; x=1798468977; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FDyvu2YOmcQX+rfNMhcS3qL/EPDEEu964smOBTdcdFc=;
        b=M38hiTrzQZj2LyvHWgoPF3d0FJorIpV3NXPDw35ahtbwW44Ts6aYHdPRVOIleW2i5O
         mHOMUzHWUi41Itu4C1dyTWi5HkiAvlO+j6RnLVUg8iNvlVZ3bG1y+O4VUw5cH+lIM//p
         TbpYYkq446MZheEkJNhTDF1P52C/8auVbNAls=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864177; x=1798468977;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDyvu2YOmcQX+rfNMhcS3qL/EPDEEu964smOBTdcdFc=;
        b=KrvYmIYe7l9FvDPIFl97lyM5W6YRu78xeVgbw7cChp2xXB47C24dl/5oqylN29FmyU
         liwJ0ToDLOdKQgLXYi7K43ZEe54Uozo815Y85F9tqqvJ9nWk6FK22t6yaz3mg8vX9iW/
         rgVXdxkpsrN+MtCqJKLRbjPR1BT5QzUs/7vcyZifkIjBVDBLNbOaqBU2stoeKvIZMeih
         wXzUOIp8zrLUzxGsErk18AWoHuQ5ibeCMMkUwccTA6PbBfcUy8m7Q0h+P1nua5LgOPjf
         4UkwldIKl11fD7Jy4ZOU/fda6karH05yRnZrPidg+kpVZPb0/qzq+5OB4NdFBSmp6Zhl
         v7dQ==
X-Forwarded-Encrypted: i=1; AL+hErGy2ViNi52N6+20GKfLksNCK3+2JI+CwSNMGJ7aGDQYwAz3J7+h7nezaYEtvtAhnDj3t8p0Ay0F3v4pZJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj6Dp+e4EeUZBF6d6zsW7RtQ/EZC9Ype9ufQT9eyW1FRSnmU6k
	2NYYNr8O9dGouqCurnxPbzpHq6IuASTtEupkrFdfauQHxShCDOEzek0ydqVcQz8VhUg=
X-Gm-Gg: AZFdTZf0hmLFSUlvTnvFqdIJDo5cBrnt+o8VFEqS0e8X1uRElHbbRXbq5MsrfH1Gg1S
	WwzPHlXydOAnGDlN1Lg/sNF8qJi+gmrQQdu/8CYHVbRN7JRpKkBewWqH4GnAu/Yme0jnbJfy3FM
	/6BS/kQ75YwSKG18txJ5w05I9B0Vbv41toaPAD5r4ibogSiC5RPGWOMrcM3kUsVe4CW7R9qOKNY
	8v/MKPNkooUwQmwhI1yqKFmouThNvweSgaWbc6NBRJgf6kdTCF2ygv9WKYaPTsz/DlpJ5kXHllR
	oJsAgW7DzSfVO1cOjQPFgCT2K9VzRbfb/SFCVTVUBkDA1lQToWZeJQ6aeCilR0mlQmi59riKYcz
	M0CYJPDBDfkRMuUAf7DU7YpaZkBFicT+1FQkU5l3NDVNx/fEiLBlj9hHifwge59LCBbZpqbp7Yc
	3Dza+O94rLuSt9qKru+36cy7mlkZhPxyuU0VroJ1Yo+5oNucA65+RPbdH7X+sFgETr/jVxL+tU7
	PjB9dmW4L6zKVlPIKcbLdXJutmmJQe3EtZUOeU5V1xyEMtD8olboO/bqQX6pcUcbIJTvxDcCAiM
	0d5bjAhr97b8TRqtVjE8Q8R+dtG+xNDcyy4R3c2c8SeVrACvPhxYmRhzBmt90G//p36UHRySuZj
	MmsXx32gW3IufJKJwhqg6qns5342GvMTUyBQQ9T9wpOP5m0A+HXyKvbqkAwZr5I+oLGS3OwsTJV
	wCwszJztfLYRoax5CdNoC9Ussw7ofB3phQLgwNbU7R6TiTY/G2DPg0d1111gi5F2aeH1GhoOP5T
	U3Uhn6XLg==
X-Received: by 2002:a05:600c:3b99:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdb289b077mr122022555e9.12.1797864177064;
        Mon, 21 Dec 2026 06:42:57 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm220399605e9.11.2026.12.21.06.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:56 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 0/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayk67tkD4QooABMq@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <ayRzxyb-gbLgaFDN@linux.dev>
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
In-Reply-To: <ayRzxyb-gbLgaFDN@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Shakeel,

Thanks for the review!

Shakeel Butt writes:
>What's the memory size of the VM/system here?

I've tested with combinations of 4G, 8G, and 16G with varying numbers of
CPUs.

In all cases MGLRU leaves the cgroup with less than 1M and several hundred
low events with THP. Let me document this a bit better for v2.

>I assume this is global reclaim scenario. BTW does memory.low works for MGLRU
>when limit is hit of some ancestor as memcg-LRU is not used there?

Yes, it's global reclaim. And yes, limit reclaim goes through
shrink_node_memcgs(), which makes the decision about memory.low before it
calls into MGLRU.

Thanks!

Chris
