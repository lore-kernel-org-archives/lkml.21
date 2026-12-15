Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314393;
	b=xJ8A7wF3UhBxislnrxTgkZuEC76R8HvVeUIDZZ0WIzjZYlYXngCB8Lqp5YhFo26aZyHl
	 dbNto/tAlpzt8SY4D2ehZSojne7LygGxqzj01FEhtLXD5U+G8MH1lNOL6PoBMSJ/nMYzH
	 CzPsWAXONQnmUO3JzEGObimaMbFUcjjC4mHzCFBninHa3ewiIonhePEBTBoB8g/I1OX3D
	 RrOXEPkPgVFK3wrjVf9e5pFXxdkZZOLAuqwUaVsXzpwhUHmzVx3ty3WwgC/Gti8Jx/QQx
	 BqRsLillxsnv2ZQ+MXpnLyXdRMNf34fLsBXVO9iZO+KRG6RFrrx7rAMHrEn7aXjxiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TtdbR4qFODsfXeXlFHCh13LOcm9tltZYrdg5wt7S4BU=;
	b=lIdcVL5yo+s7BIXqBWef26/nl/V77fVZwn1u/4cxOdTt7hamo46ng1b1W5iY6pEwkycU
	 QUsh1tgIB22I89dcD2U7cQqNcFhZ1opwaV9SvWVPG9c7Sli77COKe2BKf2CMCgn0xGE+a
	 xK229InLBf4dqxE9gilHT6NzgO7cf0GB5JAgevXmfHpyww0juOzls4V+hkBy1riOqeMJL
	 SCsyA4wwh5EXU4MxXv4TAKGyCAQnvWweJBKgEx7O/2cbUw7Oi+yAFGKyenQCt41l+pJhP
	 C7OvkH4L0pNZFyxo3GCw7SqB9NEAqu/dP1P/zSCXDOzWY4hg2IlrH/YAjLsIajk9oNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BVk3CFPz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5799D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5799D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BVk3CFPz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so683578eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797314392; x=1797919192; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TtdbR4qFODsfXeXlFHCh13LOcm9tltZYrdg5wt7S4BU=;
        b=BVk3CFPzPWxiDR2Rb2wxjPm++oVRxb65euUAblWpGUflzA9mkonrY7u4G7d82BPM2K
         NQENApkv6/4QxDIL3P6Mcm4jEsjSdPSEaMFG4wTEJdlmqlIHCcxADRnuxp3XLi552hbS
         wshQrOtUJDXKpAJ+i2CCSRqN7q6oQ0nTv/Am8XuswU19XzhM9TaE3sMWngGc+SW9SKAT
         LP7IR0vwv3qpe85ljse2gWjHx1+t09QKUzkV9gO1WldD2eR7XOiYKjjD9H+aXd1B1qvk
         oQJxtQr4NDIs0+y7mEp1IW4htOBH3/YASkTe4Tng5yypS788kA35jfjt8DdSUDLtSizN
         +3tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797314392; x=1797919192;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtdbR4qFODsfXeXlFHCh13LOcm9tltZYrdg5wt7S4BU=;
        b=q87/mTQq2PKgfssRAJzTIEqmnu8pjTpPDUioJ6KaslG3G2/dXt8vo9A8IK6+4PCJAD
         z2RRBvSaHUKLX9K7r6nu5u/rLj5EYEnK3UyppkOtLeGqbdQdqrSivX8w3WYouaLGA28C
         W09gzoUwUDH8CR2lCmwlaLyQ+DUyYtKbjSRtkBzzLabyI54FSCtt+Yg0KHOGI4P6UEii
         Ori8qa6TuuZNLg0eGUbKuhYjjx7Jz4g7NsSnxYyLs3cFjx5Zf961POVDIVayjRGOD0lt
         sindvB+rKYQwAibkILvm8jbMhv0N1sBlqu5bLwzONBuvq9EEA9UY6I/GM/w37NWKjbnM
         LSuQ==
