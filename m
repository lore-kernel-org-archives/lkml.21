Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315015;
	b=aBErSgtx/eEOOem/vrFZlCrJ1DAO7PIKPxfLKZdUAYk4gzFSzLxv74cjX5Z6VIxpNxkQ
	 Yb9ciwtzYmLCVtOQc6hWJgZcP3NlE4IDfOW2uIm6em5ME9/g92hP6Q9a2rJuJWl6SGLDh
	 vkRVSsVbhSb0UwKpypzrHbegMIjaXUmcYBaALMEEFQSUDtnTTooaOnEkh0MYOZZ8VRBuC
	 f2mJIlk/cXvu4VbdSDGgh8J++uhqfZSPofD1NzTD1aRu8UL8InivGBRE6ClRKYhpC7/Te
	 qHOYGI+V+zhvIzbahXbHpzE8yb5UeWrEvgKhAfxmetEws+BkrbG4wR/ZZ/8+PLp0+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HDQDO6tCgOEoRlAdGE18+XWDvdioITzh2FFKdcV3nFY=;
	b=OXr6FUjfG2HkuJ7vdbyaJstZkHcLorIOKNiTA39vBFglU0DknmoWB1X+JpSogxUr0SZl
	 FOHmXfnuiyDg4LrbpLwvExV3We4sf0wY+valsg82187dgQu0cN47nUIdvIxikAx50tHAn
	 vxH4j6C3LUsOeAE2oiQO4bzLkfLxC/jGrvg7dDdtWEJ0pZkayewt763bn3hWmGVg8CvF4
	 SA4V8kcfJIwcoGlhUxexZ3hTWQJENFHhpdPUf4KTNRHojSVRqXgoo1qFSMisR0QO99d9C
	 CqtRSe8dk2xXHtFhtr/UdtlAy7hytYCbzEKG240ViIqSzzjCcHpEPd9TlWA+ZUmWZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGtYFnBj;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A467606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A467606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGtYFnBj
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95302c86c24so537771385a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315014; x=1798919814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HDQDO6tCgOEoRlAdGE18+XWDvdioITzh2FFKdcV3nFY=;
        b=IGtYFnBj8iGkeBSOck/ch/DW7qLyhv579RrxEKpyEX77rHCxbQ+5iXn4fNbn2suGVL
         Gds1gahcFiaW2R90ZCoYmI55YLi1IbHvj69R9RLpGmcGgC5i0njzhkJB/Bz6OQ8gUiLh
         f7lK7SzTpIyp5HcSPyCmsH8d2xXb/YiBk6/RQ2FxhQ048tpFKjQDRPk0YsbDUXmGT25w
         L6vnqAXNv1/xsGMGrDQ5+WFqZ5DBMWa6dHM+twJDqQTNo1gmZD8SbJFg9Tn/jqDQ5PNU
         23IV+lIVeOpGSTCj+Ecqzmaoqa2RNM4T08YtDOWXBGzr6HgU7ZM+1EQbP3E7jFZF63e+
         Wtbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315014; x=1798919814;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDQDO6tCgOEoRlAdGE18+XWDvdioITzh2FFKdcV3nFY=;
        b=i9mpdN7EUmSoe3FqCSSyVAZr8COv6SGSxkM6RwR7r5MwJstT8EwS++eHi/uKFHqi3L
         qyw6LlekrT49zy3/Wv2IctSl9DTksXyI7MReFMPy7Y78VohQJ/YlmBLARkEhKFUsm+A5
         Ch0oshSSF2QPKCazAQh4m4JEPdzlqLNOHtQzhcz2vRBwnScMS+mM/AHNq35T0SoFrgO+
         s1kqh3AvG4bEA+fEZ762nSWodrdJuteRG2TlTeumvUSfKbPjbZawoccArbk4y1kb2TaM
         MtnnmpDlqftS1UZR7XetmXRld+q8Pp9xQ5DvzB78xV8d02yBYOHOsDsc8lA9k9hL/84J
         FrZQ==
