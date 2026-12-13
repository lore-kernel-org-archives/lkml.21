Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176237;
	b=XMYRvBhPxBHqH9a/mBGGrpY1P2S1kiWN3GYIXv2eLY7WRUtKrodUrefgxdYk6cxUomxe
	 9KunQb8IiPrilqbje2EeLSiPq/pLDicEqTFGdPbEQnTu9paTWKWFI3XYGkCdYcq3SkHK9
	 2CocvoCnGKLGEE3teWkictU8UHAHVXDUH0yyoIZDaM57jxwJcleH6236rh4EgmKC1N7Im
	 xkk5eohQQnfQJJhokvSEzqjIorcv0ZcmyriFXCtHTJWv1Dszo1eyfKOkjiNNTonScJQRi
	 mhBrQWsA0x1it7oOE1NtUETyr2775i1g4Y5rEx5K93lH45rlvthYWMS31zcLHtxOsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=w23R3haNw6isJt7vhfx26phx1Nnx0/pALHfzZjP5mkc=;
	b=A+LpbNhzpNa+Fuh920tqDcX/kIsIlfmH5nATsiSsnh0PEwAE5Z5vBmA5VlOYprqjPI3U
	 jWxX+uhSIxDXq6DyjFQcbEnd6dxNNyKd6Zf9NmW00EU1oSUpzzxcWKm5MTvUXN+9W1JDl
	 UgCNu1ZG/e4ptejFnPetblCCsAyc628UUyzpq9F5MSxsRdm7hIhW6S7xz7Cah9TBV4nHi
	 MwNdxh/I/kZr0qbnMGX0xd6A5QnbJny389IxhJ0wua2Ug9iboDd21RLNSR0v4PreKglxm
	 vjo4cvIk1atS5bHXVLlS7t/V0CAutx6M9JpN5PX94kFCr7AkIV6U4LFHBvfcU3nmaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/ryd7Vz";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E25606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/ryd7Vz
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1656235c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176236; x=1797781036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w23R3haNw6isJt7vhfx26phx1Nnx0/pALHfzZjP5mkc=;
        b=A/ryd7VzRgVRYph+ByizRZS717PzoB5mPgehc3UErzVKz5WW576WkDONr/10vWL/lx
         GQHOz3etQtpJxnzqlYipmSfodHD98k3RthRIyzIjDAkP2h7IY6qisyOWH5ksRaiK9QHK
         m2y76xJngav8CTIyJ8IgOgFtuHBOAB8Rd0S/dMTc3WEoUXnu12fiHSevVFZP8M6FypMM
         wT9HzkTK4qI8H3jiAl9oilXSHWYe+JCVrmpvVNbxdc3g34vC+AlmAQ5/eUtYVQ5sq7ND
         RGgL/8fpuoi2Miu/vguT0hIpb13ZueJLBrRPNUHkcg43qsjGrGpq8ekfPs1jlQl5UTF7
         k24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176236; x=1797781036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w23R3haNw6isJt7vhfx26phx1Nnx0/pALHfzZjP5mkc=;
        b=AhDNo295GBL8beyO8zkd6c7wXEyiVacoHi/13/5+zC3YbYl9YUyxxOJTdHQviGh2w8
         QCB6sMySlUO8dEfsQibh21UHYGqUZk6bC4fdXT4WyYEUhXV/tY9MBiYU3H/v+yAtYfdk
         HvMSyqsHQ5f9Re20ISo2xPv41xyQ3ejJ+BdLMdr/BkDyv7xu+URMUncz/RAvS41XYSpU
         PXB1cTJICGQrzqlppO5oz+mMWf0kGtS3RAFoqi13RoYg9ShVjgdqvfVbiHAwcdbpEOTF
         TeX5noS/T6Pl5d+2D8xbuoFD1Lz+BdWbTUWTJvJk4PsKmkVVDoq1opVDR6/LMGZBaOUf
         jE3w==
X-Forwarded-Encrypted: i=1; AL+hErGoDT5LhreyhcOy2cnMEkB1Avie0+LVuybC3BQtFRKf6Ycq+DlkG1G3iw3wfHdRR6SOkfeK0aJ2GSIoQsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SZ9G9VlWsXkel507OF/5QRTxX4Abv5hU48aFTn1J20RshtfZ4
	JXsrCIxMlwnQ0X4Gq8x+fiiGZr1NR6kzldG0/FadpyBvJPgKOgrrHq0=
