Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561915;
	b=Ly/ItlORntz1kJk329D0+PUrsb+F4+tO+WvbAAKGLCAMasic+3WqTtdtCyCUK26WyV8L
	 L8Th5EVUjcG09Ja5WmfhQ3Ivy/H493z90etod80dW//wsPFSH9CGJFRtkbkYCVR150wo4
	 /XQciaRzFrN04XO2ZI9R//5X3/1EvHyEXLGXXMbTVzdULQh4f4GgTg9JJtpu8EBK8xP+N
	 f9vSuwzXci6z1NKyfMj3pe+o4FKDKDBQkAU0lmCarIxhAtIylrvB7l/xF2hj8I3A+lYT9
	 mYU5MCKTzB/F3gIm7uG8OY3OrDIiVdoFpn28he5DzJaahmtduKlhRr3DiuahqXg8Smg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561915;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jsBJmX6uqYbEev6hznuPHq+v1ix9cc5FgVbR9+C5Jv0=;
	b=1P55IZ2LLsX3DmdiZX3e6mCgZCLAPzOQYssny5iyRkoUsTbjW4FQUdy3vhmn3IkXbpxp
	 zNobBjTI1kYYhhlQdyK84xRXUwZddXrKgXc/XBQMEgnQd5FOwnbqPMyyAmqQ3i5pJyqWY
	 pY6wzVpNJV5P+bkcCOjjmvtJkaN0cvOiaVk5oKaJ0vnIOZ20ChoAwio5zZGwpjD2lxvMB
	 C87IBAy1ub6DaDvWaQWwNPQwXyVYfJ7IX0/4NXXZqUMP2vTrMdvCJJPU8xJ7vR/Ry3F6s
	 o+bsXNUjBtO2wMdQFbbTOMmoHVsPf02UE9UJ7uV+MH3KO7p7z41ZdRtn7AY9FBYXQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FzaHfZ3Q;
	arc=none smtp.remote-ip=91.218.175.155
Received: from mta0.migadu.com (out-155.mta0.migadu.com [91.218.175.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4A5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FzaHfZ3Q
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=F7r+vhq8LcJhCgoa0BrFd2TAcW3DcuVI2y0TaS6iLps=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797561912; v=1; x=1798166712;
 b=FzaHfZ3QUoHfq1MWGIa0ZlC+nL3NqCgmzUnjVdXQSFFsnrM41GdZp2eWvlRpYpZN6JxIT+OO
 Uz6bjGcS9X7UbcbtuwPc3O+yoNEDRldbn76JXFSpESbCQE+po78x+Obs4Lnjn2/Bl4msM8KYlb4
 pye9ykB1+BBZrdM6Zs59+k3U=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e983e25ffaec4e4;
	Fri, 18 Dec 2026 02:45:11 +0000
X-Mizu-Trace-ID: 3e983e25ffaec4e4
X-Migadu-Flow: FLOW_OUT
Message-ID: <0ea97210-2f65-4fe4-a0a2-294a01858db5@linux.dev>
Date: Fri, 18 Dec 2026 10:45:06 +0800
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
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
 <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
Content-Language: en-US
In-Reply-To: <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/18 10:31, Hao Ge wrote:
> Hi Suren
> 
> On 2026/12/18 00:48, Suren Baghdasaryan wrote:
>> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
>> enabled, so every percpu chunk gets an obj_exts vector even when memory
>> allocation profiling cannot be used at runtime. This includes:
>> - when it was disabled with sysctl.vm.mem_profiling=never;
>> - when it is not enabled by default and was not requested on the kernel
>>   command line;
>> - when it was shut down due to an initialization failure.

FWIW, I forgot to mention this earlier.

The list above misses that profiling can also be shut down at
runtime by a failed module load (reserve_module_tags() calls
shutdown_mem_profiling()).


>>
>> If kmem accounting is disabled as well, this vector is never used and
>> its memory is wasted.
>>
>> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
>> instead of the compile-time check. The early parameter is parsed before
>> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
>> be turned back on after boot, so profiling can never get enabled for a
>> chunk that was allocated without obj_exts. If support is shut down later,
>> chunks allocated afterwards have no obj_exts, which percpu allocation
>> and free hooks already handle by checking chunk->obj_exts.
>>
>> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>> ---
>>  mm/percpu.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/percpu.c b/mm/percpu.c
>> index 3a42265a79bf..60439d34040a 100644
>> --- a/mm/percpu.c
>> +++ b/mm/percpu.c
>> @@ -68,6 +68,7 @@
>>  
>>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>>  
>> +#include <linux/alloc_tag.h>
>>  #include <linux/bitmap.h>
>>  #include <linux/cpumask.h>
>>  #include <linux/memblock.h>
>> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>>  #ifdef NEED_PCPUOBJ_EXT
>>  static inline bool need_pcpuobj_ext(void)
>>  {
>> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
>> +	if (!mem_alloc_profiling_permanently_disabled())
>>  		return true;
>>  	if (!mem_cgroup_kmem_disabled())
>>  		return true;
> 
> Maybe we can push this a bit further. That way when profiling is shut down,
> we don't allocate the codetag_ref memory at all.
> 
> That said, this is a separate topic.
> 
> For this patch:
> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
> Thanks
> Best Regards
> Hao
> 
