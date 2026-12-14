Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240272;
	b=qiDf15kGoGs2Jy8rRx7EBHijYvtrg24Yn4zmrPl4YxHq/6QZDw+xRcKI/E2GdPCd4HoJ
	 /L6Y6I9XCj+qxj02iz/VUz5bmeBj2+3A4mJfuKvmSK8qaLseIFsCmDMDHlq/nV5tH47EN
	 Tl5iuW5ACsVF/UcSMeYMK8Bap8PUilZpjED+kcgGkGsnWR1EPb3vzC51P9btGgSZ1YNnq
	 9LdeIIA9sGjRLAl1IMod04EqDkErOK6cje0T8z2O0iktjmDvXVkUHWePrZ/v8AA+E9/ai
	 gDGumN5ADSz2sXZyKE46Jiq/hAx9f4RI8c4sP/eqssZ75X+nPZrRD2JCdcyjBP2aWdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240272;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4o1CDyUlCxk+KUGgdpzT6IiS6Bl9HQBIGKPGqfyrTDA=;
	b=XKLY+RjKPOwfsRIpyInxjLFEdgobJTNTIHHHvbQD4ss5Rik33f7IoKmXzQXfL9J74W55
	 sFdhq9vgCvrvoUfmo37ckxJa8cfdGeT9RUNJng9K1JbrcJXcxZ8TBhrvrhsx7lELnrdyN
	 MHwTXqp5qw2NZ0XSnXVgpv2s1QIJxhVlTUtinKCY9OxeUfwhgENk6ewy8lu8b1TcP0wQV
	 vZWL87fepLML8Nbpj2uOKDAOM5gbAF2F9rg3QQ1Hl00xiTPK59M4Flr72kZwTtu7WR/pK
	 frQ5AWXIFfLK2YHM0ipFdryemGfjEJbxeTlzfo+/IlR362xRfyAKI1T0UcuKEFgQNcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=exY715ZA;
	arc=none smtp.remote-ip=91.218.175.109
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C31606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=exY715ZA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hrJaKNycDq+r4EWqayTIQH6h/P/sefGjDgQRSTQER3M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240269; v=1; x=1797845069;
 b=exY715ZAIKL1IctkUtbVaBiEs6fpbeLFFft4TzWNH0DWQ4X3EUxntRvozMqiqJy+5UtE7Ncy
 bj+ooKuvefv64NszW+O3VrZBpwJzO65lhmho633zVQqI2Av/RbX3SNX0Hb5BEF0yQxiP00pyAbB
 2P/j9CAUB0wKfhgpTEsNNoIs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 37f6cb75efcae02b;
	Mon, 14 Dec 2026 09:24:29 +0000
X-Mizu-Trace-ID: 37f6cb75efcae02b
X-Migadu-Flow: FLOW_OUT
Message-ID: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
Date: Mon, 14 Dec 2026 01:24:24 -0800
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
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
To: Paul Walmsley <pjw@kernel.org>
Cc: patchwork-bot+linux-riscv@kernel.org, linux-riscv@lists.infradead.org,
 will@kernel.org, acme@kernel.org, anup@brainfault.org, irogers@google.com,
 robh@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
 <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 7:40 PM, Paul Walmsley wrote:
> Hi Atish,
>
> On Fri, 11 Dec 2026, Atish Patra wrote:
>
>> Hi Paul,
>> I have sent a v10 based on riscv/for-next that you can apply directly after
>> dropping the existing patches.
>> If it is too much hassle, please let me know. I can send the fix commits for
>> appropriate original commits that
>> you can squash as well. Please let me know whatever you prefer.
>>
>> Thanks for rebase and queuing the patches!
> Thank you for updating the series so quickly.  I went ahead and replaced
> the rebased v9 with your v10 in riscv/for-next.
>
Thanks. Sashiko found couple of minor regression against mainline this time
due to previous rebase errors. I will send a separate fix for that. If 
you can squash
it, that would be great.

The other sashiko review comment/proposed fixes are new corner case bugs 
that I will
send a separate series that can be merged later.


> - Paul
