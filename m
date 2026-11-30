Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027888;
	b=xTHp9BgdOlMSxuD+Y9CDqASX26509Vc4rkiRyA/XWMV6b92H5PvYCunqaje8htzk8hac
	 sI5Bxyk2WYGAvsFKVqXAzAqaKODJS9LSox95LvVmM+eIRNJTrADmAGBlabdGI3iDN9Z0Q
	 4tGqC+9RBYh6Rr3JkrCCt8y3DNnpkEsj6scSiQoxJDBthTem9QN3U179RZXe557G//Fab
	 aPRhNYtxrbayqPXq2bxxpOEDvtfoF58r2LO2AKFjcFlThq3boJJd9M2SMnre604tqN24M
	 bhHxBAXnHVuFA216UCFvDAL0wvQIsdZnj7xHfaERKJtyr9Vhgb5A8O4zBq9F0bdtLTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027888;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rY3lRM1or6BFKx8HwbtuBejPa3MpMuDAYlzBwaquICA=;
	b=h+Sd+ki3J2zk1PGyZuLFEg/FcY+Lb0OYSu3SuUCnXjpdGpvCpDdatqOUVbKLXeUtsuHb
	 PxGKlGEhnLdYkbsEXFx9cOX6jrhV0qwLxg96xlW8ccGzHWiowc70CRyf4JyWTPzOUpiJH
	 p+dHO7M16OmQZY8Z7GdFQ43nC2Tl3UZv/FUQW3yn92UFAHn7g7dPQ6uzom8CGFItHyySg
	 rYl8FdE0Ece2EEL646SJNQePwsAwN3RL87/7pBaYJoBX8BT7c4csM5rwqz88bij4q7SYf
	 7XV4KzYBkPrnW5CfPRpfOeLzt1JFWTQ1rwKObbAzs81kBpN22JcZ8bizqWT352YgBFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9Yr9+Qs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071D6606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9Yr9+Qs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3051F0089C;
	Mon, 30 Nov 2026 08:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027887;
	bh=rY3lRM1or6BFKx8HwbtuBejPa3MpMuDAYlzBwaquICA=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=R9Yr9+QsVq3U9YiPf8RzT3oeJ6nAmZXgnuC+KY8Z/x88LvLRgnW3XBx3TLLKEShhk
	 bjkPzYMYnxpmwjGKMaMs1VeoTJ9zemV67+UT7HEOKLzO2IVRGZ2zH4MRynlM1E/hXW
	 c+0aTKvNGLhz9GEmQctcbMgaJgPSMzLTOlEvEmZLLhiskrqOynHdO+73LwvPTe4Cds
	 F5W/1O+qjipTKX6NpqTy+69o/6HzR0TSbjttFUdUPHEKObG2xrQr/4f9rqyTFirOU7
	 v8nQHQVa/MZ+Zd+3D4+f0Vjos/O6sqobRUjqD9CpPPWgYlb8TLwbtSMnvtnc7b2AoH
	 AToDc250Uf7ZQ==
Message-ID: <6f13cfd3-29a5-473e-af36-8f7b8ea635f3@kernel.org>
Date: Mon, 30 Nov 2026 09:38:03 +0100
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
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Content-Language: en-US
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>,
 Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
 <awzs9-yvJGGPHQwO@fedora> <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 09:31, Vlastimil Babka (SUSE) wrote:
> On 11/30/26 04:34, Hao Li wrote:
>> On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
>>>  
>>> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
>>> +		unsigned long align, gfp_t flags, int node)
>>> +{
>>> +	void *ret;
>>> +	const struct slab_alloc_context ac = {
>>> +		.caller_addr = _RET_IP_,
>>> +		.orig_size = size,
>>> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
>>> +	};
>>> +
>>> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
>>> +		b = NULL;
>>> +
>>> +	/*
>>> +	 * It doesn't really make sense to fallback to vmalloc for sub page
>>> +	 * requests
>>> +	 */
>>> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
>>> +				node, (kmalloc_token_t){}, &ac);
>>> +	if (ret || size <= PAGE_SIZE)
>>> +		return ret;
>>> +
>>> +	return __kvmalloc_fallback(size, align, flags, node,
>>> +				__builtin_return_address(0));
>>> +}
>> 
>> It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
>> __kvmalloc_node_noprof are exported without any module users.
>> 
>> Could we unexport them, or do we need to export their counterparts as well for
>> consistency?
> 
> We must unexport them before hch notices.

But seriously, also we should be careful. How confident are you e.g. in the
case of __kmalloc_node_noprof? It can end up called by anything doing
kmalloc_node() if the size isn't constant, or the compiler fails to
recognize it as such. But I think there are actually many callers that are
not constant?



