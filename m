Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331522;
	b=Jp40lSsrfbyXE/uy7KFBG+lLqqFHUkNGYrmD3Q0/NARIDNoff6dGw/M5ugCxzhHrt+qP
	 1CMpu7VCHV8bxt8dR3ytccZuttS8zupAafVqW9jMcKFijn7aWwzr3S4Soyk/4lIMOL/2L
	 CNetwSE4zqC5xAAJRz63Z+L470LxOolN1ocQmhIcemulhfhD7P40X9JPtnK4o1YU57ibh
	 peEZfyPwRMh/CS0oup2nh1EU4I0WE4dfFwbC86t2sBdaInMSOknY+si+B+GwL/rmtiwoH
	 0td+iQSjKbLhEvBghvBVtGlpfpyh88j6kHAxuxsuwoaJjo2Mt7qtpWZhspspxDUeoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331522;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cSFpIyE+q5oj60KVoXGG38B1eqTCBLbe18fYxs7Ko4U=;
	b=w/niLQ3U4rcOliN50mwURv75xT1fwydNtPf36Fu/55yMe7vUg7OcTpM5VlS3lhuHmWt4
	 o7mv4GdlO9oaWXs7e6+0gH4tEP0cLb2VAIdtaqRfP3zcMSj/2+ktUYQHTd7yW2O19wIXW
	 bwcRleVU0mTI0tWn4BO21eR8JTtQZTIXg6kSKy5OOvlyZtPgQZcIoI8RWC3hvNltfRHJU
	 zbhS54roZPdHDfpr/MwjppkvLFDZC4JN/2lTtNGZ0qdasKHr7FIidNkHdY7XatdD3RN1A
	 nTn+XpFIN621tzB4+1D9BkEJMTsQZ97Yun4BeXfKcI5XbsGEUCka0HK+0IlNR28+Jgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm1HBpzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB03606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm1HBpzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973541F00936;
	Tue, 15 Dec 2026 10:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331521;
	bh=cSFpIyE+q5oj60KVoXGG38B1eqTCBLbe18fYxs7Ko4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Nm1HBpzRB5ITBnJbBN8nMVAFsBofK4GG5Kgh9ZFcXO8zQGDySDa8F4GVr99hjwEJJ
	 JBdgDFvlfVlwPHueo7AjWaIccFD6fNS7EaG7WjA2sbMI2ODgrc5PM/dOcJUipooQRJ
	 6yCZKLS8njjK3GAqVzKdIJUZWneTXJ4Y7Rc+5ktEi2VNzD4zEVBGfNveXvavVVISSc
	 2hJCyHtFyLUmy5H8n7rpoAchSp5g4hCdMFUYhlj2E1aXKpmcaXfhaPM2KAcw3Zi7ID
	 bCLH2M6f4MatoLy+HRDGOx1jtehV6X7sVVX8UA/0WfKyKVB4f34HiIPVI7a1BV8RkB
	 MxqDSxS4YVQdA==
Message-ID: <0215703c-b22e-4f60-9d2f-e184f672d001@kernel.org>
Date: Tue, 15 Dec 2026 11:45:15 +0100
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
Subject: Re: [PATCH] mm/cma_debug: use debugfs_create_u32() for order_per_bit
To: Andrew Morton <akpm@linux-foundation.org>,
 lite luna <NicoleBarnes6102@outlook.com>
Cc: "liam@infradead.org" <liam@infradead.org>,
 "vbabka@kernel.org" <vbabka@kernel.org>, "rppt@kernel.org"
 <rppt@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
 <20261214171144.686c6938217ebacb28706c4d@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214171144.686c6938217ebacb28706c4d@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 02:11, Andrew Morton wrote:
> On Mon, 14 Dec 2026 14:46:10 +0000 lite luna <NicoleBarnes6102@outlook.com> wrote:
> 
>> From: luna lite <nicolebarnes6102@outlook.com>
>>
>> cma_debugfs_add_one() registers the order_per_bit debugfs file with
>> cma_debugfs_fops and passes &cma->order_per_bit as private data.
>> cma_debugfs_get() casts that pointer to unsigned long * and reads an
>> unsigned long, while struct cma defines order_per_bit as unsigned int.
>>
>> On 64-bit architectures, reading order_per_bit performs an 8-byte load
>> from a 4-byte field and reads 4 bytes past order_per_bit into the
>> adjacent spinlock_t lock. Userspace sees corrupted non-zero values that
>> change after lock acquisitions on that CMA area.
>>
>> Use debugfs_create_u32() for order_per_bit so debugfs performs a 32-bit
>> read and keeps the same decimal output format.
>>
>> Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")
> 
> yup, thanks, thats-a-bug.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David