X-Gm-Gg: AZFdTZdkiEpdxce6o4Nhq08vvCGVcked5bv7N7nglIr6QT4yztd/6BWpDnlC0Ed8udL
	plSIoWuSfX4gm1bTgblu05ohH0KpsTaWvZEYYvZTBP3JiMYkVOmKWbVTee0mReOLW1H4j04/qXv
	B8Sjr0qf/PsCaleDXF+goRGM/WO+XMjjo1yMNmDFQWZUbo6TLwTzljZcw+hyi0+sm9gFTZqp6iP
	fYrD5/ZAtT49KBVOcVOF3Mces9Uoub9c+j//FcsBQ9aMZHhrNgQG1cZJMxueTAcLq3+I1qkfZWo
	bWwOY0cf2ryZAWfVhe2L1AADllZh7k8ydLXY6ia1Udk9DALq6zzyfpf6U0x9sk9Im7Pbt4hxq6f
	1+jUBMAIuHBvf9Gab/tHMuZ5peaDhF5oQ4KIN7IT4iEccBFBIB6IBjlz1rtTnxud3i3IEs+HmIe
	soqf+UH8x8vX/yHkTwEAm1cxf3RawYJUiPJo/lYcQ9XUWRIhc7GPuygnDShpdMzhLE2Uvk3jgHj
	pKnII9TJvaYDkzVj27fuVhDPKv+EAjJVC2eoGBnKRYOURu6smjNZuaCCMjAQ6i6F3Tg5js34qYl
	rReZBxEW5cSgPuzzOz58MwrJ8glTdocECNogT5VqXiSAUigyjmb2O6nNprtOX0MmTnolmi8b6g=
	=
X-Received: by 2002:a05:701a:cc46:20b0:1b6:2f33:5344 with SMTP id a92af1059eb24-1b62f3356camr1421838c88.30.1797176235832;
        Sun, 13 Dec 2026 07:37:15 -0800 (PST)
Received: from [192.168.1.45] ([101.0.63.177])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm17106437c88.5.2026.12.13.07.37.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:37:15 -0800 (PST)
Message-ID: <7119e560-4247-43ab-9ddb-7f7f01cd3edb@gmail.com>
Date: Sun, 13 Dec 2026 21:07:11 +0530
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
Subject: Re: [PATCH v6] iio: chemical: ccs811: Make sampling frequency
 configurable
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 andriy.shevchenko@intel.com
References: <20261211145031.6897-1-nikhilgtr@gmail.com>
 <20261213002834.49e38014@jic23-hlaptop>
Content-Language: en-US
From: Nikhil Gautam <nikhilgtr@gmail.com>
In-Reply-To: <20261213002834.49e38014@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 13-12-2026 05:58 am, Jonathan Cameron wrote:
> On Fri, 11 Dec 2026 20:20:31 +0530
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
> Sashiko correctly calls out that this doesn't match what the patch is
> doing as it is using shared_by_type
> https://sashiko.dev/#/patchset/20261211145031.6897-1-nikhilgtr%40gmail.com
>
> Update the description and perhaps a brief note on why that choice.

Hi Jonathan,

Thanks for the review.

Agreed. Looking at it again, shared_by_type was the wrong choice rather than
just a wording problem. The drive mode sets the measurement interval for the
whole device:

As per the datashet, ALG_RESULT_DATA and RAW_DATA
(so CO2, VOC, voltage and current) are all updated at that interval and
it also sets the data-ready trigger rate.

In v7 I'll switch to info_mask_shared_by_all on all channels which gives 
the sampling_frequency
attribute the commit message describes.

>
> The comment about racing and lack of validate_device for the trigger
> (which would squash that race) sounds plausible but I haven't looked
> closely

I think it is right,  ccs811_trigger_ops has no .validate_device.
so another IIO device can attach the trigger and get
ccs811_set_trigger_state() called while the ccs811 is in direct mode.

That callback does an unlocked read-modify-write of MEAS_MODE
so it can race with the new write_raw(). Setting .validate_device to
iio_trigger_validate_own_device() fixes that.

As the missing validate_device is an existing issue in the driver.
I will send it as a separate fix.

> Finally the timeout also seems plausible.

Yes in ccs811_get_measurement() only waits about 1 second for DATA_READY,
so in the 10s and 60s modes a direct read can fail with -EIO.
In v7 the wait will scale with the selected measurement period (TODO 
item 3 in the
driver header marked as DONE).

While looking at that I also noticed that the error paths 
inccs811_get_measurement()
return without deasserting nWAKE. That predates this patch too.
I will send it as a separate fix as well.

> I didn't spot any of this whilst reading through and it otherwise
> looks good to me. If any of those sashiko comments are wrong
> just reply to this thread to say so.
>
> Thanks,
>
> Jonathan

I'll drop Andy's Reviewed-by in v7 as the patch changes enough.

Thanks,
Nikhil

