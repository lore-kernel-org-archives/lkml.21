Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269750;
	b=mhv/6vjlzSrg5nrub1OsNC9WiclAxclMsv1ZMLnenZvvRvQOXtv8U8RA7f79M22CjxJJ
	 BXHTBPVTLe+B3QfHNcLjOGF7qJEE7h4zYdYu3FueFXd67kfT2yF14ScI8QRnZjqmDCvWw
	 PndGbZVvJFg11q4G6Q2NK3yBB7uu4y19n2XpQKLGzI4V1UtEMZDtvTLqhFJ7oBRasK36N
	 rfgAQ5LMJliySFMs6vgWVyvfeQHjJuSNjRUciqFyiDiSL4ppNUFeyDAVhhIorHPM6c2kz
	 cw+HOcO2qHhNV1QMFp+1fjk4fOSVsZEzSuKU6CshCiRk+WSXOTXOH5D1MzhxdAOZB3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269750;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dFT4u4B03chrxorJ4DqrjWqFzpCmhHEqsMzpqWS6WsM=;
	b=umrL0bjz3ZxSKZdzOsuJFJdauJ4rCZALSFK/6RzXxwGexP0pKEwSR5BBCOvjD7XLRBAJ
	 Y0n1FrW4wo/4LtHDzorkNUToR3DNotyx8M3qWVnkQmCdU3iMZ2K47ridzrYUkNb7idZgg
	 LeyknSoqcDhkIh44FoETSCM66kVYfFiFBWR0paDBm4s8wmp0qo9szbj6r76fnGZLZV1La
	 McPtgx9N5XKH1Hb5J2G/9c4JTlPDrfSEz9URiAZgCAnOUqw22Z0/ivcB4EnozB6MS7MtG
	 boUXWQD4cio0y9fG9rVY5vpkTeeA1iGe6Vn1rGx9Vg17DdBArZ/RklWlswNUcBXljew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FN85TgQ4;
	arc=none smtp.remote-ip=91.218.175.22
Received: from mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1978B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1978B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FN85TgQ4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yLcSCpRJZBXA3W+U9sHRniLByD4Ut5nS3tKPldIsGJ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797269747; v=1; x=1797874547;
 b=FN85TgQ4RIFDUjb8tL/tqqDh6iLs75fUeeeSSHB+HBh1H0qNY9d29nobqCfka7LcRQfpYK1z
 /U5vp7tSRxtkUytX1Luy4OGolha9vSpthuxUb9T62m/gtFbqPv3Oxd5p+912hYCITzHpUaHj4Om
 DbQwZDnEBHcO6wrasNsjbVcM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1a55576a76499148;
	Mon, 14 Dec 2026 17:35:46 +0000
X-Mizu-Trace-ID: 1a55576a76499148
X-Migadu-Flow: FLOW_OUT
Message-ID: <8d7fc9fd-628f-4415-bbce-11f23a7ca378@linux.dev>
Date: Mon, 14 Dec 2026 17:35:45 +0000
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
Subject: Re: [PATCH v9 00/32] mm: PMD-level swap entries for anonymous THPs
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, david@kernel.org,
 chrisl@kernel.org, kasong@tencent.com, ljs@kernel.org, linux-mm@kvack.org,
 chenhuacai@kernel.org, ying.huang@linux.alibaba.com,
 Baoquan He <baoquan.he@linux.dev>, willy@infradead.org,
 youngjun.park@lge.com, hannes@cmpxchg.org, riel@surriel.com,
 shakeel.butt@linux.dev, alex@ghiti.fr, kas@kernel.org, baohua@kernel.org,
 dev.jain@arm.com, baolin.wang@linux.alibaba.com,
 Nico Pache <nico.pache@linux.dev>, "Liam R . Howlett" <liam@infradead.org>,
 ryan.roberts@arm.com, Vlastimil Babka <vbabka@kernel.org>,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, nphamcs@gmail.com,
 shikemeng@huaweicloud.com, yosry@kernel.org, qi.zheng@linux.dev,
 luizcap@redhat.com, kernel-team@meta.com
References: <20261214172425.3716147-1-usama.arif@linux.dev>
 <312F6FC9-E9D7-4093-9751-8B094FACEB34@nvidia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <312F6FC9-E9D7-4093-9751-8B094FACEB34@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 14/12/2026 09:32, Zi Yan wrote:
> On 14 Dec 2026, at 12:24, Usama Arif wrote:
> 
>> On Thu,  5 Nov 2026 10:38:44 -0800 Usama Arif <usama.arif@linux.dev> wrote:
>>
>>> When reclaim swaps out a PMD-mapped anonymous THP today, the PMD is
>>> split into HPAGE_PMD_NR PTE-level swap entries via TTU_SPLIT_HUGE_PMD
>>> before unmap. This series introduces a PMD-level swap entry so the
>>> huge mapping can survive the swap round-trip and do_huge_pmd_swap_page()
>>> can restore the PMD mapping directly on swap-in, without waiting for
>>> khugepaged to collapse the range later.
>>>
>>
>> Hello!
>>
>> The fixes from this series are now merged in the respective trees.
>>
>> Are there any objections to me rebasing and sending this series next week
>> (with sashiko feedback addressed) when the merge window opens?
>>
>> I know we have been in firefighting mode with all the bug fixes but I do
>> hope we can target this for next release.
>>
> 
> Sounds good to me. Thank you for working on this.
> 
> I will be out from 18th until next year, so my response will be slow.

Thanks Zi!

Yes I imagine most people will be out, but just incase someone would like
to review, it will be there :)

Happy holidays!


> 
> Best Regards,
> Yan, Zi

