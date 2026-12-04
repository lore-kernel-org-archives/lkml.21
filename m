Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403776;
	b=EL8uStc/IDvpsxDosvtfwHOStqcBzOqo3sucWSOKHvQzNVnSssTn8WUc4/jWJmWyPnOE
	 8uVHS3yTUFQWBS6AY6xuO3LyRUCyvINcqaOxfMT3TOe6fSNTMAAU9ZIX8mh3n4WnTSnBd
	 07GgjaTbTDi7QjIf6LCn7DD8bti4lkAwYqkIaSt+Tb3agWrnvU9pP7vr5DwyUCQOEzTJ2
	 QeJaS9CZkMNpjCdlHosyD8CyFbCrFpR2qoig2Zxrj+XpVWbq89zomBfVBnxOZu/ZErE4g
	 ZCfyGOl22kI9XPcr9RRvCB77lF22oSlHfaeinUVODfRQ5BcSsebNRXtpc3hqdq5agvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
	b=IbkL/2HnRNOuJw+8fhZ2Vr2yYznyYLMwoW0lSY7mr1I/zD13ovkEP0vqT5FEe1gdnmU5
	 sn03lDCR1nKWBC7hyMaAbckVuNWE7mKnijoUTzNY72o8HzCY0CyYxp2Q8T4LvxIbDffwQ
	 zrxbSYaxBQmPlgTqltu9xjB1e7V+jCK97BmUOLkOF6kiZlfr5P6dFEk4AkTynRsrGHIy/
	 8tAXxYy5Ku9Y4Q3VigaIUJyXjgsxZhqPGwVUm+YfV/ScVKivcYzqv/3GjgWxTjB0L+/CV
	 yMpQ5mOEbGZ0zs4OYtmyNcs+PAyLiJWQKmBFFr2B2p8rJF83lCmdtSjSJW+SMOgXtyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UKVq1U21;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407ED606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407ED606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UKVq1U21
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso10835065e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796403775; x=1797008575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
        b=UKVq1U219NMisMT3NFyEVxWJfEkar3ZKRgOIUWfX+O8rL7KQkMh91dYnCKYQYQU2VV
         dIcc/im2Hw3bRqvLMvD3bEzAnuSvm4ZO1brGwbvKJBYYK+giFvlT1Pzf0XhpW5HwChfh
         554rqRB3Xg6N0saT43F25zQM8cPp3Zj1FmpDq24RqrzLocZvrIdsSe6R2nH8r5dnQNye
         Jc/ItxFctZm/kJzLLb6tPn8GgHNJLY95pKCHzedXMDCFMKG+3UxTO8DS2rpJ+g1CvW/L
         X8HWlAoWhgI5K+3seCEc8WchcBx4EMzvzL1+CpIUy41Of2TIDFhRhey/SdRYghrod7EX
         0OkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403775; x=1797008575;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
        b=JU3eaI/Bjkxx4zIhvYHROtVrttrYh83I9cPU6NZ/BR8rG4Nvqi5YLJv/qwXmSkWQVW
         NReM15PUdr41cAXe8ESBo+DZF4xRQGv7Y2wlV9Wt1a2OI5S0S72wxb3Xj5MAVDcawRMk
         TfpaREiw+oFJIOC9hVQRc7LTYgnY/CkmckoDzOpL142g24XeyAqxvBUoolSOGXkJyIvI
         AAh7vLONw+vNmiu8bmVlQLKDkWfElIBeQ8lihfIQN9RVUfDDK3fWaLeQrutRxD1Ndior
         yTDjSEssg4qAzK73r7pnifkdOgNUFU7i8EsRoZTP0rHAxHXryVe8AbMfdBr3wsg0zl25
         XEkw==
X-Forwarded-Encrypted: i=1; AL+hErE8pt/d8/CNSsmIApP6WHQZ+9fjPlaKlkiK3OA43BCkfZoMJA0VgRfI4A3rF5X1nIuTSbNKStsMl3u6WQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+olpOg50j9fTxgIeM8z2ishJGcS3hPX10qn/6bEwpZyzzAgf9W
	h5Qr6o9SjZ3Fdov5DDANPlcAguMkjoAdy6miEYQMzXYl1FdvdBFkbAU=
X-Gm-Gg: AZFdTZeW9JzQcJXmu6lGTbs5mmDp2NwdTvGwlpf0pkjYsw9++GyVE2hUmVyjb774G7j
	sAug1SSDH/VyhyiEeaPo/5gDCxO6mERFb8JlfQH6zqeQC2U/PskZVnF7QDIukGha5QstBu8EXlP
	vGaSEQCYhkrc9IwWfIO30hm1LJs3O0FCvti+UPiuKjjv7OXu6K10M4SCHouiqCShNHgYJTb0fTg
	eC7jgZOwkBOMpaO9EPgmP68DPl/fcSd6j0FgQx8y3EgPJ0DndZDMDYU9QRybXhsBO3evjvESk40
	cQD1CK5Ps8C9nK7gvE+onRsXAPrIQw97hKKP1P1HJBCk4zQ8SWStWp4kPwgfWBIuyyOs5UaeSDZ
	aCpPzd18OjdjzYLMBxgKIBlVJlcue961hh/3+855cbzznTk1pU29YwGoMXGiVL26DBIRciU/SA2
	ibub5I1gGy01V3zLo4t28gdSlZ7IIPDwfsdZrTMR5BC3xSyiYtm7Lwv9e/RU/l4e1R3/krcs3Ff
	Tocs2AlRR4nOakBSj89ysm9WMmtdAJEtqLo3lu8I/CsSusn5WRCSErFo0Lz7VOYdhRuJTqOITDU
	Deh8gDgyNP8tmUhdYyiLaqFC1avBgCvy6FV6fuMXYfSqJW6pdqEilPrDZQ5nRUBEmAz+ay8Yg2I
	JF4M=
X-Received: by 2002:a05:600c:3acd:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bbeb8cafadmr49821115e9.15.1796403774221;
        Fri, 04 Dec 2026 09:02:54 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm45586265e9.0.2026.12.04.09.02.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:02:53 -0800 (PST)
Message-ID: <b67094eb-ef2f-43ea-87ca-ff7984ea001c@googlemail.com>
Date: Fri, 4 Dec 2026 18:02:53 +0100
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 11:00 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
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