X-Forwarded-Encrypted: i=1; AL+hErFC6D6QPWp6aOtB1+pFhUQzxG8m277qMxl3CRAoq1tK3aucsVxLOec4PZq6GI81Z/zchg+IEm+E5qUnjdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHScyY+7vD/afdQeTI0cCMGM0LdO/HIljwJJakLG5VWQiLHMEIe
	4ZVFntWhfPSOUxG9UnzML/0tXnJHY68ALanbR6KI7fmiN8HXH8Xsf+Qs
X-Gm-Gg: AZFdTZeoMAQsirfo5B6/XiPGWmwUWPcFBWfFcgeJPbSPeuPd3YYawrqpoh70tWQqnJs
	5DqIVpK/FZpsmqFTJBmHRltaxB4T05Fh2s2KhtyckhWQmN5jHyQXGXUaKJYpemEbQr871m0TrPo
	6PH0HSxUQZyjyxZjv2sI9WC1E9Hefjjre2b4ygzVS1fQEED7BR2RtYbpKNFiWINDolieAdzqF/s
	ntp/+cJ7w+/jZWwgFBGQQL7pMxMRrL/Sd6Qcgo4DbFwvmi/uu+pT6H/xM2BA3ADI1cP3eW7UzWR
	6oBIyhk7XSxPqwqdQsoFkEoG6a4nr9kkXA3UsF28FYZ1E0CJRNEQ31rhXNt/OkSdm0X1rn08MoC
	H5eCVLbRtEX8m/XJxtTuqZRJkUDnk754B2cEfR9sBH917s2oIoI0t47JMPZ9IRoNgdmPDhbhwLo
	nNSQNr8PDMb4mlMTucyjVCrbdNaZ4AdsTUSvOyQEz7k8bLXe4OdXHLIgywbBkwREeywj6DcJcrh
	Dp41KY/sCSqEC3oEWyw3OcA9GvLyNUZb9lZYD8aC+TBBb3LHWWD9zQMSq4PQ2x0yc7qG0CnXB6N
	FWDPsq5MnhZnCpY9HktDii2FtLfHhTxsq+S4QUb3eCcvlOpHFFjJUaxzSXcBEDDKV2E+XBa1dT2
	KJIv8ROQU2iKzx6AkOipt6Avy1QJvCTKyc/HB+8BmKoRI13poiHV33dqRq17JIY3Bfg==
X-Received: by 2002:a05:620a:4004:b0:949:727a:44e8 with SMTP id af79cd13be357-9562c5d1e59mr2936055785a.35.1798315014357;
        Sat, 26 Dec 2026 11:56:54 -0800 (PST)
Received: from ehlo.thunderbird.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1729897985a.14.2026.12.26.11.56.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 11:56:53 -0800 (PST)
Date: Sat, 26 Dec 2026 11:56:53 -0800
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Aryan Sinha <sinha.aryan03@gmail.com>, jikos@kernel.org, bentiss@kernel.org
CC: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hid-msi: Use str_true_false() helper
User-Agent: Thunderbird for Android
In-Reply-To: <20261226172347.4747-1-sinha.aryan03@gmail.com>
References: <20261012154537.42113-1-sinha.aryan03@gmail.com> <20261226172347.4747-1-sinha.aryan03@gmail.com>
Message-ID: <C4A4BA76-6EA5-43FC-9CAC-621FB8B3AA9B@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 26, 2026 9:23:27 AM PST, Aryan Sinha <sinha=2Earyan03@gmail=2Ec=
om> wrote:
>Hi Derek, Jiri, Benjamin,
>
>Gentle ping on this small cleanup=2E By mistake I had sent the same patch=
 again
>on 16th October, please ignore that one and check this one only=2E
>
>It is still applying fine on next-20261221=2E Derek, I saw your v5 series=
 is
>also changing this file, so if you want I can rebase it on top of that on=
ce
>it is merged=2E

Hi Aryan,

I'll be submitting a v6, shooting for Monday=2E Once that is up on LKML fe=
el free to rebase on top of that=2E

Thanks,
Derek

>Thanks,
>Aryan

