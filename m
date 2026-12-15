Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362431;
	b=GWY89otakkJ6D6bbh8fulwn0gIL2p+g4MZXx/FDe08HquOixzYY4gD3b3FuOlZFPcS6k
	 igLKKUgNAfUEtnT1DxlzRkg1KyO+pYNBZlbXKUAijOiabFCQ/3kwwz5rO0kokTnfgc19h
	 HDbRm5a2AxwHcxOsOTxR39B9zpQiHWUJlEgQaug0bzKMvOjHQctUr4e3My4hcGmBsF1SI
	 xglfTfGptVfu187D24Z1kGrVTvu2xKRaHMe1nrYRy+jDZQloIDrHGa6CKWz6qK7dec/eT
	 CfN9rdKsZiWRBg51jzheLs/mfYVBgW0KLJ+x0fWK18OyLsTj7O3lGQkyXi8Smzit9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362431;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vC6j8Xij0CDYHVBNLVXG3S9k5TRqlEG+lb+NtuEjZZQ=;
	b=hL5t1FzkKXrdHVR7liAYMzD8dctu152TpefW5tHlyrymoNaqiQ0aY8Nm4hhdimZShKb0
	 FlzlaQImt9vTW8JAzQKemUmG8d9KAVaA4EVtfobB/paciFioae4C9amtsu/Kz8wcPqAMl
	 tGq/NvPa6CmQ2M9voOL8qishjtMXqX2R3ZxYZdsuqattEE5MtuV/H7arNmDlMvAG+SLF8
	 dIapZ7W8+/xRxZBFbfKUmemjU3BwvyR1f/ZO0Dg+aEr8G9SW2Q+X1gEngVrOW17obiSQl
	 Q/i4KeJUPz2mevuyTUoXn4nQspA9+o7wlyCf/Iq9dvbSRtOUR7t93tPz+6KGuDy1lZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evjeZOFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5F0606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evjeZOFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AF31F00936;
	Tue, 15 Dec 2026 19:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362431;
	bh=vC6j8Xij0CDYHVBNLVXG3S9k5TRqlEG+lb+NtuEjZZQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=evjeZOFd2nBGzMVty5HK2/twHdq74OHWAF2ulZs7/8w0kB6pFvGoIVNhK5CqBikNC
	 yzKhixPhsVH7osGeqJSZQN+MVQ3NmNrsbeDx60+gA8Wco4X2a+s4AJ5InMkhErS8CR
	 7Lt3gS1+ITPUaKchXI1/RQFn29Rbzkc0Zj5mvL9qAlJ4tgaBC1e4fgySBlL+k9K5ZA
	 cy7sJ+hUk41GGZo9x2g2/FdiyV83sVI1w53IN/dPK4oi5h9XfjJf1kyDlDYeuBVPr3
	 j4BYlcFPJz9yRwqoOX67gelZ/538yOGZ6yJ0Zncmh1q75yKV9gj9J9klQiXKT1Dvkz
	 rdMgiRxd8sByQ==
Message-ID: <a8b5b566-b2fc-4c52-8a8e-10ec27e12ff9@kernel.org>
Date: Tue, 15 Dec 2026 20:20:24 +0100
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
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe
 <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Dave Airlie <airlied@redhat.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261214222854.2845225-1-skhawaja@google.com>
 <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
 <ayGBOgWFVb-gjbfl@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayGBOgWFVb-gjbfl@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 19:09, Samiullah Khawaja wrote:
> On Tue, Dec 15, 2026 at 11:48:12AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/14/26 23:28, Samiullah Khawaja wrote:
>>> memfd_pin_folios() checks the requested range against i_size once at
>>> entry and then walks the page cache without looking at i_size again. If
>>> the memfd is truncated and the same range is filled again with
>>> fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
>>> finds folios past EOF and pins them.
>>>
>>> Check the folio position against i_size under the folio lock, next to
>>> the folio->mapping recheck, and fail the pin if the folio is past EOF.
>>>
>>> Tested with a reproducer that truncates the tail of a memfd and fills it
>>> again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
>>> it into an iommufd mock domain. Without this patch 121 of 2000 maps
>>> pinned folios past EOF, with it none did. The iommufd selftests show no
>>> change.
>>
>> Why do we care? it's such an obscure scenario, and if no reasonable workload
>> triggers this we can just ignore it.
> 
> Sashiko found this while I was working on the liveupdate iommu series,
> Basically this means that iommufd might have mapped some memory that is
> not preserved by memfd as it is after EOF. So this might have UAFs in
> the next kernel.

UAF for the next kernel ... with liveupdate. There is nothing broken for
non-liveupdate kernels.

For live-update, can't user space pin within file size, then truncate + re-grow
and effectively trigger the same problem?

I remember some discussions around that ... but this patch here wouldn't move
the needle.

-- 
Cheers,

David
