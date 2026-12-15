Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313129;
	b=Tvld3sSTeDUDHivyvEbPfRk18qxWmL1Szf+MYtDeiOBoa7bQLaslrF6np/VDY+CdqWgv
	 qwBPxDM9ApI87DNq51vNg3bHc4hEicJu8N7I4v4CnRPU5dyZXMM8MyyTZM3v2mo3S27aO
	 fkx22YTdceYlqLzuutaEoOQFmq/O6wxxqUbEZ5+Jl6rjv5WGVbxO3RD1ojOoR7BYdQOwN
	 bgpSzngpySOmihj1Ur9edOO3JWJg42W3W2AIqS8qdaMwowD9e9tyZjIHbtktsOO7JiGEW
	 OgGLHHW3m6JVeohgf+OVydJF00m2SAm2ym/jzb95gcu2W5F8yawDRUC89RSJRN+vTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313129;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=29qK1hTE4XQ05iq+t8lwie2fnX9FKyuPXPr3bUEvBrw=;
	b=xeq83DV+eyGaFcRHf+1C9eNLz7PkOTABolxRymOOO3PUuYspemGxJMuv2j7Ze6/bnalZ
	 q1cq+NRN/b35XfzHOeCDvWTTu9EGtplMR4t0sTVTD8Ni4Hx8Emcks3bK96Wsw/sojEbRQ
	 jy/ZjwA04FwFDzK9hNYJ50Uq5PpWl0qHcHe+T2/AKVwGKAqa9GwM096VrbjjgCe7pdhvV
	 EEVGHcK8xKNQZ9ZilLszi/ciNe34OXMKxiclQhvrrTOKSdg96YfhtB7jNWSm2zN8LgIXu
	 Ma0WN8HxN/Bma/nHk1j9mjJd7uM4I/Oh5G5m0ZrMM0DR2cVqHvG7LQakzP2oiETaeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m1IosMhi;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD854606A31D;
	Tue, 15 Dec 2026 05:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD854606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m1IosMhi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=29qK1hTE4XQ05iq+t8lwie2fnX9FKyuPXPr3bUEvBrw=; b=m1IosMhi/Rdb+MGc2O+WXwPta8
	+eggbbQdB8Vt+6akCOY8//yVk3WaKHh5gYSO/OKxF93LmIdYjBWEdPHNf00rzlycjjS088+3jD921
	y+BF/oFNW+RDEx4nXbs9L0h363laRoT7nevI2HcbCX7SqQQb0p80mMfi5/O7lRHwzcDLLWXYtOzk0
	2rJNdUjzY+XX/w5AWqj6AW5By4Sn+kRd9uVDbSV7DdKc7rwUfBLnXUpCPzGB78+/DfBZQXSXMyv0o
	OMIe1CXe8Sj/Wht143/aVMVKb0zgVHqUVD42sAPyDOU+916IrtfdhHTK7FiSWr7RgbJhAr176XpP2
	iXjvA1aQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLFP-00000009gYG-3TGf;
	Tue, 15 Dec 2026 05:38:47 +0000
Message-ID: <afa60502-70d1-47ac-a693-70688753ef76@infradead.org>
Date: Mon, 14 Dec 2026 21:38:46 -0800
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
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org, takano32@gmail.com
References: <20261203211616.10272-1-emmaonana18@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Omokefe,

