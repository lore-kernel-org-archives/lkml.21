Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966083;
	b=g3V8SkjRmLcDDozPT56MbpXXLMLzuIz0U/RlsflfiJLkp42KZkCOOiaoUvBeranbhE3c
	 E+TgJSEHl+27DGLcNZywpoV3QeAEX1WGJYAAYxgPsJvIqjtyvmluvFlCR2XfcJ9JPHE4w
	 ZfAA8Ytr8JE4nH7tdf+v+pXMcg2spFXb5R7wr4zvAKnzjDGhno/hd+KEUsB6EVQDi+8y5
	 EZpMEdriVUh2DXuTUP0wZvi9hdnQI962O4x8ztQopQ5N8NYeWMmZipFH9h4zn82kaIX6s
	 yBsAXWuu1zej6N6Ov2L9M+xdiWnODj2IWqXBKAKq2ajPHxXtPXiCfHbrYC5JhmN9JKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966083;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KRcqMdSWNav2rGbtnZIUqalMREIx+Xafr53eGsxN4nc=;
	b=pPMjmyErDfXDzfEDb8hfx0XKf8EBIAlcKrE/duGefB1Lyv9fAr4mtnxQe/CbxahAcj19
	 WIw2ccny2vgumIiUkrnt1/I07I3TA/xz7h7VJtAEhXsykqT6fvQUTtn4xNAc53RMDQWK4
	 kNViq8wUog2+cyBIl3QBr8s4YXW+Jsi/0r3lHni0RUF2vSYQuZ5/OkRF+zvcFTStsoeVn
	 7abKwfuxVZk0Lu6viB6nell9MV0XUfI3Kf2woRNU3Qm+cvalfJx2LmqTQntFCfjAIBJ3h
	 SA7+CuztLzDQMMBady/bEK8LKuxtxGwfVbagstKU6g1XRO2gX2Y717hkG3TY/xjKjMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MYuNQsVo;
	arc=none smtp.remote-ip=91.218.175.42
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB9D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MYuNQsVo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sLwtRCtHAPm+kxlbPOs4Hh8XBRjwcBZGeyrpoLYHtiM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797966080; v=1; x=1798570880;
 b=MYuNQsVom6Bis6RdEt7RHWEvmJ22053P4cOT3xX6JezZC8km5ZCCgNApq9wbt5fmYqwi73bk
 0lxUbpYxOq8h44M+K+DxGziZ//1O595DySswG7RBncxIaX3pvWlE0Y2PKmxSEQnKZ+JkFF11OK6
 cAq87aEi/T3E2pfYOBndpiGM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 130bdae3d0363aec;
	Tue, 22 Dec 2026 19:01:20 +0000
X-Mizu-Trace-ID: 130bdae3d0363aec
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 11:01:19 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Thomas Andersson <thomas.andersson@gmail.com>, 
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayrHA6xJEcxwqcbu@linux.dev>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name>
 <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>

On Tue, Dec 22, 2026 at 06:25:25PM +0800, Barry Song wrote:
[...]
> Hi Chris,
> 
> We've seen complaints about classic LRU on Android with the per-PID
> memcg model, where a single phone can have around 1,000 memcgs.
> To ensure fairness, a full walk continues scanning all memcgs even
> after the reclaim target has been met, which has been a significant
> source of long reclaim latencies.
> 
> We'd therefore prefer not to reintroduce into MGLRU the very latency
> issues we've been trying to move away from with classic LRU.
> 

Just to be clear, this "preference" does not matter in the face of a broken
user-visible feature, i.e. memory.low. So, let's continue to work on a mutually
agreeable solution, but ultimately, fixing memory.low takes precedence over a
possible regression.

