Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948128;
	b=H+fBTLlmbVl7YKU4D8JF6dWdO1QfwPuYFF38OZuLblut0RlnX/u+u/ZcxyKj91KcKizj
	 J7Bo6IG3U+wCn68CWFSoCfS69QSTRyy7eiAi+gyqWHzxR3ItuDHO9N/tw9WlvjdMUezYW
	 0ToXLr8ewZX16d3Wm7S01597oEzBHb6wJV8/NULYCJsjlUXGnOSNdfhJonuuS5DVgewiZ
	 8KSau2lAlYGdm9B4y/qAtqI/KNLBmOqT6i8GjoJIFjLHmsZApfpEDORJyyALYCNMmbnw+
	 ocKDV1C2icTc0K3rti4NOUMAmslHi2SxUO+Hwk7YGTiOeG6cmnGJG2bRtCV6qSRH/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
	b=dKYEn5W1kWjS8G5gXNUns/+pielcewlxOhUHYCjuaF8vv9R8Cb1BDkhFVjKOmLuXR+19
	 jCnufnxIMHmPuIMfMeuo6pujkTnI+hktxijPGdKrPk/aBWDjndEkPNJBhy/DX7rcysw7N
	 LrUaOGKbjgO3WRRMxIQS4kmDSVTKn8nYXvGb/EgAWcBqX4QN5pcam7UvwIO3jWWrFuaDg
	 jEieK1NfIaOujt+979sFBtrS7a7K+30Khl+/VYkFmasUKlsY0weaaYOgoplXpky5YKS0l
	 EhogqlyoIQPRPCKrg1vdVbmAHASEciH7Bu5RfZTdE+HjDngEBryhPqhZQqCe5eigF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wNHXOa6H;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B636E606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B636E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wNHXOa6H
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so6102175e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797948126; x=1798552926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
        b=wNHXOa6He/5OiYnJp6KZePqV3B3Rcs3s1MyK8TaDLXcFogO0fKi9101TKmm7D71mTI
         Mp0AhUwsh37TjbRJC5QlwiGZaQDfiQSdOIBo2ixWlEhEApqNbREE2hYwm2YIgNz8J5h8
         UagEaOllbT3Y1W2dmZ4Orai0+N9uPfvYFwQk2NHB7Xbq8lyi9BvbhIEGUJxn34B7D7xw
         4OgVxlrw2xeFGvloLVcKrf5MgPcBCgTAHX3ksWSLd2uPxAaO3Slqh7Ue5Fjdroaw4ra3
         zdCRQ4C/2/MKtetNJ4vwp9veomJzfskLUY2auZZ2Q3DLoqSMGIZ3Tp/KhqSw1iH+Z7DH
         /HLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948126; x=1798552926;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
        b=qyZRv8JtaSgyW0eyvA8wdmB30JqZAwiJxLFq7LAgxvbtCNFeYcdRHGDJpKKKSWk36Z
         sp+7ZD1BYdS9uuQBVrubxla/nemhWX891GK4KhLDbY3+1BhDXMj/E4Aq4oc41aUyPsea
         S3pxrklgg8NOxHgCKH43h+mOmxk1tisM1tTlKxhrSwKpQncWBtdBlTM/o5SC1TH7qB//
         /ljZet+dmyxN717xydaGUe+tHyI+eORNyl3XW7d4ED+weiJIwmuSe8YkT/cGjNfzIOrU
         eHd+JDq97ckkyoRAkXKfr6Ff/LnMWhxhVZhVZpBhRuK3kPS62DXzvtA0h+h2BmkICNeY
         rF+Q==
X-Forwarded-Encrypted: i=1; AL+hErHsbJW4TU/EbINbWisW2A9c7NYPgDZOaxIVghiODrXi2IwsZ4rDe2S5jmlIZvLLxwHJiqpO64pEoY0AhtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESrXD1usblulW3QBgZMWQdBJDjg0245IaMPzWbOKJJsclQz+Qv
	73KceHkMffBru1oJYLeMQjpQcW1neBg94TGxjaGYTD/iMoy/QulvLY4=
X-Gm-Gg: AZFdTZdXiH4PN2ZHAvFeUGoPwlTdJgZSasijk5bApXjXfWaUGsXuzbWegkEd0Nxphz7
	w7F5WLdh/WsnF532389a7t+CHL0kOnlsSWBFHpNnRk4aZGod5Ee9/5cM9JAC90hjeANLdo3ISGa
	jPzQP2c0xWSbBoK3xSQkcB5OF7bfMHMu8ysheC2hn1ODruyYNT+lG6rz86Oeun/rFkYHdJ3KpMz
	6P5Ejs0pp9pZ4f60vzlANoVg77Wg3O/M+w7Ei7gkz9JhUIXK0oX3BDKeLurQGMijMU0yFm+WI6T
	gNWsUMeGxEm0cQp8qFqEQ84baFgV4cszb0lveB5WCLmie8rTqOlbXPSAZTf2O0uLjECSJRCeBBi
	lYTBTcUOuzxMEP+26OBTIS67YBWtthjFn9WMBy5P4nXiMAHDOi5wsXI1weae7N9d9ZeG3H9n0WU
	BVn28vFW2J+D/+0jGgiuyUwClp6YEmVMp4BRS6rh0IIRZcALmnEjz6y6GIo/fu1a38XNp0UI+Z4
	/bZWLRf7+EcpDrAyZAgsm46tE8GK4vauFbWWEO7EWVqkr6TlMNM/dvObwXNGOwWZTP20EFCR7kR
	/8Q2dn/UM3+dCY8XxD6wzeMM7johP2KY9ghzU2dyr3VF81LSyCO3b37Xwyn6l4fT28/66QgjHF1
	czDcRqATkD2s5jyxLuESviqw8
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr45601815e9.17.1797948124385;
        Tue, 22 Dec 2026 06:02:04 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm237470475e9.6.2026.12.22.06.02.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:02:04 -0800 (PST)
Message-ID: <e736ab00-81f9-4c1f-a6f8-8923658eca4d@googlemail.com>
Date: Tue, 22 Dec 2026 15:02:02 +0100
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 21.12.2026 um 16:48 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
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
