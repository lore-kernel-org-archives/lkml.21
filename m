Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881570;
	b=s+rXiiRRNbWE3ZVXtWj1cHzbp6QTZNFkTMBJP2yFz8jgq8f48/lS4txYlIIMprGHWzOT
	 yapogN/J9lJQSbc0Z4rKSQw5fue4F5f0rDvA4TGNxmlmhVA1+EJOmdZWM1qYKbhSZX13M
	 CtY2YtpBEWZcIjL1b9Yxmsrf74KPRbHQpUccRMsoinyQ9BrSSpI3RO4TMhBHtyTjB7wCB
	 aXAkmUmqpn1ytpZtBoBBS2FuCoMt4epFuCqCljNJBhZ7y47nxnfLQm/VefDOQnYsbvJjP
	 2HTEmUGXXjlstthpkmmuO3RLKoQq51DiFDvPcH673MHsCQCxxBkrHVGYK4Jtp6pOcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881570;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IxXHY3G6nxEGpc8uUvcok1DakVWvM0ApEahBOrRNpbY=;
	b=z5CGgsVRm1Av1NnmZ3PsV6hZmXV8CZ9gp9Qu9MIjuiSSdQ15ViUz1kCwyQ65w+j92Kc0
	 T8gRFjiRpcjGufb/1i+4V6PBx5c/qJDHBfYfbIZwOiHIn/q4Ba7JSiWcSSJNspVMTsYzu
	 YZhToX9hXHdiie02bWjkg6lHF+yrdDsomdAzfQtYAiQ2xdb8gq6qhD1X5FTjpVZHh5EvF
	 tBSfSSCufttlIyWJ6+cs75VPvmYBjhkyk5j9AUqXA7sxv5UjVunWHFVm0hZ94S3yxEUBA
	 Np/mkCVO1BUKUujgpLW83FWiIYTVGX1bhhI3yoOQxJBGl+QnzVBpjX1qQEfc6tlKK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="Z/cfD1Qt";
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFCD606A31A;
	Thu, 10 Dec 2026 05:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z/cfD1Qt
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796881566; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=IxXHY3G6nxEGpc8uUvcok1DakVWvM0ApEahBOrRNpbY=;
	b=Z/cfD1Qt8pUXq74WTP7GfbOSdxaRjM8+w9OV+iGAcoEqD/3Bvco/4tTweSbJ+d0zzkQXfQRvBkjyDqZIGY+cM2DBOq5EvMJqABCqDxWB7qIJZyYV0kvzyqXOmO/IGFoEY81PDh8WmyDgvz5A3Y42cyQKjipkZQfVbi6QrJiqADY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=15;SR=0;TI=SMTPD_---0XGviXj-_1796881564;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGviXj-_1796881564 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 13:46:05 +0800
Message-ID: <4076d3e3-306c-476f-b3a2-6fcf133bd221@linux.alibaba.com>
Date: Thu, 10 Dec 2026 13:46:03 +0800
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
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: Barry Song <baohua@kernel.org>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org,
 linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/9/26 6:01 PM, Barry Song wrote:
> On Wed, Dec 9, 2026 at 5:43 PM Baolin Wang
> <baolin.wang@linux.alibaba.com> wrote:
>>
>> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
>> options are testing-only configurations and shouldn't be exposed via the
>> shmem kernel command line. Instead, they can only be configured through
>> the top-level 'shmem_enabled' interface now.
>>
>> So drop these debug options from the shmem kernel command line and update
>> the documentation to make this clear.
>>
>> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
>> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
>> ---
>> Note that this patch was split from a previous patchset [1], and renames
>> the parameter per Barry's suggestion.
> 
> Yes, I vividly recall your original patch:
> 
> https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.1789701677.git.baolin.wang@linux.alibaba.com/
> 
> Glad to see it come back to life after nearly three months. :-)

Yes, as you know, it's a busy period with handling fixes found by AI :)

> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for reviewing.
