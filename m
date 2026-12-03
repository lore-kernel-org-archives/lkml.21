Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292669;
	b=tyK3jGt/b0iH8jGFuIfHleNVNH+FQrMK84FLo8VMyGcpj2BnpxsmEW5TyIebVb7eUnQB
	 Y0WJVRMa/CX6r/Gx2YyXRMplD9jgFGD15U63A7GLap9SVR8uNOaQ4CC/nemHtky757rto
	 9+ADZ84CS08nFrtE8RfmXdGSjG+xbAoT/ORikyVoijbEC2wRGZnhgupE37HfsmS4AMYTN
	 Owgr95/NjU5kmj7al/56Kutb5jb9VTZd0h176IEwYsRaS8pcNfwouNjFp36szUp0ka4x9
	 cI1bCgueebK3gnjCfXRkWaM0Kg/MWS02RgtYyUTeBptlDS9cE6SYJ0yCTIFssEyNiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QLAQJCQTisj0BwBsiW1TG6xP1MHNZlBJwyOliWMI/6w=;
	b=ZtFOKFtz66Mb/LtWTmMBNFg0ciNCorKkhubfZwJgoRM35dXXoKe6aWoV94P0SV1Fg9TS
	 YEckBKANmxr1+J6azJnqCcryIPTePpCggji7tQ2Q+3q1+UfVwUz3FY7SamtqWGuCiQnWq
	 jB0QQcVPHoegFeVgvTcqjd3oES5J8trm3lDrxFwurWZuliiIW+QID5K+8sUmUAS0X4soR
	 pE/z4+Qi+4I21Xjwntahmn/1FRLULIpmqm1QrwLa9dn+criS2I5JPtvzMeYfoZsSO81sd
	 /nlQMPwmbhTlaPBA0wX7mabsetVSF9Gg8JmqyZvekiYhW6Urzg43yyhIbS2VtLD3bUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYvzGOse;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754B5606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYvzGOse
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5eae1276409so5045755e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292668; x=1796897468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLAQJCQTisj0BwBsiW1TG6xP1MHNZlBJwyOliWMI/6w=;
        b=mYvzGOseQDaJaylTxs1EIAOXMKuCdXUNwcRPljOQ4dQogR3KAmOn2fivvg2RlfeYoH
         qgrQ+S8M+2/y+gN69scnX3sqRSBYVrcrYqKXdgv5/KoMzZ5iBcmpzjQAY7Ymi4tabanM
         QnqI6Ilty3nd5RV4zA5MRb3u09ECSnWX/a99IZeqKvWmOYnAVgd4HUKXHFC3r9+O5eqk
         Y0y89+j72evzLYWJ8EyBmjc0L+JGx/71pXvRA5GcwYeAasSAQSC5v/YuNN4zG9cmauY7
         aujGLZsEorirGAlos1AF1H//d1pD5JPL9l6XLqWcoiLjigOQTLYzjlH2CJs+OHRh9ryt
         6iuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292668; x=1796897468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLAQJCQTisj0BwBsiW1TG6xP1MHNZlBJwyOliWMI/6w=;
        b=f8tPYVruw0Jimzd+l/SGevs6bJiQ5w+pBR/wxapu8EjL51Of1ovHK8GIbBE5a9j8NP
         vMAYuR0n154NBjzI3rVWLFhXxqQ+Sik9x1xjAWTDP6iQ/LH9gMtq+BJHIgjxv3u1w47p
         2TaziYb4KU+ApwEmYKPP4q6gnG/QRIiOKXaftkHkZ4RwkXjC8QHIWXe9g7xjn5IsorKE
         oYrA76fslJPIBP28QoSxAa2AwgiwZJPex9fKhVH1NTptxFijFHrTNdNfrOHXvEtgrFT7
         MGnd+TNrFD+cZ6HkNeY6oKQnrG6K2h6sjnAsXmBfXM4OnF5LzYA+MTtE/P1YEQ+Gmcq9
         v3+w==
