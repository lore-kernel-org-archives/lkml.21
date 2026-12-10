Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906862;
	b=CheLh5aSxbG8plA7p+CErET16iehePptuTkysaBILkVYi3HWcZaUSOt1y7EBpsOotd/D
	 ++xD1G0MwDZHQSXJU5K5PpWOrtzbgQqWv35t75TWds5XMIYY0f+X5d140dEmlaf8/zQhR
	 dSgs8Drc2GU67wRYkUEXDu0OrMvguaW5JAOWswW5uO5GVXnA9lkwfBNYaQFMbc8/jLYW4
	 N+SsGg6t+fm0P0kxp8opGrTJlwYx4fm50igaBvsdRL9l5YvZB6V1EN/MtksnupOnpZx6r
	 z9oSY56FgXukdegHxVqM2rTjp2n3bIWgfJ/e+dy6jG1tc5yutJj3clVue00ukpCGxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906862;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jrAJVvQ/VTk/zadRDDtjAiAUXV/tIDIGAp7zhF90wjY=;
	b=Ku/vcEfGNe9eWQPDRvNjZXG6nn7CbENYqtdYDfRD81InY5uhAq1oD7JaLSp+QjOKBBtZ
	 ylorzUUJgqG5L+o/X8Sn/aQ3d6SwMgRSeVkzxA6jj8YIu5/aq5BA75N7VTM1D92IVA9AC
	 yNkGRZfFusvC4g2pTK1UmajMyVAkmg5iLMTHxU1T2CLr0QZJNRQ60/9I047Uas6QsjlW5
	 b5q4WtuHCViBauQpN5i87OBhkuxNtQWRQT1nT9ECcCZVwQeZhrdUhNXyNnv1ezvKB9raK
	 ZoAaKlJVArcucdMLP8ra/noMTfKttUkaLVoNOTP+d18rM1fvPMwk9Wh+3+ig5FEf8nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="elG/RgBP";
	arc=none smtp.remote-ip=95.215.58.31
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BEA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=elG/RgBP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9JvOdJEE83miWnA0poWdG8Q2v9jEmQ2Yv9HGuPdwTX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906859; v=1; x=1797511659;
 b=elG/RgBPtoaarDgTtTb/K5RVn3PPC1oBoOfGx+NN5kN9qFO1p10zTFcafAAtHInjf3smzycB
 Hajxsm3cdwLKIgVCFis4bbVBb12G/ieIR8rYrFTVNoZLY46GilTWv8XJD+uDa7TRO8uynTSVXiZ
 9smfuYleY04FHspvOuHvuNKE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 82c7944b8b2608cd;
	Thu, 10 Dec 2026 12:47:39 +0000
X-Mizu-Trace-ID: 82c7944b8b2608cd
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH slab/for-next 0/2] mm/slab: fix and simplify SLAB_MAY_ACCOUNT for kmalloc caches
Date: Thu, 10 Dec 2026 12:47:04 +0000
Message-ID: <20261210124722.154275-1-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When slab_tiny is enabled, SLAB_MAY_ACCOUNT is also set for
KMALLOC_PARTITION_START+1..15. This is unnecessary because allocations
with __GFP_ACCOUNT will never reach them. Patch 1 fixes this issue.

However, this makes the "if" condition quite complex, so patch 2
simplifies it on top of that.

Hao Li (2):
  mm/slab: don't set SLAB_MAY_ACCOUNT for kmalloc cache copies
  mm/slab: simplify conditional logic in new_kmalloc_cache

 mm/slab_common.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

-- 
2.56.1

