Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716364;
	b=NLX1erkS08Hi4BfV76Rbp6xdnpt5o5MGvH1OF4p567sPzxYu8acnE72idRHs0VQb2j9p
	 yhsdkJ14IW+faBB4m9H+NFkyRpwKxXsq2pxlqEqqsg/F1zleTnytVl2DXjb3R+/10+6c0
	 GexxPiZcIBB0WQu+PagzBwCbnHrPQLU2GjbiUMy6uoXf7vLTtZRmlrhis33MeaR3UL7l7
	 +JlEcgDW6sN5PSSOK6bHynIjwJv+3/hrxAwkvKloK3J7F1NJMrtFrMTCTnm6VIf1MX7j2
	 UzrYyWqdddAnhRX9oZvDeuMNkmRKpfxQ9yHNviYBFVwu27JeKiKuisxvcfuMMbgRIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBzfgimweTTldmVWW82OBSyuV74hSEk4x0fE2AL6teU=;
	b=1HykxJ63FuuAYqo33ap6lGTrkcFXweC3XZ0DZbBVKzjbSQYOhrZ6hKqj6LRBEwSJsX6D
	 V7SJvpgfloa18MSP/IsvTf8gnIFaAGlaawca3hmNuEPtpo8630aPDFiAd+qke9rkfESHQ
	 EhC42DJYn3IKV0mJ07A9P0TcW3q/5FhEjwcRQ1Bn3o9mfDPLgmQ65ti9eNnEDprYJD7Zb
	 3F0KoI1GuoC3OxFnGgVH5DiUq9YogCLSKPUTnBIaVJWQ0cMoHMBOgVvdZOTc1YVdh6mnM
	 RC+sIqQkY5CbA+8s3BZhYpZMisN0cuz97vEnevdlfbjgYnI8eaPUImlNok0aZTxL90Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUtDPJsa;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BEF606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97BEF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUtDPJsa
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4fea434bso549974e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716362; x=1797321162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBzfgimweTTldmVWW82OBSyuV74hSEk4x0fE2AL6teU=;
        b=NUtDPJsaERgcIZjbRKqwfTDrj/Y+pDndT8kRFdLF/vM89i1vW3NGxfr5ejKkPQ6t8/
         0A7IwBTkKbt9/CluGK69hUdIYKwL90DhU/ILtdGrds/MuV8+phj+koddEbvO28bmC9kZ
         yldPJ4+a1HGtvGa10NBk1HJiayK4bL/kUUnNlHe5Rz7L3FxH+2FZtPbl1liFbo5O/5CU
         fjm3MHpHim2xTfOt+p7D9QXYRqz9Fvi9Q2Iuhk6fvXpvCrhga1po6wdP+SQq3qyt5bfd
         Rr4Z3JVtlCjrOwA94cRVP+q9XU+ZVu1heWi819CPa9btsIobYW+CEp7mdlAnRbf4qKr7
         ElUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716362; x=1797321162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBzfgimweTTldmVWW82OBSyuV74hSEk4x0fE2AL6teU=;
        b=WJ/ID2pdAusmTV8f5xqXv5OjRzf+9Plpu79ft2O5xz/t0X8WmnDl8Vboa01J7gW8dE
         /aDLI4Tzavnmfl/G8t6jI/vFi2K7Rzf7m6gRPr1kdGd7vdkn2AsmM45mLKMKZp1JwvQD
         ak0DqQo/xuw/1oTfziDcUfeMD2xUC5rNUV0dP4hAiDDZDdVUli/dxGEDGEDobfL7oJ3W
         EffeeAmGOlbg/M4B27ixvWyOlFrNaagV3RbBtQZn69N5D6AcCT/Rj4QYzQIJxcmC1757
         ZPuu/yMgN3jBg4oEifkeMPhE4KPYfBEdc4H2zvu7AVTsABNVbdKvIf/ifi46Mi//XeqW
         Jx7Q==
