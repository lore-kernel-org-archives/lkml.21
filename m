Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216119;
	b=q0OIjP8Woqmef6l+8BZsorSeyCQIa110qFGirYGsiM8MJpwF2MViSnx91nxgP/ht04si
	 8OqIn4s3vyuWazNwdum4KJ0R0KpQMUkeAkG89SloLBxrf8RbDXg0S45ETx704PgFyL39W
	 HcccMpcOciCT6K0zpN0iuZi/Wt6ZE6+6sp3Ygm8I2Elhp9JhUVC79nwqQehiXiGX29oP5
	 +r4hTthWIMNwyQrwv5qeSjQO4k0pgWv4xKAK9tsw72u6ie9hlSvHwzNNn/N8IvlewfQJJ
	 FQOLfcLxMLwNhzh6ccmWuNk3SOQlSmHrR2FSsewSXh6DIt6jq5fIFTkM1f25QR610hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216119;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vLdhKbP6IWTb/9GsUVRzoAMl3iYXjHWyKokcPtLPmyw=;
	b=Vx3AcBFOso9VCpvsd7iz5/XdpVMKV/CS47C1WrfLWcCukzT0cHhsX/vb8NUTs/meXuYw
	 djhH+HYKSIbLQI4cKFGOhg0wwbMcq+jMBQiy6E/F31b+X3/OCdlFRcfrLvr94iYSTo21x
	 Szb+RrAk8W3IXoNzZnaMVr1ryZBWPS7xLFWTUwrU7kC1dRogIxnIwZLxix5BeEYNpTCwj
	 fMxE4mFgPcULYGwTjadixvH5/VpQTMpOW+hLipBOvhmOYcKW0R6h9G4v/+Q2KoO/PaHRw
	 ShIpfSA4FD9W3Y1BFktjo5oVgkUJudMV/2kemb0SAlKhKk7z5cnraKG3Ieuwu0hlrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="BXYOs/q3";
	arc=none smtp.remote-ip=95.215.58.111
Received: from mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8E2606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BXYOs/q3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0YS/pdO4j8l1fZggY4vxkDFprkVeaiRBO8xb+cCEqsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797216116; v=1; x=1797820916;
 b=BXYOs/q3x9Ig1nEOfYEeUHAKq8h0utgVrhYdC+i3Aoi2lZG1qAqft4iU/K/HK9CVgnqI53Jf
 YhUFvR+Hx69kxBQ+Km1BwSIQ3WTTksNQ4tr0jSVb+Uvq3Ja/uw0xC2fH+vYa7U4pjXzUaR/Cwib
 ztEr1lszN1zMr0At+wqWPqZY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 226c19252bc84618;
	Mon, 14 Dec 2026 02:41:56 +0000
X-Mizu-Trace-ID: 226c19252bc84618
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org,
	ptosi@google.com
Cc: ziy@nvidia.com,
	hughd@google.com,
	catalin.marinas@arm.com,
	ryan.roberts@arm.com,
	will@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	mark.rutland@arm.com,
	ljs@kernel.org,
	willy@infradead.org,
	mst@redhat.com,
	samridh@modal.com,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
Date: Mon, 14 Dec 2026 10:41:48 +0800
Message-ID: <20261214024148.71062-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
References: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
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


On Sat, Dec 12, 2026 at 04:57:10PM +0100, David Hildenbrand (Arm) wrote:
>On 12/11/26 20:45, Pierre-Clément Tosi wrote:
>> (Based on my series skipping user folio zeroing with init_on_free=1 [1])
>> 
>
>Sorry, way to many core-mm changes to optimize an arch feature. We have plenty
>of that already, no thanks.

Agreed. Doing data and tags in one pass is nice, though pushing it into
vma_alloc_folio() gives up what folio_zero_user() buys us today ...

A few things come to mind:

1) Zeroing after mem_cgroup_charge() succeeds, instead of clearing folios
   we drop on charge failure (and repeating that across mTHP fallback
   orders).

2) cond_resched() on non-preemptible kernels (clear_contig_highpages()
   yields, tag_clear_highpages() doesn't).

3) Keeping the faulting page hot in cache by zeroing it last
   (vma_alloc_folio() just zeroes in order from start to end).

Cheers, Lance
