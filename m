Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026054;
	b=o4qLvTtKaYqKrk39BOrftaLdjjXJU/bi/WLgx/p0BnIUBQxTM7+IEo5vUka/SIzrppLv
	 0nqiZP8wWeomudPycEOBjdZANmmDWcZmdBbYptR602fLsJj+WVZWuCnlK1D0hNTJP3dbJ
	 iCYccriGe9IXP2nWMDU1/o7z9lciCUflcrWSPnSlBxkLIbAOdBM/jy+HK7jJ/ZkaihC7r
	 uTkEwPEIGOFQhiOkCm9Jbe3Oq+PPov9P8K6ohdtcJsIfPv6oZvTMg73JiEdN8d4Pf81MF
	 UpQKJQU6B62EBlwzqS2PxASAANto1eWJXq8/38bAYJ1TJGbLALxpxM6sandj9h7DW9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
	b=DSnz8ml8L8IwHDG8GasH7XWZCXWNdv343RKQVOQ7n3CafY+nWtWHRWzMZWj+NSSu9Wqj
	 ZKI5Ss4BGCC2Nm/H0HUucmlo4cp/RONa5QzK8hmkkOeYvvLnr6d8Nriv+3jo+XdQx3Y6s
	 5S//n8WzVUxX/yZsSIzWOGRutAHgp9iAaLuq8kHMQIsY+L2/pQYDJPQHc6OiGsmDY9Hkx
	 ynplbDWQp+G6zdlzc/k5cEYU1eW343Zq70VfTRUUmrVfRIFKHgPfJHS4VhtOwvnix78el
	 FjQd7G5KgzFaRJ3Xb2i9n/dnFeJDNL8cnTjRYc/KcpLh697Wm4QgudoeMGmdjzC4wEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=bUzApDOI;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA28606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA28606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=bUzApDOI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so13449425e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797026052; x=1797630852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
        b=bUzApDOIO5nn+5o837DFHlT0MEp4sdYpXStRFUHDbK3HHlCo06Ku3Rv6BST40S68yr
         55hO1TD9LgCAw/yK8Dqp1WvFcJu/nNU4pN6GCoLA+C7vWQioYwzmQ6abbtG9yk2Mn9SN
         YYPCYl+rJDNwNPSHJItXmL3gIFNhZemTdehCzDxLkS9EzEVtEK4T/5GGEdMmX/IVsT+H
         KD/QEafXjznZ7s1XKgT+Sb7N+3+O+CWOXGphyDcwv9j1tgvkPlTusQqA/c7v7qbv6Wkm
         NwCnLmm4b5uU2jpSJA8cCYFdWmymUVd0+ySJkAXOW6fHmgpNBWI0zLtAVablJ9hWuMA8
         h4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026052; x=1797630852;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8qxFJWgLNNtEczhVhdQ423Npy57vHOUPw5pJvvU37Y=;
        b=Gs8nOU54sQgQKZpqVOayez87Kfg6FAagRMt+Oc94uBvfBFjC+2JrjxNrTUSBf4NpK1
         ZqNEkpkg0DVoiJ6E/tmBmJ3pDZu1paxlcvDTJ6FjMSZ0du6xx3ngBusuM7Z4bJRS77yw
         Tf/yl3gq00ANUjTj0vslQbAo/1G3JSly25xxYWaBJNlXrPhZpw+FFLFoIS9yF+ZYPVPJ
         YftxUQ1Y/znKtxDeEq3NM4dfrQFVo5PDUb6d4duVYNoLj0BSZ2dk5tjAl5c5xCMFdHw7
         0TMGYDHgzN2PXZcWuIJWIZalKj/tByx7IkZi//5SJjNfHRX3CTK/AsCP6BiURXG7plYL
         Ak2w==
X-Forwarded-Encrypted: i=1; AL+hErEPj60negon004U7lBcUsvNHFJfXQUfDFypu6yI7nmvqcF0s152EaWQM3Yr6g3DUVWt1HRCgUGuQJ3PhRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6BZeVW4foZhllTC5UxvnlKkJ5RARoQXwykTw6rawdbsty4p40
	BzEDVUiiIu5YRb6lCKOFht5eL9tZOSe5xKjJo23bmV85qkwWvzjUV0w=
X-Gm-Gg: AZFdTZcarAqDWyl2k4wUWFVgumB0bKo+EYUOLs9Tp4GvA5wSfgpaS0YlzHb5Ba8uwc1
	24/TVWbY20NvMWA4+tn/WUNVfTcGY5lO+VKGMpfet0tld64RDgm98X+q+tYENshV0FPyHx/af3k
	zoeP8lpNF3mbwnzk8zzISym9xU7J6qiXyF/tRrzIQxzaQ9c84ntSKg53BSTh7COyrpNpsFYCo9V
	R8SSvukT+rAszXmVZZrofOIMh1bnhF/+m4c7DIJK1z+MU1FVj881JlxKLH+l/t4lktiSaHPkiyH
	RKQdzgvQlQ+TbGHKkPQPzV8b2A1Z3srXTU/U44RmWxqDjqWlBSmGAtEWYLj1E3btlXjlWGL5MEe
	dw6VOzzUhWjSbNJREoOAU21kDs3Ut9x+SUTqtic1NjwetQshMaJAhjEVZ/ik00+RjFYBSNxiptJ
	Yp0p9MJTC0BYOK/+w2o4cqJPZDDNQfTEgTEuenDiWgBBT8ZU9QtbPRgus5nbOSyGcezxYCl0D3p
	L5y57otpBwqwa1zwq7G8qX+wIKNK0Lmnk3g52it1B+cgNiOP4yb1m8xWlPGMR8gHRI34TAX/upT
	UQO08i6oF0tQuQiWEzrAKcjE6UsoBBinI/bUh3u0jm4y/3PuZAhx994GRk6NdvTWyCQ/vDMadw1
	DqHjx
X-Received: by 2002:a05:600c:e556:20b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bc27a06bc0mr53528025e9.11.1797026052210;
        Fri, 11 Dec 2026 13:54:12 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af86f5sm34419675e9.3.2026.12.11.13.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:54:11 -0800 (PST)
Message-ID: <14da9276-07e2-4c38-b13d-4d885fa8e896@googlemail.com>
Date: Fri, 11 Dec 2026 22:54:11 +0100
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:06 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


The warning message from -rc1 is still there, but that's only because Sasha dropped the causing patch only after Greg 
made the -rc2 release; so I guess it'll be gone at final release time (or with -rc3, if there is one).

[    7.691437] ------------[ cut here ]------------
[    7.691442] WARNING: CPU: 22 PID: 479 at fs/libfs.c:495 offset_readdir+0x1ae/0x1d0

Otherwise it looks fine.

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
