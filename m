Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877385;
	b=Tc0Dij30GLMOdHpQm/VMV5oRsTe7EufN9ythhFXWojE0hBU+QgZGmdO9YwErDaxSaMoJ
	 PXPKceUwWqxo/E1VgIuPPpmE0nTst3Oy3jruFQJfSXvemLa+2XorB7IEtWs8Gfj8DzT17
	 f5Z06RlFvE4jJLyJektKQD2+S/73/gbkN6n/7j3f9wyXV/QlTIl6Cid55hMdyHYnIqUKd
	 nFLeDE/E062Re70iPodjQkt2ETpKl+3prbH8jJTFnANu9GIPQO9SWtRMC7wmDLDK02uEN
	 TkVbW6cKSJpgCJzqkPb2LIMXen3scn8vESHhL+vFibtrtRjT6LMbI4YPip1AnXibmXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877385;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PhXhSqhMa6JLkbZ9l/Lmjcd6rWrcG/Opn2dV728L01E=;
	b=AwutAiZFzy2zxifRj26DMpLt6epLnHQftCPquGWO/HF0PjXhjG9xHCD0lZ2tdtKxZEOC
	 zfuorFgsWp/gpQkqI577RaKS7QRdCdIyBMrA6KmbU1Fi8eJTHWhoUo67TNvXzSjK7xoe3
	 JVIQvpBIkO4lx/BtQlakWHIdAkjAYjBpZYwPuZXrCMOivoW8Uom+M2eIoZjx54JHdvu56
	 jMpdQ9Fnqq6lwaBWGz5ZnerBfgQSdZfVERXTN+3nazFCjeyBF5q0aiACIZdMZnGzY2gZC
	 Iv2PaKxUr1S13m/3i3pci/prmBj5oF/kjeEaGrhs1UNhTB6DccPwMBthhH9GXaw+ASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P8caCQQo;
	arc=none smtp.remote-ip=95.215.58.122
Received: from mta1.migadu.com (out-122.mta1.migadu.com [95.215.58.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A787A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A787A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P8caCQQo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fCGezpL3vhUiFb1H6/AIQmqT0YLCZJ/hNL3BShXqf8Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796877382; v=1; x=1797482182;
 b=P8caCQQoilpNGOVx4NEGcjd6XT4jGKBoCOQgadBVD03H/7pQcyZOT6qDYt8hXlLVEALsKQ7U
 YHSjgLUdVF+Ipg9m1d+o0UnEp4VkLKSdxxi1PWSFXhds2F+Gaa1o//q2ugfjpG0bUzk0ZklAtwv
 e5NdILJd7KeLb29e1rKmKSjI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8fe5e0e627652b8b;
	Thu, 10 Dec 2026 04:36:22 +0000
X-Mizu-Trace-ID: 8fe5e0e627652b8b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 04:36:11 +0000
From: Hao Li <hao.li@linux.dev>
To: Junseo Lim <zirajs7@gmail.com>
Cc: Harry Yoo <harry@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axoo1mM5wfP4HA31@fedora>
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation>
 <axjpX7iENU4Dx_6K@srsys-zirajs>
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
In-Reply-To: <axjpX7iENU4Dx_6K@srsys-zirajs>

On Wed, Dec 09, 2026 at 02:40:18PM +0900, Junseo Lim wrote:
> On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:

[...]
> 
> > IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
> > racily reading nr_empty/nr_full to solve the problem (just like what
> > rcu_free_sheaf() does now) or am I missing something?
> > 
> 
> The problem is that the task can be preempted/migrated after the check,
> and other CPUs can pass the same check concurrently.

Maybe we could add a MAX_FULL_SHEAVES check inside the critical section of
barn_put_full_sheaf to keep the full sheaves within the limit. That seems like
a simple way to limit the full sheaves.

(There is still a corner case though. For example, if the barn happens to be
empty, one CPU might end up adding a full sheaf via
__pcs_replace_empty_main->barn_put_full_sheaf due to contention, and another
CPU could immediately replace the full sheaf with a empty sheaf via
barn_replace_empty_sheaf. That would increase the empty sheaf count by one and
leave the full list empty again. If a lot of these sequences happen in
parallel, the empty sheaves could go over the limit with no hard upper bound,
even though the number of full sheaves stays within the limit.)

I feel like empty sheaves have very little memory overhead, so maybe letting
them go over the limit would be more flexible?

-- 
Thanks,
Hao
