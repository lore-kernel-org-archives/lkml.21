Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592730;
	b=Lt/XtS2fitNMSV1amHg1Xdtp9I5bEG1OdD+XM2T2vZAKzxSjkmgAyKYaNw6Y2H3yUhQ3
	 WgJJZE7l6qsDkTGmRZalYKl8T7cV2j8oa1dKmLF8rwEDPEV2GG+0W029dpC7JR4NW6oYx
	 k7PMrEnma4ZMdCPUYj4heSkeMfWz7oMRzei/QwfVQER/vhlji+570zn7rjN9DMZj5mTrd
	 Hw5rWR7u5N7zb+2IbGSa+2QlaSQyfzpppS15CrddtJ8SepNKv0COjhlTgujk3+GsX6G93
	 DT1bJHnC1up3eZItJRqfQ6syew/tjwDzwfcnR4QVUNPp4QF2qygA0l4MrPbqncSPTmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
	b=qSHzkFpi1K8ItgAb5Kq1BYchNfrQowbWETbU3T0sXgzC4uKSP7PX4u5kz/fjZxwDmiVM
	 H1b/lkN1tohXS9gSM3PNIk4zU3vNUGRP68LOeFIl+4QWZoTtNjMjnn+dCEsx16UGjfo/o
	 eGkGwPw5D1PS9UC+ufc+sRCvunqjWIO6QbX+OUdxZuBoCralBaeypQrbzQci5wPz80o3v
	 Z0KOSj4bhvxHqtt6axkLvTmVb0dCq1Efxi/bAQJhzVNlt/GL5VEeOGRCQMlJSeGMvzJ9b
	 HRE28poAHi0WSZLdFm6AKwFNLxC2jiGpPLK59kCFmU9sfHUctNqZO7Ys3EaPpBIba+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dby/Ge80";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5752D606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5752D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dby/Ge80
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1a4443407so9554945ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592730; x=1798197530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
        b=dby/Ge80Qx+YUdro2IFUZob4SA7lEM6Er7lsUiTkaKrHx3H2uIcfh0QsA8+axZhRGm
         W4QIUZXn2DD4mLRU7b1wIUJT0wfHGoFp6nBm4GTUzKmhJ+sTnOzZB4kny8og/uMf3jHO
         9eouMq0jrXkBC99z08wc9jU4c/Zu2maHSmygW5nezWTHo8Y6VUOCkYgMDEs1PyNK98AJ
         QYQBf0g/9XggBsodEWUPWNwnH/AQAIFongZnbWUyVfjMdCiw3OTYovDmm/Mafh9ziVgk
         kXY1kt7zPgsbQzSghkIdDMRACEz9wPGaeOGqfTa2iaOpOlbcmTlAmPoQiEQzVFCQZavR
         MW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592730; x=1798197530;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MetGgRKL/MsSTBB1tSIs/UbdZgAAcJJQzSma7+qgCg=;
        b=aqsFJ64mxcWGU1crz141ZUPqMGZ94RJQD+hsxliDriq/HjAseIL1k0h69F1MNXr7CR
         tpgPoPwssmlghwwBIasyePcY6QYbYxEwptugI1RoE8HNfSizWPDev+pv/L9SE080WLA1
         yBlG1hFJI5IB5gktbL7wHVsler+5KxqSFJ/ZSNQ3808LRsNhEDWfrjrdhMGsJXQLU/g+
         f+FrE3f28psJlVDYSRVoFxBOXpkYk7ANHdb9Zt5IVxMhBNIxsyTnXtk9Y90GyZZ/qBNi
         T8kbx3VgPt8KLYd47KaTLUVTLooc+gHXApPvuXGwvd9BMTr3CJNEVm3kJ3ucYv3xXmph
         gGxQ==
X-Forwarded-Encrypted: i=1; AL+hErGMMAI7Szbs4YFW9czX10u4aSeR+syg9j8saY+K0P4OrYsZE5AQMkHHzUbtkHI1/caLLE76iaiStVpxfoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBRZs6akXe15cYrD2ffiEw91LnKZw2Hv/bC7Z35VHYsYJ37esR
	P/TEa39nFT5WB8gtAUpbUAiiG3ln/6dDINNn4UeHJ6MX27EWjno06lDM
