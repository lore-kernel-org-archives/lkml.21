Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009858;
	b=SV7fcaR/KwJlzrmz+Bq+gZFJEKtMZf+nXVhjuZG74ydAi0eQzAr6Ywak6RWPEl2KUKb7
	 JkvHWVszzFm81Ukm9+E3gZtTSbFFHQg1pUphXFLSMGBNX2E4zBt33Tv9vARuHrlcDU8n9
	 n9uUOBEZqptbn54KJCtzGPs+fT0L91mBF3+X9GjCNH5rIAFmFiv+Xes2ocsiSbKfghsLB
	 5bx5foCrwI6q4ooG4GQuLFJD0hyG5GTQwMYJm80a7gj85Yu1wNglkhpWycoWFMteI8yoo
	 HCoW7W9Pxotzy+yM6nSnWn4JbnCDpebkJZfZW1bbtNLkfpokqjk3UoiiTKlfujPZXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
	b=Xieh4t5jEOyduHvtn+orMX7vgk/ggh1fr5oHGzvDlHjJQuYDldae13OsyhKlevkNuFR3
	 xRc+jCrD2S4fT03RoXq7MuwpqCpoUVPO5v9mmefs4TXQZ/+3Y/nxog3me1r0AcwTrDmmO
	 QiLx5UMO1aNhBtrIb6hLnmxOSdqm9VOCkMQL0aCD0WTNNog5HGmsu5aizVw2cODUWmu4h
	 U0Us0vOveTZB7CyVTgKg5TVL6t8HeqLRQI2EQqzK4HErPc6aWOqgI+gQ5RtqOEip+L3yE
	 gbHt1uOn8xpuuUbkt9nVWL8bC7YOZef6maDaG9n7WUyKY9i2k/WVIzsACUDovLJmZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C076606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C076606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so264806a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009856; x=1798614656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=BcdBxh8H2b37vK83UEh1MYyx24ut3oUrZ/yl7yYK1P5exnJw7h1+SHMj5J87i/6/D6
         qFGOv0d+d004LpFQ5RZKQIcqngDNGc2JJPHMpmobWjhQgV2hC8l6wRnACB5yXwpBt9pm
         S6D3V6z8z0ZiVOrfSwF3ZOptCkmICZU/xBtziJSQizfNXxNNo5ddyPMghzqeLrIdUA8g
         8j5QGP2VdQgalTgwM/yJKB+H2atXtLwKU9H21BpS43cMKF+GpqUvVvtLIckOqOz9nskK
         2ne2ylTWY8P2dNcrsj++w756ou5AKHLsZQ00u8olrmB1IaBr1ghWUPJ1S8cdrKlXHCzf
         r+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009856; x=1798614656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=19FZ0A6ILBIV25N6ZOCgTufYGrDZQ5tT5SqBzRG6JHVkXp7zgrIb0ZTuw/xu2/oW5Y
         sXv3EJKSrh1Y+rJEO9YgkauJaWywGDOJXwTg7o9wP8LzWj/uFO+d589DfU6wFWZBIILx
         byaTRjKjJgENDAM+Jo1wuI5SsueEC8dOaKoE9TTHDZxzaqXUJ8zb66WJooAGwTLjUXBB
         AeAiRmBsz9cPdUOBoFR1McueVmG/v0sV6ckep7c2JEEyMbCw8Gb9Wh0+DMWbGzMZxAjZ
         keTr9VgUCgfAVgVnr1grD8xEJIoED7wQ/uhDQh6DF669I82I+ygKwDPy63aKIpegm6T0
         RAIw==
X-Forwarded-Encrypted: i=1; AL+hErGbTs/zNiUCWvVV1oTp9+TzB74uRcc90xmuu/F2y+o9NkXrnE/lE44EvVWxf7Voux/y0AaKy2av/4jIK7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9ddR3bu9/YcsqG5WOkt27GHXufVtDT2cZRIkKdklDTs2xBdjK
	hjVxE6773MRVyMgwrcRfzh8aBJDRoTRwBoeL9vUdEDUcw44uTrhaZ2tE
X-Gm-Gg: AZFdTZeWSfa2MCkrdGRuJ7ramtNtmQHjL/oBYTwrXBOxtq1FT9avBmmQnsnx6V5QHSX
	iIZ40YR2OUnutBbTifgkGLizNZOJmUPItvq6Gpj+QwWXpXtif/bEju275Ry6/ACNkvwSxArisvm
	QPb59eR4b4RfE9duXgTCmo+HMPfYnOS9R0gtDjWnKhg9bE7etcQ9P3TeF5HkwsxLiCpl5JY7h/p
	WERVqdtsdpXkqcweHFN77pLLW6P0RUlVApW09/TDjG+GYj6QwNmIoiqGUppB+q14cIvMgwD5T6L
	nuJlhcxuUfXug1B7qDP40aRr1OHBEmEcAn9SxBor0o5yqwMYTiVCqs4TMNVsmtUTxG102Q7KSGL
	gH6ervPI+/YwdP0imW6TM9tsXrcyqs9xQjKWOXA94Dd2YRWHMhV7rwFrOviCM7wyy8zgHxO1K+3
	uExk35+D4AEoM5t65OndoWyepebpDAdZeVTCzuHGcpP7iJ4n2mv6szgKgbvFjVsrps9Rq8K11jB
	X7qzNyOdxf8jTeia4hsdH+RDcBzqGsuHysPe7I0eMgD0KJ8InxXe7YfRUB25mS9tBsadeSmbBEq
	KEyaC0WbdIZcffN/zRwezP81E+18qjJlGSfCTR2etDSEtfIVBZuLjiFqkU7G5pAbP3Ted3FgGX2
	bGyMoCLBQylVRLPtpBHnaalqJ2PhqndWVjiPpvYCZTITcch3sjAYg9W+iYeCrjhxAY4rnXY+oFL
	in52V00tN3I2QT5PsxaEiIuA+xvlrHmVnX4R3RIC5Cb89ueVITNZ/SxmhvhjZVP7bbkOf1RGysa
	SwU1C3PJvQnDGP/sqf5r/wn8g==
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr6270323a91.6.1798009856492;
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
Received: from cachyos-aura ([2401:4900:6877:cbbe:2edf:91c8:19fc:29d3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm18588763a91.10.2026.12.22.23.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed, 23 Dec 2026 12:40:46 +0530
Message-ID: <20261223071046.7311-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki wrote:
> But if they are now allowed to runtime-suspend at least sometimes, it
> is better to simply runtime-resume them upfront during system suspend

Tested on 7.4.0 without my patch, and it works. Over three s2idle cycles
and one full hibernate, the config space of the driverless SD reader was
the same before and after, and the reader and its root port
runtime-suspended again.

The port still reaches D3hot in s2idle, and S0ix residency is the same as
with my patch (28.0-28.5 s of a 30 s sleep, three cycles each).

Tested-by: Navon John Lukose <navonjohnlukose@gmail.com>

Thanks,
Navon
