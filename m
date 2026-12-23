Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013353;
	b=kOCcp2AbMVOlFetopGHNeMUth7/3tNOog7dIsq9ngaGpZ5m4OHE1uhDDMs7muIP9ntBp
	 zML6Yy/C1KOv0nHLLei/RwlNCIzHyJBhGUt3nrGo47Zo0bRf2znF+WL20yat7UHw0gRVE
	 KRDWe5EK9MIP1kmX9Ce1W6GpYG5lliHNYnnpzo/VOsDvi9W1JR/QRbfpZ+lytDmAk6ZZG
	 zQFj54Wm7JEPrb1M67uKtGWjRx1bITgiGUzRXQ1sDAV9eDsyJxDuvOFMCbKg+eL2oiCCI
	 AN1uTqg2SJbjuzLF3IiJeMbGYbFq/algGJTGgUYtsWOBJeE5kSS3NR06DUIkuNZdOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013353;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=y8EZeR0/Xi87MLHjcb4MPvOJK4hxLkUM9ojvVnxL1HA=;
	b=FEXfNbW5exrA8xLq5ESp2+9s1z7u78tRj9Y5usCICVwseQPB/tjMyX/JzJ/qFP+YjYqS
	 Gtn3q7YxtgJaDsu04HgQXXzymUEFLMeWIvV+dmty+fdIwHm9OXY7ev40ISI2g3W5OvYFC
	 OL5xOFLn+th1risX5aCoO5IREmaqt2xPvCWaPh7mBXK/lqSTVazkLcwtrVQX4buaz6sEZ
	 EUVGopEhnIX3sbu99D2sj9xr7E3m9EVNboPu3NjHcbAgM6DC8LbO4xV33Uxsuwyoi2sb3
	 tZMsAm3Cu2QUf+qaSMWJm1+dijkNBzxT2Tw+Z1EBWFi0DXsa/9mNZFYy/59SRqZF8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhwmN7Ja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00173606A31A;
	Wed, 23 Dec 2026 08:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhwmN7Ja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5471F000D9;
	Wed, 23 Dec 2026 08:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013352;
	bh=y8EZeR0/Xi87MLHjcb4MPvOJK4hxLkUM9ojvVnxL1HA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fhwmN7JaKeRB3adXpCTNNpDRO+Hyk4UgRX+RwoSSiasxsuVlUsMUbW3P40d+ol0KP
	 6cLCVTuDI/fShNLzKMccpsK1nMSBFPp1CrArvTVzXxmV/0kXXVQ+rtSeh/ZqxP4B6D
	 ZHrE7fPUBfMykmM8Z4fb4MPB8Bsd1eGD2QS6WRVs4eo7jA70mZ7NkcIvTcodXspQcN
	 n8029q5DNyIGSOOSbq0OzOKszUTbaJC4tIfE4MKACxaS7OZYVfJz7iRF8NXfgvdsfa
	 wfZuwKtkUMNPPD55pBhSs8BFHqYnSmHeUVln/OtDeazmlgPnlF1tBmhKQQEmOa+cwN
	 opifjGLJIfoFA==
Message-ID: <a27220a4-3f80-4fa7-a3da-cbdbaec62390@kernel.org>
Date: Wed, 23 Dec 2026 09:09:03 +0100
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
Subject: Re: [PATCH 2/6] dt-bindings: timer: Add T-HEAD C900 ACLINT supervisor
 timer compare registers
To: Icenowy Zheng <uwu@icenowy.me>, Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>,
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>,
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Chen Wang <unicorn_wang@outlook.com>, Inochi Amaoto <inochiama@outlook.com>,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, Yao Zi <me@ziyao.cc>,
 Han Gao <rabenda.cn@gmail.com>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-2-1b6fd4be939c@iscas.ac.cn>
 <20261222-rational-cassowary-of-influence-f0dd19@quoll>
 <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <d5ba734eeec44dc46f403f38f265f18f0009fb91.camel@icenowy.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 22/12/2026 11:17, Icenowy Zheng wrote:
> 在 2026-12-22二的 11:08 +0100，Krzysztof Kozlowski写道：
>> On Mon, Dec 14, 2026 at 05:58:59PM +0800, Han Gao wrote:
>>> +  reg:
>>> +    items:
>>> +      - description: Supervisor timer compare registers, one 64-bit
>>> +          register for each hart
>>> +
>>> +  interrupts-extended:
>>
>> interrupts instead
>>
>>> +    description:
>>> +      Entry N is the supervisor timer interrupt of the hart whose compare
>>> +      register is at offset N * 8.
>>> +    minItems: 1
>>> +    maxItems: 4095
>>
>> Why is this flexible?
> 
> Answer to both questions:
> 
> This interrupts-extended array points to multiple harts (roughly equals to
> "CPU threads").
> 
> So the entry number depends on how many harts are really configured, and
> because each hart has a integrated CSR-based interrupt dispatcher (modelled
> in interrupt-controller/riscv,cpu-intc.yaml), each entry would point to a
> different controller (unless if this is really a single hart
> configuration).

So where in the schema did you encode different interrupt controller?

> 
> This binding is nearly equal to timer/thead,c900-aclint-mtimer.yaml ,
> except that it's for another privilege level (thus dispatching to different
> CPU INTC IDs).
Well, your DTS has the same number of items for every device, I think,
so I do not understand that explanation of variable number of harts
configured.

Best regards,
Krzysztof
