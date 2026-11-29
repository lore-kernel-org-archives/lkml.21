Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956166;
	b=D2YjbPqUl+FxxUO7XjiJuq+39aCplLF6F7ktKajVcLcfkiNwj1CAlK9rZ/aIIXKYVhFY
	 6jMvPZxHLvoaHMDar4Cj6rHdpZXZC9U7cqwNfURnJUS1y74lXFFzOqFgKD5zjqOafsYz9
	 t9a747G9mUzyag7I7TO+x+bEWQef+zj2qUE20E2EJVu29xeFO4uFmghj29WoBYR/7+3y5
	 D7RxI1qbT7+W72xkyagu9a1K1nb7Uikp4JiJSmQLdM3kN8EJPvUXkU30RsmYQPMNX+tH8
	 hsWN0yUVnoYbWxY9e4rsQQjjb77d2pHPlIFE6HiGD9TeoWGNhMCi6ohdytt1uv5hLMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:To:Cc:References:From:Message-ID:Date:User-Agent:MIME-Version:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
	b=lPjZWRWyZjSPoWO+YYmZB0oPPfyTLIgNVuORpBf75V8sJ/pMYuUUL1MwV6tRY9wAg688
	 w9+5HaD7gURMphYwxTLiHcvSYUDGp2Ksp4RI6SizEwx6QY/ufhzilgH7Rauie+AmM5tjO
	 rDbYiq2cay+eDe2eSEnpy8XC9TSbIP9zP9VikbcQdwOhCDcNuPDUJYT7joMRyyeEjjdCS
	 hHcRWcZxv98UD7xke7RQSROIBAj6s2C8lCws5eHLL1HLCa6JIhJc2wVROJnPUJQltcP0j
	 Svp97snIsX0Gm8J/yxxnJDqES0uFO/iDloMwgUMMxja2TkXsYLuBsGe9IMvT+pHopsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9EUVhiE;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4658F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4658F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9EUVhiE
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5366ae57896so98140691cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795956165; x=1796560965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:mime-version
         :user-agent:date:message-id:from:references:cc:to:subject:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
        b=V9EUVhiEPdaIraXNO7DM1lv/BYFkFpNt4qW2oJ70moFr3Bx+RFkfv4sm5+Q7odlcM8
         HkazKHH9iWKZOGyqCsNYel8ia4cpz1KBY6IGhISE4uPw3ZyUCLVyFn22jEkKxraXRoi6
         no9Um6YhdhDDx0lqyEnNjrw0Ub3KrvR+9/fwupDIvyR9rabGJYtk8TS8C6VHVI2qGarL
         E36e6sZvbc+C03ZP+dl8yhN94ksDuzLFjSFYbz65sTV7cNnmJET3CGgUe7dzcqqPAjet
         ydexnFD2yTvpKcFp8mjheA4kyPG3kar2Dr9ggoHWwnYeh8SwciietHXr85AQNWe7AmPr
         NjQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956165; x=1796560965;
        h=content-transfer-encoding:content-type:in-reply-to:mime-version
         :user-agent:date:message-id:from:references:cc:to:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
        b=yiAUox0J6T2OJakcZVPXgEicGDBoVMQdPH939WSnLOrgU+SKsZgRXHgB0BA6gUQDyX
         SXq8qceDoCaX4fYVjARTZf6n/MotgP0LjHjMlMndIgMMXhcGgHRaOtu7MNOjkeBzKZXe
         Vv/iKE25Qczz3O6ZoMohSvkZySflChtnMx1jqNbqeXulzGu3l7Bjzs7K/3VhaTOChUpx
         NTjdweyWgTtWaRuDWAKxHS4tJNltwL1LUhrZ0Sk9Ref3Lv4hjTYhgyvQC6t5q33OsAnx
         zTBXmsk4KYHla7G7DGNvVSNioJDrNx4S/1HfaUNWdz7cR55WcOSjfqAkyGG2GOSZgqCD
         djcw==
X-Forwarded-Encrypted: i=1; AL+hErFwoa/ul1A+gtsItrdB8s1pILwNCQy8tGYS6H4awHHtSlaI54wSWOSsjcWn6vaIi0euXfyiJN08pzXD9e0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XM29vKZm13FBv3gAT96rUdvNzi7RsTn3fByVnQV2u1He1CN/o
	5EmhYKBhGhtWAsVv78pCmJ/LuHAcrJ4WB0Xv1TSVuSUEinySynuRlB8=
X-Gm-Gg: AZFdTZeHSSn0XKBNVFiGbHu70tGvVMgU3aH1IYzOTpqPEf4D36siUcydfLN7U3h637e
	lh6HQQd3x5gfkhrxUbg+RKc7zqIQCn9Umpr/2BB3pK/u3/H2pMXyXDf4e8yN80fqCMAInVOrm75
	cxq5ylFpHTCeeodswMIJ07JGDvnV8DF71zdNDWy6tlZLSQmq5JX8etglVzLebbHR27Gcna1ysd+
	BD9tUaGIXS8Itxj9/VPcj6HPSh7yEbBP5EzfXMRKvJSxlne6DIZpu4CW6nkF6zGGKUOQrpp5NCl
	rdmUPQbCggFetRnjZ2aOhYBBxHklQmyT24H4ZuGNYyFmFz3Xa1oT9kdlScuodLemiPW1R9m9xJL
	J985abLB3RUrq8XcJP6TIM1TZL4ODhmxMeQlxvPH1D+x2N4vminsMl8AcEdXFjU2RbbmM8ZBXyb
	JC4V14wUy4XN0wpBuBfKSkPkfGvutIU/mSTaPfgAirclJu6r5E+T0CF8rQomVLtxqkmIyTgJ3I2
	zu92HnhnA3kQyfYPCIbJjU9PBQzxCN67uNMd3MGMvW7mvYhIfhm2ALh044g3R0pBrBThGs97lgu
	NU1w3d+Qx1s/PweWF/e4iYVYZ7TBbsBnCOQV3IGEVC5PVLd69L1Oxw0nFev4eTc=
X-Received: by 2002:a05:622a:1386:b0:536:6ee1:a106 with SMTP id d75a77b69052e-55d76ad3f7amr577889881cf.64.1795956165192;
        Sun, 29 Nov 2026 04:42:45 -0800 (PST)
Received: from [120.7.1.23] (198-84-204-175.cpe.teksavvy.com. [198.84.204.175])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788506b0sm252020131cf.17.2026.11.29.04.42.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 04:42:44 -0800 (PST)
Subject: Re: [PATCH 5.10 000/264] 5.10.276-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261127052100.671985356@linuxfoundation.org>
From: Woody Suwalski <terraluna977@gmail.com>
Message-ID: <6d53c85c-480d-7d5e-673d-b66938693f6a@gmail.com>
Date: Sun, 29 Nov 2026 07:43:12 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101
 Firefox/140.0 SeaMonkey/2.53.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261127052100.671985356@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.10.276 release.
> There are 264 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
>
Built for i386 OK, installed on a 32-bit EeePC, booting fine, no 
problems noticed.

Tested-by: Woody Suwalski <terraluna977@gmail.com>

