Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941730;
	b=aEfY1LHNB2qsQna90BYpha06xme6SW/36YjkJrXKs7IdvomDukk0PmeDUvZ6aYgOweVX
	 a7V0EZKUdw34mJExjvDmx1ZQ6aKr8rxA39rHnvzNwGaJTxitQJ9IRkzqtYrLQ78b1mY2F
	 SeROFjeS66tNp5xOshjKGwaFH4aQvgsZP4Hs8Lrip/qo5jA74bsdXyB0rRRo+qjw1dHVa
	 sakv7DjsbPyv0AddPknSVE9kEzhJgMZ/kEIGsGKHc0LPoy278lxSf8xhsAEelnWanq4sl
	 HAU9XwF788HxCqqcYsRS55esoD4mQcSeZfMPeyrFmXjF1VbAQXjfCB9jUt/6yiT8cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
	b=hpgTT68jCeHv4i679gWpeVs2ExpV7seWX1Ytfnph2uoqtRMeju8wk01oDt2Kp6GUgosX
	 C4iT4BAkn9qDa/xA4oI2patkOsqZLkymfJLEkifFzjsVf+iVAiKlGcDy1xe8Yy6Ugxx9j
	 GZRy1qLB44FYYP4fkWxZWtzcRnEI85VUayWstHGdkhkk+6zwgoAu9hvnRAkPb+Enejj5I
	 eWZBlz01uHMvjzKm+O3zo/8OF2Hmj8PYyNJWEnxRXdzbEswqMOa6ZjcDwFSyetm+xy5jY
	 Ly4VoVWXZbV+CmlDF1lClqK3Ra5NRPH6eryLQiBSXC1mmdwLwB82mqU/m09gKj0DRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="x/J+Vj1q";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAFF606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=x/J+Vj1q
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso456879f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797941728; x=1798546528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
        b=x/J+Vj1q2iMEYZF5U/2P/Lw6mDMmycUvp4pLgNsfDtKyle+ZUkJs/3GkvCui245ji4
         qgUQtCjfHAQMNvtc8o5K5GiQLQvfcaiHDXE4eZ6uocR6UVWooh/FxkUESrHNrxsVobLy
         wkYO7qNmpvf/JF4qZFjZRwh79xDHHIMofYq8BrRC1DLtbyaxFvcNHqZm3T2U/6kFslYZ
         S5q7GZ7tQWP0TXWmlw/UcCc7d7ML3VIpl6BhEelhepxoN+w0uRxgAjKb86tEfTxLLztt
         CL9bV8l8aWBl+F9jPx8TedpkMf+uEvI/leJnxM89YBRG6gmmbFtcJLJilxmPLpZqUQkE
         LEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941728; x=1798546528;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uci0DSm+thB6Cd0rYFrtHFdve868oeUlLCq0UPoW9A=;
        b=Ug+7QV3H74t874VRLEJMBYNv6oa7rTB3V+Okf2NJvE2lAkTcNt7ezmhAW+nHTlHcih
         6JXAapVybm4KJp4cgF2jYar228UGCOc1KL0fsQxoNLCUjMRlWbw4ZPKALOZZbJtyYZt0
         eQiGBX1nHGe6BPLFa1TB8VrjoRd6c06D2Scny9cWV9PdAMl8tdZESZ9o6LfEyvIUbnsJ
         B7pFBdSrRxiGONpRXavLiUJUK/2CRqfWNwH2s9mhO/Sc/vidbAqt4jBaH0AN0B4IoFle
         qhP/0L3umfbugwp6OiudbZxKYtIIgh0M89U51TIS0eOln7596O3cLgNGwd0QGhin4c03
         lx3g==
X-Forwarded-Encrypted: i=1; AL+hErHUIcXCL0Oo32AomLSyxxiY4yizmqW1UeyOjFXOBtGhjJKnCGPa5tWOYqRxIJcjFMxWLesMxNIMO3JMhvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXlTENwnQ8/TxHJERFnlL2JQWjwG6C7uPqI3OniLrtwrIwI/+t
	W6Xm1mYPPkEnvbVHw0B+dr9EuQDtWvoLrsOZdS3osTBWrk7FLU2YgCo=
X-Gm-Gg: AZFdTZclZIzE4JGhrPeMVbiZKxYR7TJJCPpkY9R6wZ6JQ0XCmLxRPh32wJosLiy1FNg
	Zmvhl78iLe8+i2Hn4b9dZVPPH92me8twceCgP4+VIilEZuZNvZD2WW8VhUW1UxSSXSOs2EKFS8L
	t3czWDPCc9a2xUOJNFiO9DouevB9S81Q3RPKP7Y91Hs7y81F6ItQvxBRjkqe9ZIKMIRXBe2r/Lr
	Zgx/pNzWqy5yS/CVl8V/kohVgh/mt/h5HDWcFVPjc4+U3GmyGfalP46CSgH3CZefI+WQAA3NZV1
	+4q3NLsE4iyFZ4prAppstMsg/RbXV9uR8s8PPEldWrBmBQJFOnk+j1GhchNd0sq2Y5zP69HLVOd
	1EGmrDq0OrDZfqeYB5TMssyGpwvrgvdeRmdP8+Y52+62dgQllRsxe3ocKpfvE2QFna7V3E8Gqda
	KphH9YU9tl+o5+Q/i+y10g4ikP7MkxJPLYMhCOvj4dcCr7raqzEJyp+cHP9Zs9H1KPeInxyfoUz
	QOr4bCna/6cHV5MOP4p8waRa556/T2yJBPZsNH3K5efFR9ZU5ktaKSbseNm9jdOXjsE454oQ5/b
	CkYpv0CF/45MsXTBW7gLgt1fiGUW5y76EH7uMsRxoKOySoI1QK8DdLD1SbryCnqce5L0iAT6pg0
	r9nVSH1FHhDb/kPJIJf0tmef5
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr3037560f8f.46.1797941728019;
        Tue, 22 Dec 2026 04:15:28 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm17025729f8f.1.2026.12.22.04.15.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:15:27 -0800 (PST)
Message-ID: <c6e5ee1b-7a72-432a-a9ca-fe9c05b1b31b@googlemail.com>
Date: Tue, 22 Dec 2026 13:15:27 +0100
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
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 21.12.2026 um 16:49 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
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
