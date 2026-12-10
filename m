Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943429;
	b=WBEjx6Sh+TzIo+jiV2S/2MahYeS9TYk92f+mvjuUqWSGQ+Cxv9A/eOIPsQKCjBhqDcKk
	 zzqWcc8zk7WUp1T1kLdtJaGIbr8lp6hcRaVB2K6pQzazs9WcAWiMTnT4rgS9wu2ANckVv
	 ZYKRdQjN6je3zXZaasoy9BZ/RqOXmL3nXN8YQ+GYk6wDVGF6pEGj635pPGIMWee50E0qE
	 d4RvuyLcogLCWgPunTJndJKIRAOvOJgBgjn38quXm+TsbK8WUl5b2yrd568ZPTVt2WNZ5
	 EavSOdvQbyBTkRG8uAdMDOpBY5N0gQC7QN9Nv1GIT884Ct7RQwd3rKGTui/2WA8wcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
	b=Am/z3dTfVeSdtQIOFKB69I7WpW7H7iIP5SjCrlThmIQQ7vzG8xcrm88sebne22wTzY7m
	 mpHdTyVxk7fyrD7bXJcQBLLzdgn/OJiKhf0cyswDkXdr6jEMoX9UC5Zjdb9oUaq0mm+u4
	 TaqpiqIfXzhltARoI4cACBw3ntiRlZfrU9PBxD2z0uwSrktSKb0d7xW5tyqyBFE0BCpOI
	 L4FXEHLPavPSMbZgasM90IN+TnRCeqwg56o0vs03X3J32UVHZV6zBYMgXBrWo39xo/Xhp
	 x9WO8OO2X7lJ/Nbp15VwHbbwnqGAuSs4pLVzL6YePrnNopcOwpKWzYPhJ0aD+peq3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PFu7OHtf;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140A1606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PFu7OHtf
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48eee44b908so116622fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943427; x=1797548227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
        b=PFu7OHtfrkDBh0amjTtOZ1tCJWmi/LzuUVkbKwjk5GPMZ7W6T/Hb9nZTY7AVfwbqG+
         0YCXJOHGrR4vtDkA3zqc0LkP3Cs84tstNC+XU9RMBuGoSQnEvIoRZYWO98SC3I6kW0gA
         rFn2d/L5Ks9JZTijhLz9TFZjHxuvxRLImfXhM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943427; x=1797548227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
        b=rXcQ+DOiKrQ4MPioV10XNVZ6n7s8cK46Yt3Nyy+C0xzHt0666dyl2S/TV3Za1jTiNk
         Wcn5QvFTIdjV1OGnCZlZnNYQuGWsgPUls7wSx4cWmGaQqHPP6ibF74BD0j25x8ESOo+M
         v0NHw8OKqxGIBOhs7Z/Kb2k31NqqNybm8eismM7vcN8fZQ5xmweITHxFPvsfgCZzqppG
         tiJxLVbDB79pY6qfI3K2YBTAvaH7mJwQfl5YbLT61nmEE4PKsBYIDG2JJLyPLSZgRrR3
         ghKmM4W3Ud2phxB0aX77zd2dIAbQ+rHNKCQAsxDFae5nsD21HaLXd3oz440PW9Nf3OFS
         B2qw==
X-Forwarded-Encrypted: i=1; AL+hErEHG6ApJIJ6hfpYyXKOkP5cwWL81BKpox7+HHdK/oOTxyx8bSQvs/YGGrSeF9aEcr4Rjt2kYciyF6PnJFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Yp0d0GB3HNaTEj6cU78AeJE203dQqecbN1N4hvA1DX4ID1mRm
	yGycb70edkEag0tB7ZZymOyR5kHO4t+GqMbKTXn5VFmutvV37B7WEiBr56XAXvDBDmU=
X-Gm-Gg: AZFdTZfX7OQhK8q+pLTwqZXOxxnssr1K4woF/Z2EseL0Mo0bBCK+Pl5Eda5Trr6Q8KR
	9Ep3pjIhcoKtCVRM2lW4dkb/nOZkFIKCJz7g0fvpbK/MRrev+OFvVTynNfFkbyUO0DEDTkoXSy2
	2OTtfVZ5SlWfo60Vjsky28FSS0f/zi2EGBEJggCsPxLCsU05TC4lMJPtjC9HxaXKJbFrFafCx6C
	+w7XZOUj0bi2yzM86xgrFrz/nRLSNWbMOvGmG20hcEBbhlNPAldcEo4IgYf6GggMIHOaUR+5kOR
	8IzxDj7EiQV9S1XnZXEKQNbvnU/R74Dn0nC/kGC0TfGYzhZoGstZ1L8GKLc6NpI7+/qrPoj5yUh
	6hK1wuPCXBcSGmHF4FQmHh2S1ujxTX4pfWZ1m64OwYi+2xncudXZhnk9WjYR+rnN9wr41PHZES6
	+ZlMJLiCI8KoL63ceDj8OhrN6Nfz5p38fIvXleLob+xe00c8/kJzcrMWq+MKkBEg7F+8O4LFVJ1
	SVXxA6PksiUMWumnfy/up7wAihThW7MRmp0/ceQNGAOgfEb+KZKuChRGKMA07HG5hGUcEJtjags
	+4bm9IuxQMQZBfriS5kHWTUHM7fHrP3GRWFozw==
X-Received: by 2002:a05:6808:5398:b0:571:3ee4:9a63 with SMTP id 5614622812f47-57fc637f406mr961745b6e.52.1796943427060;
        Thu, 10 Dec 2026 14:57:07 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc91bcdd5sm257006b6e.2.2026.12.10.14.57.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:57:06 -0800 (PST)
Message-ID: <da024aed-fdb0-4d2b-9d39-21803854a832@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:57:05 -0700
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:25 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc1.gz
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