X-Gm-Gg: AZFdTZdlbDT1YzBadSOyERhLf2PgIhmEQyyc3gXdvRCQeWT3f23Eom5ae7m/zoH7fXc
	bnX94Lu0+CS9XaQL1npSoEv4ZuICnfJdt79e4GRTbwQeYPKMJPJQe5xIfWOA1IJOREZhoyXgV4w
	11wV3PWqqqpckuArWxvpYYNFCc1MI0SQ/dLy+SAe1cBCAiFiXDpx6h30SqtdEsuBzzAlyhm3SSX
	y1c6dOaXAWqG+XSNIuqYzPN3SWxBFMdVpL88jLFCUcK9uKAGElpQJ6McCsvai7QDFwB4XJ4Xztr
	0mOCatqvucIhaUVl416tY2WGKaDP41LZYCLyMQQ8iZ47x002KeIqyJOqPBiPS0w3xm56aLBRuUT
	5zPBD972mlR8VtR0gqfVcMvhS0AI5Qm8WZDOiO42q+eO7gtOjouNpkVKZdb96WIPoOmQZLT8BSD
	EtSmDiBHV+R5ASOuDGgmTBEg/kLui57io4ST7hPeXpZTcZYw3mK6mhSsEu2Yr4lssx3I8ZjjDat
	KUQcrT0Q5w6f3071KVgLku0EfHGztWa8YNNofXSJspQBQJYpnutVdwgzmc/jh12dnJjeWGigRXD
	tw4urwdGNZ10JZeaFmLDwRjOgHJj9r8hcseoYmy86WXxFk0e+Xz+ntKUM27qoGvLGCnFCi/H1A=
	=
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f5488823c7mr44050305ad.5.1797592729573;
        Fri, 18 Dec 2026 03:18:49 -0800 (PST)
Received: from [192.168.1.9] ([106.200.31.113])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e395fsm98820685ad.3.2026.12.18.03.18.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:18:48 -0800 (PST)
Message-ID: <be8d1e71-bdd1-4051-b780-3ba096d7ecac@gmail.com>
Date: Fri, 18 Dec 2026 16:48:37 +0530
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
Subject: Re: [PATCH v5] dt-bindings: pwm: st,sti-pwm: convert to DT schema
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pwm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com>
 <anmK4os44Uz27oR9@monoceros> <anmSBVnH82AE1b2Z@monoceros>
 <20260810110316.GT2869284@google.com>
Content-Language: en-US
From: Charan Pedumuru <charan.pedumuru@gmail.com>
In-Reply-To: <20260810110316.GT2869284@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 10-08-2026 16:33, Lee Jones wrote:
> On Mon, 10 Aug 2026, Uwe Kleine-König wrote:
> 
>> Hello,
>>
>> On Mon, Aug 10, 2026 at 10:32:52AM +0200, Uwe Kleine-König wrote:
>>>> Changes in v3:
>>>> [...]
>>>> - Change maintainer to "Lee Jones <lee.jones@linaro.org>".
>>>
>>> I wonder if Lee has a comment about that. In v2 the maintainer was
>>>
>>> 	Ajit Pal Singh <ajitpal.singh@st.com>
>>>
>>> and I don't see Lee agree to be named maintainer. The only rationale I
>>> can find was
>>>
>>> 	Also the maintainer email doesn't exist now. I will change that
>>> 	too with other maintainer.
>>>
>>> in
>>> https://lore.kernel.org/all/9379bfdb-9a9c-4fea-924c-6c1dc8e997c1@gmail.com/
>>> . At some point in the past lee.jones@linaro.org didn't exist either. I
>>> added that address to the list of recipents to test.
>>
>> FTR: I got a Delivery Status Notification:
>>
>> 	Final-Recipient: rfc822; lee.jones@linaro.org
>> 	Action: failed
>> 	Status: 5.1.3
>> 	Diagnostic-Code: smtp; The email account that you tried to reach does not exist. Please try double-checking the recipient's email address for typos or unnecessary spaces. For more information, go to https://support.google.com/mail/?p=NoSuchUser
>>
>> I marked the patch as "Changes requested" in patchwork accordingly.
> 
> Right, and I don't have much to do with this driver anymore.
> 
> If you have to put one, put the PWM maintainer(s).

Sure then I will put Uwe Kleine as Maintainer. Thanks

> 

-- 
Best Regards,
Charan.

