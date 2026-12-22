Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941804;
	b=MH+UcL+DTv9zK/kw7avf23/vm+sL+52PYS1Q9uqs73Q/57wYrS2kE0om8vSL+8nfjBYw
	 ZgawYjZbuzm2Wpu4BhKGq0wbYpy9zGZy3z8qpW49t90keJ3115Su5m4zdONrHC7URxvrk
	 NAQm+vFAXl/MlTGijeGjIzSHa87p24L2YaNIq8+pPQsd5WQYs8K8KIGXChSLSmUS5yGYj
	 fI3R/ILD95YxM4cYDPx4wboh/d7vsS1tdAp1a9F+3V9jbMbMV6W4rfGEryssSnFZv5e3C
	 YZXYTJKKwPFY83ttusAPcaM6tncnpzJ/3jxOTyhAHWUZ7N6vh+98D9fNMnrVU8CiHGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=75vrJFie5c7aphNF0UUIm8r6Rtq7mrFA6g+4Ccpjus0=;
	b=CbJMpjLsfQZicKX6UkEzgiQsUQo1QuKJfChj+H46lCJQ1mXGZTD0X/V0FuUdaoICkKB8
	 mm7V6oZWB4UBRgVPvJhA8+zpAzkVdVtsaNjSms9FdQT2rjEsvWUJP+LkH1Lnr44nZnROI
	 edt+U1zvzL0UbrkkkYYRMRSvNqBdQl1EYQfCEI6df8IaRZWWXDTvK+91mRPkREfgWV2ap
	 k8+sRNV/axkWKjRMQliLAL8yv07gqxFlNkjm05Y4yPwDmcih1e/IvQ0NA9xAzUNv9Dvau
	 QjoAurjj5CBnHxaaVzQLjKNMy7sKkVqvEKgybv9gdjTOZJ6zVKzYODWo+ql9wrsRnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nU4ROv2l;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81714606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81714606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nU4ROv2l
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4550605e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941803; x=1798546603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75vrJFie5c7aphNF0UUIm8r6Rtq7mrFA6g+4Ccpjus0=;
        b=nU4ROv2ltaXdNJxYy2wlg8yhO8WSGTh6muxlYR1fai/FYONeNN3WKT+o9oOpZotaH6
         nWgVCcOEZGIDoVtjurDqT2yCre1ACzFioA28whiO0yRoFDlk/8EYyFOQqvD69ZjBhgI/
         mQBCXiGxK6gJDccbEbr6PGbke504mig8qN5pjQeiqQxYJ7Y3iYOGF3BXqVz8fIvOpLGu
         +ol06XuFDBg+s6E8xFXkYcpGk+sMJkCmi6NJDHptKCe8qbz1dssX68gQQqmfRjL8nqkU
         RVlpNi8aKia5dbJin2aqDw+3vmC4ldRI+ZhUGuWjZoJDdJnHsMOMIYbljfFnZsyH5008
         bAbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941803; x=1798546603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75vrJFie5c7aphNF0UUIm8r6Rtq7mrFA6g+4Ccpjus0=;
        b=q39DsdyGEm/YLQIIAEhr9CxYKEe6rpX+SdXSvVaJXTFPMdJmNl5t0Q1pkcyteuIeWL
         Ig+/hqDnH52nR8tSelD6tbk1Gt9j5819uykcGfxu3dQ0nV05noDaymbGLkqP5IUdamKg
         zhnK5lBlN6HT0jOoTds4r2fuSptr87/b8Kgoq+sF5LJKHB0X5TJxB4dARduA/eg8FboY
         OQsF+5i4KtCsMVIrIt/TfhzSgnjyYTdBg3M9V5BhrExxYTwIF21B+Qv4yMsQZmJZCi+t
         HM393A60SDejWa6xzgMqUVt9hIB4rjw96vtA13VqQn0EHInt3WNZJJyep+tfD/RL89ii
         Sg3g==
X-Forwarded-Encrypted: i=1; AL+hErHIBh5fQmQOLyDmW52Cs43rFy1B5a2zz72DBlFIeuKNXlPzReZ3RlJW7iRK0NWhkmiU865fnYvQFZQ52l8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnzH3xkNg4GvkqQfzULUUKIxAPs87kO2zmy5M9zYBg3I5HhMHv
	KsOKZ3pAb56xN1Yh7B8DHT8l7/xzUKoTptZc6y9jnHcQQRgfirb+Frcm
X-Gm-Gg: AZFdTZfXdVM++CyyOvAansxscQKBD36ImCDmch3Z/DdJTQoHpB23Jok6qr2OVOJDfJR
	KD7IS40+RMqBfg1M9i1y+DY+ZhTRJbuKQiKhDdMN7uDjEqA6c6qBCdLu9X8mrMHwgs0FWxWPipQ
	ExUpOZbgNuTiet12JtqGwyNMqa+maBAS4jFKxZFKt1NuVcMSZJqbo6J/l0sv4S2FlMr8zHTnJ94
	Pu+kK6U+IXbT40SaqK0KCezotURTELwBNBOA/w202oCgTrl3qeHeJK3/qfYy1fKbl8IoHje/CGo
	TzaM/2SIlxICQjg4dAsZ8X2Y/TAR4jaJ4kf8EI7d4ft+SZlN0ZBGn2K+I5e/RNRynK3hbtmCXT1
	j7z/lrtR8ewZl4E5d/6R6Yy+mpmP7KiW2RJ0kjU+Ka4c82OCnFEJ6GOAFmvqSAlFipVRNlBZsNq
	oc0f6+4eNt3ASOyTsyF5nYujDMyMXzd5CJgwILP4D4hw5KMH+OXWBxtVe4S/SLFiAU2Z8COCnUd
	DYsyJ9BjSypFAk0GJFLbT5BDARYfX2MjCF4jKZ6gjHqQdopp7xOUe4ZTEdqsnme00OxK2DL59ne
	WhR5EhC6rkXJIJsIFRXqZkbkVdLoHXdwt+7h3P05rgqJjoaMoFrPEi9vOBo=
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr38942255e9.30.1797941802736;
        Tue, 22 Dec 2026 04:16:42 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm256628815e9.4.2026.12.22.04.16.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:16:42 -0800 (PST)
