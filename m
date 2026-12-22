Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903303;
	b=vsUOZaBsAls9/aURFrtNdkbKNkbY1lzSi4pjBMFDmBvTOsslKJKiRxh8tBGiWpVSwXkC
	 cfo+IohtCWZeqeB08YbrkqTlP/YxpYaEaX9wqrtBqXXcEYx2Zv1iebhD+3iZPPEK+5BJa
	 AnfY/iqzVUZNxV/J7/vtyawNyPv+rW6UIYR6r56ba3VnXybyxJLKoiBUoZ07vgx05dpjF
	 NSD1oj4pPH/oAbCfkWDVuD92r01MMz6x9BGwKBxHJthRYDK4Je04FykH+128lpLusgiME
	 MyqPpnNAgzUcZhLeuUJHev31+pkwXeov5CDPZznyp/F1AAo26DI2fqw3BfLCF8ALdHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903303;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ElbLXGbuqqgD0F/BXGWHX2RDezNdnJqbhp9oLZ7AoOk=;
	b=cCE1KgyUKeH/o51S3TXNJ+hbJzPuRdOGPgfpxcXIOkkZhxK/9heW0cyHzDhsTlmxrT3v
	 chRytT5oqzAXue9FNIoIdVud9LVw+hqPLsebyIAU/QNzWatT7/O83zecYrdcSsiOjI0R1
	 jYrzBCfaw/pHFm90z5asQNKr5vt9kWKS2uCoH3V6uI9ZojNKTw0L4jFLD0LkpRjICFfh6
	 G0bi3IOjHTJ4gaxvh8EMVRG7PYjOgEUSvcMH9vYNo5SWYk9Cm3c4qwRURvKRj+R629AfS
	 psNu+hDe1CsmapFGPgXRYOCsZvx8xbg6msWllb7VFGjsolTOst7uyac0l0ON4Tc1MFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LvBuFz8x;
	arc=none smtp.remote-ip=91.218.175.109
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799D1606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LvBuFz8x
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QATC9mk/253pWtqW+q/HH5M0bO2pllOi9+fuEGDgVv0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797903300; v=1; x=1798508100;
 b=LvBuFz8xKvmle7Gx5p22iYr8PdQhqjrg5qRdbpWy4ldfLWGEEkynrTT5pwnZC4rbgcLWcH3V
 qFrXihvUqF8ba/RPYIRQ6HEVmuQYjAls4jTTnA2YxSUvagPacptFq1g70n1U1wvkMCq0XTRWLSs
 GnlpvsAgZcb6M1bnp4ap0eDU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6d5c8536a3ca840;
	Tue, 22 Dec 2026 01:34:59 +0000
X-Mizu-Trace-ID: f6d5c8536a3ca840
X-Migadu-Flow: FLOW_OUT
Message-ID: <e9d24579-c02b-4996-a378-60bd166d5567@linux.dev>
Date: Tue, 22 Dec 2026 09:34:52 +0800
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
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the
 C908
To: =?UTF-8?Q?Mateusz_Trzesi=C5=84ski?= <matjss3346@gmail.com>,
 guoren@kernel.org
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 rabenda.cn@gmail.com, gch981213@gmail.com
References: <20261221121140.36526-1-matjss3346@gmail.com>
 <20261221132715.34498-1-rabenda.cn@gmail.com>
 <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com>
 <20261221150303.1428296-1-rabenda.cn@gmail.com>
 <20261221160058.4581-1-matjss3346@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261221160058.4581-1-matjss3346@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi all,

On 2026/12/22 0:00, Mateusz Trzesiński wrote:
> On Mon, 21 Dec 2026 23:03:01 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
>> It would be best to prepare a minimal test case so that I can re-test it.
> Here is one, without IPsec. The board sends UDP packets in which every
> word is the number of the packet, and another machine looks for packets
> with two different numbers in them. An AI assistant (Claude) wrote it.
>
> On the SF21H8898 (4 cores), 200-byte packets, 6.18.68:
>
>    processes  kernel               bad packets
>    4          without the patch    57 of 6.9 million
>    2          without the patch     5 of 6.9 million
>    1          without the patch     0 of 4.2 million
>    4          only th.sync.s added  0 of 7.0 million
>    4          with the patch        0 of 9.2 million
>
> It looks like this. The words of the older packet are the stale ones,
> and the border between old and new is always at a multiple of 16 bytes:
>
>    bad: words 0-36 of 50 are from packet 536945447, word 37 is from packet 536945480
>    bad: words 0-12 of 50 are from packet 25711, word 13 is from packet 25710
>
> So it needs several cores that send at once. On the A210 please keep it
> on the C908 cores:
>
>    other machine:  ./cmotest -r
>    A210:           taskset -c 0-3 ./cmotest <IPv4 of the other machine> 60 200 4
>
> The K230 has only one such core, so no bad packets there may not mean
> much. And if the network card snoops the caches (dma-coherent), the test
> can not show anything.
>
>> K230: mimpid 0x50000
>> A210: mimpid 0x100d000 (c908v)
> Thanks. So all three differ, and the patch could be limited to 0x8a000
> if Guo Ren can confirm that the other two do not need it.

FYI, SF21 uses an earlier revision of C908 (C908R0S2), which may contain 
bugs that the latest revision fixes. It also does not have the standard 
Sscofpmf extension for PMU IRQ, and requires ERRATA_THEAD_PMU.

XuanTie C908R0S2 user manual does not document the exact value of 
mimpid, instead it only mentions a non-zero value.

Kind regards,

Qingfang

