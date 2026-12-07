Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636153;
	b=vXyHtp+45+I1EYpKmm4N2/oBfarjm+ab+Qki3JIbvhAmgxGrnC6hX1eEdGE8zUh3XP/x
	 6DhXZmC2PSUfb9POWZhm+7eUvcYzCuCEPHpBjDzk3CdnZD1QMVRMJ+6DX4Bfx1xX4dgn/
	 32gOuPNjJTopRAA+gaYYQfREtarBEUehD6uzliLcneL6e28OfAFhvzCi7Nhfh5WEgNHlU
	 ofZCOTfRouReaMG3yKLFwd2LtAVlEpwFq5dHUU8sq6ME9nIDEjCATMvqVee/6D2flkWhl
	 xVfs654xk98bHeggaIV9FcEmM+p6FJ5hlPQSe3EL0lWoyRCz0jt0s5GRZtj9eimxBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636153;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PWFYaMIj8/rdYGSwtlzhgfmhMH3I5c3YPSG7gsCpB7o=;
	b=V2zNG1XprtvrV0i6g4Qhde+hSGlRMdpT4ZzrSjKIyawPuiHOaH6qJFBV2bxt6hVIKTz8
	 ZLscAxUf1EX/kAHpqqBwCMthnnwAAzxXpz6g53C6Ffhljpaxdk5A/Zy8K1jbe5lcBWAVQ
	 i7iUifM5Dl8HF56Bc03jZBHTcNsLjnxBTA7S1IGKAchnZZ/NL3QqSl1vKqMH8SYCqlzrH
	 B+zrVmHV4LEXkAmJlQ7UYDpxmmwM5PpxTmz36ZjDPTgKc+UN80G0ClczuvjA8cMN+qz90
	 OgB9/HW5fCEgu+dfZu6tL4u7/Bhr2RvUV3PKC34NNDPkFpK7ARDXYM2MG8pydL+Vnlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBBgz9KO;
	arc=none smtp.remote-ip=95.215.58.197
Received: from mta1.migadu.com (out-197.mta1.migadu.com [95.215.58.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFA9606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gBBgz9KO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t4tC30KuwQ3/3m/k+XmfkL1DxJpkz13P9KI3P1soNJc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636150; v=1; x=1797240950;
 b=gBBgz9KOxJozdXHc0RMC6dEIiVIwIUuIqhzibIuNG8/ZFVcMjozBuinB2tq3mpg0rk56zI9H
 iDo1QvzGocVQyiBSUQNro12YzFI7UVRi6q76oSNQV0DKHC6qMMYKBphn43La9wqZWbQAv6bIX0O
 oAdXC0CUvlkPCPl5vnImbWl0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0feeb4dfa4abaee5;
	Mon, 07 Dec 2026 09:35:50 +0000
X-Mizu-Trace-ID: 0feeb4dfa4abaee5
X-Migadu-Flow: FLOW_OUT
Message-ID: <c3561ebd-a3e4-4aff-aaa5-ed6a6626ddfa@linux.dev>
Date: Mon, 7 Dec 2026 11:35:45 +0200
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
Reply-To: mazziesaccount@gmail.com
Subject: Re: [PATCH 4/4] bd79703: Support ROHM BD7971x DACs
To: Jonathan Cameron <jic23@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
 Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
 <20261206002108.2caa9e4f@jic23-hlaptop>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <matti.vaittinen@linux.dev>
In-Reply-To: <20261206002108.2caa9e4f@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 06/12/2026 02:21, Jonathan Cameron wrote:
> On Wed, 2 Dec 2026 15:39:21 +0200
> Matti Vaittinen <matti.vaittinen@linux.dev> wrote:
> 
>> From: Matti Vaittinen <mazziesaccount@gmail.com>
>>
>> The BD7971x are logically similar to BD7970x. Main difference is the
>> amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
>> BD7971x use 10-bit DAC word.
>>
>> The SPI data format differs. The BD7971x requires two least significant
>> bits to be zeroes, and carries the DAC word in following 10 bits. The
>> channel number is in highest 4 bits.
>>
>> Add support for the BD7971x family of DACs.
>>
>> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
> Trivial stuff only inline.
> 

Thanks! Fixed in v2.


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