Message-ID: <553eb2a3-5230-4b61-bfb3-175e6d2b3209@gmail.com>
Date: Tue, 22 Dec 2026 14:16:40 +0200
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
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
To: Ping-Ke Shih <pkshih@realtek.com>, Andreas Kemnade <andreas@kemnade.info>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "hns@goldelico.com" <hns@goldelico.com>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
 <86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
 <20261214223048.73385bef@kemnade.info>
 <8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
 <20261215094438.5e24f6f9@kemnade.info>
 <ce3f126c631347ac8d9e2e29c4b5fea5@realtek.com>
 <20261221114858.615b981b@kemnade.info>
 <4ec9b2efcf824ed5bc4c86813ba0f462@realtek.com>
Content-Language: en-US
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
In-Reply-To: <4ec9b2efcf824ed5bc4c86813ba0f462@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22/12/2026 03:26, Ping-Ke Shih wrote:
> Andreas Kemnade <andreas@kemnade.info> wrote:
>> On Wed, 16 Dec 2026 01:24:37 +0000
>> Ping-Ke Shih <pkshih@realtek.com> wrote:
>>
>>> Andreas Kemnade <andreas@kemnade.info> wrote:
>>>> On Tue, 15 Dec 2026 00:43:39 +0200
>>>> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>>>>
>>>>> On 14/12/2026 23:30, Andreas Kemnade wrote:
>>>>>> On Mon, 14 Dec 2026 20:06:51 +0200
>>>>>> Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
>>>>>>
>>>>>>> On 14/12/2026 18:04, Andreas Kemnade wrote:
>>>>>>>> Most of the code can be reused to support SDIO cards with the same
>>>>>>>> chip but having s in the end to indicate SDIO instead of u for USB.
>>>>>>>> There are several SDIO chips which are only supported by out-of-tree
>>>>>>>> drivers. This driver seems to be the most promising place to add them.
>>>>>>>>
>>>>>>>> As an information source was
>>>>>>>> https://github.com/jwrdegoede/rtl8189ES_linux.git
>>>>>>>> used. Testing was done with the Kobo Clara HD. containing
>>>>>>>> a 8189F. In the the above-mentioned driver it is treated as equal
>>>>>>>> to the 8188F. Tested was association with a WPA3 accesspoint and an
>>>>>>>> unencrypted access point, iperf in both directions, system upgrade,
>>>>>>>> pings with differnt payloads.
>>>>>>>>
>>>>>>>> A RTL8188EU stick was used for regression testing, Performance
>>>>>>>> was comparable.
>>>>>>>>
>>>>>>>> Regarding firmware: On the Kobo Clara HD the linux-firmware file
>>>>>>>> rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
>>>>>>>> on USB vs SDIO variants was found in the above-mentioned source.
>>>>>>>>
>>>>>>>> Development process:
>>>>>>>> Initial implementation was done using ChatGPT under the author's
>>>>>>>> supervision, pointing it to the above-mentioned driver, the commits
>>>>>>>> reviewed, After that some manual bugfixing and rework was done. Final
>>>>>>>> commit messages were written without such assistance.
>>>>>>>>
>>>>>>>> This is RFC, before any further cleanup I would like to know whether I
>>>>>>>> am on the right track and SDIO is generally accepted in this driver.
>>>>>>>
>>>>>>> rtw88 is a better driver and RTL8188F is pretty similar to other chips
>>>>>>> it already supports (RTL8703B, RTL8723B).
>>>>>>>
>>>>>> I had my head into 8188f.c, so I am practically producing derived work
>>>>>> of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
>>>>>> requiring that for new files there?
>>>>>
>>>>> I don't remember, but all the files contributed by community members
>>>>> have the same dual license as the other files.
>>>>>
>>>> The point is, BSD allows binary-only redistribution, so if I take GPL
>>>> code from the rtl8xxxu driver and put it under Dual BSD/GPL and then
>>>> someone to reuse it under BSD-only License and then only binaries get
>>>> redistributed.
>>>> So then we have the a GPL violation.
>>>> The only clean way out would be to have permission from all major
>>>> copyright holders in that rtl8xxxu driver.
>>>> Even the above-mentioned driver which is a deriviate of the vendor
>>>> driver, is GPL v2.
>>>
>>> I think we can mark new files to rtw88 as BSD/GPL dual license. This is
>>> the policy Realtek wants.
>>>
>> You do not address my legal concerns.
>>
>> I for myself do not object against BSD/GPL dual license. But I cannot say
>> so regarding the rights of others involved. In my understanding everyone
>> whose code ends into the final patch must agree or have compatible licenses.
> 
> I'm not a lawyer to clarify your concern. 
> 
>>
>> In this case it might be just code from Realtek involved, so it might be
>> a simple issue.
> 
> This is my point that rtl8xxxu also comes from Realtek, so I think applying
> to BSD/GPL policy is fine. 

Andreas, you should not be taking anything from rtl8xxxu anyway. Don't clone
a clone, etc. Use the driver from Realtek. There is an archive here labelled
"Original driver":

https://github.com/libc0607/rtl8189fs-20230207#resources
