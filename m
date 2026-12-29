Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551746;
	b=cyNJrcPaUPDcM9m9g2hfswrPiSlet1wapM+PO4th8z4zSATLMIz5OJ1oGbeEK+RA5qeg
	 NCk75ji9ODszrMoUUzPePDtSPk1qsuPhVzKl0sIch0sp0X77uXR+g1MsUrEUq71EAc5c6
	 sDHz4aAkfX2kzCURLKQqVljnG8uboEMvqFPyoDxi5p8kt8TgXpnlX8uadAVyS1zRweg8l
	 jCMB1x3+uD2c9nmT7H/mdOjJe9vXB0bzLqdJsG47PMo/6+5P3ybEyROL1OQjAUWtkRtMt
	 mOzgsJ3EzjDTt22fXkhIVkn+XtLQXDqyGUe5oiQBr/Bzi8brpuJvvRq4OGZNYQdydWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=jVAAd7crwwqwTwGvRsHdlLzGLCR2ZlCSv8e1SeQwp54=;
	b=sd2s0qoyKr2uFtgfTlFxwKQCDySiQpW/vNNsklPa5EnTMpnzYG9QYE3zdm+TVqzKJfmm
	 jUzWdwQapDqx/7LLyerAo5SChH9L+m94MwHuPsLv4eia/HP7siO/+1esFxtsErwVVhYZO
	 LufJPigynpWn3i1UlhP3XVYQyDoYy9H3uzidgdSCwwzgaVpxJp0DI42ZKz/Hezguti1Ar
	 H4R7PH3uWi9wDPFlgGUbv9v67ZtyW3ZNcJLseCLPZh44w6BkaVf5ewtxF0bkZutmPjiZI
	 RL0daf+m2XXb/ZRR/1kwDi9TnRTdGSE/RqrEdnYw8gsLpG3Hbys9LSDt+aSEys0RFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WC7jSQsE;
	arc=none smtp.remote-ip=91.218.175.191
Received: from out-191.mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6A6606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6A6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WC7jSQsE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V7+1e403zMpFKwwA0DshEufTpo49eWBw44jrHWQV3hw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798551743; v=1; x=1799156543;
 b=WC7jSQsEN9fd+wROKhJSWOmBL5YWSYw6tHs8tI56v9QHdPRspDqbIROHAAIy+1V0P4iFEFIp
 x4CYKYh7agVBoTKHivzaKktOHqRswPALBIYt3G/4LM6Nu22ph1suyU4V36aWG5ra2iSfwcNpj/S
 19SeGNuWcoRBsiQBH4aVlxD0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a679b8043629320a;
	Tue, 29 Dec 2026 13:42:22 +0000
X-Mizu-Trace-ID: a679b8043629320a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1
 underflow
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261228233155.4193992-1-roman@kernel.org>
Date: Tue, 29 Dec 2026 21:42:06 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Michal Hocko <mhocko@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 David Rientjes <rientjes@google.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <38F64304-A0BF-4E04-8884-B66B83C6BA6F@linux.dev>
References: <20261228233155.4193992-1-roman@kernel.org>
To: Roman Gushchin <roman@kernel.org>
X-Mailer: Apple Mail (2.3901.300.60.1.1)



> On Dec 29, 2026, at 07:31, Roman Gushchin <roman@kernel.org> wrote:
> 
> A concurrent memory_max_write() setting memory.max to "max" without
> oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
> On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
> LONG_MAX and oom_badness() can overflow signed long or wrap negative.
> On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
> memory.max and memsw.max are concurrently lowered.
> 
> Clamp memory.max to totalram_pages() upfront and use
> min(memsw.max, max + total_swap_pages) for memsw accounting, matching
> constrained_alloc() without counting unusable host swap.
> 
> Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
> Signed-off-by: Roman Gushchin <roman@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

