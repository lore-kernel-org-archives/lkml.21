Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213499;
	b=W2qLD7YPETGYDWxccchnmLbLeh8F5kWAiM1OPqsawLuDhwdTqoDEh13abMuqT+eAkCT/
	 sqSOw6cFLAi+69ssrGvBRUdQVGPRQrsS3RMgTLB9RxwNr6NvD0lRdAWNR2a51+vUMm90F
	 O45m8C91JSk1jDVyIapdHrMp6eyrY//sJ2DD2q1a9SzqK+iSsFzxwJqjrvj0293JTNf7Z
	 /AhoZfjd0Ayo2J7H82Q5WYqwWL/jKmufq3rOeUhmM2XEvg5B0BE5SZiaJ6FobFnP9n3Tz
	 NHB2oWmgZEoRR26qZJ97R6p3WVCaVEajS1Qbesbod0lYFhuKgV7Lw+hwQGxygZOxjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213499;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CAT2K7EllCIkGdoFbn91fG2bC9lXbGzmPK5AFzdjw+E=;
	b=mONceWv9lDMjr9MRf/wtgVXjXQxDpxGrUkpDzontQo15d1yu6T51j60fbUQRlVkPE588
	 3xTdfAXNzHq0lJxDR8qXEzzI6quPGQ72goCPAmAivv5qOW2TPBjjU0XJM72qzfTlEZmRz
	 /rqaBG/s0an+/8JGdH3a54HEjWIQb0OmcFjXfxmuP6Tx8zpitF9GbWkFHZaaqA/vSHakK
	 IGDkYD+JhYnym0B63ZiEQYWGfXfXSNsbubDBq2BZ52Am/pOxf/YxhgizsnRDFr4i2nx/U
	 7sZkFlykft5yGg0YzcW84YxGqHTq3IFdShAzL2Y2ZbnXxQOBXkV6we40adyyS8IzAIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DELafGGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA4D606A685
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DELafGGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499DA1F00893;
	Wed,  2 Dec 2026 12:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213499;
	bh=CAT2K7EllCIkGdoFbn91fG2bC9lXbGzmPK5AFzdjw+E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DELafGGWhXsIeJl8ctwlOjqxSqbJAxV2uX9fLAAorZyKvHehXDAWXNGM92pEiajz8
	 1NhauHGSb9t5MpB1R3NhXQtJr0Zntj4cHEp1h0lxlpBXuFDglxJz2qBeXne42Kp6RS
	 37dVraujzJn+rSaTf6Ci1itswLV9ttCIIdJHJPN9R6Ty1DSFjgmbaJ8J6+W+g1WfzJ
	 X1QzrAyyche2IAQ1hgJdzlmiFjPL+jcTHl7KvtkPCOVUXwhGd3KfYC1a5ZKPBRIdqN
	 wjE0piZoXx48HigGeLVs3oXHqYw1m03hzEi2vJXN2LDLnUDJIl6Pl+64rNq6YVpowb
	 TXO3atyDOQfbQ==
Message-ID: <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
Date: Wed, 2 Dec 2026 13:11:34 +0100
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
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
Content-Language: en-US
To: David Rientjes <rientjes@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129212551.1812084-1-rientjes@google.com>
 <20261129212551.1812084-3-rientjes@google.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261129212551.1812084-3-rientjes@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 22:25, David Rientjes wrote:
> From: Christoph Lameter <cl@gentwo.org>
> 
> Add a synthetic benchmark that can be used to measure performance of the
> slab allocator.  This is used to analyze any improvements or regressions
> in kmalloc() and kfree(), which are used throughout the kernel in hot code
> paths.
> 
> This is the third of three tests that measure the execution times of
> critical MM functions anticipated to be used by developers to measure the
> impact of any core changes that would end up causing workload performance
> issues.  Google has carried these tests internally and kept them updated
> since Christoph posted them back in 2009 for this purpose.
> 
> This can also be used to detect regressions over time, from kernel
> version to kernel version, independent of development use cases.
> 
> The benchmark covers, for kmalloc object sizes that are powers of two:
> 
>  - allocating a batch of objects and then freeing them, from a single
>    thread
>  - allocating and immediately freeing an object, from a single thread
>  - both of the above concurrently on all online CPUs
>  - allocating objects on all CPUs but one and freeing them all from that
>    one CPU (remote free)
>  - allocating objects on one CPU while all other CPUs concurrently free
>    them (1 alloc N free)
> 
> Allocations use __GFP_NORETRY | __GFP_NOWARN so that the benchmark does not
> invoke the oom killer on small systems; if memory runs out, the results
> are reported for the objects that could be allocated.
> 
> This is a performance benchmark and is complementary to the functional
> tests in lib/tests/slub_kunit.c.
> 
> The test is run by KUnit or doing modprobe slab_kunit directly.
> 
> Sample output (abbreviated):
>  KTAP version 1
>  1..1
>      KTAP version 1
>      # Subtest: slab
>      # module: slab_kunit
>      1..6
>      # slab_test_kmalloc_then_kfree: size 8: 10000 ops: kmalloc -> 996 cycles (248 ns/op), kfree -> 449 cycles (111 ns/op)
>      ...
>      ok 1 slab_test_kmalloc_then_kfree
>      # slab_test_kmalloc_kfree_pair: size 8: 10000 ops: kmalloc/kfree pair -> 832 cycles (206 ns/op)
>      ...
>      ok 2 slab_test_kmalloc_kfree_pair
>      # slab_test_concurrent_kmalloc_then_kfree: size 8: 4 cpus, 40000 ops: kmalloc -> 951 cycles (236 ns/op), kfree -> 530 cycles (131 ns/op)
>      ...
>      ok 3 slab_test_concurrent_kmalloc_then_kfree
>      # slab_test_concurrent_kmalloc_kfree_pair: size 8: 4 cpus, 40000 ops: kmalloc/kfree pair -> 1071 cycles (263 ns/op)
>      ...
>      ok 4 slab_test_concurrent_kmalloc_kfree_pair
>      # slab_test_remote_free: size 8: 4 cpus, 30000 ops: kmalloc -> 1118 cycles (280 ns/op), remote kfree -> 420 cycles (103 ns/op)
>      ...
>      ok 5 slab_test_remote_free
>      # slab_test_alloc_n_free: size 8: 4 cpus, 30000 ops: kmalloc -> 902 cycles (223 ns/op), remote wait+kfree -> 2705 cycles (665 ns/op)
>      ...
>      ok 6 slab_test_alloc_n_free
>  # slab: pass:6 fail:0 skip:0 total:6
>  # Totals: pass:6 fail:0 skip:0 total:6
>  ok 1 slab
> 
> Signed-off-by: Christoph Lameter <cl@gentwo.org>
> Signed-off-by: David Rientjes <rientjes@google.com>

In this case the co-developed-by should include Mathieu as well? And then
also S-o-b to be according to the rules?

...

> +
> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
> +MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");

^ because this

> +MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
> +MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");

