Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630094;
	b=2ZIukno3XeRPa2QOv+Ix2GnNcSPN2ppDdFrI2R6VNZRQXdNQaOV3Vup+PYhp9ru4SraP
	 +fdF/dcsfqmBEpam7eXLYJjtBG6G0uya85ts7XVM5u+SYYh+j2nRfhbFMbztZJm0bqAnY
	 9AaKEzaAqkNwnXk8QuqSJvKTd5YmGIB0qxtsnqlv+Ngm18UvAHatbZw2FmlYPYSVKgcZv
	 GM44kHlC3MGAVN7wU6qBPs/Be2dn++6u9VBvBGGR7k0E2A2b1wDKSZPDyWDLwgARTihKL
	 yCavDM95J7zyGH7V3H6mDhsM5bewZEqiPmFnGDx4KluwEeP82SuFtHvNCMCBbbHz3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630094;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eHsIpIlfjO5ThhtVGbfX7nvsj/lznqCbUk6SVrExmcE=;
	b=gsAtBqsxT1GQ1ZvFR4pS022c72Fx2oLVM4xCFXtiZaEqQg1PTUpPYh0dyNpdAN4pdGNq
	 ErzEkfjsDoMLd2CYKlV1TEfS9gKclDG/GuZRkDzhtwPRmT6PEoD1CQcNtQ1vE9cwn8V94
	 q6fkDEj7VKR/RU9e0erR29W0F2JkS+uF0IiXsYcdx8ndmEOS/eBeKcODew1DlKkgQMNgx
	 gVvNw+ql4mPrZHJm6X7c4M8wXFKX3qnwIj+g341cG/uzMjbHzRMkZb3/J0fsuXvDPwSLO
	 tIHH32S1f+W5RJRVr9pH8f5P02shOyotUN+YYHbMvT39Fw6w8HoELZLasIiS5tudP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EabQKC4+;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB31606A6A1
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB31606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EabQKC4+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gDamIc/ZPHaetWWZzSEZzX7VPpm9XkNraGLQTN0k+nU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796630090; v=1; x=1797234890;
 b=EabQKC4+yPlw5nKgEwMdFTY1HvgN4cE4liIwqtjGg3daC3Zr0aP9QRxrcKjJQgt4CKJYPzx3
 F4dd4ULl19c6l4x2XodWNop4h4pN2KmtYNyPfjWkPSuKHB5MV4Sf8pyn/X5NuPvlaJtYR2LEWRm
 dBOJUnsYrOXRO1FsqGHV67Y0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 9e46037c12beb203;
	Mon, 07 Dec 2026 07:54:50 +0000
X-Mizu-Trace-ID: 9e46037c12beb203
X-Migadu-Flow: FLOW_OUT
Message-ID: <cdc337c8-c9d2-4a58-a8bd-641d3ba3c4a9@linux.dev>
Date: Mon, 7 Dec 2026 07:54:49 +0000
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
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
To: Daejun Park <pdaejun@gmail.com>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org,
 Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
 Pankaj Raghav <pankaj.raghav@linux.dev>, "Darrick J. Wong"
 <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
 <b1fba95d-97c8-44ae-a5be-6d2fba7e7e78@linux.dev>
 <b34aac03-0d43-4ed1-9561-cb6e0e9c582f@linux.dev>
 <20261113025544epcms2p575490538b97c26387515f8b5fc90c321@epcms2p5>
 <20261116073903epcms2p13ca5bac24c591ae487f0b30dc45b87f8@epcms2p1>
 <96330e94-d3c0-447c-aef0-7c56b24e122b@linux.dev>
 <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
 <179660664425.4484.6406670266454183624@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <179660664425.4484.6406670266454183624@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 01:24, Daejun Park wrote:
>> Hi Daejun,
>>
>> Were you planning on progressing this? I don't remember seeing anything
>> lately.
> Sorry, I should have been clearer. I replied on Nov 16 that I would
> keep v2 rather than send v3:
> 
> https://lore.kernel.org/ 
> r/20261116095448epcms2p7c3d40cf340a05ad81a6c33820c3f1e61@epcms2p7
> 
>> I am still thinking that limiting atomic opt max to always be aligned
>> with the AG size would be best. After all, we do recommend to format the
>> FS for the desired atomic write size.
> Agreed on the formatting advice. As far as I can see, v2 changes
> nothing on such a file system: when the AG size is a multiple of the
> atomic write size, the disk address is aligned exactly when the fsbno
> is. v2 only makes a difference when the AGs are not aligned. There, on
> a device with an atomic write boundary, a HW atomic write in AG 1 or
> later can fail with -EINVAL, and v2 sends it to COW instead.
> 
> If the HW path were also limited to opt max, aligned extents on such a
> file system would go to COW as well, which took about twice as long in
> my test on emulated NVMe (35-39 us with HW, 69-78 us with COW). So I'm
> planning to keep v2 as it is.

So would that be for atomic writes whose length exceed the max 
power-of-2 of the the AG size and also less or equal to HW atomic write 
unit max?

Thanks,
John
