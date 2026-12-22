Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958963;
	b=1HrcTlKL04MAOCkROOhvW5a+3sIMPlPefkzC/8M+PLZurkMylIAQipCX2hCzA6gweAQD
	 y378c5KQAaBBDCM6u4na1BuaYxQTqo+S+DZ1KVZ+Pocc/vA7rdCqGBkg8+nykwRaDZ8bm
	 ilosqJHcQ9vNqMtJQKBJDlbvlGfjyFgomEdtUYZdhiE8e4zqLhzEE/tuSsd5pccn1oRVu
	 RIE0Rqkzsu2Q5dVxuXt3CvfxnKs+yT4UWAuh+nB8RPj6IOfUGIXPa5NFX0+hJDTrN+Cfk
	 +vceMEnEyisk4qpDAvMlfwQ6XWEKw0zsaMzlhpDFqrG3ioSdsiT2XfJ0oSIYB4Bf80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
	b=jbzzvYjiCUllEgkmoOJKNMEAE3ES2DuGgMEqaeq8Ca1wQnTry4+DI0NA8Sgff9Oo36Ks
	 VoY/mAAgXBDoY0mO2bAeyI9iZkkxClIA9mVGuYwVSVu+ieHeAj5wG+rEr7vQPjtPrQKEo
	 upngxZaL5eoLSjwH25aoE5paO5vgn1zW6gfq61CfY5gbyjum9TmSsioV1/eFS8ckRRC2q
	 xuYU4HHKO4jDP2yN7pwKCKSGdk7DsJaJmmI+VXMVgyCKQ1NqA6pHYZqpZxXYaTA7MMz0c
	 ETLXEqoaM7BMaMhuC/eZM7IyMejdnvLMiYeFkhnisvRUtsBHP2F5MTCZ9Amek+CjoOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="krisVxP/";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA46606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA46606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krisVxP/
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f156ce1844so557017b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958963; x=1798563763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
        b=krisVxP/QSSJzIY9hS0VYOt2P/ApWkJyQ+pAx5c1T77gVqWcsLZZpQ+efnta26lWYC
         vyWrRVB0Y63vFbHHHfQqH13225vVKShPG4j2gtvSL/M0GQm+r7lYdOWWb+EMwUTCSiUo
         UzCKP7Q9LJ56PUaYzj436MO1zfz5k3vnB1g3CjIl38axNOQwtVl76lLf0+bXkavuzvR0
         2DRbmFiRWG0M7NQCJh68oi7ACI7ye+AGZ/h5i93sJ9ZhPlA2bU5Pf0WLx86+38Uf16V8
         M713f07jlSXV3J1gMo/n51Dcg0NsKlavwZtTBBiZpr0N/CE4/4snpLhJxykXzBjZsq4p
         nY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958963; x=1798563763;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
        b=dObYiQ3vP1WhWWsM3CUdHR9Jzj1lCFdl9q8mW2CldjFc+FjpR6KQ3A6kHjzVsMv1vo
         2p26Y/sJhmG738L4kJXhT8Hwt2TEFJB+gCYbOGSyp5wRm215PFN6qXn87c9CeGqjFHU6
         orMpcbvIXjT5ZG0TnawQSWeAoyyNtjTCbk5r9Q2JJjAyEMmmzJ0hmUg17rwvhoz6lNzr
         MZTctp9aEgWgnfziT27i578Ewbq20sEKnM6q/w1/6HhOzIRkOARgY3HM9OUh+x90swW0
         uIiKCDpwoiIlvgFd6yY8U8SjeuC2SpV5J92V92piDfNWyoT4georEqzSrrtIvBvOHUjF
         XY9w==
X-Forwarded-Encrypted: i=1; AL+hErF6Kdcev0N4nKJbYSWoNA6I3p85+3y01+q4JsgbBO0wuDwaZL7p6//kXxteUTT+zEs5P+asVs7b1pbUTtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIRVPX16fsBv8Zjk90222EIS5FdV44BdlrXDR5llLR6hKTmlSn
	eUpT0vxanzRh/BUXyGUTiSauX2cImDet+xkYYwtwWqZaexnv7QWxvC3l
X-Gm-Gg: AZFdTZchG6MGBdgFLRmefwHzADGlGsNG3qkDOeXaNDFFENvLAEsGKLuDSA8MT3q0Fcg
	ZdDf4nT4d4KorXHOsmLe2O9nW99XSriN/FKnLx3L3rjNPg7abXKkrSt8TGCdsRz1hxlrUJqWleU
	upRRNH/91FgPAwBv+2r6y8QOsXlVPmepgFVH4jxGU9iDIx/fxriNthRpJaoIUEisIg2VmCMvjWF
	HMDMocZLlc8HMIRHUlTGcRNYqcxrbO6SiCaDcQb7lUIEX/7BZdb+4rmSCqwc57pCC0AF/jyeUHp
	xzMpxQ9bKGRC4XIOzasjOG/EH8WZeRznnPGqcRjAmy/Fyb5AWAlBSNcTag893AZM8LvNAlHN/DT
	9uPymgUUa+92nOH5fmd1sfFONlUwW3PbaHRt9+1k4vbLro6L9Ck+NHTneKfYxiX2SxDgi939pnE
	3MBwjmzJdWGnF9Fmz565xEr1bkrFlS1o5/UQC0C5blifrrnrz64dBGAfXbYuQXlziyVSgr3SRqs
	w27BWhWnqxJeY7C1zibd1bLytCat/WZ46DLI1fYI69m9hHo8xQywDWHQcEbMRCMoJc8IlI6sQol
	pgG5KwLzFjkrX1TJU6mbQ4H9GNdidsxSNeLmpFGNp2YVYYIEAewCosgDuWqtRWi6tIgJEluo4VK
	Qiw==
X-Received: by 2002:a05:6a00:4396:b0:8f2:3cd9:c30e with SMTP id d2e1a72fcca58-8f274e1df6bmr2088854b3a.45.1797958961369;
        Tue, 22 Dec 2026 09:02:41 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm8684023b3a.3.2026.12.22.09.02.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:02:39 -0800 (PST)
Message-ID: <c35dc3c6-1252-46d0-84df-30b8f052504b@gmail.com>
Date: Tue, 22 Dec 2026 09:02:38 -0800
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 07:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
