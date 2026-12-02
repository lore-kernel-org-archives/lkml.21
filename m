Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224598;
	b=PZXwU/h7re7NCpxyqYLWq0ejXsUazTEeLBecB7gXvdSYaKbXVu287Q5b+vnMxiByAOqi
	 iwCS8UZ162utOtUROYLWBg7JtqbciegGCBECbVWyiRsqefFGEOWSsYh9Wd6Q1/sfYd7iC
	 A4aRJHoFKESz9x1x9xvjJ+4NMxApxf7eQ6smZcAhQCRV80JgSDl/6i8UvT5d77ktEyJu/
	 cOB33yE+ksqj71eWpBOLxHHi3Mf56DX3KJ0IdrC90+XtjEIqI205omZmMBF4PVl+LqqY8
	 dv63+sZXjjJZnlcnm078medBbpEXx3DJabHL8rfOEiSxyRgkioO7UxKutfe+sVannWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M0mywiz0l3fCjQHSkhSQdR2dhrnuwCP1WjrUOEQuQ44=;
	b=v1xx4fuVkutVIyvPEfrujwGSGSK+UE7sEey7yECXY8ZK1rJL6FJK3oSuhpQESBCzi+QT
	 Gi6LtKGKIq1mFu4KoFceUFLWKwxe8/FWCCL/PqTVsbLIBiBQUBQvH7BKlTseC5grhEiOp
	 BQ+iWOXeX+vQ5SNGCUjJnukUnhKio3F9woc8KxKOOta9Dy/NSb+VJYn4UQHY0nomdDueb
	 ZgvjAfLgi/Y0YVYOrAsBYAvLiqTvx13KPhd75iFOQ4I37XsruNPOkP/u7zvyfsTb5dTOT
	 FGwka5GkBujcUXs3aglHecfZsZ+a9CyDMRNMgLpjh30y/Vw/RCEPduqQDLYsPEPJ4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvFWwwYX;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CD4606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CD4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvFWwwYX
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so19812628a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224596; x=1796829396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0mywiz0l3fCjQHSkhSQdR2dhrnuwCP1WjrUOEQuQ44=;
        b=AvFWwwYX41SA+BXSciZRnQAYPheo6cQ+OA/3CfMLvewddhNv45MpIc2MuJzdZZP4GB
         Um0vE0PwYD1pdxxUuBdCal95yVukhLMUmTFIOHw2GS+qWIMdyP64/PB4JiRhQVvPWjbf
         9RGDtOxsLBYPjW2FVdKBilXI7ffgCaqXkAg6sxhIQLe2eWFXMdYXSe29RVxjJT8NhoTj
         a735/b8BPV0+FmJCDPj3JQFArgInr460wVNKXbY/d020UOcOoM0PJZS5YpkshWHsGRdU
         LZuBVTqmS7hpd9wPXvKHxbRDAT6awamYRCRD2ASGrzonyYMUV0yEtOiIwDh8rbpAN4ql
         U9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224596; x=1796829396;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0mywiz0l3fCjQHSkhSQdR2dhrnuwCP1WjrUOEQuQ44=;
        b=lxoGIcSah9pYJQJEYWMUwbiCDFelQkflGWtop8V84Bc0ukW9QoN6dctNU/Z/TyBRs4
         17qwqHBnQQnDzxYw6fO0FTljE9XiA3N3QDPPi52BiKZR9K2L3BR5SjR7cMpZTNAtgGPc
         FAie0w0WtgxyAxNR2LuIbGGxYG0vxDP03y2N5z8BKhxMu1RrGPhSlqh1RANV/1eEk+Pr
         US7kmfUql3yhWHWBHseOG9YM+vw/ia1uGlgOBJm/DC8zpY6DES3aiEzkiQ5KakK/QlSf
         D+yvkvzQdTHfJKS3Vm4HVXcjFslkv27H1iYR1/QuIaN6CrxtyD6RC1BLgD1jye591sAF
         r3gQ==
X-Forwarded-Encrypted: i=1; AL+hErH+1shR+3Hm0Kdwmo8rhJr1CyXYxPvyha9ZGcw1cb0mW27dDDCzgT7c4/HlIlQ7UA7ULo/FVEfewGeEnWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jdY+dZLH8GkW6cupKITnYswYeHLtjB/Ul8U8HhtKOfokC/0pt
	DsjKMLLjbUCk53Cd50cHFwTYLQ99Mz+Bb6Qq766507eOcasGC9xeJVGv
