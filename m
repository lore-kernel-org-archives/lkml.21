Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825770;
	b=0oQiveo6CEccGtE64RZ1hX9vjr+2INrLPo+d9J8ZESW+fmTrxlBWIR/qdzuUl339v4bh
	 V+xMubhqCKl/kuaSOO/Uc454B6srEyeBiWtyRYLoKWaaLwARx7ezloLu8pdcUE+loX9dA
	 fJJxJ8WCjd3hs9MJuPlsdqD+/AsUFU4COmkgnBgEMeSq3ezwswJzYyV2XkuNiBV+xsGPe
	 xcNf48eZ9PtvRvM9i1yD2U9fg6fYEj170uAcp+iAC5xemsipb/yGhhVxeHfw/fEoVmO9p
	 ORlVFatLt8lZX/FIrcNINXvjbiSmQjBuIu3IzaAKMK35juPmjoofU0vmj/lGclZKQKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
	b=zWF/xsS3DhNn4YQsnA4bZMJbBLupu6ZPADj7nKY4IEg3GNn/SERdhWpugA+PDXBZtuKv
	 NotYNvc8kE1xqG1pNYNEoGJ+L/sAP7Ew5rw23au7zOWiUsl62uDW5kUNh8CtRwdUAXibJ
	 s8FVAFZn0srojAKsStM0cNgAR5xGrdBDQYYbLxrQqNX7ZkxeczAm13SfTPZ1yQuxwLsuk
	 MIYlM+hutYU1WEyaEF2bZfX9rCZTUCFoI4W44Dc5z9y+ZDPKfKR+vVzvOtecfSR9lvQj8
	 nTyLjCGyfd1Fzpcb4aX3SSwPTRebYaWI8oP8C180+Efxi0IRcR7AC7o3c0KJc3OVzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0glaWo2N;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C9F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C9F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0glaWo2N
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so730483f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825767; x=1797430567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
        b=0glaWo2NgL0Pj8U4IxcIXDX3grwyFJ+j0ad9ugUHN9Xgyakult5aGxvNAOLEyo2VgO
         Pre2LQajLrI2hJP7ZbyWlfbsSwgsvD6nMZNY8OluYorW+OeDKpw09quXZroNlaT4MHq2
         +OzI5mc1gZ3yPxz48l4GWhDHJiO4c3nc9w9Yn3tyAw/ePvdvx6Wu5so4GiljHSeMajGb
         ++hXuiIVq8Qn+Jynefm1GaedFHa5xv0yTU+28svhBcOnuY06LUIQuHjbE/rWhKs9iMcr
         KUzv/VqQ0ioNFa/sHt7h6XgsEo08vyu5VZ8qMQIv02xKvXJvgb0/YORjyaVz42uYiICb
         lqtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825767; x=1797430567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
        b=KYV2fSslv+FxqtJvhRpiuH5yUcnucewyJ7bWIRo/HWp78VKVfSFmkglqC7ArmT2SzR
         rFr9rDJ4sHtRfemQXGbEOjlst3ytRHYztZWOqDynFu4DX3rsDdRvZcZoxe9igdwvSqie
         5uRp5Iy1Qwxbeb68a7uQWgUHGQO+CokVhiwbtTfhQRDIEjjGgOOgBu2xD1jmTXDYfL/B
         tgOtubUK6HoIogQOQuMqb2YdsdiQyw09qoA3695G2TQyVcpmJ/iS//6kNeMbOKF01bCe
         UwrGNIp4HpgL946iu7LMLwYkD8owhtmSy0sOfsacYHIKhPnyTHvoLhP0ZpAyk1IoDsr8
         GNSw==
X-Forwarded-Encrypted: i=1; AL+hErG5M+lk7tAkmoh5+VaTFKhvApRheEJmcG8gCoYJrLskbfyq1x6Zn01RvdWk0TjKw1tvh4cQrVNyh3okoTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKDqcO0R4bvawhYHKUmI/rMYKEMBcxWOLMERT+ggHmekkaohwg
	XhaYKLVWbMg2K0RqxoWWAlFpdAusZGI5PF/GQpa7M+dguHDJeDM1VjeV
