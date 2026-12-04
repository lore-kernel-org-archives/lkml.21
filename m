Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397115;
	b=HFWMldBmYKW2QYfxVK6fWTygTAawlXfFZuseUMASKI1KbEHS/+4ITg2BWM8lS8JwShlQ
	 DJ2c4xQfN6kGTG+5UEs75tjgmKN7iYE5k6ICYNs7/WZDGqrUutHKXMxijx+2lVSU41SiX
	 GDq2+cjD5wQrnYcPD8lINhEXGOaRZm213rA8vU7KUKO3rODAfrm7CQ5Vtq/J4gXkC1a87
	 uCGXaDM8VxvsSNi4+x1OuQiuj2hq/CSjykWuE3tMqUzkHMm7fyF8tZc1bioachp9nibdw
	 yJzU/4nIdXRu2raB8allVo77zpy6exNfBEzE+caJhzkB3WA4QtoRz+g3im838jGz44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
	b=df8DAi+2NjRcjANt6OSifKvaynFxNqpJMXP/LEiHp1GL3NzykBGGLeHwuT9gViRq6elY
	 jSa/ia/pXFbfx1Ydb4A4jQHwzoGrkYUqs5XQCRF551+okAuJRhnse3v8SAq+z0VI3PUFn
	 g7OqtGzMb+nHbhZvNZSIuz123ccl5SbmAs4MPlHpMfsQgigYTj7XlVPseI0wKMgFD/rKb
	 byFFg10nnX3NN3cWIDy5+L6JmEK8fm0jOHyk9WJ15Vih97OrtJ3FPB4p9whfGcqWLA6+m
	 Hwe7kxff3z2lnxM1f+V7ygKXPFiu5ZKg98eyrNNVzVMytDd7GEYcJ9qrcUzvih3ncsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tKL9mZat;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F49606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tKL9mZat
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so499817f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796397113; x=1797001913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
        b=tKL9mZatyh9Kw58t81+MYw9Zjb46msIZ/90QEmGa4L53GLSA4bPc8WETNw9sTxDyAN
         upTcFABNp7N0+9r41ysLAcZOiWEmIeiTJfZjagszyakeKhQu8ILfATcM6XhACh9PUOSO
         A6+Ks7U8KDVa68WgOYxqjwIhLmp4PzN/c1sVo1nedrxuxc8zR7IBj5C6JAsrpwM9gDww
         603jXiGrijGQJw+hLM6VW3b30Vy9avnjwDGNf8MIQFvvwvKeXxEAbpmDz0zTfx42ZTFI
         QFbGx1tc610mtih6CdaouP72vIUwo5EyR+iXiwHAfBJZZG/papWCtpw1a1scjMHPZfCh
         TF3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397113; x=1797001913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
        b=oUpTHzRrVPRla8LbWoVa0BKGim4KinKchYEwnFp+tlFQRDlFhSZQu4sOxAuSRHOnBa
         ZicpgZOHsyjnnZlGooZ/Bb9t0/EXJ2Bc5xLRI5LxXrbnbplG/XoS/DYCHBECj3HAzgbw
         c3bIYUmagIkEwjlqmupLhhqhQH/tLubK9ck1LJHkv6kZE/be+GjBqCJk9uVOXh07sQ/c
         8+2X4041PlH5qrYQw9s/sorRA2Cxz4eleL3wzbuAniIq7tqBPUMQ2ESYFwsJRHQgXGr7
         lpw/rRaHb6CcFMwGCtOgUL0nguwimtveTsxLC9EAaB3sOQxpcuDcqEeWZ2dGacHA/l2y
         hiZQ==
X-Forwarded-Encrypted: i=1; AL+hErHk537loC5vgbIlNhYVGrzKnUf7iyoOkP1KuhHIlwCsm6pikfw3woKkK7RjkvIortPVxeBuf27SUV5o0mw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ1Z7txWs7a0MIQ+dHqh9QmijUXePpMpeTNv43jhveDnsgo96u
	lewEQKgNwf0xWmhVc46n9eq59usAIGUbZX9ZfDjzMw3LtPSiMd9Y+64=
X-Gm-Gg: AZFdTZfUIoh5TD5Fi7dVaRm2JV8pXuwXEZ/2XqGhVZVButimbIskd0Pb9BHM4VZ7MAT
	bqCe4OdkeBWVa1a5QfEIwUTObTisT5dvCLCkEKOHTkpnvkb1q8IAf4tTScSKHVwDGQTmkUTaNWt
	aBSeH5FUbQw7i1T8fDav35kDGi7WUgExggrZ98gQDXn15s6t9sk6iElSzB6LgQ3CraC52uSAD6P
	oOYcIEZ7wMfU0egn2AieQF7xzBRLTiswIcLjWJrkjl7e+9Pj/I4pAbCZkH2gKvC6/S0PT3nQ6pC
	UUQt9KT8nKdt+kbGuWivrlgYklgP1fSuV/pbDGoAIsFaxgzzWqgjYrCyw1Prweb/cgA7gYzMBzP
	HmgpBZdOTcWtH2sSTSz5uiIGktElFvBc4ob5F/AvUCmzV0zWbGc3yewSzKKjS7P/3+/7ryNkUus
	4i9afSB++VbVm05z5hMIaAckWJWo+oEY5twkpe3vyNHGSfDWWFO4I8X02AKnh3Ubr3gYVLysqoX
	YPO6o2nCwOpzgNfc7YmEHbWT6681ZvKWHiXGrYqQ0m/wR/FvdtGMWc41d2diAxJVZoJ/0aEMYnE
	3FMO3tNHjCIA5w+ezi5w6n3NYK2uXDXRivh6CU1AUMvyVragQ0qCNHDchzoWgP0c6zXpUiVQhWP
	fibE=
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr4765857f8f.53.1796397113091;
        Fri, 04 Dec 2026 07:11:53 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm5781821f8f.49.2026.12.04.07.11.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:11:52 -0800 (PST)
Message-ID: <743e1dcf-86ef-4cab-a51e-e266d8a556ee@googlemail.com>
Date: Fri, 4 Dec 2026 16:11:51 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:52 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
