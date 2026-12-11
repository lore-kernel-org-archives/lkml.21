Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991115;
	b=5SUgYzxfNKK5kS5NFt4w4DJAwd0O+ZCQp19nWzTVNnHW/Gc/TKJ5jmyDH0AU1J043Anc
	 JHufm38RQy16Dto0TiYwI4Xlki3b/3GMezKKFdhFkMFKZzRCyd5dej/mkeSGF06ftHYhY
	 IMRAYEZ2WWdUe3QVMMYcWH5uZ4HtUyFKUcyc9TeKXTWvXnwom6BWtTPKhgQ8PU6QfZwgE
	 6U+bl78isZLYRQJgWt3QU6oEm6IZ0Xwwd4SpVJHtzua/G1oTQLlLHkG2C+Z1yCxXT/l9m
	 A36Ygi0HsCwb8TT7RAkTafWlGwd+7oQNSiZ7FzsC98od7lwZhzyfFdukvKSNDDjsscw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tzcxtyUKOsxzSkdZDXNhOjZ7pQy65unTQLMAN09azDc=;
	b=hablJC9A4L8SWhCUbYP0YB3ppt8uX/TQ9dqKkd6YuqaW0v+Ieva1iWLdESMwdZuw5Tek
	 86YpvOC7jLc564v1TfI1wWwUHsEdeKf4T77kT+DF1msR8Fd7xdWwDkq8MLBEzEJFmqpmb
	 emnFBTdwjI1BnVhdjglFbBEYG3tmfJwWa+BufimFG56AWpUHnTT0goZpoSL8ITIXi419G
	 V+TkwnmNCEJX5jx5Q69QxoZ016/cbgRkwZIQGGcMHH+K21K8dZ7gSd5od4k6hCD9II/IY
	 JenuK0yGE0Df8GU3uGbg0V3oLP5HondxB+tB/fu1c2x9TzbxSJqWfJHZhj9nKIkBObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhvpricP;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109DF606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109DF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhvpricP
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04b676219so6128935ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991114; x=1797595914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzcxtyUKOsxzSkdZDXNhOjZ7pQy65unTQLMAN09azDc=;
        b=dhvpricP4sa/2+wT3XY3xUSqE4DZLhL1Yyh5YGSeEgne/qvAtKFq7O1Z+7+WV659jS
         bZQ4L9EL0FxSQUKUOGj1rVZudtSKThTMKDl+K81uptHPjBeOufg5Bq1DbmyBt4X4jh5h
         Hfy1TmMI80a5dq/LUGbhKTU1xr5ttBu8lLbePdsOrR6hFElcVISCNZ/bDSz2PSzvQuW2
         tGuvrIuvO+Jhrbkf2mvzF5Gpf64+lt648A309vSYPaNN2+yPBFMRa57QARRHFTh9l3mH
         reQGpZg8ClUxQUYt86kyEsBTVirzjpzLTBZvYQCEriy28qQOWUvQ1CdjZ71HxXETfx9L
         Q4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991114; x=1797595914;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzcxtyUKOsxzSkdZDXNhOjZ7pQy65unTQLMAN09azDc=;
        b=GlXoapGqN1rFAzCg+PDoooUozCLwxuoGiJgtuKX4P7N9LwBL2eKwEUg+A9J90B9WN+
         jU35IoODDNGKGK/5x/jwbdP/ipWm2qn8Te54OVN7gZyhAAlz0LIl6EE+JfaMQafgdwoh
         /fbNnooenREZ16YIxb9ALVlDSMwmsKulZbNG6fBwAKozQaC3LGKJP59N8kJWDAnM1i/b
         kUHSTK4sKszk5cpojlqjFIRNScQL76g7i9W+hAFJGQx1lpwh3aEtLM28wbT2/Cw2kMj7
         fZABrj7aT535VUmaVvX8m21OwpVn8Hs6hRe5p4hK3XAqwIVVV6SLkdtTxbHz06Jom2C3
         2NLg==