On 12/3/26 1:16 PM, Omokefe Emmanuel Onanaroghene wrote:
> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops their
> member names.
> 
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.
> 
> Add a regression test based on struct page_pool_params.
> 
> Reported-by: Randy Dunlap <rdunlap@infradead.org>
> Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
> Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
> Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
> ---
> v4:
>   - Rebase onto docs-next; drop the Assisted-by tag.
> v3: https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/
>   - Previous posting.
>  tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
>  tools/lib/python/kdoc/xforms_lists.py |  2 +-
>  tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
>  3 files changed, 41 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
> index ef5879b05308b..4bc36fba5fa8a 100644
> --- a/tools/lib/python/kdoc/kdoc_parser.py
> +++ b/tools/lib/python/kdoc/kdoc_parser.py
> @@ -637,7 +637,9 @@ class KernelDoc:
>                  continue
>              if param_name.startswith("{unnamed_"):
>                  continue
> -            if param_name in self.entry.parameterlist:
> +            if param_name in self.entry.parameterlist or \
> +               any(actual.endswith('.' + param_name)
> +                   for actual in self.entry.parameterlist):
>                  continue
>  
>              hint = self.get_suggestions_hint(param_name, self.entry.parameterlist)
> diff --git a/tools/lib/python/kdoc/xforms_lists.py b/tools/lib/python/kdoc/xforms_lists.py
> index fa380055191c5..52415ef211538 100644
> --- a/tools/lib/python/kdoc/xforms_lists.py
> +++ b/tools/lib/python/kdoc/xforms_lists.py
> @@ -62,7 +62,7 @@ class CTransforms:
>          #
>          (CMatch("struct_group"), r"struct { \2+ };"),
>          (CMatch("struct_group_attr"), r"struct { \3+ };"),
> -        (CMatch("struct_group_tagged"), r"struct { \3+ };"),
> +        (CMatch("struct_group_tagged"), r"struct \1 { \3+ } \2;"),
>          (CMatch("__struct_group"), r"struct { \4+ };"),
>          (CMatch("context_lock_struct"), r"struct \1"),
>      ]
> diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
> index 709455a4b39c7..21462a1c391b6 100755
> --- a/tools/unittests/test_kdoc_parser.py
> +++ b/tools/unittests/test_kdoc_parser.py
> @@ -567,6 +567,43 @@ class TestContextLockStruct(GenerateKdocItem):
>          self.assertEqual(entries[0].name, "debugfs_cancellation")
>          self.assertEqual(entries[0].warnings, [])
>  
> +
> +class TestStructGroupTagged(GenerateKdocItem):
> +    def test_nested_struct_group_tagged_members(self):
> +        source = """
> +            /**
> +             * struct page_pool_params - page pool parameters
> +             * @fast: Fast path parameters.
> +             * @order: Order of pages.
> +             * @pool_size: Number of pages.
> +             * @slow: Slow path parameters.
> +             * @netdev: Net device pointer.
> +             * @queue_idx: Queue index.
> +             * @flags: Flags.
> +             */
> +            struct page_pool_params {
> +                struct_group_tagged(page_pool_params_fast, fast,
> +                                    unsigned int order;
> +                                    unsigned int pool_size;
> +                );
> +                struct_group_tagged(page_pool_params_slow, slow,
> +                                    struct net_device *netdev;
> +                                    unsigned int queue_idx;
> +                                    unsigned int flags;
> +                );
> +            };
> +        """
> +
> +        kernel_doc = KernelDoc(self.config, "test.c", self.xforms)
> +        patcher = patch('builtins.open', new_callable=mock_open,
> +                        read_data=dedent(source))
> +        with patcher:
> +            _, entries = kernel_doc.parse_kdoc()
> +
> +        self.assertEqual(len(entries), 1)
> +        self.assertEqual(entries[0].warnings, [])
> +
> +
>  class TestUnusedWarnings(GenerateKdocItem):
>      """
>      Test that the parser itself only emits warnings of discarded entries.


Even with this patch, I see in linux-next-20261214 these warnings:

WARNING: include/net/page_pool/types.h:107 struct member 'fast' not described in 'page_pool_params'
WARNING: include/net/page_pool/types.h:107 struct member 'slow' not described in 'page_pool_params'
WARNING: drivers/usb/dwc3/core.h:1467 struct member 'properties' not described in 'dwc3'
  [The usb warning is new.]

Any ideas?

thanks.
-- 
~Randy

