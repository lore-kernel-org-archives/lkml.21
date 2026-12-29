Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522570;
	b=zYDCr2e7xu/7fjj3zL72JoU5BlwaI8B1M009pzHZnPoE2Zp7w9/Gv6QarR1nAXtCyq9T
	 GNL/LKny9z7AJDUI6xpqZALDxmuNCs5anVNzlsEg426Ah3CwYlAVFxsiug2la8t/B5ebO
	 YNUYppHXottJ7msXudqHp4YrE+ofJi+L5d7lc0VW5pe2qJGr6L5na8/Rx8+UAfO9QpV1H
	 qTiTFaNUumN5NSIWK/nvKyqN+abNLfB88JRo48zK5wYmPZGJ8JxLnsRj6txFSaXYiluMc
	 N1IFUlpMafuPbx0T7mFxsJh+SztxVcATgsbhVziPw7bDw1TB3/Psb1NsUTzDIwwzEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522570;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4p308I1FNAlgQAFH4fBtcs1kiHwTJFiqCIPJNJiYbfY=;
	b=WleEc9SrFbGXuNSKY4iaz0ScsQ6RWkpLEOOoXsSpO6vUTOs/cvcLxasAPXPduWg/dWEz
	 gkc63bw003Iq2LHWVItk5jghBapXdesqEnt77jnjohXklArPM+4hEcY30FvzXFIiGT4DM
	 yDHWrc4rzHk94AV5sc6ms427gDpxaN4Xh7GCafunh6FokVqsJst6Fc7RUcFdD8jyLxtIB
	 u5ULhQ8FvsuXZr5lSyE1POwmOGIdWwII52FWbi3/1KN6IBcJRL7MLRVf9C4eL2mRecmH7
	 1nvkhqdMr18gm0S5eYoL+fxOEkCufrgxiza4huNSYMVrhcZtPHPMbii9v5YW1MiJVag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IvLv9qem;
	arc=none smtp.remote-ip=91.218.175.156
Received: from out-156.mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91FD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IvLv9qem
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qN5H1+7oYSlGRinppP0sf32TgDaacyKAom9/IJZMheM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798522565; v=1; x=1799127365;
 b=IvLv9qemcjKBPb1bzfGTbnXHaA7Rc4YiUO4yuS3qKjN0HHBr4khSnnGodxBpJ4Qw+w0BRX7U
 R8XifKbUV31p41mrRfN+3MHTqGwHmpc/WMBKEZK/k9mmy2OdsC96p1daPO294Ls+F5BU/iiMOjM
 25gL72amrPiDZuD5PEvTRFlk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8dad0ecc09c42636;
	Tue, 29 Dec 2026 05:36:04 +0000
X-Mizu-Trace-ID: 8dad0ecc09c42636
X-Migadu-Flow: FLOW_OUT
Message-ID: <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
Date: Tue, 29 Dec 2026 13:35:57 +0800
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
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the
 SF21H8898
To: =?UTF-8?Q?Mateusz_Trzesi=C5=84ski?= <matjss3346@gmail.com>,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu
Cc: conor@kernel.org, rabenda.cn@gmail.com, alex@ghiti.fr, guoren@kernel.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261229035237.69657-1-matjss3346@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261229035237.69657-1-matjss3346@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 2026/12/29 11:52, Mateusz Trzesiński wrote:
> The T-Head C908 cores of the Siflower SF21H8898 implement Zicbom, so the
> kernel uses cbo.clean and friends for devices that do not snoop the
> caches. But there the data of a clean can still be on its way to the
> memory after a fence, and even after the write to a device register that
> follows it. The device then reads what was in the memory before.
>
> About one of 120,000 packets sent by all four cores at once left the
> Ethernet port with parts of older packets. In floods of 200-byte UDP
> packets:
>
>    without the patch                   57 bad packets of 6.9 million
>    th.sync.s before the descriptor      0 of 7.0 million
>    with the patch                       0 of 9.2 million
>
> An earlier test with IPsec traffic showed that dma_wmb() or mb() in that
> place do not help.
>
> The cache operations for the older T-Head cores end with th.sync.s. The
> C908 has the same instructions, so use these operations there too. They
> take precedence over the Zicbom ones in the kernel. Also hide Zicbom
> from user space and KVM guests on the cores that need these operations,
> since they would use the same instructions without th.sync.s. This has
> to be known before the ISA extensions are read, so the erratum now needs
> the early boot alternatives.
>
> Han Gao ran the same test on the C908 cores of a Zhihe A210 (mimpid
> 0x100d000), without a bad packet in 179 million. The SF21H8898 has an
> early revision of the C908 (C908R0S2). So only do this for the mimpid of
> the SF21H8898.
>
> Suggested-by: Qingfang Deng <qingfang.deng@linux.dev>
> Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
> ---
> An AI assistant (Claude) helped to find the bug, write the patch and
> test it.
>
> v4:
> - hide Zicbom from user space and KVM guests on the cores that use the
>    T-Head cache operations, as asked by Conor Dooley.

C908 does not have the H extension required by KVM, so is this necessary?