X-Forwarded-Encrypted: i=1; AL+hErEq3mwAjuWzXsx9cfuCcem6+CAxDV2//ucnn+r/Tgd3/WDHA72XQ2c3JapWGFosihATahVy7L+Ewf66myA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhJB4JVGhL3DOhDWH60asIyeDFnxZEZZY8PnxMaAGZuA23l8bW
	CkerCaRW9/4SvrzLqKVLZL8gSbnx0dt5zqbo2ZlZSo8o822uI4n/oRJcq5+0P8W2pA==
X-Gm-Gg: AZFdTZeD9ca54LqD18iV4ww6RmR2ZZ33hx8T5HJyVqQ9Pign/AJL5CFyBSSIxeaEHjM
	IAOe/z3ofvk/RKB5RnwY2L66VZXa1dej70Nj/Yc2M9gJ+ognlOFtyJvdfj6ZAjyC5hliKkpJEIK
	hG8cC6kuJYaHsnFaRns1+YIJGAcVzN7Yks1OzKVic120kIJcjvIFAyIH0T+k6KLdblLhEOQsFG2
	nSwcBn//DpDPLSSol4N+vkfIXUMSt5FZ1b/Vpaska7+dOVitPFIw+NufHxOIuqjcWLtROs7PBJD
	Jbk5AkoRagH0tGqyadbOZ76q/aYk0gAkVEavc3cc09KV/YXeyVtrbBghCO0TW4u7f+7ZZMXWhOS
	TPk5NO9sMJvbJB7GaBlfgmZeckgPhBLruSCKkDLo6TYfVTZJ6BfwZy4T6knCEPPIXeCjoxo4ZTa
	CPOcOtCWAf4yqpihjwIt8yWsqafT3Ow5Su2iONKrHnfRWskqxdTafa0BM46vCsvgAr1BMFW4i31
	Hb2B6GHLWWa8qlRhLF9KFISD+1lJA4qhxNBpzKGMDrwPmU1d+zbbSwe/35S4j5TgyHI2Oe+LF8H
	JyEupVaGwmb7hniAUI6CJI982ac6P2GAXhoCjdZwsjhaaiLldzsj5GaMbeNoYBsEA83hFtSnBDt
	RC0f90oXQn39zcX+pmOFf
X-Received: by 2002:a17:902:da88:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f47ba0633cmr24069155ad.40.1796991114160;
        Fri, 11 Dec 2026 04:11:54 -0800 (PST)
Received: from [192.168.1.45] ([45.127.46.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976208sm16824385ad.25.2026.12.11.04.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:11:53 -0800 (PST)
Message-ID: <570f4660-b4c1-434f-9c1a-f6828098b531@gmail.com>
Date: Fri, 11 Dec 2026 17:41:49 +0530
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
Subject: Re: [PATCH v5] iio: chemical: ccs811: Make sampling frequency
 configurable
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org
References: <20261104151138.9968-1-nikhilgtr@gmail.com>
 <20261107210139.4290dd12@jic23-hlaptop>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <20261107210139.4290dd12@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 08-11-2026 02:31 am, Jonathan Cameron wrote:
> On Wed,  4 Nov 2026 20:41:38 +0530
> Nikhil Gautam <nikhilgtr@gmail.com> wrote:
>
>> Allow userspace to configure the CCS811 IAQ measurement rate through
>> the IIO sampling_frequency attribute.
>>
>> Support the three IAQ measurement modes with sampling frequencies of
>> 1 Hz, 0.1 Hz, and approximately 0.016667 Hz, corresponding to
>> measurement intervals of 1, 10, and 60 seconds.
>>
>> Preserve unrelated bits in the MEAS_MODE register when updating the
>> drive mode, and cache the selected mode after a successful register
>> write. Expose the supported frequencies through
>> sampling_frequency_available.
>>
>> Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
> A few trivial things + a note on why you are seeing those build failures.
>
> If it wasn't for that scope issue I might have applied this version
> and possibly tidied up the trivial stuff.
>
> There is also one more significant suggestion inline if you want
> to take it on.  Up to you though!
>
> Jonathan

Hi Jonathan,

Thanks for the review, and sorry for the slow response. I was away
from contributing for a while for family reasons and am picking this
back up now.

>> @@ -163,16 +185,21 @@ static int ccs811_start_sensor_application(struct i2c_client *client)
>>   	return 0;
>>   }
>>   
>> -static int ccs811_setup(struct i2c_client *client)
>> +static int ccs811_setup(struct ccs811_data *data)
>>   {
>>   	int ret;
>>   
>> -	ret = ccs811_start_sensor_application(client);
>> +	ret = ccs811_start_sensor_application(data->client);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
>> +					CCS811_MODE_IAQ_1SEC);
>>   	if (ret < 0)
>>   		return ret;
>>   
>> -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
>> -					 CCS811_MODE_IAQ_1SEC);
>> +	data->drive_mode = CCS811_MODE_IAQ_1SEC;
> Trivial but a blank line here would be a tiny readability
> improvement.  Lets the eye immediately spot the 'good' return path.

