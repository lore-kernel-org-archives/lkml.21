Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245726;
	b=DNjACs1oCcpindtC17qRDH41W8wfFdq3IPBsdtuePXNxjbTElQf8LpdgBkPEC6G0vmqd
	 2YgnmLxZEVkk4oLwHDIZo05XXOH7LhA05DDeSbDA/Y2EFDWyPEVcZsxkUc9QsdsU3GQwh
	 oiSTOP+3+ejxDoeRgk4LPu2lOH+z8lyOKmpsHIDC2ACST1e6qocT4ZKk3nJ7zKLQrOl0V
	 DlD+ab1xNXb3KB2XGnqG8koXkUjusrAD4PEmccZjxqphMDiskNsPU8Xsg/51h+KSbzp0y
	 /fettD7N7/mD8XQF8bEn4TNCdx/97+K3V9yfLHbAYaJaYwmULPgW5jX3tVFTDhApeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245726;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=il2O3XasRp5rkpUZ3r0TJb6D6LGk1RTqGA2g82VJ2A0=;
	b=CPLj4cHLeu5OBEkYuRE2Hg9kB0E401EqdU1UhotjQWnTUebaA0nFQgQss+p0X6KugMhq
	 T2PYxU2cm7C4hH0uQWMWsDuYuNg5CzBBdm16lw7PN+xn0jjTBxEE6AUmn3Wk/QLtQTZoy
	 ORL6MB+SnxCKLnKS3s2xz5nc/YUVmhnuU+639ZyBJC3EcBtpfgCwgzhPFMhogZdm4AhIg
	 JoxEHREGb4mNZaQ/OyLJJYasheOkpAhXf+0cKciU07pnJ0ddAp9QL3EiL1A0ZaFHDIpwP
	 kcMoxcCvLD0gf9rhSUS1NzwmTH8suL4zkkuBLQXk7mYLcSErI9jooIgig8/DutkuNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0ifoORs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C49606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0ifoORs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E2B1F00936;
	Mon, 14 Dec 2026 10:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245725;
	bh=il2O3XasRp5rkpUZ3r0TJb6D6LGk1RTqGA2g82VJ2A0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=b0ifoORsM8yUTYwf0RXUEG/kMfowjgYMS1wLDjKmu5nY8iv0K1NTP9CyIgobiYZG+
	 rF8jQvYFCmftS0fdLvMsOkse1eaRWap6FOtGxkdHvSyrUL0WbVo3N4kL8UQ81kITEC
	 q/1mj2QIu4/DWaI/a8tYwtS/3byKKo6oWs6bMsoOSNrk+tVd+Ucnki22/teKKbWblB
	 LAP2x5akEQEXn3Z/7i61dojKOmrSFgiW+vvPd8FOe2U92o/fZNh2rMK1FfOf+R6MQm
	 h6aZUWpQTNyJBuyWfpjdQWmoH71eHopb2xGTQnHkPYHbhrRZr//9m6b0Do3k/5UeeV
	 c3OtsYaGifzHQ==
Message-ID: <a0022965-3481-42e1-86fe-7316025e8cd3@kernel.org>
Date: Mon, 14 Dec 2026 11:55:16 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
To: Lance Yang <lance.yang@linux.dev>, ptosi@google.com
Cc: ziy@nvidia.com, hughd@google.com, catalin.marinas@arm.com,
 ryan.roberts@arm.com, will@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, dev.jain@arm.com,
 baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org,
 akpm@linux-foundation.org, mark.rutland@arm.com, ljs@kernel.org,
 willy@infradead.org, mst@redhat.com, samridh@modal.com, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
 <20261214024148.71062-1-lance.yang@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214024148.71062-1-lance.yang@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/14/26 03:41, Lance Yang wrote:
> 
> On Sat, Dec 12, 2026 at 04:57:10PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/11/26 20:45, Pierre-Clément Tosi wrote:
>>> (Based on my series skipping user folio zeroing with init_on_free=1 [1])
>>>
>>
>> Sorry, way to many core-mm changes to optimize an arch feature. We have plenty
>> of that already, no thanks.
> 
> Agreed. Doing data and tags in one pass is nice, though pushing it into
> vma_alloc_folio() gives up what folio_zero_user() buys us today ...
> 
> A few things come to mind:
> 
> 1) Zeroing after mem_cgroup_charge() succeeds, instead of clearing folios
>    we drop on charge failure (and repeating that across mTHP fallback
>    orders).
> 
> 2) cond_resched() on non-preemptible kernels (clear_contig_highpages()
>    yields, tag_clear_highpages() doesn't).
> 
> 3) Keeping the faulting page hot in cache by zeroing it last
>    (vma_alloc_folio() just zeroes in order from start to end).

Yeah. As I argued elsewhere, that's why e should have a single place to zero,
using __GFP_ZERO, not hacking around it in buddy users.

-- 
Cheers,

David
