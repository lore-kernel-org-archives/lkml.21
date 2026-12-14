Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262251;
	b=Eif0cFJJp31EXKNjjSSSlzEeOmF5sjfaRdU3bpcVagO66/92a396iEX2n2IY1TpP19g7
	 LdOzCbBlkx5LOG/720AV/ZHEGk+r98xxiFLKUCpd514rzAQrI9bMeR/AHy4Zz4FBRnwcJ
	 j3fT1A4qv+KzcTsCzsrccU8xozgFf3iPZIPd0ItuTNxWjotlVynnKn2YMWK5vJOMhoDHz
	 FwSm/VR84nnAfkEbbSonrEAA8Ji37SFzBbHodDfIspg/J0F9zU3ZHhvqkG3u9nxrI2EBz
	 G3QzCMI4rG2mBmvExl2TWcoqAoJD+htv8Uf/1R9hHhapYD65fpLPXD1OznMw9ce9OGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r7PIx8vXwFrtvD4ykRk/eri1zTs1ozVYtHqLM7SToI4=;
	b=kDnPo44eHvwfI6lLIWmF5y3gC6AQYxWjkqtaj2cGuKBG5ysMHedgJ68ZM2OPzaz1paOD
	 Lcvf1MAAl9jyMiiRqW97pX6crP9w0tn5U6xGhoFsSYkqQD/yzs0a/4Bo62Yn5ePDK3Txy
	 eKA5ZlwrXaqsF5TT6zkVAbzo2AfrjFez7ji76uoupxDLMWh0hb4ELR9y9gvFcCz2V63fV
	 0171diDiK5GpYnjB+kCaVrcZIXXLwTo2xsmFWzrCz2EkAzESdvw7r/7SCR/5z6ohHiMPZ
	 IrvZIucnntapGAoj5ZKkvOuMI8kTFQuupj31tfOSMgF8CnTfGxRHK6LmNJgirARc8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH7L53oV;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D78F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D78F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH7L53oV
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1664898a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262250; x=1797867050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7PIx8vXwFrtvD4ykRk/eri1zTs1ozVYtHqLM7SToI4=;
        b=wH7L53oVeVgRWEhf+nYNS+RqtPNmUKa8f+SGurrb0UmNFflNDz1SWI2wZkmYpfWDTr
         hdKa6Rg+cOWyytzz34dp2Bboy6wPQupvp9Exfa48dIBoIxZxCszf4l5Gup7QGiSYF8tx
         F6+GMBAxayXlsrKH7JVhXDVKbjG0rW4nWkjVb9OiWE75qRE9af6HRkDNIJT0M3qXwMbg
         0XZOP8vgJh2sRrAl15j/D/G4SZmz6P9EG+KTQsE8Kgh3AD95BODYD85sen0Wg+xmxc6I
         L7Yd9fJUINfJKv+z7a4amoO+3R0gQN8LazXwUvCLEiqnJe4mfYZhyrE7nGaKCDBo6lLD
         ESYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262250; x=1797867050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7PIx8vXwFrtvD4ykRk/eri1zTs1ozVYtHqLM7SToI4=;
        b=PJPc/zxAslspvrKf/F+4cC4NTOYkOhdebjlELsPdOX0dAuZh4wb4F7HayQCrFCIuGM
         YTm0ScEitIfH8c+rHnZwFdcAhfdMAQjyIJpV1ye5gGAcDMYEngzPFxrOudmfEnUXTrNG
         UgQej/PT0bicVjfHjh4S5gwEPUIEN4+4JqXbNVvBpbwGfv9cOf2oKoSARgpZbqnZB10Q
         lzgWDTDb1MA1LPfxrxrv4m4BvoJ3VJFIeFSmDg/VJED2bqNfjkvR6mnSe1kPOymnrhdp
         o5P38DC/UJJWKB39pvMbCwyf+5Y9D/7U00LkgsBjnKwC386QB3z0mYba8o31sGDlSDGw
         S6Dw==
X-Forwarded-Encrypted: i=1; AL+hErHISqGP38cDpJ63XVDs9fcR44J/LW9bKJ1bsruGAy8yxNz/agIxkuzPJJ5+Xide8eXM1cYU6XL5o0u51ZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc8UXn2egEbUBEA9yArgbDcDPuoT2HeG5/nr9kp94dTbxmdt65
	2SBrhMjCPdc1s+d7SS4AvjwbC9fKb/zgiUfU5foym7huMvhOaqyBLGE=
