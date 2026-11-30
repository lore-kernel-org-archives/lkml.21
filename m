Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023725;
	b=z/9K3SaJMERdcxNxgitoZZFNy72koJSH04NEcx8f3cwZx4Ij4xLAOoZIOn/yotJ6h38x
	 hXccT40VCSmM4e4BehDeMpecKYM1vsM81D7mktZK7cHXgBqoIU8C7wGvWutY7i9x0ZkZR
	 8lU0MmvCMFmEyrUmbkwl2OyivgomXAAl33nI+df4GswdiNeVGih/ciHbQkQv8OGaQk4KD
	 jH75eYdSi7ChJ75YB0Emt6mVjRaVt4iUCI0lbc3dA58XolGRbutLGqzIlLYe7P62X6MKg
	 Nkc4b7swXhllVdW6/NqQTjG3WJ4aV+k3oQCrntAMf/ALAezKnw9HJQMkRX5Uk7asqyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023725;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=kcpbbNJ8DrGCm4CYbxo2vR/GqSLKJMvbrtWvVcy+RLM=;
	b=qtVH3Thc+FgG8+T3/gpZ0m+ERnZiL5DhTsgjeDQjsEwpvcaV+IGZ1CixGGwLeVDXy7r/
	 huPmYQFi1W2dsYgqq6+sUUUXZPJUrCywcBVX83LAjOWUGNykzg8VggqmbwkEyRvrx5g1K
	 N0LsECW1ENlIOutQLYYassiKrBXL57ZUsZm3juQRMsQhEfngwzAz7Fc+m0FNhH+ujHtMW
	 AH2Y/AErA9iDiBoZYDFIVos3UnSSiihbdZPsQ7rLr1Mu5PjAEpoTsGLrbUnurPjcMJizo
	 3F1RSqUQkWX6UsT54+6zJazO/cMFRq27aMx+YBf7NdM5uMfCFCPiacu7z3WlobMDT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eKYPeHNb;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BEE606A31C;
	Mon, 30 Nov 2026 07:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BEE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eKYPeHNb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1756D4E41806;
	Mon, 30 Nov 2026 07:28:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5CAA6007C;
	Mon, 30 Nov 2026 07:28:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C8D0011EA00D3;
	Mon, 30 Nov 2026 08:28:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796023720; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=kcpbbNJ8DrGCm4CYbxo2vR/GqSLKJMvbrtWvVcy+RLM=;
	b=eKYPeHNbdLxqTchBJ2fOdRfna28JmoNebq+nvKGMXLqr65qPm2a7FxXGj/8DodWMrNkrQI
	pfFqWsNU4SWTvVqHw8sIv8f+rxdS4NbaD8Y+LmD7AUCskkFTvHI5OI06fOa+F6WyHud+2H
	mfzxQmDB+vjtGAK1z1HxryjMXTjBJjuDezUnzuyNVdRN0L3tB7Xvit6G1u4IhnH435+85L
	8R/A8x3Gt6uHtWrY4nueGyDw8tg5BYRPzb1hH8oJo4mvaWfh39m2fbv2J3+S3DOObozQMd
	NVB6Q0NkMvoRUJqYY7S5PwfCXqyvXutapcrEtZFEpx7rXicp+4+5Rs9Tele8qA==
Message-ID: <58ec600e-0295-41a7-b2cd-88bb6d8c7f1f@bootlin.com>
Date: Mon, 30 Nov 2026 08:28:35 +0100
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
Subject: Re: [PATCH v2 13/13] arm64: dts: synaptics: add SL2610 family RDK
 boards
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261115102401.3520-1-jszhang@kernel.org>
 <20261115102401.3520-14-jszhang@kernel.org>
 <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com> <awzzwBi7pYStA1DA@xhacker>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <awzzwBi7pYStA1DA@xhacker>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Le 30/11/2026 à 04:55, Jisheng Zhang a écrit :
> On Thu, Nov 26, 2026 at 09:16:45AM +0100, Richard GENOUD wrote:
>> Le 15/11/2026 à 11:23, Jisheng Zhang a écrit :
>>> Add device trees for the SL2611, SL2613, SL2615, SL2617 and SL2619
>>> reference development kits. Share their common console, memory, pin
>>> configuration and regulator descriptions and enable the populated
>>> peripherals.
>>>
>>> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
>>> ---
> 
> <...>
> 
>>> +
>>> +&sm_uart0 {
>>> +	status = "okay";
>> This will be needed at early boot, so please add:
>> 	bootph-all;
> 
> AIUI, this is uboot only, I didn't see any linux kernel code to parse
> and handle this property. What's more, only some imx and renesas
> board dts added it after greping all arm64 and riscv dts. So I will
> not add it.
I guess you missed all TI k3 boards, as well as Freescale's and stm32mp2 :
git grep bootph- -- arch/arm64/boot/dts/ | wc -l
1224

Moreover, the DTS is not for Linux only to use. So, IHMO, not adding a 
property just because Linux doesn't use it doesn't stand.

> 
> BTW: I will send out a v3 this night. Spilit this series into
> smaller as maintainers suggested.
Could you add me in Cc in your next series?

> 
> Thanks
> 
Regards,
Richard

-- 
Richard Genoud, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
