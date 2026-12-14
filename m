Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280540;
	b=l7lzEU66lmTIGx7vPy7A5AW4WM0oVEsyOIACWMbMii5NGuE5F9hQnT80d+NtBzSPbI1v
	 eC2ECm/GYc6RRvq8eesE7Yl1vs+y9tG2ohVfT+/tfqSsvIVbPAxuxORN5AC0FlNdktAI8
	 Sc9JbLUJ2kepLRgVMhdIuBGkFkoZkONop5NuMK8xAxn7x7gC96m+2HOVHx7WbZLFFCz+f
	 8g9yvPlSOHYPR/G9LjELhrqQWV491tAt0Fs8lYGWghSZLyNfjwAoiyJiUVfXnole12SV7
	 Tis1i8MN2ghK3el9v70rdST3hRZyzsLdUVFYFDx4JUUv7ODeJGE0dpKjx0w4SLocJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
	b=AHvAUXVjDTXpegADZ14n+w7eB7D1BF4genE/JlqmixDVzntkPea6SoGXOI3mxkJxPuY+
	 8UOTsjMEdcuyIUZau4SxeX+FauIcr07YXBY9/3aZoKSAPSy1acnf4kAxHWL+Ys/VNRUl8
	 Kp9HEwZuPN8TJ6uhvu/blstKDdE26yvYqeR2yO0p3Frsk6jelh/isVQxmBmEMmD2LscUj
	 IP15OJdXePA6g/pXKL//Cf4PVEufGa93WwVAQQtvoI7GCBqe2pjY9f6MtlJW7LFJPudgC
	 9/t/DtdUScN+/grZbRxV35ME0OQ/ft++Iq0vjgPIIZNXjEPhb6wnY3UWA2YOa6TRgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=nw10NBc3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1343606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1343606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=nw10NBc3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so326915e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280538; x=1797885338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
        b=nw10NBc3JHaePtUqcIQs+XawQD/t3KrLy/bgqpyumoMEm4G1RGi+ynuPH2BSjLF8UK
         1+aDf4mKb1o90vbYbO/U3YiYwjFrKH5+WyHi4vqvf4LSZSSNL7qAHNsbxEvPiZqFRUSN
         g6FO+Tpjd7kwOlitoZ3jBYhn4JKaSLFhaJhMV+HiHTqSZdlNhHc7gTGcqwO1o81isISJ
         JXpcIkbxiAGq8UHUPYlnFaxum/N2rfalfhxR+4EC/BHrrOmEJSWNj1vrUqRC8ukluxKc
         U2VDdHSyN4ztxuW/1aQeYAXj9idAtFXih6UJ1rtFfv4HwnSP/zSXg1ura+4VSedYDRmu
         /PAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280538; x=1797885338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
        b=lH9J+yw6AvvFf/qjXECW3waqz8WcrtdA4xDf40LIQeTGNkrHlPNuCs4Xjp1/bEmOGr
         2Nh44teLtoDk2EOWtGgDUnQS5nnvI1acBQ63GfsJbBnaWkKKg83DdaOfbEClBaHBvT8L
         6RyIulZaqjQ9f8g83/x2SJUa3T4UXaZg5l5TECok/OvAy65W14uI4Y4qAEOFkXLmUaCO
         MmUPlNnET5Gl6ybCq6UUNlJ+NYrMeYw0loOUKMHem7jsFPIDXAHiPS9sKFfjqt1Tvt11
         CCHnBWWHw/7oXksHuT0EGTD/vE6OsZRdwFouj9aK1z55NOJjuxBYVqNnEFu10sKsM/vS
         gh1A==
X-Forwarded-Encrypted: i=1; AL+hErFXRrtv/tg8gCWIlevx/nOgxQE9187u5gXZ9eKLbxpIS1DO8SniLX5CmrpF1gPnz33Z+cegTmvno6tQHsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VovRxspk/lYRmWGIYxStT656Z4/hnJn7tx/+LhlfKBOdL4B6J
	9GvabRK/X4cb0pCzuDqqQIO41rifdUZpVnwlVmkwCku9KsH0YmQERUHOTV/GFQ1bhu0=
X-Gm-Gg: AZFdTZfH5uuOXKiA0eOu7SL2bzTBmIy1D2GhUt62xDxFiqaN0fhgX2pumSihoPkoKnl
	c3T4Vy6oywrV4l2Avm0FfCSKDlU9zU9u8/SYPh9Mo3YET2d98ChjDZ52M0QevA8NwfCGrBmzvRE
	UjTRh0DXuU8u7M9ehdPqwPJlYOrSDjNFfBrgQGn1Cqa1JsqKeV7DFrhePaM06gyrFwhMrsCIW8M
	1junTp/0UTs0xn6yG08H+afSfR3Pwd+80p0czNQ7libtfxQw7SjPwiQZGKZWSgaHXGNslMfl9fw
	O3Fs3TpiKbMsX0plTTHccu8YUGugisgC0qfC7iHBBeg0Re7Bj+HKytQPufBhjhrJFVmb1saUTUx
	dIUfd+/Q0HNZfgSAU/wwhJmy//TZovMAuKZh/E7B34CKC/ZWLTnmVAkXEDByaBx0K9keK2WE5NE
	tNqureysYqe6FgHC39wpJym3igD2f+MDooPgHEqQYXi3aeXhU4kBTO5LnhTqYutL3xwYtBni5x/
	6h2DSBagabetRU4DpalXaKZZTxLHinh1c6NQdmewDbfbiGe+CpmHFAE+2jl2wxtLozn0WhlBJn9
	uMOHF4RjgX5P2rqiLAImevq5+kqqZGU9pze54hlhoR61tqGCxamh1/MAtKg=
X-Received: by 2002:a05:600c:83c7:b0:4bc:252a:19f7 with SMTP id 5b1f17b1804b1-4bc368cae19mr117480185e9.27.1797280538271;
        Mon, 14 Dec 2026 12:35:38 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm1084845e9.0.2026.12.14.12.35.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:36 -0800 (PST)
Message-ID: <ebe713a0-7ac6-4747-a974-92536f4f2c7e@tuxon.dev>
Date: Mon, 14 Dec 2026 22:35:35 +0200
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
Subject: Re: [PATCH v5 07/16] dt-bindings: nvmem: microchip-otpc: Add required
 clocks
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>,
 Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "moderated list:MICROCHIP OTPC DRIVER"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-8-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-8-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> The OTPC requires both the peripheral clock through PMC and the main RC
> oscillator.  Seemed to work without explicitly enabling those clocks on
> sama7g5 before, but did not on sam9x60.
> 
> Older datasheets were not clear and explicit about this, but recent are,
> e.g. SAMA7G5 series datasheet (DS60001765B),
> section 30.4.1 Power Management:
> 
>> The OTPC is clocked through the Power Management Controller (PMC).
>> The user must power on the main RC oscillator and enable the
>> peripheral clock of the OTPC prior to reading or writing the OTP
>> memory.
> Confirmed by Microchip based on vendor internal documentation (see link).
> 
> Since these properties become required for the already-documented
> microchip,sama7g5-otpc compatible, this is an ABI break for any
> devicetree using this binding without specifying them.
> 
> Link:https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a- 
> b5d8-6e2fd5e08c28@microchip.com/T/#u
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>