X-Forwarded-Encrypted: i=1; AL+hErEIUG4SxuI9FX71VEJeOcxcdqOn+hpSAE5KvOybBuCMb+kWF7l68CFzbShWv+iJoUS8LqFkkN7s2U+gyKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZbIlOdp5HplBZjXXVh7FBXDFXs3Nd9BsXQZgS7fasGVMT0lQW
	kU/fFQ8wImNJ8BTCaaGHwTBL0jyzDfRCb/wdF1d+t2AdfUUb7o+fB+sv
X-Gm-Gg: AZFdTZewsimcHKFp1izDJgfPFKq5/1P6ifSd/UVt/eTSajMHgjr6p2RwSiBKSPpzEnw
	yio3i6rSbZ43+U+ZbyyeSXAPcqqXyklVr5SKBA5A0lELiky6hK7wdopVF3Ey1t7jt2vprr/F6+Y
	fb6AOrMtcDmrurRTPew1m5P+2o9v1yVi6YBVRUosEDfYPOBCCkmXmYDYfazV4kAIwj3DEq2p0qz
	O8NMm0A6aNNOGaekziwxn0jsiOJnLhZjaPrpKMv67EqiWp4s3YxV/yZn513uirjYpqGfinjEr2r
	ir3axgt8CGjHjVuh70jXXs1ANo/nk+/qh771/QHxx3u2H1Q/Celx1AgjOQgD/mQreZ3kuK0O9oZ
	n4WxCe8UkDwc0hoer3YeBdz22awQV9rfGiVuYmiiR1o0fHgAE7lahpXIg+0hnaMHhiIHG3WVo0v
	EsUuzP/fyCnCTECpALJ1rXLpqBz3GwkIEOwxQxX7lvSVcD0Vuo8ZKxlGemM8V3sEjhewHTwwHz2
	7NMsJd0xfMJklLgEyd+rSQ//Sxiu7WrKZBl51O93tZDyoE0Y9B1buxmTd8PulPtd0jxzMSZnIZV
	PXbqP24XRF9wCeEkxrJfGXOO6OQcEET76Jhqh0saAMHWEHK+1gDkfZp6frSdXmqoUruuPMbqPA=
	=
X-Received: by 2002:a05:6122:9003:b0:5ee:b4a:681f with SMTP id 71dfb90a1353d-5ee8af6c710mr27868258e0c.20.1796292668398;
        Thu, 03 Dec 2026 02:11:08 -0800 (PST)
Received: from [192.168.60.6] ([207.115.103.98])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b653081sm41766295e0c.16.2026.12.03.02.11.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:11:07 -0800 (PST)
Message-ID: <16f69d1a-5954-4240-bbf3-8c3d0b2ea50a@gmail.com>
Date: Thu, 3 Dec 2026 18:11:02 +0800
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
Subject: Re: [RFC PATCH v4] platform/x86: panasonic-laptop: Add
 platform_profile support
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, Hans de Goede <hansg@kernel.org>,
 Kenneth Chan <kenneth.t.chan@gmail.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261025191300.1259541-1-alexyeo362@gmail.com>
 <5e490faf-8a52-cd3a-8e29-24b9f0bc0215@linux.intel.com>
Content-Language: en-US
From: Alex Yeo <alexyeo362@gmail.com>
In-Reply-To: <5e490faf-8a52-cd3a-8e29-24b9f0bc0215@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thank you for taking the time to do a review.

I have submitted v5 here:
https://lore.kernel.org/platform-driver-x86/20261203085856.1005881-1-alexyeo362@gmail.com/

> Avoid "This patch/implementation/series ..." openings in changelog. Start
> with:
> Query the firmware ...

>>   - Used DEFINE for driver and platform_profile device name
>>   - DMI quirks restrict support to tested models
> Drop these 2.

> These two are overly verbose in the current form so try to shorten them.

> Write all these on the list without bullets points into normal text.

> We generally don't describe algorithms as bullet points, using LLMs will
> easily get you wrong when it comes to this so you need to pay attention.

This has been rewritten. I have reformatted the commit message into 
shorter 2 paragraphs. I have taken out those 2 points regarding DEFINE 
and DMI quirks.

> Can you send v5 as a proper series. As the other patch was posted into the
> same thread, my tool picks it and not this one.

This has been done. The first patch is the platform_driver and the 
second one adds support for the CF-SV1-2.

> And why is this still RFC?

This has been dropped
