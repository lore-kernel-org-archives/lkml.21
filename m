Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588447;
	b=HRBYY6STIfuqh+l5Hajm2CvuQxNfckBwvfzwow+8d+/7+XzXw5/LOVOErDRGcIjmuC1r
	 WkdTcOUOy0RSZOILBGN04WjKjprBvIyjRnyd5EHody/gYOEetlRmHV55FJIwOkyZhaso3
	 czDv23MLj1W4u2+B6l9ZdSH1OpisGKDFIxUCmvbjM1EAE1DTS6/iJgwfhIO2VDTk03ZPr
	 XkAemmJ8JyhAE6bbhlcY90xSCQyo0joP251o1S4IiCvVxXZG4HNxeD8j7ImGwQU7VaZWy
	 yGAyYB8QSztFkkcTSrzXzjo9+1OyVpQLrAANcWUZ5jaLMSk/hYGgXOxEvkUV23K+zig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
	b=TXTVV31ln80kDG+4brQSLXAzSrJC9jZt1gAbJXMuQMTvsFez4tN9gXdSk29mxl1ZnDTn
	 vZLTgYxdYMjc22ok8EzOwD/A+Be8HdehDv+VuSoVKIGW/K14vpmZpsiV3DLQnY3oVQ3C9
	 XKisWwQ9y9pPx3WFLTzCumuEJsSzypUOSSFRrhahReROsNrEqDX0KtjawMVuKwuV59dbR
	 /Jav3Yp2WcdpLwPArlq4CVQZSTP+VyDkktjiJZjRVD5tIjGOSTHvWkm32dt/j/pIaeLT/
	 OKr2jS2X7vW/AEpQim+adMX+GCRGJ0AeA55llqE4lCQ8/18mBj7ZU4FpQ/nD8H5nOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3jbzwS;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43F1606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3jbzwS
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so261477a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588446; x=1798193246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
        b=vK3jbzwSarzF1y2AFKgzxgTCdFYsuAQtA2UGYzYO5CaFbtKDx0gFltL+pBjtg/1WrT
         dE4o6HiEpSBjv9mqE4VRf1OCgBaPXLBbnpfbuM7gTIE5BLnRpCd25BMpJmSC8zI1rrxh
         Bu+P8Vt+8IJ8uGEFkAmZz0Fy+yuW81ds6NcZ73ZPCU/uW1fMLoKJfOPEFLXTk3MLx6lt
         Eb781OX65ZEPEowqcFWbi8jgHBy+861SdyzCDb8e3dwXjA9hkUVAyUbGeYNTyNcxtEOy
         FiwUnW6VgapVGkrJmru9FyC5u2Dhf0vAmXackkQMA406W9l/74MXIUlGxhRFeCmCKANP
         5Www==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588446; x=1798193246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVdmhI9SmrUB1Hkz3+y0hXnsyWcZaMXp1lLbX92c6jg=;
        b=eS+Aitg2/f2xXGCnQ0R/Mrenw+B9cpdep3bXeC8ZQYuyCwcewHK6QaUGFe1fVqruzM
         jj/NqzjUjyT4DBHgACXoEx9uMQLr+GM1baSKBoI5R13Yt0IiF4NuQH6LzxOVofHpn6ug
         Gd+jxvGfLDhtNzY40URLEq47pw7Svk1yKkeyldAUX4K9jRWwEc+A1FJ+kIFlME4H9Hpd
         0hewWktpIsLUzKTjKAqETLVCHnJglnvSzKyowv+y1VTR/8htNBHa6NZTpPhw2GnTVxj0
         P4nu3b6gzOvhKQQ1hzySe51uUYWtbEnrhhH5JrCHFWcWkzUe7HOZgxK36gM1+JGHkxXc
         tKsQ==
