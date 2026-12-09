Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783167;
	b=Bf2zx0eOl3oi56qvVjQmMuKdVC2PmgpuvsnaQkkAHbFFnCwPIUH8bN85eylyZPQ9n5b8
	 70ylu5Yd7F20yIukO9jblHsK3xSJdnz/mlheMtXJDkAQj1YbD5rwLU0xBCQRqiukT8Ei3
	 fEyGpPfqbK6JxCRSB7s6mRVBbvg7a63VrY9OmwgRLm48NtgEZVNhg3onjEh0M02Eq3It8
	 rUSn0zIqchhjj+5+bJLjwgqmLV/nVTep0wwDZ1MRDdu1EuxQeKwNgrARZBlZcZXIAx4yJ
	 h+l5sFZgX6FujS9PDpraKKjKuGKPJzPX80uK1TW9L/j7hWuhlHaX2vs/jt9xsb1pcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783167;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=CYwb+r/NCMiqjGNQK4gli0n1jH3nRw9dLQ/gByWBXoM=;
	b=3RWNu/I+8YVMI39rx/QKtqPzANkXfNITnyGNVItZG1xKjrIiBIOsMoUgwxNgD8TeOasZ
	 xq2BLkCmQ8W3BAGvEniBq+BTAjfg5fuT1K0GsZkmPgnNaG036L5M+UujG1/DXEEn8/aC7
	 nsjRJfCqY/vxXsQmu1jpAempJWPVn2tvUYRyWID6Xc286HQecVy8I4ifwdWZQKKdIZjjl
	 VNB9GOQ1Hu2k8D8RWJGA1cSXHop2FRAkR6n31/s+AG4NqgdUPxvsONJTehscVk5CcHPug
	 i21vmj9jOzuJaUPpvwIjOoujqmfX2n5N7w/Q303OwadK73maLKkRrsnEgeAvFhxEP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="J95Mhp/V";
	arc=none smtp.remote-ip=95.215.58.20
Received: from mta1.migadu.com (out-20.mta1.migadu.com [95.215.58.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C267606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C267606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J95Mhp/V
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QZCHLQ5vz3ac4iwizm98RflhI9UR9+iDwuIDK7PQgvg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783165; v=1; x=1797387965;
 b=J95Mhp/VOKPFAdZLfP0HEH0ZSfB1n2hP7vZAkF5LDr0K9yCntGZexMg9h8L6dLwPmZseExg8
 KRjVfP3yCuNaTQdjh22T8QjFI+AU6cZvn+qNT5TwEGZw3KAj6nIq83WgefRqcluN8n4jWCz4xfd
 YWpzC/FSsgrsIJ/00XItav+k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cdc3d0b1955d12ff;
	Wed, 09 Dec 2026 02:26:04 +0000
X-Mizu-Trace-ID: cdc3d0b1955d12ff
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
Subject: Re: [PATCH 1/2] mm: zswap: Rename
 mem_cgroup_zswap_writeback_enabled()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:49 +0800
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
Message-Id: <A4214A13-0A66-480A-BC29-D1A6B59D3598@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 06:25, Yosry Ahmed <yosry@kernel.org> wrote:
> 
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

