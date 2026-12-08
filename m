Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769949;
	b=E8jTCzuG2caPe8zJNL7knOCUs7oyBsx0w4zw+69HTLa7C3GCCG9LhJ9X/6CNC/R4aOeV
	 KGzdD70yu2a6mtoeUqr8VPxJBVfuAJ72pRSdkZ3RiOCYMjfiEJlJmEXbW/NCMbD0BTNgX
	 I5augEeAkgf/4bg6Fvd4O6HKb5XcQPPJuzkvJro45Stmp6RawdEKhXwpjrgofzNqSW+u0
	 aSMSZitytzZcOeNf4/U4ca5W53Dh9OAH+ZpnJaEd02dNWJ1OlXZ0lROUcbA33bodsmMeX
	 W8uVuk+eRBhyOZHw4hmg88MELLk+sIikQU1KktFxTBoowZoh5NQxTWZHjnQf+GUPkmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769949;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+0YtbVSXpkvJyne5N4Q3rBHyilqHbncdmvlzUunaJps=;
	b=CYsUaNlCrXWpDjmfNJFvqn1IbBHxtG1zIk0k7NgQHXFfCfY+Jj17VYaTxljcxVWo2+Vd
	 yMG3E+aCTLwvcsUGUwgJJPq078NuUWtd3g4ys25keFT5mByD7+CQcp68AJNDPwR2qid/Q
	 JOrrrVGcl21EoVk35IKFdjsMzjRUcGUsay3vsrEbRUZ59zF/nBYDTkg22GUJoDS8XIpJp
	 MhYB4y+S0t8ZiWWGQxTjfWjdsua5hpQhfFuylVHefHrjxShJiAamD+nlwXpJsIcTaqfEM
	 AeuEipbFgBLHQpneqF0s+yFmC1mCfb36JzfvGenknbVc3rvdBloEKglSyLtCwnt3aqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r4JZQFN2;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD52606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r4JZQFN2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0G07KXf5ceQpkWPXsIQMwiCExgyLkPjSx+oIk769b6g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769946; v=1; x=1797374746;
 b=r4JZQFN2OPnn7DCLk/oAF7NmsXlGUq3himJnDNbPximRihmf02C4Bn2hYcXC4eKOUHQwM1SJ
 0zDhMjgUAMNyHXbtHva9G7ZACUw8lgRoYT9KjYZNhk8CrLSxEFUpIN7SYUc93GkXAGhr+gJ+oP7
 TwmxgtPNBKhl6Or0wS+UFlYI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 41812a6392434009;
	Tue, 08 Dec 2026 22:45:46 +0000
X-Mizu-Trace-ID: 41812a6392434009
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:45:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Message-ID: <axiIZse_nookcayL@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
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
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>

On Tue, Dec 08, 2026 at 10:25:54PM +0000, Yosry Ahmed wrote:
> A couple of callers of memcg_zswap_writeback_enabled() hold the RCU read
> lock only across the call just to pass in folio_memcg() safely, which
> leads to annoying to read error paths.
> 
> Add a folio_*() helper that takes in a folio and takes care of holding
> the RCU read lock.
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

