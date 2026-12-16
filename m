Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460882;
	b=JVBGNcX2/cS9kK69B3GmtSEdGqkohiPqNX3yeZ/ViVvh3Bf7wY9BcPlHMg4DMl0PpJkY
	 oldyqupQzMhgjrPdxzSdkua/Zaoivvo4kPEUsNq86BS2jRjnL57wXgyHdDfkpVhGBIcF/
	 Ky5hZm6uFQOOMmkqO6ZeCLkwmXj9xugql1IGCXk7giRoPPpY5LichVYEHQCEy+s836xk1
	 TvWc4H39iNb7La8RmLfD1EiatIB/UYO0QJF5lJJEuKXs++k/Z3xF1euggufwQUOYUhf/p
	 jEmFrnsYML5yr2y3kLyU49pUIxCA3TGX9W0dnudVgK9MQoi6AONY1CPvfLH5h3Jx9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
	b=2JFdCSnGSUD3BzYDCN8ohgdlW8pfMokHybEvbWyYe3vZMvsh/SOOgEqhhejzzCJiCswh
	 ojJh9rOKuz2bg60pGjjbgQEFgIE7LU3VIMNW8BVEDrWIl4+8Kx+w6VzCt8OLyyskSVB35
	 PtemZWcSeOhas2/NScVrMB3DP9l2rWv4vhyU1RWKuA3iuvgHL6V7cnl/kCYhdwE3hNP2J
	 ZPlRLiqQ/YxuUsh8z2EW0sQOgWbdi0beEvkVaeIMguMxx89ZbrRSu1EdcYR1geUm7xdAM
	 aWriH9VVCUL9XDYHZiiryTmB8wq8ttXqJZ5P0QHK3en8QSVnDIgu5b7Gsh1ZxCazaVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbwNSNz1;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B802C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B802C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbwNSNz1
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eaf398dd6so1086481cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460881; x=1798065681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
        b=nbwNSNz1/AAanzIJxHdEAKkcF0x379Hryw7t85YdCbWzkjV5e24AoAybj5RJA8VwsR
         aM2IwHZrXCKLg8Hc4srbq+11x8KOlPHX0UsvGpnAPriMfGZZ5j+X+pynVJtxJ+tJDHux
         Kkw7lnYeGRqVaY0kDuh4mLX+wbnLFKcXINg8I85gSXWpdphA8EYXKkKNRzCV08mnzZZ9
         duiel+z2ItWOnpTuOX4zHdUv3Ekq9D5XPkyGrQ9FFxTZ89ja5yIuxDR4FMXqJjdyhcqw
         aMrSiLxngFeaQ91oCiv9M9iBoUG0cetczRg4aqzpq4NvUnSdhNxwUoYYIKfxAH4WDG+d
         O/YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460881; x=1798065681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TzYF5fLATObnP5A4jSRpeGBjkmNDfRXdd6dt73v2BiE=;
        b=L2Gn+PlQVcZr/V9F6ZTJmNLVhOUxQgajVNKZIID4c6LCjr2FXUjGjdm47qpncsRf+Y
         oeFKIwX/gGLXJyi75eNIP32zZ1hvl/wzGHXVQjXDVWDSd/+/hswpvMTWmcqNma2XUwDR
         /rPoSyH88T6ejJOEKu3bHNrL11IVnlb7jC8hokx6OUaS0d4GzV9fTIETyU1TfJevZERR
         ka3ERjLSOsPcx1Z203WIInFP+4zP/tSG2PyQSHdINASpHM5hfUCuLcqeRxSk7HdqP9Ee
         5SfsSciM6bweHDHUUq/0J28RBuScM2kjqNjKPRnzTAGMGjn0MY2V88yL+OaZdvzA16Qt
         wFLA==
X-Forwarded-Encrypted: i=1; AL+hErHTtZIPmF1FHixAOw7Ks229b4IaXlVuqQe1mNj1PZwQtrMJKCHaojbWyA563YBisJDcakHOdAqyRmDm+OY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw80cUglUyyagDms0/su0+IBIgtboV+SWXWTOzLY17luRR1kFc
	Nlg9PD+hUu/ccW0Q5WJa2yLag2W7UB/QUtqAbrlbzpFa+hh5ZqsSX7wT9BNo0w==
X-Gm-Gg: AZFdTZfsdASuBxZkf6gvuFdtl9VWOal6/PmLjk7gTXJ3N/mhHrK4nHTODFNl2UsToRL
	EUeGmdWl5VdNkvO7Z6VhWQFbcPF1d+dp2tyfI68eMs/+AImuZKdcV0JjGYL4XpryJr80kO71Cu+
	htw9AYilZP0bsUlZ1EFvb8IPLg3UVZV5KwcktTxwcs6WzXUvwiqGDR2o+8Yd0Oku7CiCX5vHJk6
	/u7mZhgLPb7veDdlmN2lRl4S4nRnTIeQUIC1dikiTspy7tnbm3J19n2UAqJZC9B/UK0/5MEZYS/
	d9v5NgPVofrE0R0jbfLNb8KpFtFqTjnXlKsuOAu6Og6ZSh01pSG7r9vo/Z3ARxsyJwDNaEDxFt2
	7aCYKJCS8U0nWVBteI+5NbDTBszP6KLDMzzm68eMS7Z5SZdXT1VSsaJ4TEr28TGy/pdBLFFzP4I
	z33jhQfgCke4ARUOE4XmzwiJr1gbtkTRIZzDEu8fAq0lu7SU81n2JE1axdaXhbesst9z8fQnmXx
	Ipp6Wjw5LNhy8qkPDeGF0/Rni+B0OrTXXDs//n2dbq+jo+XHrZ9648dDoMvw2hk7bB2ZCJGEIEL
	YiYhkFOXiDmAs3qvCx6q5gJ7qyHu+V7qFmGLhUXYu1uZgEi4OUBMa7z8qUpK5sqTm07vc8Hqe5V
	CrQ==
X-Received: by 2002:ac8:5a42:0:b0:55e:afd7:a73b with SMTP id d75a77b69052e-5603fe1f92fmr59066611cf.21.1797460880433;
        Wed, 16 Dec 2026 14:41:20 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ccc85sm30181921cf.24.2026.12.16.14.41.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:41:19 -0800 (PST)
Message-ID: <7cd4b300-8302-4a41-97f4-b05afa9f8e35@gmail.com>
Date: Wed, 16 Dec 2026 14:41:15 -0800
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:44, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
