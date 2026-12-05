Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501830;
	b=f8F4hMMp9RoOVAJZ5AjJ1+0DhgpODg1smzhrw4Ns7/EjaAy9QUrMl3AhduAhhNRnQMxh
	 Ib6OPdhA+1bWfBjjco8CFJdA1qUfyyU/MGhZYhq9MUjbajffMoaGoioGHQ026rhT/kIgi
	 uJ4c8udOOoz2J36F0f/zDlxXPb/E08n2klBejjviOyt6xNRoxcUi6fo17HaxdJFwO+fnL
	 jV5rsTy/4GJ1NPRQVjlvWkuNd1vSR3xFML6OE2hRUId6hbcDLagWTDMogErAX0Yai/YGo
	 vOTYo24tmFNSpaVvNGPSBcaEzs9BO3thKxiHHdz3CEHlQVJCtepF3p6V6T+dj0pYJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501830;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9EbEaa22Hf22T0nYPV1DqmZw6uOO22HEUKVUdw4u4vk=;
	b=TvBTx1AcNNA4EiIGOD+A1C4tHv7fsMAswrQ3ZYiVUWd6h9GX5ZeiJvyiIpTL3/7T0ZQ1
	 ZKXAFi0TWF0/qvL6ng1ad7mIPeCleA0GRAUG3W2UNf8aqX/41/TTZstV0oIkByrxoxT91
	 Mzpy+SFfqUGqZkUgm7ha6M2Ul/mZBAuczw3QFPAs3DNPzyJydx1kds0eir6V6+gDJ6iAO
	 /vxWphHyH3z33EDJEv1KzXp/fw2HwbFfRZ9QiR+uJAUsRIN1DZnglJeCrmiV9CiOUGc6f
	 sIrVek/MF43hvvB3/nC6lun3suylx6/nuEFGByM4hrrx+8XP0aN07WRulOT25R7ijZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wKNfUE10;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D513606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D513606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wKNfUE10
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0VHFw4P4/I215YnPDNpzYyH3St0qiKy2ky3dTSucb9U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796501826; v=1; x=1797106626;
 b=wKNfUE10dy1doMj8/YSBcH6eypDaGKuhVD99MGc19H31WnOZTL68ILRSVEsEj4CUpy1JBUnZ
 OFfnfUAik6MWHU2Q1bxytspK8DaUmjxzXCKX6BaOFqAEZy7hFoY6qmeJ31AEx5+kSDw1h+MAZNn
 Au+WPvprk5dIUxODPQpp5FDw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04b2bcd3ff91396c;
	Sat, 05 Dec 2026 20:17:06 +0000
X-Mizu-Trace-ID: 04b2bcd3ff91396c
X-Migadu-Flow: FLOW_OUT
Message-ID: <02b38719-02fb-4783-949b-2de8427f551c@linux.dev>
Date: Sat, 5 Dec 2026 13:17:01 -0700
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
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
To: "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Usama Arif <usamaarif642@gmail.com>, aarcange@redhat.com
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
 <d5e378be-f8b2-4b0a-91a9-23e1ab78b8f7@kernel.org>
Content-Language: en-US
From: Nico Pache <nico.pache@linux.dev>
In-Reply-To: <d5e378be-f8b2-4b0a-91a9-23e1ab78b8f7@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/26 10:46 AM, David Hildenbrand (Arm) wrote:
> 
> I think I'll reverse both checks when applying.

Oh yeah sorry you did state that in the V3. I also forgot to pick up Xu 
Xin's Ack.

> 
> I don't think we want to CC stable, right?

We could, but i wouldnt say its a urgent issue given all the other 
stable work that is being done.

> 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


Thank you :)

> 
> 

