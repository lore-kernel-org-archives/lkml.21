Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782778;
	b=unthHiBekp595M6vMTXQNmO8gFsVQc04pEbj0DOkN3thn5lGmj0DOlAt58eriLtc7H+Z
	 8AWCsOQCYndoa2qVYwpVYC9njU8aF8af5yChm6cheWQwDYmFcHmThTnveAv5iU3Yo0C+p
	 mJHuarqelCC8oR/WGD7HUJlVgHUmWO9HZxXCMLIK14mSudb/Jy/vQcwm5i6cmu4F9wi4u
	 jGB+01lY3kpIRsuE+uNbJc4x/HmngDceIqaRhEBoaEDfsDbCRNMcgy6/YGXAayyYsemsL
	 mPUaSuRk735vOsznz9z0K8g5bA75Uw6q0POOT8Hc68arrYZfeF+M4o32FU0wolcs2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=oHxt+/iMdb4TYd4fSGWgYyAFKwKaiC0Av0yn0A8mvR0=;
	b=TwCIP0Z38xwH3vBPY+eQzhMvWN3X9ZvsxX8edGp/wiH+jTr78XysO+CR+KFaurVJbJSq
	 GBH3mxYngTnZ49nmkH568443zVeH3BHufpyFIQJOzFYyfKK+5ezKgHVPmGIlVf+uUjyBJ
	 etRg/I9WNK6hYNwcNO8pY0PhNUybjsieF6qGgbobtYcDo7wojsfJ76my3+PcFZi2XP03g
	 vjCPzNcDbP2nvSetGIGTLuZjsc+8JDGANS81cHveByl9qAW0m9/mTAprdb7d3JP/NWNVi
	 3PSrOltcAn4j5ma9dq9jO/3VtHMpCVMUslY/Z9vF7CySoaM2G3RVhLK3PSFAIuvzxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PHMyH+GC;
	arc=none smtp.remote-ip=95.215.58.216
Received: from mta1.migadu.com (out-216.mta1.migadu.com [95.215.58.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900AE606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PHMyH+GC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BVtQs93H9/P1Lp3ZGJngEROqFx1mP8dSsz4cMi8dMvc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782775; v=1; x=1797387575;
 b=PHMyH+GCFvUPa4ZHLbN5woJWXoS4IgM+IW9DsdAq05TJ2jXukEEBSvwx6Z6vgKKPiasUjm1q
 oyeq9dmg5AbqfmMcpHuijxRSpm146qqe7SGnka0CY2sco5OChPNicF8ZZXHXywk8JHZRo147Hx7
 DcdMIw04qfUl2xRPrAbpbtfM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 94ca10c5ce7f3c9c;
	Wed, 09 Dec 2026 02:19:35 +0000
X-Mizu-Trace-ID: 94ca10c5ce7f3c9c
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208222554.1468689-2-yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:20 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>,
 Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <C4CC9B4A-5EB0-486C-B8CA-8B82EFB3112B@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
 <20261208222554.1468689-2-yosry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 06:25, Yosry Ahmed <yosry@kernel.org> wrote:
> 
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

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.
