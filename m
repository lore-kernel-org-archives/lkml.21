Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252337;
	b=lxuvJsWBWBmp0g65L1UM/i5UDs76Icj+XdqcB3VO5lQhU5m7FEPagzoHFMYVQmZo/4rf
	 cLskpxXTBm0EYCWOcEAt8LkVfT4e/K4rjyJcG2c8oZ7TAsVFkMq3VoFHFXyx9jmV5hYgT
	 65ySpw53DNeomvKB55PfEPDWM0rXZfLWFxU6zsh0nLHW1OLf7mzgMm33+7MWtSTrfL6nD
	 kOmugcOv3ebvEmuJQEi8cExqpGlFD3MRptxFKYUF6T1hO5UhwFcbiQ6LxnfIcHwxZFotG
	 u2k2vq6tiqsGsx7BnHzj+s0MnJQJhTXxfkNKrotsk7vH271+FphbFdPd007E6nUmnWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qmr1KGarrlH97AOuzr8LJhM8sDh6N8tL5q+vW3l1ikM=;
	b=MlYUUtM0BvbolAKBUekZjLcXOCXtpdq6sHRRB+52yLvSv/lGl3A2+VvgvrnRiLwvIz7G
	 sGFzzQ09fdx3z/7KKkolraJxag/vib9NUUrY5lE+6z63Z5Kyn/wGzWmGpjcLTqjh0aBMh
	 HQmbVX7A9MX8c5RXshnxPV/3eapllwsmeGYusjHEqkR/yg92roqk9i1dM4CHCCXL9eQwF
	 JhrncV6dr/wxu+n+5xegzccsQ6ilYXIaQEoRbKce0sTLz0p3pe6VdYiMVi66Bo5cSD2q9
	 rSpAUOqFCIK1meCD0dB5LyDotlZCuAACS9+iJxnaYUW0KwyrBfcFJb3Cz3bVyWeSYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0FpaTYY;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5755606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5755606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0FpaTYY
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1489635a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252336; x=1797857136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qmr1KGarrlH97AOuzr8LJhM8sDh6N8tL5q+vW3l1ikM=;
        b=U0FpaTYYRsLWkumVOVn/a9B5ipxQLh/Q/NTDBu5Iza/5rzWHEDhLX44uQMb0rOIv1F
         9B9wdxAxxIi5kZbV5FG+0GcjwI7ZQWnxq8vTPVP4K/TGSRITVlA11ItXeWd6afH5UBX+
         o1CED10Gk4rCG+3rAFMitNUhLuRbW5f5XuUyZHxpcch+tOmeiDIw8lIgdJHSSV5mfNF+
         BYQ4KOBqg8x9RmBAec57CUHTr9ofLnukGGbW7KXaiBtIo3IsN2Ziqdc4dS7W4DsUzvUh
         Y0UincSFqnq/ZvB5AZZcvxIAsOD2NBMUyExgP8/gtmJH9GZlmG+GjYsVGfQ6lPa1TjsR
         hnMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252336; x=1797857136;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qmr1KGarrlH97AOuzr8LJhM8sDh6N8tL5q+vW3l1ikM=;
        b=Dp4Ah84yXZhF7ibCSswhkHuiYaObB1IXuRJfoWePsziFP4WAYb6S6Nw9VK0I+DPR+A
         5Amv7FZ7qdOnSi1g+zuo9I+Xn6BVHfRapfatuUt7iVw9UFXHs5vOSIzNZRnS4E3jquH6
         5bw6TSV45o3t9qCTgOzcGIt6bCQ60n7oZQMd2gwaGlOZHF0rHNVyuBLslDb0lA9sHKsx
         z22XTpeH9GOEdtcT4dl0Stqy1/INH7YjuBKld2DRe5z7Q1IYoSdQQ+Q6vZVp4Z35ec2w
         HYOegxWXRQCa0NQJMyhcZn92zWtpzMkoIs3ic7U8QXthQvNXuCBOKZLgIQxY3pfj6t6f
         iuBA==
X-Forwarded-Encrypted: i=1; AL+hErEKPgHLcnECmacbc4v1IHtETkQmblipfWPtwE1CuSLxwRb2Sv7mrOFtkLuJtzqncrmIxvmgTECuDd0JHDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RozwWz8qu1s2QW0vNyPQ3624ILdUIR5CevySasi2Cz49udmr9
	CYQPdBDfpeE9MbZGCPfdf5oKbN/6XVYGy1uxthtbuEVHo8OZsR0HpCUoWSLa+KkIIcVj