X-Forwarded-Encrypted: i=1; AL+hErHYVaAUigq28Zjycqecw5B2eSN+Z06NsWKsZu/82yipeEhX7MSQGCAbvhct5y7a6RVL0q63CuLH3DfrRx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1afUk3nEypuZm9UdefdZl81Gq3RUWLpqjWByQ9xlbiH1YDCq5
	Cq++2IGhadeYKl+c040FbJhtY+wG4QEPPWMCIynJR5P7d6xwmiP8aELxRvjsHQFJ
X-Gm-Gg: AZFdTZdFH4/Logecs4sqgMMfoF48IHEviJ1qapF2+eE68eXhXQvaBLCNOX5mGDwAnDG
	S20cVAsHCbdy14tFRBEt1UeoG2qNbZXfCXlkBo1V9X7siTlZVtohbn/WIgVvdyJIcroIE/PJxDZ
	BRjZ4/rAjfOM4NPu+dGNee+rZVcm5+WlI745DKuE2bnLLPmNi865U09zCWd3a/uTi0g6r0uPMOJ
	Kg6h5wXt/n30V972UOhpPZEOHXR+r4xmZrnZzSvOV5ls0loBYhrSwwdMQX7SQfHEXZcN17Vr1zi
	cf92wCW7HCcybdMqRSAfGcQuT/nDnRABd2rGxAoHwlKjWKulSs6BzFxOrujiH6VR6youWW3I3V9
	38BwCb0qRh0oMYmRPQlRLVoojFbnVe/QrDCePD9FzrAO1crg0umZGhCARgki1Rb04WWELoBDaIJ
	/IgcTFoMj4WvyYSuG5TLLxASMQNuru2x25LwxFR6p6JAIR0W8SrMtwbx6AhWlYfY9KBY+61YJLR
	n+P1tK28TQEfNxXYAUUNLJFZnlXoTaPrw8/iNgDh2TtE3gBtuPRFoCgbXGQOcmKMy02xPzwJ7L+
	lsBOuohZL2ysZqEJH/EV99kIwsZmCIQOHgbYVJAO3EQaJhJy2BY24HeQ6UYP4dC8Q2N+Lf5rZdy
	37Xgwsaiw
X-Received: by 2002:a05:6512:1189:b0:5c3:9c93:6281 with SMTP id 2adb3069b0e04-5c3a901670cmr423557e87.41.1796716361522;
        Mon, 07 Dec 2026 23:52:41 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a4cb10d9sm854312e87.33.2026.12.07.23.52.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:52:41 -0800 (PST)
Message-ID: <0be23e40-2141-41dc-99f2-53919edfc1b0@gmail.com>
Date: Tue, 8 Dec 2026 09:52:39 +0200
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
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Jonathan Cameron <jic23@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Robert IJtsma <robertijtsma@gmail.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
 <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
 <axbbpqhi7GNlwPtV@ashevche-desk.local>
 <20261208003049.64c21036@jic23-hlaptop>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261208003049.64c21036@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 02:30, Jonathan Cameron wrote:
> On Mon, 7 Dec 2026 18:15:34 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> 
>> On Mon, Dec 07, 2026 at 03:32:08PM +0200, Matti Vaittinen wrote:
>>> On 07/12/2026 15:18, Robert IJtsma wrote:
>>>> On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
>>
>> ...
>>
>>>>>> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
>>>>>> +						     prev_time, val2,
>>>>>> +						     &new_gain, &gain_in_range);
>>>>>> +	if (ret)
>>>>>> +		return ret;
>>>>>> +	if (!gain_in_range)
>>>>>> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>>>>>
>>>>> Why is it not a problem? new_gain is still supplied below...
>>>>
>>>> When the ideal gain needed to keep the scale constant at a longer
>>>> integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
>>>> sets gain_in_range = false and clamps new_gain to the minimum supported
>>>> hardware gain (1x) so the integration-time change still succeeds without
>>>> saturating. I'll add a brief comment and clarify the dev_dbg() message in
>>>> v6 (and move 'i' into the for-loop header in probe).
>>>
>>> I think you're using this API for the exact purpose it was written for. I
>>> see this exactly same usage pattern in all drivers using it. I don't think
>>> there is anything exceptional here. Hence, I am not sure it warrants a
>>> comment. (Not against one though, assuming people see it worthy. It's just a
>>> bit 'meh' to me, if we end up replicating the same comment in all drivers
>>> using this API. Especially so, because it seems to me this is the sole
>>> purpose it exists.)
>>
>> Means that API is not ideal. Or this debug message is confusing and should not
>> be put in the first place.
>>
>> Taking your comment, Matti, I tend to suggest dropping the debug message
>> altogether. If we ever need that, the GTS APIs should do that for all users
>> (if it's considered helpful).
>>
> Dropping the message works for me.  Longer term could indeed move it into
> the call so everyone gets the 'unsolveable maths problem' message.

I am probably not the one debugging this if users see problems. ;) 
Hence, I am not going to insist on keeping the debug message. My opinion 
is that, dropping a debug message when driver does something which is 
not quite what user asked for, "to ease driver code reading", might be a 
poor tradeoff.

