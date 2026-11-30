Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081766;
	b=MgSwviHwwnXZWT3ACMMId9pJIXB15pTJlFAQ9pDhbkbWZujZbF7lBMq0F2K9dBUS/4t2
	 v3E/O7nSpachB7PqAkoSw4ts00xmGGtXQ7wZhfGd+ZDU9K1+sxdEkuLrR5WErW7Aj0kuS
	 JIwxxfe+Yyja1kXNxnIJIql2GPEqFpdjeC1hV4vWA6N+5UXygonfv9A1Zqnfra+m1JZG5
	 QAfNCpHgEA9cF2wNgruYcJF3tGe3YMW8BLFxSWJO0jeGMBHU3Bcaq7czzLw1NfyCqClAZ
	 6Jqw/wER9JenfX6IKJOeFcyh3omrKzcbm0rXcJwsn8tMU/iZOLW79xfncK27nNb4Krw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
	b=dNplG4YZtoguxwHN+jwpvqxHEzgvs/9P1v+0gOXjYFjPboxU/OR+zyd9NQ1Qu31kXUZD
	 QL91QwXXIqmq6HKjgyHNjXHVeTEy0FLN3QYZjtjJzppV3hBbCwhtzWR/B/oC4gjKwUTxb
	 PPaFw4ZWb/1XhFTdwLlQ85w+V/QMWH+pOM2eg0uXSmWIoeUCLMKHGtEusFe6Y1OZ8nAg7
	 0l6p1tn6G9VnA37AIu8821mey+xxxJbonkbp93i9MU1LNecU1c3vKJGH9P3QeznJsjcaY
	 9AtZFcFFr1YO4ikpXx1qi9ucEDRqFh/o8nFthu6t2iblsnx690ZQCwE9RJWrzcUf5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzNeSJzY;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C3C606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C3C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzNeSJzY
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-920fed989b2so104062086d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796081765; x=1796686565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
        b=DzNeSJzYxdy5pJBrlWdnqkaYeueFT8FrhYTSHZPEb77xz3Jdq0w537YhZRwPKYs4U7
         1KAD5mMgYtikSMLuxjPaHsWBBM+x0HagTHZ4RqQG+JXeikcXjFH7ha2OIP9taz18iy26
         pWlu3WfLDD+ZWIpLka7qeDYjX0kFZp1P/QUJ9k7/1SedVXa3KO7TTnRHXo6b2cxTpuuN
         aQyUhVtyu5PorHsWSOdHT4s+0PzwiI+yeJak1Qp4PdQjR7p04V52Oe/jAhKr9jqNod6A
         q/ed9QzAWdKa7CeyNcCzWz+aaodO/vOxSWA+AmGFq7LEU9fAclzqwhnXmGv4zdxEfaMW
         qzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081765; x=1796686565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
        b=UwmQzlOy9WyF3RbAchwcQZvN+q6rc+Ec071aXDXLqRQ77dyEOYbgXSKBTSl5PZMLmf
         wPrDkGB6IJTA2zgqWikek/1pIW7eNSyT2UkkJiSLYNuIk1Zu073A6oh5x8iw9fnPxp2S
         NSZ5JZ0wa52SmnLoDHeemYW91sRnZ2Wb9TAIYkiu1CZ6fBDwrZAWHM40ixetVWAU9Ipt
         YVapKzTo8EiJfAwe1WWpA4TRkc0zILLl/oazRP/Nev8oEEkFnjAMtbxzy8r4LULhTmS5
         bWBw+qlIF3wKWqcVH8uByEVZIwbWUhZwVHTY+NkLYmpFyikTcYHqyKhpTatybDYzjgXl
         Pp9w==
X-Forwarded-Encrypted: i=1; AL+hErEa3ftqnncuosfOSSK5Aul1kNGI06mzgTmx1GKBzDDm6gSh2r+ewYpaiMNZ8pJq0GnMp/4aVgiDGG9Kzyk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+n0BTPKh8ZIAs0OokZ0JQ/+aFANZF6CmbS2eZzPN7S3srISs4c
	WBnySKkCzqhkE6Oye1YIlpn97+oPGeQ5Drc5pUydKpJbBXcQAMxBCH4v
X-Gm-Gg: AZFdTZeTCHofT2ecsL6KEDI1MJPeqN7+yupd2COcCNUoLL2glcg67ni7ALqEFY6JbDP
	bDrw89J1K7dvyJrK3TzcPGdU6PAWQm9eWTWD08mG8VHxY1DSJMbKHE6coHBHEIIqwt93o1nVHlx
	emulUclUt/4ZfeXbyHRY1br5ETFJTbPlI3PlWxe31E7WDZ69YWLisGyTjNqarnd3p+kREGS2oP+
	GR70U3H/+8mkTYxhly7sKobIQwMN02eVTc7Kyb8O0Esxf27LB5XmHUhLLrNjx4dfAUrwlpMAgtR
	zUkZqsryIIIbnAwYkThf5+Jmbi/PZvQpjQOwvjLgXuVP2a/R70mnDonUX92BZlHuk7BVg0V5gZN
	RlL7ND8iG+9R/dG7+I4XmkjyHfOEfKvry67yscN3ip4om4F78liWB/OZHwgyvu9EPxwA5KxRAMW
	GrRu8MC8EFkjctzSm62PNlvPuvGOc+ZbkzabVy+jeppIlM60TJ/Xxt9YbP5N9HKamt+NsWzPfM8
	d/XwaOuertc3xgTsEGTlbZJ1seKgtPYSycZPzKO2fbtYNnNyNFJGz8kBtDJt3Oj2RKFDURYXIR2
	nT6ynF0VTfOP8/MmN5bae9qxEaCsrRyFmg72Lydku8fgPgmOiWzNpMoO
X-Received: by 2002:a05:6214:29c8:b0:91e:a629:ff92 with SMTP id 6a1803df08f44-92134b6cf95mr652309006d6.42.1796081765378;
        Mon, 30 Nov 2026 15:36:05 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm312852496d6.19.2026.11.30.15.36.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:36:04 -0800 (PST)
Message-ID: <eece20e4-18a2-4baf-8baf-97d63d27f24d@gmail.com>
Date: Mon, 30 Nov 2026 15:36:01 -0800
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
Subject: Re: [PATCH 6.12 000/815] 6.12.120-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261126105709.009001842@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261126105709.009001842@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.120 release.
> There are 815 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 28 Nov 2026 10:55:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.120-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