X-Gm-Gg: AZFdTZdWgcLJJc7jAuoM5dDQLDveIBmcqhPfirnPeBaL4qTuSR36hetDapV0NzUJEId
	RPjkdLnDRQrm4GeV0OUPwIWed1pgKsAujApgQuEAAd2n+sdhVh04MUK7FqH0F5A0Nkd/1vicv7k
	mgbIvOoHhO4XmQuaLbyrAv1TyPhmze+ZOjqw4sSXprwnd+DSybpuaWaf/FSLZXn2kwk0Ckcqk91
	AckWh6G4cQ7RuWwIHyA4BXfDtfTTRhV/M7xbM/HIqN6D8wRJIr3RZQYJZOoXWMiT9HHQ0lU2eMV
	xGP1O8Z5vy16IgQAk6ynkEaa1REdA1FX9ZP9cSgXlGxhieMOdDlyN+/mdE8cNpgr7NGbmmR3jVd
	K91/6FICVAgPfWFonVXbCYrykV0sp5aKsYaaYpJ9aNmfUJGhIR+uI5RqWpPid3PhEyco9D040NB
	G8IoWB5GJaoIrAB9da4LyZrhxq8SqNFI/VpYf/OFQ2vb74dHd/Oi08W+K15tUX/neUAJPpc971Y
	hK5qP0gfWXpgfAEeHLVV7MYYfGpUvpHDL0SsY9unYTb/H4AlzzSqsPV2ueBsafURqwI2ol0k+ow
	t2kWoJ2BNs5P+sPHA1XrVqO1VibwqE+79tPrDpS3lLsnEG5sCiu3MA4zgEmIR9VXJigRSbG5Pg=
	=
X-Received: by 2002:a05:6a21:3b8b:b0:3f8:63f6:c8a0 with SMTP id adf61e73a8af0-42341c17a88mr5371622637.52.1797252335938;
        Mon, 14 Dec 2026 04:45:35 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.108])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf4c06sm3716662a12.27.2026.12.14.04.45.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:45:35 -0800 (PST)
Message-ID: <6adbcb1a-e014-4324-95bd-2ce2957acfa9@gmail.com>
Date: Mon, 14 Dec 2026 18:15:31 +0530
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
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <ax_Y-ab6ei0-GvbJ@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14-12-2026 05:24 pm, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 05:02:51PM +0530, Nikhil Gautam wrote:
>> Allow userspace to configure the CCS811 IAQ measurement rate through
>> the IIO sampling_frequency attribute.
>>
. . .

Hi Andy,

Thanks for the review.

> ...
>
>> -static int ccs811_setup(struct i2c_client *client)
>> +static int ccs811_setup(struct ccs811_data *data)
>>   {
>>   	int ret;
>>   
>> -	ret = ccs811_start_sensor_application(client);
>> +	ret = ccs811_start_sensor_application(data->client);
>>   	if (ret < 0)
>>   		return ret;
>>   
>> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
>> -					 CCS811_MODE_IAQ_1SEC);
>> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
>> +					CCS811_MODE_IAQ_1SEC);
>> +	if (ret < 0)
> Why ' < 0' here?

i2c_smbus_write_byte_data() returns 0 on success and a negative error 
code on failure.
Therefore, checking ret < 0 is sufficient to detect errors and follows 
the usual convention
and move forward for storing mode_idx.

>> +		return ret;
>> +
>> +	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
>> +
>> +	return 0;
>>   }
> ...
>
>>   static int ccs811_get_measurement(struct ccs811_data *data)
>>   {
>> -	int ret, tries = 11;
>> +	unsigned int period_ms = ccs811_meas_period_ms[data->mode_idx];
>> +	int ret, tries = period_ms / 100 + 1;
> Instead of + 1 the correct approach is to use do {} while which will guarantee
> a cycle even on tries be 0. Also, why is 'tries' kept signed? And why on the
> same line with semantically different variable?

I will move the conversion to do-while, as suggested.
I will also update the variable declarations to use an unsigned type for 
tries and keep variables
with different purposes declared separately.

>>   	ccs811_set_wakeup(data, true);
>>   
>> -	/* Maximum waiting time: 1s, as measurements are made every second */
>> +	/* Wait for up to one measurement period of the selected drive mode */
>>   	while (tries-- > 0) {
>>   		ret = i2c_smbus_read_byte_data(data->client, CCS811_STATUS);
>>   		if (ret < 0)
>>   	return ret;
>>   }
> I think you wanna first to convert to do {} while () in a separate patch.

I will do it in the same patch in next version.

Best regards,
Nikhil