Will add in v6.

>> +
>> +static int ccs811_set_sampling_freq(struct ccs811_data *data,
>> +				    int val, int val2)
>> +{
>> +	int ret;
>> +
>> +	guard(mutex)(&data->lock);
>> +
>> +	ccs811_set_wakeup(data, true);
>> +	ret = ccs811_update_sampling_freq(data, val, val2);
>> +	ccs811_set_wakeup(data, false);
> If you are feeling adventurous and want a follow up, it might
> be worth thinking about defining a guard for ccs811_set_wakeup.
>
>  From a quick glance it looks to me like it would simplify some
> existing paths in the driver as well.  I suspect it doesn't need
> to be as tightly scoped as it is in probe() today and can wait
> for the end of that function.  To prevent races it might be necessary
> to take data->lock in probe though - I haven't walked through exactly
> what that is protecting but as wakeup isn't reference counted it
> seems likely that is part of the protected state.
>
> Anyhow, entirely optional - I just noticed it because it would have
> saved a few lines of code here.

I would like to take this on, but as a separate follow-up patch so this
one doesn't grow. What I have in mind is:

DEFINE_GUARD(ccs811_wakeup, struct ccs811_data *,
          ccs811_set_wakeup(_T, true), ccs811_set_wakeup(_T, false))

and then in ccs811_set_sampling_freq():

     guard(mutex)(&data->lock);
     guard(ccs811_wakeup)(data);

     return ccs811_update_sampling_freq(data, val, val2);

Cleanups run in reverse order, so wakeup is deasserted before the
mutex is released. I'd then convert the other wakeup users the same
way. In probe() I'd widen the wakeup scope to the end of the function
and take data->lock there too, as you suggested, after checking what
the lock actually protects.

If you would prefer a different approach, please let me know.


>> +
>> +	return ret;
>> +}
> The build warnings are because this doesn't have scope defined
> around the declaration of the variable cleanup that is
> the magic behind these.
> 	case IIO_CHAN_INFO_SAMP_FREQ: {
> 		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> 		if (IIO_DEV_ACQUIRE_FAILED(claim))
> 			return -EBUSY;
>
> 		return ccs811_set_sampling_freq(data, val, val2);
> 	}
> 	default:
>
> should fix that up.

Thanks for explaining. I'll add the braces around the
IIO_CHAN_INFO_SAMP_FREQ case in v6.

>> +
>> +static int ccs811_write_raw_get_fmt(struct iio_dev *indio_dev,
>> +				    struct iio_chan_spec const *chan,
>> +				    long mask)
>> +{
>> +	if (mask == IIO_CHAN_INFO_SAMP_FREQ)
>> +		return IIO_VAL_INT_PLUS_MICRO;
> This is the the default, so should be no need to provide get_fmt.
Agreed. I'll drop ccs811_write_raw_get_fmt() in v6.

Thank you,
Nikhil
