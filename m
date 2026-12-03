Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315346;
	b=GEr/2iSvbGeIUP8Z4+9gHMzFqdJl2mu0Ihov6BORzCwr0jujkH6S/7KrxeWbG7xFR5OR
	 JaXBnj16HXiE9bn6FxtzZ5d5uk3J8L1a5PgQ6p/8yI1As84tN77KVEgrvzYLJ1QzovBnq
	 V8eoTaCDlEbgjiJZEkbD1lt/o+5smCER5uhyEOATNN6kLbtKcah54iyP0UDzez6DmjKsF
	 GRN+CoNui1tQEYWAkyW2ukh89RJQqMjNGjszl1kC1qYEmBEbzOcU0jYm29ZM2Oi7ai7Ar
	 9i4ASYEj62G33j1mdnxybXrQeFdWVzpg+IZ6kuNtoHq+v1f9+jaXQiB2z2xIeaSS/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
	b=UF4ClgA+8yXppCW/QI3FdyGlTmnnZRFJNqkI6XzqUKaWwn9cYaQCCaPMW5plGc1Y4hM/
	 4e94W5qkxJGNwtmj5svYTw424HuUnVpL/PxFzmgJeI5NE3vNlvpE/6G2cezmjqpqWnc1A
	 dfl0y9IlgMUlzRGvHSxIBlNZ/yMIwp42u6IUoKUL7DCxbaOSQCE6XiBhPttaXXINHwWZf
	 5IRi/Xki/zLDoSoeIoVqlE6mrSLD/l7tPkm60rfZLFhIxvqjXDzU3HyiZivwjGlBvxYNC
	 M8i28lMD7uD+3t1TXp6KxIm2FU9ntaPWv9goZ1WXfJuYvlM4OYA7bw4fh/MhV1rsMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B73606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B73606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=d8cu7FkY
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4a76f63b243so906577fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315345; x=1796920145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=d8cu7FkYF2biEOxsKnhvYf6RGBPXqnFI49KlT9aYUjFUnsBIOwaWm7IBDK6Rim7msz
         M3gYcmbfyYVhDRxyslC7gl+qUs6W/DGehb4+sdIBF5QKV+kq2nDn4WSXWV0kb+iJDbtU
         dIzWCiNfK+gyTKWNpfpqPIqytvP78cALMgk6xapp7lp0Jfs/ru0K6BONaGlPCGysFvyo
         0ASTh+zfcL8d6DFNhWojpKPqV8VelSoobci1ErZ7VJEJsCK8iNLnqpRsKdFUIj4/6D8a
         ddABxl3Q3hUZ8q7uPs/ySbutEWbdZVt/E/cxtKSrxDlRJhSOHx3zhHeBkkDZiw6wLA9Z
         vhCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315345; x=1796920145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csDRKAdrICA6xVSexhjZ2he92qPw4KlPlOisGKiyhkA=;
        b=IWcMTMkpvrqdfy69YoQ4JS7WWqw3r9TNJqTfpeiHgNxKH7gJggVYgEfabQP8+mUlhb
         M7Wfi8DMzO+VvisEW0LO3mJj02Z5T5rj2XF/kilN3x/+wcS+1JmMGEBM1DDzjS1/0bgo
         GR4kN2abUHFT8mg9b+Jx1d7Tx6FGrydDkx2oNwYP1V+t0rUQBCUqN3fESh0/evuA2/CR
         di2QPiYODEEpqoblbUt/o4CMLo0v/L2vt66eS3aZlzQEZSt97ZOWVMY8JWAdrKBBveFU
         RnEKBy3B+6SaMwm7oGX/Po3qKHZF0RCMZOfpMcF2xtLhaGPI4HD4aogrWv1VwzGQoPlK
         jvsg==
X-Forwarded-Encrypted: i=1; AL+hErGdT5aZv5gDYOaWrqwPO8gS9t03Tru5fPuwNWg5kSeCvgepq36rhE4t3NYmLRlfLgIl/Fx3sWikJi/7gmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qaakiTbnX9g6/k86hZ2VmJ43sByRno6Lyy3s/PCLtg7fA1yZ6
	UFd8dhvz0jP0eptM8SfIQPx6EK0QbblxtqPsKVdcS/aMo8+bySmHDXDccruULoku8Oc=
X-Gm-Gg: AZFdTZdE/KCqWgSOW1nrWWGGN9jGmWFg8qVpJyXFJeyeQuLuJfbCuCxxIbSg2mGSt1F
	o0tNcM5jbG+VKbH47/awPSRc8/0zsjJFyTEl4Gt6DOB67Hz+IJu9K4vj/XeNQVeH39WsN1z5opP
	9g2pyTb9dcTFIhB3ehgU9N3sTnmQfVqBHFgE47+Y2td4TbTooK/aPgAs2AjcqHa8zsaZGHpj5+u
	+1cG+C8yQx/3M4EBdFvI71KHF/oqc+n+j7IVm7u6dm8crNcu1mfn7aoErsU15IIe1XtGuWQLgU4
	b9NEkFl9cyQm8F7KFzsDC9sVJa+Dqpj1CeDD8L4ru3wCrzbaqP8vnbs3xtE+aE3PWYZ0hngmRQM
	B3etrUAxgD8NNriVghnchRjGkNrQremYm06uRPIdyKS5Pepq5OXPiMVajel/UbvIHzmrXNqdBrZ
	2tqizTqJZ0e+6QVX9OuzXraP/Xh4XfP8JXkBoVaCSEnaMuYDPxt+oT76ooYKl/zFfF5HUBDsSCe
	j32/ZWsTWl+NaH79zjBJGhbDG9ujEfmy9dqmGStOnB/2tv4bXh1VAgZeiVMfLl9HNz+r2arVpug
	5aRtu7Z2LWP1PXjd5/9vl4xf8afSQGA=
X-Received: by 2002:a05:6820:1343:b0:716:ab86:59f6 with SMTP id 006d021491bc7-71bdf4ea39cmr1448070eaf.8.1796315345391;
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:05 -0800 (PST)
Message-ID: <2bb88b93-c4a7-40d4-8ea8-6b15b3875033@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:03 -0600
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
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
 <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631451873.3767986.6611381674974548207.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:15 AM, Jerome Brunet wrote:
>> In response to patch 3 in that series, you asked:
>>
>>     Could you explain why clock PCIe and I2C that where critical
>>     in the previous version have been left out ? they are not critical
>>     anymore ?
> That question was about clocks. I honestly have no idea what a critical
> reset might be. I can only tell that providing an ID just to error out
> on it is odd.
> 
>> I explained (as I did above) that I omitted unused clocks, but agreed
>> to add these back again based on your comment.
>>
> The ID I commented on above is not a clock

OK.  So certainly on the resets, I will simply not
define the PCIE and I2C reset IDs, which means they
cannot ever get asserted.

On the clocks, I think I'd like to omit their definition
as well, rather than mark them CLK_IS_CRITICAL.  But
you suggested indicating they were critical might be
better.

Either way is fine with me, but omitting them ends up
being simpler.  Which do you prefer?

					-Alex