X-Gm-Gg: AZFdTZcSuUZtbBk7r4pie+Snjs7Wskd7jDxBIjrQEuWbkLE3Hq51g2txa7+nswmf2PL
	fLLdsICX0r4lFi71nR6HF/AoasZ63Yw+aPM7eycG1+MIVVg1rrAAaYUruEugph2N1komQNsxTG5
	PHEsCV879tYKO62zDwzzB3JL2O0ii06+yfyGZ+jhT/T6EFCTbnYMsDuvsa8631oYZxmZ5+Lq8zG
	RsuuEOjgxXPVGOdQvS9T3810I1Xs6/i+w27v/UkaERrR3oQ6bXOJGaYnW32c89JXPoVtd7yoabc
	3rOrnXQERoGtX/9e34mZHfDRLwqFiO6K1TR0fRGZL0FRs3cuPGhVuwzO7oaztwELoYLuweaNJdA
	bkfsmF9ayAP0hYZv/cIhQqgbEV98T0aD1Rz3/cuiLuJzktGiHzK0DB1zINLHdteEXP6fkNx9OxX
	lon2kOeQchvEEiBNXDOjKmN5HrUxl20+r51ThvnfbMN/hx3akJEpJPunOBz+RyyhsSHGgN77bVf
	rglJ1ThCi/NIwrUJQZXgzPAnKljM0LJ6Bjcp8DOgM7HBbdQJ/FZUf/pdYxU4LuUgxDxKuv+C2uV
	Wat9KA+3SfRTRFUUKjJQC3jTlLXs
X-Received: by 2002:a17:906:f5a9:b0:c51:fd79:890c with SMTP id a640c23a62f3a-c51fd798a6cmr963432166b.5.1796224596076;
        Wed, 02 Dec 2026 07:16:36 -0800 (PST)
Received: from [10.10.0.155] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1373074766b.22.2026.12.02.07.16.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:16:35 -0800 (PST)
Message-ID: <3c484c2e-c6a3-4a62-b1ad-7bfe7aa82c87@gmail.com>
Date: Wed, 2 Dec 2026 18:16:31 +0300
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
Subject: Re: [PATCH 3/3] platform/asus: asus-wmi: Document
 asus_wmi_evaluate_method_buf()
To: Denis Benato <denis.benato@linux.dev>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
 <20261202-asus-wmi-eval-buf-v1-3-640c12d437dc@gmail.com>
 <177a8ebd-aabb-4178-8a7d-d8827a983e8f@linux.dev>
Content-Language: en-US
From: Bartu Alev <bartualev@gmail.com>
In-Reply-To: <177a8ebd-aabb-4178-8a7d-d8827a983e8f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 5:50 AM, Denis Benato wrote:
> This is confusing to me, can you make it shorter?
> 
> "Anything other than a buffer is reported as an error"... anything what?
> The answer?
> 
> The sentence "The firmware answers with an integer instead" doesn't
> make sense to me, probably because it's too convoluted and mixing
> implementation details, ACPI asus methods and function inner working.
yes, that wording was overly convoluted and leaked internal details.
would a shorter version like this work for v2?

/**
 * asus_wmi_evaluate_method_buf() - Evaluate a WMI method returning a buffer
 * @method_id: WMI method ID to evaluate (e.g. %ASUS_WMI_METHODID_DSTS)
 * @arg0: First method argument, usually the device ID
 * @arg1: Second method argument
 * @ret_buffer: Caller buffer to copy the returned ACPI buffer into
 * @size: Size of @ret_buffer in bytes
 *
 * Evaluate @method_id and copy the returned ACPI buffer into @ret_buffer.
 * If the reply is shorter than @size, only the returned bytes are copied
 * and the remainder of @ret_buffer is left untouched.
 *
 * Non-buffer ACPI replies are treated as errors:
%ASUS_WMI_UNSUPPORTED_METHOD
 * (0xfffffffe) and 0xffffffff map to -ENODEV, while any other integer
 * (such as 0 when an argument is omitted) or unexpected object type maps
 * to -ENODATA.
 *
 * Return:
 * * %0		- Success, buffer copied into @ret_buffer.
 * * %-EIO	- WMI method evaluation failed.
 * * %-ENODEV	- Firmware reported the device or method as unsupported.
 * * %-ENOSPC	- Returned buffer is larger than @size.
 * * %-ENODATA	- No object returned, empty buffer, or unexpected reply.
 */
