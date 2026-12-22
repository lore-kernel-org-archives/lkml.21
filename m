Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941818;
	b=D0ndObXtw4u4rUkqDfm2s57T0hg4zxXbBWj9Hyfqp1CzbewBqsmog+QfPyIcrZdDR/uj
	 RHkt1HAThGTY8gaKilIfiGenegZMAglvl4dxuwVXbAXwVnkN9PFXeSpck/skrbW2ZiU6s
	 1LJo4zsBLN18z3MxIQrj+2/ClJOhi4zjswRGEAQvoFZytZbhVITSaNBoF04aLOgNSyDQ+
	 4wqAloKc31H+yB/yEtmtSNe7/e6xVhuWfTVZkZWU8lGmHosy8HltEqQ4XukTsoLN5s7N9
	 S7AqW533XGv61niD+r9JXUTayey+waicsekktCaFb2mT5BsAMafDoLzP+K39L5H3vWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
	b=e8GvWWpg/dOx5RFTpcbpkZ36Kw1yiiWdSzNupnsG0gxA+PujZVe1KgP+WsBBUR3O+lrP
	 cFvQ212PYnRwFzZw0KlRHN1synlnwXRZcMLWcVq0bwDz8PIaJpjETgtcviuASrT/s58nu
	 CrUBuYOEtvx2dmsbupKnj4EhxOXq4Xx8SQnIHvRpfFKDhJbo/fGd4dIfRRVmuVxS298ZB
	 Hbq2Flo+RyUz2aOSM6yut9RxZCQZLhUm7vvzozJsLAXBkjWTyVrL8GQL2oulx5sP+B3uI
	 05Y3e94+eBSfFUhXtNKL3C2GwsALeKV1zYRjlGQV26RqHIo7DzkMD1qWj3g78aAikpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xW1+/Esv";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F08606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F08606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW1+/Esv
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso461340a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941816; x=1798546616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
        b=xW1+/EsvpDF1/3yyG56O8QyszO3MgneadoX9A03j5UEgyTWKYNZMETEmwHwEp3vktw
         g7hVXlEkpxw9NpjH5g9A+dlZzOf5ge6gudNC05xWRqYrmubI9UW9sZrEhAN2Oeinx+P/
         hbAcFnyJNN6lsy0kgTsH0KUVUx/lDdYWmTu1jTBQ856WJ/RCpZre4YAkex+AMxGti2CA
         dHO+5gC5rWq6HVZJom8jYp5epwnNxAkpfCHTkFb9V4+pQjC6GUWr0QpLq3/4wDaCnQbC
         6Qp9c9BWvXc+8R8dZmFWHyqfmTx/hax7tkTt8UFOIt6UuC3BkeIDDOs7HZJdoECdSoqp
         u/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941816; x=1798546616;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4HKKyQKPgZYg0DY7Q5DySHEwTnaWiMhxtR6M9Pav390=;
        b=GVk8AxTP2IU2I5MV5WoFKtjPfGKpLDshatP5RxNxljrhSMxoAcFuXi4riqTvzKeHJ3
         sHUbfw5QN5f7zu0TU9di0BvsbQFs40TBuWnDtGMS1khkc2ZT8TNXyQ5GoerpjDJ56JKV
         hCjsrfpwZsk9hpuojYfr4Z7qGuIazb2jfqAFxiYpfyacmZ3bYySKF+2mqJgROTZfwvt4
         6QsqLXrJoTjuE+4aJuB5MtjjoUHAW6xTReSy3dJTP4vq5p1xQaNIF8ZFooKVmcVW20xb
         iJtk6uGoMigmfc8NE1hom9r/RAlDYkLdFKfp7eNzO/R2tcBYo64RKndcvSvFw/sM2f8x
         kPmw==
X-Forwarded-Encrypted: i=1; AL+hErFZ5iW42PuYcd9K5FeUaMtZ2/5/TFw1HlV9PruEQGLdATx/V9Y47BBs98SMp3Egm6htFxVF7aNoKjSJkpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpK+vX75yLyNUK66Qd0361eXk9sRtA13YVNMMe3attE+6lAK0c
	zXnZ6yNLrmfYTenNfYf3BQoN7m5ZGYVXi5oqTOrguCFu9gw0frnXBge1
X-Gm-Gg: AZFdTZeBB9P411OMws2XQFMAjWoWuhvO9mqM2RnfDt/Sb7lu1cX7YRfTtUBZ0EtHKqL
	BaNwpkRatT+0A9k0gW4Y+0RTX/3x+aiHOmSTV901tvnd3QeKCa3P8+A/lhCvRvC70XSrp1pj3bv
	Y0BKQgxOF1iJypi5439AOoC5AMi0f79112wevtzskcjsLBhvX1Tr3c0gyzcAO1vsUgWmlD3joN0
	k+z0ba+CN+XHfi9M/TTY7995AwWBrNdYBHMEdCdnqXvjU78kKNAKFdyLqt+UfxDwaG+7j+Jbnyv
	GYZiD8vEUZBveQ1EJPrrnu5k1rHeuNeXhcNB949qdhWXFi/GgKYJXeVAxpj3NikNuxhdKFnDfFS
	t59EhwDz/NC+CJiD3jMYuSGKIG3nq4YxuykXJJI4osUrhrB+gZcN3QRw7/Ur8fz1c9wO2Chs09W
	2KLNP3gkg7IEBDg2DtbElr5mupEqxx6wGglqEl1sJ+4WX6aey1S8FfErxIMo8CW7o3OJZAPsuyO
	yz9KU7s4Oq2/g0tyJI9zT2Ozg5IE0fhvEXlxADAEDABQZVLypqHiJMsxMsLVKVi7WdAQqTQWePH
	y3Cvycg66L4KOUmNql3kM5n7qoylfWZ1/iOrNdKg0RKQ4HhrYBGp8UpaNrVe8y76Xe46Qw9knW8
	uTUhy3Ymm
X-Received: by 2002:a17:90b:4b88:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3bbbb4ba889mr1907054a91.35.1797941816441;
        Tue, 22 Dec 2026 04:16:56 -0800 (PST)
Received: from [172.16.51.50] ([223.48.249.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm16624661a91.1.2026.12.22.04.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:16:56 -0800 (PST)
Message-ID: <eace099c-edbb-4cae-b356-91adac4638cf@gmail.com>
Date: Tue, 22 Dec 2026 21:16:48 +0900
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
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 00:49, Greg Kroah-Hartman wrote:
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
> 
> -------------
Hi, Greg:

6.18.71-rc1 was built and booted successfully on my system.
No regression observed.

I am pleased to see now the distribution patches are no longer
necessary to build the vanilla kernel in OMV, even though I
have not tested with 7.3.11-rc1.

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

[    0.000000] Linux version 6.18.71-rc1-myllvm-g47c8b367caa3 (user1@omv-zenbook) (OpenMandriva 23.1.8-2 clang version 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/clang 4998b793c17ac742a8b30428c93d882c50fe7fce), OpenMandriva 23.1.8-2 LLD 23.1.8 (/builddir/build/BUILD/llvm-23.1.8-build/llvm-project-llvmorg-23.1.8/llvm 4998b793c17ac742a8b30428c93d882c50fe7fce)) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 21:02:27 KST 2026


Best,
Joungmin
