Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401728;
	b=CPzGwno5MnvHbXeWS68OzY4q9AyiSxDTy+91EVx7jikeTJ5Bta/mqmPgXX3PVDYw6xBx
	 wMYjxdW8F0AiTlVMBt1WO4SzS5JxJRmUjfx2dHVoVJbbndROHoZg7ILu03W1jHTQuRXaZ
	 xIWkGjI3Bv6FJSgRLVY3jveyV95SENL8raJjNcGF6X4rJ++N43iICCp1nNC6MSO/dF1jU
	 l4CGsuFlTe33QKv3v4U6LNb4JY4cD6lAN69UvtxUXLIR/Vh1DhnL+mGzZtYHVAZG+jOor
	 H8r3fgLFY62Zt3GroqaPQhXWVKom4pODWLxXQfLwZtvQjEZ37u6Ey++a1MPTTHjHIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
	b=MwRh3YLzgulxMmWL/KoiORUCWCMBpcKpEukR6qYpL8v3xX1YqB55sjrrdQC1y5Y+aDHe
	 OkQlt6gihFPUj+P5jSahgPdnG3k5vi0JaGeGpy8eoHxMEgJUHkGCCKBq7vT61zBE52bBF
	 3/BNzcFi0550LecLzgZMkhVMuKgLo/VWTHeTK6/V65ch8W9BdKCsdlEbKmoxQn35K+kl9
	 hrP7GN2q4HSJ3VzP/vgoyM5Y7xueFPGHx9GU67q2XkMFQcy1zFy4eFqCUFwLZXlA1OGXz
	 SyZQFaNlEiBDfe32Jq/GBTTDMYLu6At9pT6+YXStCboobpzHixH4X5fLMDzqV+RRCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE2A606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE2A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4b94bb43008so150978b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796401726; x=1797006526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=JhgDve+T09ZtXbiNsJ1gUe3fovf19CaXrOmElka46fxFpQnqNClX8hPsy5zQ+LeqFh
         GoqCgF3xvA6EK1PMZiPotsDJRXOlutT2AhlYrzejlrKhGjGEduGP6k34Jvbk2jB4rdGC
         mqX9sfMwI+fHFvaNtfNQ7+QScIMPR5mNFYHQ/GjsN5Qr1tqaLcyYpf57Q20yO/tb7SzQ
         /54tqn3Lp3YCg82pOSBgQnYdGDTD1U1ujCRsUkM3EPfAaHRsXVJ+s7uDNwbkR8DZDp8z
         M/nGcUFqYx6GVDW41gLr8lbWvMLJtItv1Peu/n9WAmv9MMnkVx6RlFQZ4N9uwH+lAPA3
         ERPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401726; x=1797006526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=jm5BFHD1z28DjN780+u7L/V+9S/Y5xZgoumbUC9zCB2gkAhKBnGWopqvqc6FL3ba5l
         8yfolvB1ePI4jhzl861a84LVyd10fy4Um6lmlliDhXHyAznmSekTVCDw9rW6uvUgW3R8
         ycGYajgVaZ+IOx+ylsyHZl9o7Q42rYxFSVD3O9LMsF5bVCEHWVi3tMM3kynOcEKb39VJ
         jL4RbHL1c3N/b/oN/Kbl9ZRQn0jvFyg1Kb78Epjd+TXU+I5ACePhiTKJ67jC8+ZYkbB4
         wxYaK/RqeCl+vUtUOW+zelmAd654FgVhx0sXHUZvC5YLK8elpnJebFzoxgq/ZRZiVdJ+
         Dkeg==
X-Forwarded-Encrypted: i=1; AL+hErHxRzh9yOqLYsOpVT3HvuV757LDWDhtDCxHy03sanYD7OBHeSyzsJtU7cIfcOMcrUeyugOi2lmqrEcOJJE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ubxotVEKYhTpW9bLjzYXTYhEqLofnRWMa2KjZvwMKwBWg0nla
	MFaSWiR7Gzl5dYx4OX/VApGffd4xz/WXd8pz4Zgz+Jj38yB3Sq+7/1OLN14V0SDisdpTcm9C+XY
	VyOIdolBe0tGy
X-Gm-Gg: AZFdTZc3YXpmxde1kxPIgRlt6BAtPg26jXgBZvAzHnYR8377GfRPdTeWXSWdqSgWFzK
	RKWaFAfHOPGgi3ki05lA4Jh6g3t3OFS5y/3BiLdwOc+km8JV+t5tW4QiFmXHc6CdUBBIJar+rJ+
	t2b4ymBvxJ/6KOjwFU6PCAuBtZYB49SoVi0gAuHebuwbmkUHUrDNPtKprMVnNn/97J1AXj4twUa
	OJ8CPifGoG3LPqV66Zhzr4t+cvQRjmwNqFNCtQ853Okg7AKxqh6x4lDInSf3q+Lvc4SKzKeHViW
	QRrJ6dSn03yjnp1JHCoIwR41LP71JulHxwvdE5JprBZKSo9Rk2JGwbwS6FmhwTp6alnsDsMeg3d
	b8n4MAM/V4wzxNNJMf2WXI9Y82Aecgm0oLuWaJBv6Jc/NzbJvarzYXzVpw2tLCDPVQ7qDNyioDG
	1sBTzXbUyGZWUpKCWSyGrwmjWFc1Q+qSxiYG2/opacpUx4XwlTJR2bwGU7kADTcH1l/PXrLQic8
	oFVO6F6sS4t49e/AvMIGgWIlKvYVQahft76s2Xi3WIRyRZwJri1JcbEraVDIqs/v5ismWbVqb9/
	aWER67fjvhScgRU+EU11oPgFe7WFEvk=
X-Received: by 2002:a05:6808:5396:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-57f20740688mr2514489b6e.21.1796401726082;
        Fri, 04 Dec 2026 08:28:46 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f11csm1799336fac.4.2026.12.04.08.28.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:28:45 -0800 (PST)
Message-ID: <55bd0749-28ac-4dc8-8cd1-ccdc954001a7@riscstar.com>
Date: Fri, 4 Dec 2026 10:28:44 -0600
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: Rob Herring <robh@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <20261204131625.GA2353294-robh@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261204131625.GA2353294-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 7:16 AM, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 10:08:06AM -0600, Alex Elder wrote:
>> Define the binding for the clock and reset controller present in the
>> Toshiba TC9564 SoC.
>>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v4: - Reset IDs are now defined in a separate header file
>>      - Clock and reset ID symbols now have a "TC9564_" prefix.
>>      - A missing space in a guard #endif has been added
>>
>>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>>   MAINTAINERS                                   | 15 ++++
>>   include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>>   include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>>   4 files changed, 139 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>>   create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>>
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..0f55d18c61193
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> @@ -0,0 +1,74 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 Clock and Reset Controllers
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Alex Elder <elder@kernel.org>
>> +  - Daniel Thompson <danielt@kernel.org>
>> +
>> +description:
> 
> Paragraphs need '>' modifier to be preserved.

I will add that.

> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Thank you very much.

					-Alex
