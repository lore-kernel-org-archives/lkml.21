Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916934;
	b=szTAFoGUSdLtOjZd+Y+hnRdNToq+guX0ZD0/tqB1fb2ukJl0FjzFKyEmutp61g7Quzp6
	 j6OoEMICyyL6gvbnYb+FH2L1Elbfgfy/Kypf7n4QcO/+nDQfOzHQ3bSLQKxOn+1K9+ODs
	 GEyF+SVxQ7Be50759IY/PyI5hA9ZEqzqTd2fV9wVfJ47iZRxeO9eq5sAelbzhA740VSJ9
	 MWsT80grw9riaTTT9uq7g8f2KRxeojsunhNNdA/4RSAAuibggzVmSbN/VSnkLWwDYG5r3
	 MmRbdyeH1rJfb8ki+CwVmNBr65PidD3WdMela5tzkIBxfZiZahn7OoXVi2ouFmFnsWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916934;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eH607UwrdzmCakETPfv6iHbN7ViETQp2NOwrzB6cby0=;
	b=RU6D3YVmEMKdBqejfjzhNG/h04JTmibh5rLHzo4cBZDIhuqQ6UFY67fQYitLoKhCuVpf
	 RG9BgnMnBVn4XKAmfg/8yCkriqubAW9Ly30y2QIciFvgx+1+tMTVCQWhS1K42fejAfD6P
	 Shvd1Kb5N5jIwTWXlgWnDHhZ5g7Mh8PCXhBpoTG0CX8r7Mpno/kkieBY2WEMTsQ9NFwXS
	 m4/mUdufYXj5yhGXd8Ba589kfQrVrzr+bnkiN0bYWLUDyGCrNfQ76wtFogkJiponnfGyi
	 mVBhgBPyvXwWbhgej+kCk655WsyBrAgajOiSxhm4orirGmtlx3KTlyH1hiN01KHj8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WlZcuzIc;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BC3606A687
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BC3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WlZcuzIc
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=40bQUcE6WkUIQ03Rbl2KNBmBSopFqla4WFvUQWUsg1s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795916930; v=1; x=1796521730;
 b=WlZcuzIcF7DzYIUiYGZZ/w+nu8lE/KrsG/9/3zORl/1cwOGtS8Z12KqqNEpi8TP+3as/qr3u
 DaUQF14ksqwUTbeMMcFeVXhBj95RYMNb+N+cidN3/klCSvOSoq40OEKmeR6OHmwzqO50ZcPy+rI
 0AxHHWMFJO0/ZpkJ20Y6HBRw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3150b0f319e6a53c;
	Sun, 29 Nov 2026 01:48:50 +0000
X-Mizu-Trace-ID: 3150b0f319e6a53c
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 17:48:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Barry Song <baohua@kernel.org>, "JP Kobryn (Meta)" <jp.kobryn@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jakub Kicinski <kuba@kernel.org>, 
	Rik van Riel <riel@surriel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/vmpressure: exclude costly-order reclaim from socket
 pressure accounting
Message-ID: <awuEYkPEcQEq-1n1@linux.dev>
References: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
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
In-Reply-To: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>

On Fri, Nov 27, 2026 at 08:27:02PM +0800, Xueyuan Chen wrote:
> vmpressure() accumulates reclaim statistics but only checks the order
> of the last sample when closing a window. As a result, costly-order
> reclaim can still trigger socket pressure indirectly or discard
> accumulated low-order reclaim statistics.
> 
> Skip costly-order reclaim before updating the counters.
> 
> Fixes: f2a950170f7a ("mm/vmpressure: skip socket pressure for costly order reclaim")
> Signed-off-by: Xueyuan Chen <xueyuan.chen21@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