X-Forwarded-Encrypted: i=1; AL+hErGrSMcITB29YbskOrUSS1Vkn4wZGWXk9lFcw+2QmKz8Ap9XaQdC2XaldbQAxmSkiQYhwqMzFHXqCH4+wQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG73HtzqefOYVzh7uOQg1I6E7BUun/0FL0WE4aNNHKaUOK4Mlak
	KPjJuZjxSwwjADHBl+3og4+iDdOTtwu2lvsNrwCErqs5wx8mLkUDOUtxPsAPg7RFiHg=
X-Gm-Gg: AZFdTZeV8gdFskHmPTTkX+IzN8zRz904DGsAm3oWZP3r0FCRA1o5Y1PVCHA5a+QBD5K
	74SWv46chdhnkvD4lzPVJx6At5Mus1jIvKRJR05cbnydGLJuekk3A0875hUppz+gglnULUK6uYa
	kDCCo+CHZZto3HhxBj/o8lPde9waJt576p1q86jGs2VzATKaLFssXi1AgwWArBsWFz139C0GXTG
	Okh+kcj7B7OmKNMuzmgMBSfVla+IwO0W0BFhgFXJAhf/+egnqNo4SdqErIPEdOH8pKmZLoJJ326
	8+T7zpKN9BP+srWbZI2afLO4Q0PHjl8+YLIwqGwME1md/5upfrLE0IKJ7tJuf9iiXyAky45kcxa
	g3gE9pfi6uRzDh8jLTGKWbTZWwy6ajxTs6xHSPtQTV+4RgGKESo2HZe9qL5ty1qJXMjDsfkucow
	yBf9YgPfqISRHt7yVH+uM88yDkEOZNwyby8vPxHy7sJwv+XIEiKAObiKBVLzbzy1YDZogr2zHGQ
	LHKN0FpT8tfOeGxQnk5pUsoxUjAn5IbALhgxju/wVoHPfZCvmWJmAt69iJkb+03sUJa+nJ0OIKk
	2V3XjlCPEEBV9YjlwRfyCbGq3Oa7yjnhGyfYTbbXioUgo3igSveFQRDz0nKRqCCQEo2/
X-Received: by 2002:a05:7300:434c:b0:386:a554:1074 with SMTP id 5a478bee46e88-38a40b11b3bmr1421066eec.25.1797314392366;
        Mon, 14 Dec 2026 21:59:52 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm2016183c88.2.2026.12.14.21.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:59:52 -0800 (PST)
Date: Tue, 15 Dec 2026 16:59:48 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arien Judge <arien.judge@morsemicro.com>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] wifi: mm81x: fix multicast filter count truncation
 and allocation overflow
Message-ID: <b74nn45ognuit5sczufuvme3awd7wzcuq6fzpcef4wi2sw53bs@uvtanfhqhenc>
References: <20261214044023.209167-1-zihengw03@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214044023.209167-1-zihengw03@163.com>

> +	if (addr_count < 0 || addr_count > MCAST_FILTER_COUNT_MAX) {

Can addr_count be negative? Its just the mcast address list count...
Why would it be < 0 when we receive it?

> +		dev_warn(mors->dev,
> +			 "Multicast filtering disabled - too many groups (%d) > %d",
> +			 addr_count, MCAST_FILTER_COUNT_MAX);
> +		filter = kzalloc_obj(*filter, GFP_ATOMIC);
> +		if (!filter)
> +			return 0;
> +		filter->count = 0;

nit: don't need to set filter->count after a kzalloc

> +		return (u64)(unsigned long)filter;
> +	}
>  
> +	len = struct_size(filter, addr_list, addr_count);
>  	filter = kzalloc(len, GFP_ATOMIC);
>  	if (!filter)
>  		return 0;

Is there a way we can combine these allocs and then only init if we
have an address count > 0 ? Im sure we can merge these into one.

lachlan