X-Gm-Gg: AZFdTZeTAAOkIHpZ9Iw6+tIrg9rLL4z7NZvkcFI8bKdwRXVvptVjv/+o67PQxE+kfLB
	pU0e/wkO4YrPDnLE5mjtywWuQVLKNGT5t4iCzOiSFXFL28YVVTtI4RLLT6GbqWLIl4kVZSoPm4v
	+p6lb04CsVc18FWuo9d/8VBMdGaLVV2AoCKKK2jgBorzsXdVo+5c0dRAVDOdAc7W2Y1A3tfEZ+d
	B6jaRKu/idvISVNI0Jlwp9HqCui9KCvZ6CIx15FJwmaZocgDsCq7vrdNhkMcE9lK6hcnoJlMz4n
	bPkp0LK2VsYrKaN/FMMdroj4lieE8CrSWI6La8l9DMn7GyxDXEzTbFMvhMXkLw6TJM7GRhVDKoK
	M9eoFqm+n6PDfSaONqeWUM+8d0546c6IUfPJzJUwbDMYy78jCibji1HNIbNogdOlobNSoje/Y7F
	+CfMUbhvqS+L1YDak4eza2sKiSe7MFESXgQvZzE7hX5fZt3JHDZ8yre+GY/IfkSzwf2wd9jQU8Z
	Bxk8pYTndbl389yIrkhm8HQAIU9O7tCxaprlROtvsF6iSXmITkjAvNUjk1g6PZevTvwrQfPz29a
	BBkY3lI6SHFY+NdAScTb18KL6gMomyWxltkkgS9Zes/OiKukD42P0iL5mZSJoSANgqVsZSJQS8c
	Sy5ph7Qm3xYL008RL8AeGUa4eGec2BA==
X-Received: by 2002:a05:6000:386:b0:4d3:3bd9:9b4c with SMTP id ffacd0b85a97d-4e049d9f295mr5410534f8f.30.1796825767282;
        Wed, 09 Dec 2026 06:16:07 -0800 (PST)
Received: from [172.24.138.145] (ipservice-092-208-244-106.092.208.pools.vodafone-ip.de. [92.208.244.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm6163583f8f.35.2026.12.09.06.16.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:16:06 -0800 (PST)
Message-ID: <fd9494e7-40d4-4782-967e-dba59a000f0e@gmail.com>
Date: Wed, 9 Dec 2026 15:16:06 +0100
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
Subject: Re: [PATCH 02/18] dt-bindings: iio: adc: ad4170-4: Restrict channel
 inputs to valid codes
To: Conor Dooley <conor@kernel.org>, Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-2-18578ab50524@analog.com>
 <20261204-unlucky-semicolon-28968a3f3301@spud>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261204-unlucky-semicolon-28968a3f3301@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/4/26 18:44, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 04:19:42PM +0100, Janani Sunil wrote:
>> single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
>> and AINM_N inputs just like diff-channels does, but they are not
>> constrained at all, so any number passes validation. Likewise, the
>> adi,excitation-pin properties accept codes 9 to 16, which
>> CURRENT_SOURCEn I_OUT_PIN marks reserved.
>>
>> Apply the diff-channels constraints to single-channel and
>> common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, with
>> no DAC output on devices without an integrated DAC. Restrict the
>> excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.
>>
>> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> Doesn't this just get mostly undone later in the series?

Patch 17 does move most of those constraints. It keeps the same limits for the 4 input parts and allows AIN9 through AIN15 and AINCOM on the new generics.
Patch 2 has been kept separate so that it can be backported on its own. For example- the existing binding accepts adi,excitation-pin-0 = <9> on the ad4170-4, even though the part does not allow this code.

