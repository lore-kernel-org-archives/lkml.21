Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479329;
	b=MqePv6vSuG6+WXyft4xbYtPBhYmwSADdUHXw+jFfol8YxJ1leS/JcGw4ZzDRRLF/WPng
	 QqmztRtGiXqw6Zecnd0CNpk93tPuCQuvyEGBjDb3rV+mibV7DjAJVeh/zYlgAyfRGrm+L
	 uwq8vTFJK1dPiQZw1izGAEqkD8nU9J+oj3Q8PoynmpxrEXrorXXJ48DeamxhLZgFD7J7y
	 DbBcMDzBWpMErwukGIdKCoU5tXBgqlIiEXElfYk0jRsHBm+9E+WnEyf93y1liJ3tqEZf9
	 NHwZKdXOClsf2LF+8jQkNqZCKqGc/Q9cUG3bk404tV/uKzdNOi8z2gqjqnTZ+k3WQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
	b=RrkLgWdJW1DZW0BNHOkFB0US5i7OXNldYc0oBU4se3OhuQQpOL6L9XUBUC8JGuISk3se
	 uVH/mb7sR1t2C2VkExb/3Zth6wdwwmzZ+nyJdUMAvzt5qVcoE3wSi3qJDZUcaHcY2XOpj
	 S+1VD9YvUtw9uFLHvq2HocOQ2yqbS1WYh0k+SMqulZVXp6IQMoWHJ4dN/uF2aVMxMFaUq
	 0FTyEiA/QXJCubeSgfFjNYI+yEurPl52ic675b3OhDrsqyZvF+mMKqk+nLWDfp8IpTamk
	 jbTBlZZNmokaFnVaoH5MQMp3Fxyq1SySvLkljUkCZQgs7133P5xFjysmW0cMj4md61w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="P60/YTc7";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B918606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B918606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=P60/YTc7
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso172119f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797479328; x=1798084128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
        b=P60/YTc7BoMYTjrtmpYDzwbmbc1Z36hQ+UX/MGcTsngsYvp5A4Tb7TXaXE1/0tIBCN
         mpdp+YQen1eVOpwnr5hWrs8iKDzooAP+8g7paJP76Aw+79mK1HeKF0SnTDNMegK4kcu0
         bbTENdYqxE77XzD63qjIF66XZBXqHZirwgnx7AeTlI4nfHvLZOBLLcKfYHpKfvrt845D
         gcMtUETvwZJdG3UbKWrvURmdD0DSwg5DG6sm9XNEWcQ101S0KY7kGMVAYUcWYbnRHIdI
         y46cg2E/OXC0Wr+d9WzjGwNcglBFoUbJw+Svt7eQlJBb2KoQPGXs8eYbUCeUzsCjQ/50
         Ue4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479328; x=1798084128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3Hg5PmtG2cmV3hMz/W4w/T25x6LgQph8vX0gn7pbIw=;
        b=QCH0mR9PpuiL3WyiN+Qvnwb/YI9Mg19ffmgcfNG1NGJRViEWDwGeQuwqb1geIkHaRY
         8HM3Ffy1g+EJgKLy7ZXH4ZRmJw4p04UjIQXuNFE2rcpVCzinEKiuEuCiV/quPt/RaFcc
         T5Vsc/BI4rvMwIJ0dvT1KP3OkfwTAj2XT5gsbpX4VhVlrfb2p3gA/RWNds742Ev8C/M/
         ORR2gK73oN83AeqcZpkvJoPSKtv8feSee3wCRhpjNvAc2yZ6lzLMl7NNx6rFuqbsoLDm
         zlHbKFzTu3RHj8PY4MygLdDFpE+XgC0jtRA3QIIleIgmiN7Xx4aR+vwUu0LCdkGIe/h5
         KYBw==
X-Forwarded-Encrypted: i=1; AL+hErFNpoMXxkaijs+Il+NWfOwf5LqS0jTEqmvYtncjGKhAeqeI1yExbQXrSzPhRn7pylJ6W0xzLS1OWXuVZKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtN1fVu/OSZ2w77SQm1ZeeTQngTI7bTQMhoixjVohLHFJsSNSY
	tVVBBqFr0DPEC/v5pDXyDqJ1lOcQ8eJpXLqfS94EjxtwqRzSaqZJUXE=
X-Gm-Gg: AZFdTZc0x+KHrM8z7RfK81DcaQ5yXTaCX6O2OgK2ENJ04ds4ksN/5FMTEM7n5hihj2N
	D8wZZa7zqKDFZaBOqOs+bYOlH/joipqvyjLC/5A9m2NaCd/i1QNu+QNhL7uJoihrZSSOPeBxz0w
	WO0rSmDY7v+lRUwdqjj2v9fnzZ8uIQQj/I4XxUqYORBO7GbkcQ4czeJdQxfrMiotTtHZL69TvMZ
	cuAX1bm9nCHULiz2fUlsxlEWwUENDXKje6K5iclKJKj8GKh2o2pPVjk4vG6J4cHy+Am6OnTdmcI
	yKpM93esFnEyXXOVCmVIwGNc70Oo16uqceEIAcY03z8jr3uUmoAKyYJyv46JmdWCsn7WqCRGfuf
	gUHH6gggKkdbn7/UE6yMOXzQCFFbwqXkeiiFLUL4Epy+yXSf1okwpcuOfC8FtwP1arbOhUfG3Xh
	P+zNpsCu1wpd7+SUwlj2VGTdyKHbZwjPDeWc4OhUSOCaYpzV7gZlA9m2+spueQsKlW4cguTwXQX
	t1mB87ln5KwLsLNXYZjASiLr3OcS+ysAnHrGFBkZRTsHOjqN6dFPtxWPceqL9F+tVmzjW9GBYUd
	P63mlq/pNoKJiknVGu9bTOCLcSrNBVTLafuSwJumZ5BajHYjLxSZZRHqoqoNmlUO3wiK/yPeb0p
	f6d/EP5VrNHGa2askhotsxCoq
X-Received: by 2002:a05:6000:2dc7:b0:4e9:afdd:f87 with SMTP id ffacd0b85a97d-4ec1f679864mr835297f8f.45.1797479327654;
        Wed, 16 Dec 2026 19:48:47 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm11020842f8f.14.2026.12.16.19.48.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 19:48:47 -0800 (PST)
Message-ID: <7b470bbb-be8e-4f14-a2ab-58b422bd0fc6@googlemail.com>
Date: Thu, 17 Dec 2026 04:48:46 +0100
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:44 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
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