I was about to write that I think this was quite straightforward case, 
where the integration time and gain are same for all channels. If that 
was the case, then it should be pretty easy for user to see why the 
scale changed.

I did a tad more reading and noticed that the scale is not shared, and 
each of the channels has own gts-entry. I feel like I am trying to run 
after a train which left the station already an hour ago... Yep, I know 
I am late with this but - does the hardware have a per-channel gain 
setting, or does the gain and integration time both affect all the 
channels? (I think yes). Furthermore, I think that the reason for 
per/channels gts-entries is the different "max_scale". I mean, both 
possible gains and possible integration times are same for all channels, 
but same gain and time pair will cause different scale on each channel.

Thus, if time-change is compensated by a gain-change for one channel, it 
gets compensated for all channels(?) I hope I got this right. And this 
is why it is enough to do this compensation-hassle for one channel.

I feel this is sub-optimal. The GTS should support this type of 
device(s) better. As far as I understand, we really have just one set of 
gains and times, and one gts-entry should suffice - we should just have 
a way to have multiple max_scales associated with the times and gains.

Oh well, definitely not a change to be requested at this phase of review 
cycle. (But perhaps you feel like you'd be up to some more unpaid work 
after this series is done?) :) 1I'd still ask for a comment here, why it 
is sufficient to check just one channel's gts for scale compensation.

But back to the print. I don't think removing the print is helpful. 
Still, as I said, I don't think I will be the one debugging this, so I 
have no reason to insist keeping it.

What comes to moving the print in gts - I don't feel too strongly about 
it, but there are 2 issues:

1. In my opinion, it should be the driver author who decides if the 
scale-change is worth notifying. Maybe we will have use-cases where this 
is perfectly expected and valid? Currently the gts layer leaves all the 
debugging decisions to be done in the driver. It's a clear split of 
responsibilities. If we start adding prints to gts, we'll end up seeing 
doubled prints (by caller and library) as well as debugs/warnings/errors 
from library when the operation is actually normal for the driver.

2. I believe the prints should include the device information, which is 
not in the gts. This may not be as pressing issue as we currently only 
export the devm_iio_init_iio_gts(). I still don't like requiring the 
device information just for the prints.

TLDR;
- I'd like to have a comment saying why it is Ok to compensate 
time-change for light channel only.
- I don't object the print removal. (Although, I don't advice doing it. 
Also, print is what 100% of drivers using this API do now, so why 
breaking the habit here and making this driver the odd one?)
- I don't like the idea of adding the prints in gts.

> Robert feel free on this occasion to turn around a v6 responding to this
> after perhaps 24 hours so Matti has time to come back.  It might just sneak
> in this cycle but cut off will be somewhere in the middle of this week and
> I don't guarantee to get back to any specific series before then!
I have one more question about the driver now that I was reading it. Why 
is the integration time and gain cached in driver data? I would assume 
reading them from a register (driver uses regmap cache, right?) would 
make this simpler. I suppose there is a reason, could this be mentioned 
in a comment:

+struct tcs3430_data {
+	struct regmap *regmap;
+	struct iio_gts gts[TCS3430_NUM_CHANS];
+	/* Protects device configuration across multi-register updates */
+	struct mutex lock;

/* Gain and time selectors are cached because .... */

+	u8 gain_sel;
+	u8 atime;
+};

Thanks for the nice driver!

Yours,
-- Matti


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
