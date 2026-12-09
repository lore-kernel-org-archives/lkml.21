Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809584;
	b=1hl5tZUmvebwqHehC5arvVAFTs3rIVLeiPA3fk8imC6I2q1q3jma2bR5MaDToqPBOx2Y
	 GSSYZ8fs4JoqUNNsy7QwL/+cgZv7BRccRHg+I1QezQQVedNfkhuZetTY47YZZ4YZCaIYj
	 zpSAGS29hN01+NBs/DUSVcxusbrynogqHP3aJvLP5zzDuM/LFIPBe5HJzJjAQTfyW5Pak
	 oScizSk6SPcHrKrHLhW1hniy5xyMz6VcljBeaFbXFYQlAyuLDYq4GQq/l+N/6JQk0Cc8g
	 wwQ99/1GYlfE5AAMwbsUXTKuB7zITxP+hOHxbIEF99An5sDByw8k5p8qOJDVkItb4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809584;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PCdQQaei+uTbRSSvyJJJE9IJbzwsaHR5bkFgMmkhr/0=;
	b=ls+Q+DMikZjRgSf5byJrbEsfAc8w18K1KzRND+K5pSGdszitYcRh/x5PORjJk8FV/TIX
	 n+oYmHMsFsja9SPU+1j64IXJSqDWMt7fq+ZyJcbcNM7wxtrLhakcmq0rdM8WoiB8Y8Gev
	 BKLYWzmc043x/aFWMYjIZA3RlwsH3pPVKFTeyz5Z4AtQENHCkmuPo35erHwdPBfGD0zsW
	 4Zu5SJ7blTAEe0mMjWvfkatZZjVPOoO6ijOfBkJQfw7a9qrJWa8x9p/unUmdgUod6OaEX
	 +N2rzqYGA8Zv6mVHQrqpLOh9K5+/bFS1pgubDplHbmAXxdFTuoRWJCzWFj7LUgVKTGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xsPxUI3Y;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B99F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B99F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xsPxUI3Y
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796809580; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=PCdQQaei+uTbRSSvyJJJE9IJbzwsaHR5bkFgMmkhr/0=;
	b=xsPxUI3YE9laWw1hyr4ZhEzxumV0j9rEhqcDn8eKKbZWX1LZE4so+w5yHKWmQJslYcBLe9uaL1iOxjfK+i5+fcTlByrOzQJFJdA6l09S8SQYuxt/nHLH3cIzmbH3x9IE5JUmCGwA6If8PKS6ak2sEjRL9cd8L6mftAUWV2s4kJs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGtOXy3_1796809579;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtOXy3_1796809579 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:46:20 +0800
Message-ID: <5e167d9f-58d0-49fe-9122-a23c3b68e852@linux.alibaba.com>
Date: Wed, 9 Dec 2026 17:46:19 +0800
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
Subject: Re: [PATCH v2 0/4] various fixes for shmem
To: "David Hildenbrand (Arm)" <david@kernel.org>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <130d732d-35fa-4d11-b9af-b4bb5a0964c8@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <130d732d-35fa-4d11-b9af-b4bb5a0964c8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/9/26 5:39 PM, David Hildenbrand (Arm) wrote:
> On 12/9/26 08:10, Baolin Wang wrote:
>> These are various fixes for shmem reported by sashiko, and most are hard
>> to hit in practice, so there is no urgency. Please see the details in
>> each patch. Thanks.
>>
>> Did various shmem testing: swapin, swapout, swapin-error injection, and
>> the mm selftests. No issues found.
>>
>> Hi Jose, I didn't take your Reviewed-by tag for patch 2 due to some changes.
>> Please re-review this patch. Thanks.
>>
>> Changes from v1:
>>   - Collect reviewed tags from Nhat and Jose. Thanks.
>>   - Propagate errors from shmem_set_folio_swapin_error(), reported by
>>     sashiko.
>>   - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.
>>
>> Baolin Wang (4):
>>    mm: shmem: exclude swapin-error markers from swap usage
>>    mm: shmem: poison the full folio range on swapin error
>>    mm: shmem: retry swapin when the swap slot disappears
>>    mm: shmem: avoid NULL pointer arithmetic for casefold flag
>>
>>   mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
>>   1 file changed, 57 insertions(+), 18 deletions(-)
>>
> 
> Trying to apply this on top of core.git/shmem-7.5.misc fails.
> 
> Against which tree was this sent?

Sorry. It is based on the core.git/for-next branch. Let me rebase it 
onto core.git/shmem-7.5.misc branch and resend.

Thanks for reviewing.
