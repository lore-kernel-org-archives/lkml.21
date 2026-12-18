Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561086;
	b=Ks+lXtPHzGSV8F4pjn3RsZWpD4KDPNRKswscJVJuwQtIsErC8BeMoQaT6hwTyn9IY+fm
	 UQj/TyR9MMjpLcRZLUEZXYrVcPkivdqseUgIp1RuHUdHImz0SO5ONWZ1+VTj0BhUddn8+
	 A+HmYWe1BKmKvpsGj0pDF9zQ0f0iDaC5XL3Mb0AGywnW+gRBfRxCjDct3R1dUkjdJze00
	 Pp19s0S6VRUeRVeTTN0wg9rsiWjKotWzzSuk1Uw9wdq4t7sBH530SPOsY+sfBNfU72/Tc
	 1WGstRdHUnZ2A5b7JZhLNYY2NJ0/YSiU9Nhmod9TVzyejaWGPtCE31qMltkC//X5Rfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561086;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=w3NAg8oRIv79t0CU4PQNbfjj14SXsdAkRc5Cd6NSG3A=;
	b=X12MmH3JZB+Ep7P/CA23GYTbYyqQaq2g0Lq/vKm9Wq0cdHMn5LtEf6EjRJxc88Scn5T8
	 ZxQRcfUunRSjrjMuKzKq1VLc77zBTwD7eDFPkfWt9v+ueSXwCT/RWU2XtLyMSYozWzz3U
	 rTIk+ECqSpqZrow7czOjqkNnJsrbUDbvMAO5MSDo8f5/7Eah8oh5yB5RYaJDgt88QyNyf
	 H2+AaQYSJ8o936P3iTcbXvC+imqTDZl0rDf/J3w1flcxP5CY4PUcZ+oj7Z0QYoKMa/ffn
	 c3m84bpkGBz4uoqbFCYBmtYMObkFTjj7ttM4aRP1PpY8nWggieaDy+jKDsiX3ZVDNrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Fjyc/2O+";
	arc=none smtp.remote-ip=95.215.58.158
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02507606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02507606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fjyc/2O+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fYrj/4Rrnsuhi+xqKSx/74k0jKsP57VXKXZgbOI6Y8I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797561083; v=1; x=1798165883;
 b=Fjyc/2O+WrobwTive+ZG7k/lb9Kf2U6EwlJWK+TSls8KAWZZko0f7ZRjf920eITKCTuhhk+S
 KR5g+mpdc9JQM8zAxPmRkvrLKGpe+USB7SOSqREaSJlidOUQ+J+w45YDfC+zsRv0CeRc1HRCC0T
 yBzggEdZpmuxEguyk20TKP9A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f33f2ec763d50b80;
	Fri, 18 Dec 2026 02:31:22 +0000
X-Mizu-Trace-ID: f33f2ec763d50b80
X-Migadu-Flow: FLOW_OUT
Message-ID: <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
Date: Fri, 18 Dec 2026 10:31:19 +0800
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
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Suren

On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> enabled, so every percpu chunk gets an obj_exts vector even when memory
> allocation profiling cannot be used at runtime. This includes:
> - when it was disabled with sysctl.vm.mem_profiling=never;
> - when it is not enabled by default and was not requested on the kernel
>   command line;
> - when it was shut down due to an initialization failure.
> 
> If kmem accounting is disabled as well, this vector is never used and
> its memory is wasted.
> 
> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> instead of the compile-time check. The early parameter is parsed before
> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> be turned back on after boot, so profiling can never get enabled for a
> chunk that was allocated without obj_exts. If support is shut down later,
> chunks allocated afterwards have no obj_exts, which percpu allocation
> and free hooks already handle by checking chunk->obj_exts.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  mm/percpu.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 3a42265a79bf..60439d34040a 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -68,6 +68,7 @@
>  
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
> +#include <linux/alloc_tag.h>
>  #include <linux/bitmap.h>
>  #include <linux/cpumask.h>
>  #include <linux/memblock.h>
> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>  #ifdef NEED_PCPUOBJ_EXT
>  static inline bool need_pcpuobj_ext(void)
>  {
> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +	if (!mem_alloc_profiling_permanently_disabled())
>  		return true;
>  	if (!mem_cgroup_kmem_disabled())
>  		return true;

Maybe we can push this a bit further. That way when profiling is shut down,
we don't allocate the codetag_ref memory at all.

That said, this is a separate topic.

For this patch:
Reviewed-by: Hao Ge <hao.ge@linux.dev>

Thanks
Best Regards
Hao

