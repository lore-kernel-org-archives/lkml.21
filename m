Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893588;
	b=0uOojbXIkxWA+utllgWd58KBEiwHxH9kSldsV2zdE26I4LVux9zz4rS5xHB9OZeOITrj
	 JuMHZLALGK5NR6+B4EauILUogr/RA1CKhEUsOZuUyYg8rJBcUPzPEvI5vkE57GByI8ih2
	 IFtmYa5+A3Z2VvrZ8sqQle66DGH6wLBMD7/GROufgC1wzdpB94/QkMB0z9+9Ziwx6ZaRe
	 keR4gU4mu31UuLIOpa33xtst8wFfhZkKaiDnj8ZTiRhWmICB+JpixEFOmiCRCKdsFUhx1
	 DY2crQQkvWfPx4fNWOK6XNMYg3vwfLBToUOu8zbehPxeFnT04GLD1ogcMbSqZxa0vnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
	b=IFiq5P6gW3w9E1SwHQyx0T81Y9TRjPDVtXmaJ+rYXrtbL+zlRLM3pNX33OspOfgR56mn
	 Ujo40HdbSdDawLqkD7bRXj9jL1CCOk1R2ye4iKBaeFYqjb/yp1kY+xREW6dyCJLVmeLuq
	 fHMfcH+3adwzR0+z43w64z8gYsR78ti84tT/ZbOqB+D0f7aza7xEMlNk3VO6m5QzfayF5
	 I0pdfL5GwE6TbiGkK7R81XKRa2Vo8vbheBINOIlgik0/chAS0EcD94xOjcLxjH3bKfZ/R
	 2aKHt4YLGD9X8urI1aSLMXrnWaVlMndl27zd2gUJsH5SoGaAydk0totZmU/gJXL1cIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOYSY3dO;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F494606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F494606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOYSY3dO
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so284462c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893587; x=1798498387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
        b=mOYSY3dOJRX0PYSumL/tv96ekIG8CJ6qbnCVw+/Zd6Juij0cnkNjWmorgrlWeATNfb
         rcwwzX+ORQc3x0A54v2Vu06V6wJOF58RyN+GfPckCo6/BLk9wqpE6JClWXAresVzjMDE
         gaNBVItYYcQFVjtnC77Tq4wmn2nm5Bgt0qFVtXMPzAaZ3pgZGXGpwdjq09bamyjd4S4K
         ghwLQ6gccHzGO3wHVown/VK6H1WXNPTvcywukrSGjxLyIZ5v63xW5qIzZpvI8giTHG1X
         RBrQmNfHY5gSj4nAnG7L1NslZ83pZj+COLMp4he6//282XyF/kE90u77iP7NIX6FYrQo
         cH1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893587; x=1798498387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us2dYW1fdn7LjMw2cUejOIfGqEcHycY/575w2mNppIE=;
        b=dKKLCVGlr7azuA855GZ/riGX1dfLVK+ZszJZkSh5oZ8ROS3RGkBq/gnBrm0nOW02Xz
         MafewyaqkECFLOo6btbMyCqZVmVnosvTpbff4/7PSMuLryv7gOhwwkO3CxfOuugTh6Se
         WT4W6LHitJYfOtKifKwxwdxbMvLjgUUgQNLUXClRElccbuebKt8zws2sQ8KddxnZhUqE
         eM2j3p+TYbJkRSCyYRnCRhnQvoYVklxZRX0yeUllb8jOklCr8IC7j4UeL+Epu7HDCjRW
         6xOOQK3l+rw358cbPpNrt1Kwo0n67XunYfg//L8CvxEZ2eQXKlx/PuAJUusX46Z+wAQa
         PI5Q==
X-Forwarded-Encrypted: i=1; AL+hErFeW30fI+K/7Z5npHA2IOdhbI9D35KQ9gR4RcOzo1iIyccxOC1FkjBlD6gwFG95oK1dKEJKUu9aUwBdHrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGodGC3Iw9XmxgooZUXZtExAYsPZViQiMQRjW8/eMl0PE2wx3qv
	GHFxGlWLlf1ylo4W0jBU/xykbRRlZOMSVi+1wpWTMdxinVb/Y5biSqrG
X-Gm-Gg: AZFdTZciW7WxxCHuAVBw18WgEH3sGrKSgpdEtTy0PUIpatYYTbxK0Xusm5gbQCnIS9A
	TPMbFZRuxbPQpMqeLhdRpfIS0PZQsok6pQFvHND2rcyFA1GgMMo2K1+9KulpVSJwgZaWXBC5kMA
	oIG3hs1h9bwkJ0WxdUT+pqcsqIeLWikNkl2/VR8ytL4Jr/MLDto3/vjv0Tg+TkJadOJxLJMcFQd
	CLUpmhNVQ4HrsFU7AIVwy+ZePFmADhpFSzq0sGICcRt8OijQWfvWHHsC1HUmXIbjqCdt4FzkY/i
	cG1W03GPxZ6C2EzYnPUmT+QF38WHm6YLSUQpZgxmex5XJVJL92QVVg1Rkdf0JfTs5eODb8rJ8Nh
	1abipNkFvQD/lJFeyppHs0+YF+cPHI1VFOFe6ZVVlZvim/XLZSQtbI9I61EnsmTH28nBPYpzLkj
	pM/zso6ePNPKRV0iE8x/bW7oPAJzZVQh4iETBWSa6sRWrmOsSP62iBwdOUO0TW0KUfCB5F/Zjtx
	MDNO8cRMM+L2BD4q21SgdBJRwjauGfBnGluIQW/D4MxVf7fDIsVuXDRcw6xr7MjraaWeVX2Cs0T
	SFhuY39XDMPmI727q1o15HkTJ1eyI5Vi0m+OQjMNh6j2r5X6C6YxKc6/VJBCjgj9Ts3T+qxpTAd
	47g==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr42291eec.24.1797893587089;
        Mon, 21 Dec 2026 14:53:07 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm27695256eec.10.2026.12.21.14.53.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:53:05 -0800 (PST)
Message-ID: <770aee70-940e-42a5-8d6f-d5cbffc16169@gmail.com>
Date: Mon, 21 Dec 2026 14:53:04 -0800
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 07:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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
