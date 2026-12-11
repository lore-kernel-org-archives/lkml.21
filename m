Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987182;
	b=aqr4geMYj+P9zGU9kR5nNS9ykO8OXNGO+HTEFLgId8fJuotY94kVP28pySdiGs3oceE4
	 XWQ6hgtso2Hz0LsKlv9b0oZaxwZObwYSOYGT2BOZcGU3v7w6/8Fsv3U9VZQLvDowSB7In
	 tUeaiFAteRkyA1PbWngfvrFSkcXcWVuqwBNV+sEWhUOFMQgVvPct5qMVOscaeqJ0qAsAa
	 Qv8qP/xrsVUezBNR9cT+T3ChEaezctjiBItyV1HgI5siZmaIx+fOIDxrhX0iShKbpTAZm
	 qxHPYAffzqleJk2SWw1v+hJ1qcdm434WvfakeEWuC3mepHgdpgyWS0Yc2KE8yzeVpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=el5aQafdkrReufnQNmeX4yCPSFuBumq54ayYy1lKD1Y=;
	b=NExJgNxFmLZaOJmisutEcat53BB4nhgFKwJAkDrlRxISzYd/zpZp7Lq5ecILxpEyOWO9
	 xjXblq4ZVj5EIOE7v1ahmZYlSn7/ViZ1KuO4d5bUEkNsBC4ZehCMcMKAAZZcvRiKZqudG
	 2V9apjqVwZYuEXUqot3xMRVA60smHP1W4Rq6oVTmbuB2oM1r6g42lr4NjqgWiU3bC+dgh
	 P1oev+fdEhb1mLLFEZE9RWQTXNZug/Qu/c2tSJ85SsBA1rnbBjk79MHuAis977CX4x0iH
	 w/yyMDLUgj6KSDJe175dnRInYauI8f66J1QYjb5D+XOxa1/1Ka9WDSL+F4IQnUQ6UPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faza1HKn;
	arc=none smtp.remote-ip=74.125.230.196
