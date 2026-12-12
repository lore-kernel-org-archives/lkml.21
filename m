Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060113;
	b=z/FuPyWaOpALhPHI7KdLhNtWcwjfdXALVUsdlGr0ctkNdPlctKdAXrMbth1NO35gDJYr
	 gzP6op5W1eqOHlNE7P8l7PZKbmRgFolymPXiOvrPcOpt014AToQiLCYNsxD7RjZ9pjKLU
	 Oa0mRkoCpFhlVzJPvAqKdr0bitNBQZp9MgZ74jf0+UrXbDtOucV0hy1CAQb+6MUCBj1zj
	 5vkIQAA6jdL/EpkwfSN/voUomA8q2EL1eDIj079y55f1udv+xwwkWJGnO16cVXbGVVub+
	 c1iP4U1tyvLE8wMFGOR3lQ/ycOWmozR5+2rVQrpBXWcdBeh9NLdJjRVIaInBP2dFXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060113;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1np0xRBBaSszaLHXVPRE1SyzOPTGSPc9DV9z0/COqBM=;
	b=kiSTlnFejzpoexH5m/Vc5qjVl5Oc1mxMeTHTd9S4mADju7p7l22uy//1GkF5ZMM89+gp
	 unOcHK0zpiYx6Dtp465YflRO3HukG7m14+3iyF/jvMlhnjfYIRcVFtcpUfi1LYv7CkigI
	 m2k8zpnJUd/G8jeLJc03y7zUyceWyDil2HUalZF8YE5dO1nKLuHHgyybXV6HD0QY6WX4N
	 P6RteDUKf1/NqVf1FoWF0BcTUucrh4Ap7tOD9ohRhO+dlY8RlUsqye7eFNXBkl3HH7ERe
	 jo/k76cgFW19R5Bw5O3dgC0z5ylOM8oVGAzzGrbyRnHIL7YNhirhm6DED0kLxGb5ZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVP3wpD+;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2E6606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xVP3wpD+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1np0xRBBaSszaLHXVPRE1SyzOPTGSPc9DV9z0/COqBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797060110; v=1; x=1797664910;
 b=xVP3wpD+r362ha/ZDaHjmtQWiw48J+/2Ydj0QQk7QZQz+UzHauP8Fz4t7sD3t6LMbae6dGaH
 UM06kkCLIVhHb6Nt5SAawUJUwWsc4px/gB8+c2n2qT72UC9dq1jqw9/MUJaQu/7r/k53Cl4sN2z
 fro/w3w5dStbzMoYm2Qys86A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id adf6b558e55db7ad;
	Sat, 12 Dec 2026 07:21:49 +0000
X-Mizu-Trace-ID: adf6b558e55db7ad
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: hca@linux.ibm.com
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	gerald.schaefer@linux.ibm.com,
	luizcap@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	arnd@arndb.de,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] mm/kasan: honor page-table allocation orders
Date: Sat, 12 Dec 2026 15:21:42 +0800
Message-ID: <20261212072142.54579-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210115613.2684136-4-hca@linux.ibm.com>
References: <20261210115613.2684136-4-hca@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, Dec 10, 2026 at 12:56:09PM +0100, Heiko Carstens wrote:
>From: Muchun Song <songmuchun@bytedance.com>
>
>The pre-slab KASAN shadow population path allocates one base page for
>every intermediate page table. This does not follow the generic
>page-table contract for architectures whose tables occupy a
>higher-order allocation.
>
>Allocate PMD, PUD and P4D tables using their respective orders and
>initialize new P4D tables like the lower levels. Architectures with
>order-zero tables retain the existing behavior.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Tested-by: Heiko Carstens <hca@linux.ibm.com>
>Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
>---

Handy that early_alloc() already aligns to size :D

Reviewed-by: Lance Yang <lance.yang@linux.dev>
