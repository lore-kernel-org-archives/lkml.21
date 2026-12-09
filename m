Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801472;
	b=yJPhYmqeloYyuCi9O3q7j+ugPDfEmxaVstfAeCmxdfs17dVxHh18+DBxVQagEwJExCwK
	 NHsceoLx0c4bynwqgZw0MPrtiX7NhOLfkbW5dqswFLJC3/7dHKmtLayiGSFvtQe51hQzb
	 eSy2NC6zIqKFebcjMz0EjRGeQA/Q4lPjk++2yeQO3iNmeNs4PyGdO2uJo/HgKfhl5vBhG
	 nxLIMyqcOMMFwXJvU7jws4DkxHZ4VxZrsuyOrjv7Wuiq2MrWhPN6uGEcnEm2eiKw18AMu
	 fxjbRiZhTHX7G6Jeh4uPHOkaJknrTxejeCDYZiH6dqjtBzYiD8eSXL2GAX/RJXUwKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801472;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GMKw6b/aWDTayR8KVHg1ViiS29fnlTvUata7fQn5wGw=;
	b=waUtkJjISKlKHPhFXQaNep9YjSe6239PTPN09aTFTHShrcVqO+y0viwHqrvIn5L1yrGv
	 HGQ7ZlPWfeL9IqBGhp4kjrDn7GBBU9FjvPiU+hRlkPn/dl3Wo0L8/boJGmhivosD1wxNA
	 zcor7gQVftjwJcD3zazdodCP4ZxofQUjMnyXlO37aG1wTzuX6V5kVkVTIG4QPXryGiNKt
	 dcH74fv/8N+m2fPEvkVbP/UTNxzJQ001/BSlz4HANk5oIOUBd7ytu1yYS57C71WHbcdW+
	 tMNfwFzVEn2wawYFIgE/CINaljfGdSYoR/Ck9kAvIqOyPEBRyTvb97fxoy3DcdSPNrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt6ZI7Zp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2686606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt6ZI7Zp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EC61F0092B;
	Wed,  9 Dec 2026 07:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801472;
	bh=GMKw6b/aWDTayR8KVHg1ViiS29fnlTvUata7fQn5wGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bt6ZI7Zp67CALpONgwyqe+Z7vj+gadqpznD6sh67f2Uj/1048wl/tQ3aZjqAFZpxs
	 QNhS2rH+ngn+WB8Y5h3izlc+KsKaYWa1FBG0jGRpYddwhLsMxzgQyzoIpP2uW8LnW5
	 3adtLzESYQ3ZD5FzFmp8Yfn5ff0hVgxZWQW4v6ew4dkBr5prI8R5NtRaKNDpaoT8a8
	 bkYlARG7r1h3Ryr1KEO6G3oHl5ipW1sA2H/Qtvr83Kwx4YL47yzZqYHyBDsoS1oI0y
	 NhZJoETw7agsUQ+xIlg6rTDjs3NRm0LKOOMo/Ku3yoGSI/F/Qr3+bLhufLe5uvZ4PE
	 Ge35GV8iU8cLQ==
Date: Wed, 9 Dec 2026 07:31:10 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexander Lobakin <alobakin@pm.me>, 
	Mel Gorman <mgorman@techsingularity.net>, "David Hildenbrand (Red Hat)" <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 1/4] mm, page_alloc: use ac.highest_zoneidx in bulk alloc
 watermark check
Message-ID: <axkChMifee_HYE1J@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-1-ee7f3bb197d4@kernel.org>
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
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-1-ee7f3bb197d4@kernel.org>

On Tue, Dec 08, 2026 at 07:12:01PM +0100, Vlastimil Babka (SUSE) wrote:
> The watermark check in alloc_pages_bulk_noprof() uses preferred zone
> idx, which might be different from the requested zone idx. Sashiko
> claimed this defeats the lowmem_reserve protection. That claim is wrong
> because we don't actually iterate over nodes, and for the node we check
> the preferred and highest idx will yield the same lowmem_reserve value,
> as there are no populated zones between them.
> 
> It was the non-bulk page allocation which had this problem and which
> was fixed by 3334a45eb9e2 ("mm/page_alloc: use ac->high_zoneidx for
> classzone_idx").
> 
> Change it thus only for consistency, a bit simpler code and to prevent
> future issues in case we decide to visit all nodes one day.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-d5d47ae9-75c8-4360-b07f-3f3b3e0d53bc
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