X-Gm-Gg: AZFdTZeFhc/FCW4p6r3cf2bi4fVl0dJ6XKUiXOiMzvGY4BcGfUj4aVvGMQi8fLQKKeR
	T8l3rDwy9gBeciwKmzW0WxhimWg17n1jJdKEfMxijSh8xiKILBX1ECW/CJqKq5+YXC2j/HUoV0B
	9+w29a5LMyuhrgwWPqQuQu5RGTrxZUdYVRvCimGbv05aeFRaCJfbjX0b9/b/884+wKMMKYUXlQ7
	oM6NJ7qJ8imq3LqFocDfC0ZMtotkgvKrd1BKhspdpQUOdjoQtp3IdRmTPVWSrg/oQVG1E6d1d6t
	eww4rHbYVWwunpEwsT3pqWVSOJSFRDhJ9RFXkIUyTd2dMpMJLMYaHnc2CSxMz49NrU8OrpTRmZR
	doOlLDTTFRRp1aDw4FgNU1Yi69bkallF68ushUELBzhLbE9dCGti2l1LT8Bnb5kDfdeEAgAm8T/
	JDdAzYRkVe0agWqX5HQh2HqkBxPwpeKK03g6qMuiZ9pUI0Sv5V+z9z2xZwFvbXT0VRWC8YfF2KJ
	f0J9hgGRlIN23vbkxf02A6D7plFtIrxczbktk3emgVupl9ruq3BJSWLFPlQK3fTAa0qPst1mdH9
	dtXxoHCegVRCyQc0v/h4j+aeAB2NTOPnk9Hx2dqb0QmFAX65S3b/NhAPJo2XG4aTQ2jKx22hKw=
	=
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr4740046a91.27.1797262250351;
        Mon, 14 Dec 2026 07:30:50 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b575bc7sm437324a91.7.2026.12.14.07.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:30:49 -0800 (PST)
Message-ID: <d689a0be-d18d-438a-b67c-c7093a25bfff@gmail.com>
Date: Mon, 14 Dec 2026 21:00:46 +0530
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
Subject: Re: [PATCH v7] iio: chemical: ccs811: Make sampling frequency
 configurable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org
References: <20261214113251.15956-1-nikhilgtr@gmail.com>
 <ax_Y-ab6ei0-GvbJ@ashevche-desk.local>
 <6adbcb1a-e014-4324-95bd-2ce2957acfa9@gmail.com>
 <ayAJvfzJOfVQxvku@ashevche-desk.local>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <ayAJvfzJOfVQxvku@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14-12-2026 08:52 pm, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 06:15:31PM +0530, Nikhil Gautam wrote:
>> On 14-12-2026 05:24 pm, Andy Shevchenko wrote:
>>> On Mon, Dec 14, 2026 at 05:02:51PM +0530, Nikhil Gautam wrote:
> ...
>
>>>> -static int ccs811_setup(struct i2c_client *client)
>>>> +static int ccs811_setup(struct ccs811_data *data)
>>>>    {
>>>>    	int ret;
>>>> -	ret = ccs811_start_sensor_application(client);
>>>> +	ret = ccs811_start_sensor_application(data->client);
>>>>    	if (ret < 0)
>>>>    		return ret;
>>>> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
>>>> -					 CCS811_MODE_IAQ_1SEC);
>>>> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
>>>> +					CCS811_MODE_IAQ_1SEC);
>>>> +	if (ret < 0)
>>> Why ' < 0' here?
>> i2c_smbus_write_byte_data() returns 0 on success and a negative error code
>> on failure.
>> Therefore, checking ret < 0 is sufficient to detect errors and follows the
>> usual convention
>> and move forward for storing mode_idx.
> So, but why do you need to process with positive returns?
> Are they even possible? Note, when you put something into the code it makes
> reader to think about it, and here it's exactly the Q reader will ask and (most
> likely) waste their time.

You're right. Positive return values are not expected from 
i2c_smbus_write_byte_data().
I will simplify the check to if (ret) to handle the error case and avoid 
unnecessary checks.

Please let me know if you want anything else to follow

>
>>>> +		return ret;
>>>> +
>>>> +	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
>>>> +
>>>> +	return 0;
>>>>    }

Regards,
Nikhil
