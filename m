Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269075;
	b=oLt8T7E/iaWnwfAWLpiBkL6nsiOgz+pdUsHOZet4D7aKkhOLjiWHI7SHCt6N/YKS2ZTy
	 SA2rqwu+d3w8Bdsg2TY8PuKGXx/IzRV7EispqU73Ttue8jBlF7PZHvW6IbRtAZSDzgG5O
	 uvnnj0gPr5JiBoqpboQ1yrf0MXVpi05CgPk+O0gKfEzyc2g8pftDPd+Y6YqqpacnOfu9g
	 PaHpV82kdB2CrjNrMXEPkCR9FleB4CT/Fw8YNXgwOBSNhp30gk2XGgNSTetUf6KmF3N0w
	 r3ZKDwTG7jVys+hv7kQBfVeq44o9aB8QUiqgF6OcVjqYZMTwG5kcOb15nnF5bNNMcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269075;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k6hD60hyaGUel/OGx/f93r9IrvK7/XpMmDBxsbBiEi8=;
	b=gNduf0FTeme6qMdnOxk5e4hATJFxrj0jv3k2dhTIQZw+ChZqS4skBZ+J36BweKNnBDnX
	 kQQKvJDT5FCbliLTd9+DYJ1ti4AXYSwk8kuT2h9V6ktSXhzVDfedK8Wipx6C8bBJflKji
	 JxJfNIR8BOWsgOb0DLiHtJiz18znqUNZQpya+YoHUaEm0N7hJoxunkjYHvqufmrl5ETDO
	 4jGOtm6y8PJpC+2TnNG7Q+CMtGE1eh5kuNmPvOQGI1jCDcch2F/gDHK8ZrPihFHX3muXz
	 z/drbzcZTbN/jH30gy1GevUcgDDbAHnpd3TdvpNuJuU1XpsAoJPoO3s+K44HV2lYhIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TCELKFaM;
	arc=none smtp.remote-ip=91.218.175.121
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F33D606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F33D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TCELKFaM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=193YffVgyPsqIEcvuUNAuzYhnfVMQwVe/nLJypnsWAM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797269072; v=1; x=1797873872;
 b=TCELKFaMJ55M3saSgmY07XsKKvlRUa3eIZNLwhogzUMAXdHCZKEPAhLXxzra10RkKwQYNQqU
 LQDk6Gzfhd97qTgthE06DZwfbRegxtXbc3gtUUVXsdIugLzsoVJ5WRaM0wqr3sYFaRxQUsz0ojv
 qj3tmf4SMnQ+7QagXUrLyIkQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id cc3d2c5e66faeb94;
	Mon, 14 Dec 2026 17:24:32 +0000
X-Mizu-Trace-ID: cc3d2c5e66faeb94
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	ljs@kernel.org,
	ziy@nvidia.com,
	linux-mm@kvack.org,
	chenhuacai@kernel.org,
	ying.huang@linux.alibaba.com,
	Baoquan He <baoquan.he@linux.dev>,
	willy@infradead.org,
	youngjun.park@lge.com,
	hannes@cmpxchg.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	alex@ghiti.fr,
	kas@kernel.org,
	baohua@kernel.org,
	dev.jain@arm.com,
	baolin.wang@linux.alibaba.com,
	Nico Pache <nico.pache@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	ryan.roberts@arm.com,
	Vlastimil Babka <vbabka@kernel.org>,
	lance.yang@linux.dev,
	linux-kernel@vger.kernel.org,
	nphamcs@gmail.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	qi.zheng@linux.dev,
	luizcap@redhat.com,
	kernel-team@meta.com
Subject: Re: [PATCH v9 00/32] mm: PMD-level swap entries for anonymous THPs
Date: Mon, 14 Dec 2026 09:24:24 -0800
Message-ID: <20261214172425.3716147-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261105183940.2236717-1-usama.arif@linux.dev>
References: 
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

On Thu,  5 Nov 2026 10:38:44 -0800 Usama Arif <usama.arif@linux.dev> wrote:

> When reclaim swaps out a PMD-mapped anonymous THP today, the PMD is
> split into HPAGE_PMD_NR PTE-level swap entries via TTU_SPLIT_HUGE_PMD
> before unmap. This series introduces a PMD-level swap entry so the
> huge mapping can survive the swap round-trip and do_huge_pmd_swap_page()
> can restore the PMD mapping directly on swap-in, without waiting for
> khugepaged to collapse the range later.
> 

Hello!

The fixes from this series are now merged in the respective trees.

Are there any objections to me rebasing and sending this series next week
(with sashiko feedback addressed) when the merge window opens?

I know we have been in firefighting mode with all the bug fixes but I do
hope we can target this for next release.

Thanks!
Usama
