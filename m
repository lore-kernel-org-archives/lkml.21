Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488881;
	b=QUa5knK9thif8WryCt/uZSQvVPAAQ2sm7JFB8R2f3iNlWOiA+YilhUwL7elLM4gIarJC
	 LvFuivBgKEfGxbje1n+d4x4PfLHonc0BrFpxnIVkglFjZWtCwZGYBZKGMMjeT+jZQm9di
	 cwkFQUddLmYdqTWth+R8Yvg5nzfk1Rdi1lvaoMIl8jgNj4EoBHFG8k8WyUnQEKYitoV9S
	 QMLhabVUHjygLnMQZYZwlQ+dS1sgi9OBy97GIVyeRPxvUJm1zBEL3k+RUio/SrrxoXtDs
	 xHOAXAx3L65vkQc+w5W0w1RYuZU+NVeeZTEwvy6m1TSZKgJ45q7Q909zWiesCLQD9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
	b=X4WhPcmUwCEnfIWJpehKluaIk303LjMyOq2VGQjpSrnyN6br2KNzyTZ/98ra1bnthgxk
	 n/WwbdFWfjdnR/hrK895dAgyURZuDgAs5i1937SU+SIFHVhJyl1cMMkwNHHMlxU7RVhio
	 G6JJLtz2C9w4BgkoD+WQKh+94+RBqb/mXBdhcKs+igeyNky1tZpeiMVICV62VBJTGy/JD
	 7IRcfGbfYbdaJ/79Jkp6kuI0Bh8RVe0EJ4xWBZhhsQbeNgQ7LxG7Ie21xSWfF95FnlAah
	 HMY03J0mNLRRv44oBX7WSdle/PgxuJ27LbmAclx6aoAVQ321+2XoLfSQYFNG05P4r2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KgfB+FYh;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20209606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20209606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KgfB+FYh
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483c607ccb4so1092529fac.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488879; x=1797093679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=KgfB+FYh/6bhwIb6G46oZee5VbJKWaIWsVgS7zj+L78/mPp1xS8o8ypA1Lj8DfuOQA
         bog8k/NK4CY2jaG2rH2TbyhIMPzrzSVaBtodUCRISM0o5KMQHAAN9JkzxK4zW+OL7e9v
         12nO3H8EBJqW9FFiywOaSnLfNod4OHokjXm0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488879; x=1797093679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=q74tHkQvct9DHouZ+REhtZUQMHeMjdmi0ad852hnuEEB0Q4x9h6+yY6+iF5RAjLyKR
         tuhQ3QC4u20bNAqZnekPknOJF3eYFaBjThcTwfY7GHi7IF5Fa+MSuUz/TBTp3SIVcdjP
         LVw/v84nRaX3Q7KVdlncnai61Avzq/BY/F2oPcjal8pNem+MyU2NHCb+wC6wTRI6BUV9
         ywGtHQbvfGJPkTW4XHFST5opbcJmFYp6KEHdFZkrpn+1a4Y9rfPqAwECLsarccdKT60I
         lnjCN6vgpHe9Rb3FnNz7BqmgNq9/VpKW/z2oJtKicG/yH3ZfjqjNzSmjswDoJtHLIn03
         NvPA==
X-Forwarded-Encrypted: i=1; AL+hErH8ZSgy+i8sMPQdLQWQQbRDQg9Ivnx0z5b0yai5cH56lTvAL59J6d535PSXImBn7IA5t0iEkj2Ypailp20=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2hUVaRWADHSNWTw19IOHXwLvndUSTSkd9v5NCPiQQre+cGxOX
	t9hWlXK+ke3Czkkv4Bfszd//sDCR+4LtX1Bb74Ibp+TGMjyqFqQPFZlJvGtzETprQC4=
X-Gm-Gg: AZFdTZdfeV8lJ1BYP3BJM/kq7Ri+wyN1Yv35A751zKk/mssReaIA6Exg1UvfCQdONij
	cu4NNqQJXx3zi2yTZsah/AaLAi9t0XBjD8alg2e0n1gpfgT105fs5aV4kJa6CnzhaN1jdkyXJGw
	cQ6p1X3HVY/FuADppYxde3cNsiMbuLHRHhh/NuLksPNccHp5PltauNR7lmf35lOGDW0i+Sq6XgN
	q4EYxMFaqzoIEAU0GkxluTumMJ/JDBxOY5fr2Zpf9DjozgpPWLqk4MZvY911sR8mhbJfmQuL/0p
	Tgq1EtdEui/dtj1E2nbjCCoiRMNJz1O5TnijVGq4vBY4GFjkupLxGUYjPUprORfqdEA4TlISR8M
	HHbQnyKHj6GzWhdPQPgYhNyijw4WxhSjbwDrIxvnIaZJiljaGqGhnFh3kdMltbVaUOq54dZxdN4
	dlSpM8eDPFmVl+DN1+MXx76tDgwtMfwTUvwGiV7S5P4pWB0vR+WocIMbXUfB5z4ndVaRSuFMUG7
	b4NkL+fZyiiNi5EgxLax62RjhmmEwo3bPUT8q6devXRulhtQjfgPwCCXlJK8O0OzCWUvWaeMm/S
	Y7ivX83KZYlU16xHSjhZda0iirl/kAKwUCAM
X-Received: by 2002:a05:6870:9d9c:b0:49d:c3f6:4191 with SMTP id 586e51a60fabf-4e3d4e67107mr4753285fac.18.1796488879037;
        Sat, 05 Dec 2026 08:41:19 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f07esm3464786fac.3.2026.12.05.08.41.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:41:18 -0800 (PST)
Message-ID: <a0608c52-f256-4be6-933f-c09aaadad241@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:41:15 -0700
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