X-Forwarded-Encrypted: i=1; AL+hErEZwh9GZ5sBuXEy/Fw3/Po6gzdfAyr2yCRpIxvL4Q1hkBAkt2UjG/wIBdBvaQCeA3iP7Krk9UD0+cglfuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwLalvGIbQ97wwIPidDZyLYdUzQmxiW+C3fmkpQ+2YuWo3aqns
	Yrq0wDCOfu7YtEvajS8j4bZgNPH9hRW/fKYV0ji1YBQU0FkxuXLFfcCmlK9Vkw==
X-Gm-Gg: AZFdTZdi0Y5jb+R9hhaF3bTL3pGl5NPbiZoNm5b3vDK9EqWAmNQFMAQBvq3GVf1plb8
	fuciFA2wzGykEfYLd33j9RHl4fGUai44DVIk7vp/pXzWpvx1X/fRHKOEMB3J9w33Y4VVKIGnC4E
	SHRpSJZK7Da3sg4nYwB9YJCNG/gVfpJ6mQXPg0CY3Cb0BmzNxiJKSYbfRSzxgzvZ84vOobJZ7/T
	BkV97AIkNN+bgUvEYWNpvqN+MwXjOxxdotFMp6msCOUUnfx2zrqE13mqblguHInzNSbOi2qT7iU
	B8z7mip0J+VszwdLWGPHlRq1ETH7Wzty6t9WX06EyhUZHHJrDybhuNa5Hwu9C5xow4wNBKSndfy
	zKj2nSpJbeiMoTisNKOEU1p6V+1qYORvzEnh5TbafeCJm9ruA+zlKuiFO6fO2RktMGs/PFGwj+J
	hD9/f/ZFPkC7wgyE1KY2m5u/uAvQtIMJ21o2ZOdQimAYQqNAjjff16mktXh2Q7ElpDdGZMh14Oa
	suUWvJ4OUtTQeDUaroQqVIHlj8IRc4Srnmg5dvD238L0wvt+VyTR7aA3lJtLdawccZr/Ch/hiwA
	nA6lwEmhNdJslFnubfQmjkXrVAqyleHmLgyuDKrg+eEEBAsLdDO1TlAWfFZX+/Nomf8hJMC8OQm
	wm4IizUiUtny4s3mI
X-Received: by 2002:a17:90b:4ecf:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b970007201mr2650047a91.13.1797588445977;
        Fri, 18 Dec 2026 02:07:25 -0800 (PST)
Received: from [10.11.17.178] ([165.85.203.123])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c51b354sm1894307a91.4.2026.12.18.02.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:07:25 -0800 (PST)
Message-ID: <dacfc916-59c2-4078-b067-eae3d8d0d139@gmail.com>
Date: Fri, 18 Dec 2026 18:07:19 +0800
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
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
To: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>,
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
 <95758186-21e6-4cba-a18e-7a16a67ba42f@gmail.com>
 <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
Content-Language: en-US
From: Chancel Liu <chancel.liu@gmail.com>
In-Reply-To: <ayTp77KQfLzPFOYV@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

>>> @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
>>>       pm_runtime_put_sync(dev);
>>>  err_runtime_disable:
>>>       pm_runtime_disable(dev);
>>> +     vpu_core_release_active_resources(core);
>>>
>>>       return ret;
>>>  }
>>> @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
>>>
>>>       vpu_core_remove_dbgfs_file(core);
>>>       pm_runtime_disable(dev);
>>
>> You can use devm_pm_runtime_enable() to simplify code in probe/remove.
>>
>> Regards,
>> Chancel Liu
>>
> 
> Thanks for the suggestion.
> 
> The probe/remove PM calls predate this patch.
> And the new cleanup relies on runtime PM being disabled before it
> releases the core resources. A direct conversion to
> devm_pm_runtime_enable() would defer the disable until after .remove().
> I'd prefer to handle the conversion separately so we can preserve that
> ordering.

Indeed, it's another topic.

Regards,
Chancel Liu