Received: from mail-qk2-f4.google.com (mail-qk2-f4.google.com [74.125.230.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D180B606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D180B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faza1HKn
Received: by mail-qk2-f4.google.com with SMTP id af79cd13be357-93f38343369so26813285a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987181; x=1797591981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=el5aQafdkrReufnQNmeX4yCPSFuBumq54ayYy1lKD1Y=;
        b=faza1HKnmfSNh/Av9xmPKh++zw5Q8B77Z6lY4xzL3XR5SztATc7omNVbqFrB0zd/id
         vU7vpwJ3SgLN2VKRvEEBfwjVdaEdz4PTvsQBPJl+Dy4v6p1mj42mn8q5o8IVcpN8f52x
         eD5jr6HHmTBg69JxrXT3mJJ/S4sCLidi5jt+j9GSAwV7PsB1TuTtqmXIAl9BB0lV8V7P
         oLqn8tdu9v3Yv7iDtMD6Cnd5A9e11I+jkAVp8gHj1/Gv4cQ9mwq1A6O4qA+dV7VRMMSm
         ec9P88p5IRNAP/g7L54zK0aL1Ymp/FLKdkEZWiPkfBK8RtnHoBygTdTcawkXdWoIdczJ
         6zdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987181; x=1797591981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=el5aQafdkrReufnQNmeX4yCPSFuBumq54ayYy1lKD1Y=;
        b=p4ZrzYTVlEOKhhlYgLUYtHqlEA/s12ULsTnDFv57l36Q/5hevtep8OnBp1g9+eYyQC
         iFDEnR9Kqc8k/3k1u9iWhMAEpZOIdTjR9lVNcNHEHYv+5c7rbEyp5t6CJamvIrF0tez3
         NnLhCzs+YqquXGtby3k0pMixJT823dxNLl2BWzeYjFquEM9+/3iBvPut5F5TkW/dXxSv
         aEoYBBHk9LQjXaXJExHVHnKrjxdRS47DfM7Y6SpzV1qxw7jB5rsigM5G24vYkzSm6J9i
         ao8k5pw3XeSL6vcKA5TOjWJZDO1tVRMdL506JEeiUks/FeW/exKapH+0eHlR0Imau0nJ
         Lyfw==
X-Forwarded-Encrypted: i=1; AL+hErEp0dp4FC1jfFN9uY51YFCpQXxdUB0HrYftdF0qJkgjMqo+XseUce4rstMcDjMdebh5SThbKk3c97Y3aZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zByCOwFFDfoQoZ+JsCGOqbGlguCFrc0m+9oFthZP81dhuTqc6
	+MJAgrBv/YKjHckM0LU+Ew2ZpcAKZVOk4gQzm/N9idcUo+0fP+3khI4t
X-Gm-Gg: AZFdTZd16A39ZPiZMZUDag036rOwh70pe1/0G0n7N5y1iYeUlfLV18bgKAwI2nzagfG
	WbfCvRzFg9nmGta476kNMeP2m2JubDCMdYWhiYGy8lIediCZlShgAFTktsScommdPRFyjK5U8wu
	vQt7AKBCOmSMMSsFUxaR9uUqobPRAiCcmDySlbE8kqYPU265N4vtxKiS+LZrDmmWu+bC2PwckHO
	K60dHDCjgJihiEVnTxhRm7Pi5/KbaiYcqxgPOZDOnAT6NahxC9c6TtsFBosue09IvY98/1f8H5U
	eaBD21XRONLWGvmiJIxhJsQMOuFF003sOsZ20OgKx35hGAumz4Bic5x8UueWGYDhnN6jHw9lJ1K
	tIaZK9zpPfdx6xorzn5CEomS4vj1e3PfKMNc1Kiqxd1WNL3JCsfDVFsgfD6GsZSls/+VCv0OvUw
	QnqkFUDS7KLuA++f0R3qcKKaMjXxUNOmWmql+gkAjjbLQKsz9VE8SmWRdi6zTnnMrOKVt14LiK/
	X51hkY1yW9/TZu123vzZHjZcsjZTnd6sXN9UV2Z0TI2fru8aYat5GjBvYQTb738SfKsvuR+GN9m
	YhiGiiFYELPLClEX16jGCoGepnJRCkJzalcvMyRy3ymnOAKIVh6xYw==
X-Received: by 2002:a05:620a:2585:b0:949:73f3:83d with SMTP id af79cd13be357-94ae6cb4d9bmr297535185a.20.1796987180499;
        Fri, 11 Dec 2026 03:06:20 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f21455sm18375886d6.44.2026.12.11.03.06.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:06:20 -0800 (PST)
Message-ID: <79060c14-cb0e-458f-ae51-e84b8b2e6478@gmail.com>
Date: Fri, 11 Dec 2026 19:06:11 +0800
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
Subject: Re: [PATCH v2 0/5] gpiolib / reset: resolve GPIO specifiers via
 gpiolib
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
 <bzfl2kte6xd2jhxskzqwnfjzclkrarnjngfxilijusxjfba2eq@cve7m3udcghy>
 <fbffb4c3-4980-4c7d-b57b-f9690a6d69fc@gmail.com>
 <mxzhddf4yanh5cmpfrjlcxnegkznozg733zc3b6dkwnyclwlii@gozam4ynbyip>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <mxzhddf4yanh5cmpfrjlcxnegkznozg733zc3b6dkwnyclwlii@gozam4ynbyip>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/26 6:22 PM, Bartosz Golaszewski wrote:
> On Fri, Dec 11, 2026 at 04:15:40PM +0800, Pufan Jin wrote:
>> Sounds good. Moving reference parsing into gpiolib via
>> gpio_device_find_by_reference() also fixes the Sashiko comment about
>> dispatching on the consumer fwnode rather than args->fwnode.
>>
>> For v3, I will rebase onto gpio/for-next, implement
>> gpio_device_find_by_reference(), address the Sashiko findings, and add
>> KUnit tests in drivers/gpio/gpiolib-kunit.c.
>>
>> One quick question before I send v3: should the API also take an
>> unsigned int index parameter, or stay index 0 only? I will also wait a
>> bit in case Dmitry has input on the signature.
>>
> Index for what? For multiple references? I think that while we have no
> users, we can stick with index = 0 and - if needed in the future - add a
> new function called gpio_device_find_by_reference_index() that would add
> this parameter and become wrapped by the existing simpler variant.
>
> Bart
Got it, I will keep it at index = 0 for now.
I will wait a few days for any feedback from Dmitry or others before
sending v3.

Thanks,
Pufan Jin
