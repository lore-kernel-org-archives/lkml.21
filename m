Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253874;
	b=AgXlniQrYcMI5GTZfloSEijzxQoV6PSer6vCGHf0v3coHfeJ++IoOZUMvxtda0tpPAMj
	 FDLLkn4/DbIU4uNmNrMdp9h+3yg04XK8Z9r0aQ0Vb3nVpQDo6w+HOhx+gy+qlapHZCn6W
	 EsiAYVzFYgNUEElOBci+rAA+N2WfGFlcQOMM+NBfEybQkDUmANHYjjzF7PKSfuQsYsAjw
	 DLWgmVDkV90lPgpXZxvBS998WLpwnNw+t5FqaYVm59612G0/8u/V2fHJfQBimqvePF770
	 K3WkGRClp3hUXCoqpZ7Zn2jjpnuNPXQ1YW5Wg1hV8Up41d+KPQUMPMzMW2BWt8FSkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253874;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=f5114d6oCgJoywc5nT//d/9P9d6cjzaX7rAnr/zdp1s=;
	b=JJ3wg7Eug1zGK/E4XYEniqAdlJni7cv00LBunp2fGCKqX7Q+DLUoCVc776d/1vmq+l8Z
	 x+ySkbKoYMxn4NWb7pwTdKitdP4gV9Pif7gYype8T+Zi++KK8OQK7ecXSclMvtKgC3tLA
	 s9ZHoJ0aQLyZd0ulBVmWM1keoN8NPkjuHGGfpF+tc/q+aEul3x9u0gF2VATnGSvkqmjST
	 GTb0wztke0V/fG0S3xtMVMej2pkEo58Nr9PNBW8ZwSKfJ+QvWbVfRnK6yZfvmz6XqlRdB
	 nK9gZE8Yw64a563lHyqe5GqLZchFQRDhX/td9SaksjVrgpMdyVCx+U3tswEl/jFHZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gPVL+KWK;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87464606A331;
	Mon, 14 Dec 2026 13:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87464606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gPVL+KWK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797253871;
	bh=j1mDevaYDbV003lmg3ZCxeXHWeJRT4UXFSdexvyvElQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=gPVL+KWKnWbloFL77BZRYep2JZHAONhPP0rl/YjFD5/DHRpuxDFzHDJESMXIXU71t
	 /+Y6hqtKe68uKPEnr5N4+76KBZKQxyxc+a08ZiwCdxvTitRKwh0bH4rVfRt4fTGyp+
	 VNPikiiH7VD8KOHpm4Im8TEIVlJxbKsSMYseS4o6i2E0F+BOZ5bVU5AceqwL+N0Qjq
	 oJVWQzElIxXcCjuW5t5n7ZeD507TMYbogaAUkVMegjv2sNNE51tR82C2c/dYw57SxV
	 auGCKTIp2zpZ123PWFRcGQcxvjFctqs4dPoEtsX48vMps1DsCWZ6V5C47IOmP6d2Ch
	 1bD4GZT5qDIUg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6695017E03FB;
	Mon, 14 Dec 2026 14:11:11 +0100 (CET)
Message-ID: <f9779a5d-f782-4515-8793-4a19698b4682@collabora.com>
Date: Mon, 14 Dec 2026 14:11:11 +0100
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
Subject: Re: [PATCH v13 1/2] regulator: dt-bindings: Document MediaTek MT6373
 PMIC Regulators
To: Mark Brown <broonie@kernel.org>
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, matthias.bgg@gmail.com, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-2-angelogioacchino.delregno@collabora.com>
 <179691144689.176092.3311439368049187803.b4-review@b4>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <179691144689.176092.3311439368049187803.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 15:04, Mark Brown wrote:
>> Add bindings for the regulators found in the MediaTek MT6363 PMIC,
>> usually found in board designs using the MT6991 Dimensity 9400 and
>> on MT8196 Kompanio SoC for Chromebooks, along with the MT6316 and
>> MT6363 PMICs.
> 
>> +required:
>> +  - compatible
>> +  - reg
> 
> The driver says interrupts are mandatory.
> 

Yes, that's true, but the interrupts are hardcoded into the driver because those
cannot change - they're fixed-function, and the interrupt number is always the same
for each regulator.

This PMIC fires SPMI Request Capable Slave (RCS) interrupts over a .. SPMI 2.0 RCS
controller, and those are directly routed *to* the controller itself, which is the
only one that needs an `interrupts` property.

Hence, the MT6373 node does *not* need any `interrupts` property, but only needs to
be a child of a SPMI bus that is capable of routing children interrupts internally.

...and this is why there's no interrupts in the required section.

Cheers,
Angelo
