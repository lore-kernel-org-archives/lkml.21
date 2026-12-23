Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004598;
	b=y+pfrEI4xFFYSrOUog+FvfosWc5+alZVroSA4kmXVWFAk3p72yUWT0nllHIkb7fP70sQ
	 FloDKBlXWW4PB6rt870/II7+QpinWY3afhsv8hHHX9lLTf7NaWOtaHiPuv2R4qyPnkLSD
	 SUwEihwN4SZIX7QQdAkodFHUHznVLZvZPudJUyiEP5A/3MPAznbwRP7XC1f0tnOSGM2bS
	 pmNW0xxYkdOf2lQrWqCDYRK+K9Yn0fO62mpDmXc2QV8bybwW7c6N/l1TT4dbeW+V1k6I5
	 mMm6h8fKaG7P/Kxe1xPehA8kkqE6NJY0J2TPPYzvERkmeNowl24kHLsF6/WSy/tI51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
	b=AtOp7WsfAogzjMQc5eM5eh8YNA7HH95Z586j0XEO52bRoXe5ohIwB3WvBN2XIghcu4EI
	 6EvvtUcrQOpU/pOalxp66RAvViItzq+8NmJ3utZv+tp1xdZI/3IXm7TrYpo9S23T+G0++
	 KQXq89fhz0gHeTD99aPiZnB64r6/Aw1KUGbGR1fecMxDWXPyRsNRl/v6f/VgdX2YKle0h
	 fSOkUCz5szp9lJgS0JGKZBEgvOxAbdWkpCGuE/cD3Ez3VujeKR9m79eEOO1LXZ/Udw4EW
	 vnaIA6KLbU3zEuPaK/kZIlGSegYIJ092l1nAkMx86M9CLqEiUuoRegVDnwDhguVP5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYysJ1ZD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29E1606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29E1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYysJ1ZD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so1776681eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004597; x=1798609397; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
        b=GYysJ1ZDJtIZBp3ciIouhP7xaf4eRAbuwLmVpSMalns0nvBBibKMQloCA6Pos9HaFA
         TPPzTBQx38oygd+hAFzNTi0TREK23nP9chz3o3beLd92kc9S3P4nDXkvA2lNva1NK7H8
         oONpJD4L/bN7N21v8mFKkUWHCjXiDHsSDPGHlkPZkK7HSIPyewuc6RhFLmHdntd334m5
         VeXRMjsIb1UEx++OytuUL4hUZQ32S9Ore4nAYx6QPGr9HLwYNXsEdrNkPbLmMswTwH+S
         xGYD023xoNj49Zi9zlQ8yuxddn6q2FoctLyhjlJ+N5o3K1zPPgU5cIDXy0f4LU7fLauz
         TKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004597; x=1798609397;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
        b=1OLE6V+rP3Fs8fp0dIX2+DkFrATIEpV3P11gjdNjTkoSuYas3bRLxaXEb7x6ixbajC
         rbYRcL48Hwl6HW8lKfLif2UP7NWyb3p5hSr3eBvFOvlqFRi2iiansFH4RABLWSAOepFo
         N5m/5I2XsqD9UhtHnePP/OHM7qsUG5+3E3IEecAztEiaQ0f7WLUUxBshCPNJkCZXxvW0
         yGk4uqLaoLCouuGx482RsPUG0MOs3QxBblAxlNF3a5uSHptiZ7bqq/A6/5/Tu2hGi7DM
         wPSvYWrnZLU1H6rggXoPyDXPLq1NsUGTKBYrYrJukCTT7HNnfwIDLbr8r1+uTRfdOW63
         V8Vw==
X-Forwarded-Encrypted: i=1; AL+hErEjMRCfp/qEnQxbOuquL+3MJ1eMVnbJACAIHmfGthodECM6IszWDxScNl/6Hsam9qfkmPnWYvdCGexOIP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR4Fo822idTnxc/vYwvePaD0n92rvsomwy3+xVMmTlBHDE/iS+
	RM2MctS6n4WFySU0Gm98+DieaJBy+9TZuUGjcgeG4uO1byjYP6T7a64Q
X-Gm-Gg: AZFdTZcS5piwOkjNnvovmz/ZOhztggMxxbIGiHrKY4QMWPPVxTcJ/nPoVcYM2N63sPR
	oB/VFeNUUONalNFoWf28xlhakFVVldzfcNyHMqZTniF/tAWErqro82etwZOHiCT3oXaySFfEhqg
	a4sf0D20ypXUquqgrXSUP0V+2tOzEnp2EwiBxv8Cf3DQV+ZrDrGtvRCfUmO8L68TstC8UvyLYoQ
	wbTOLvG6zpfZujD2xHA7+QVDxjZD+CGXC03g9oT2AOxtMxOoUuzK4FuVq1mxKYv59Pwg0/Wkvgd
	h1TQmvPZttw3zqYCM/zWTLJi4z6AUYUdddsp541+sD5Z/sTwPZXfUTsvrfx/CoivjXfdpKfQT51
	z4s9rgVctVH/QNKJ23MvJdxOu8dZKuwpOQTqBwr8p8Iv+GvpSZavbHmV4fktkn/N6rddn1J5T7Q
	pLVKoUjiz9zaiCUvVSsx+/BiTZ+E1gcd13NsJf8zEwkDxTU2H36qvsNCGkRDZ9eIUCnX+pIF467
	BT6ax2uNJqV0KQ1Y1Sk44kuQVhhoKNE46Adz5zlUfOg9IK0RfFhyvZoWmcx6X3OWgroLTsqzhXZ
	8NJc5NVu0j1kGTJwiWGwbPs22Px5Gmxh3yk8b5Wcsk+TEYI1BO6pJIPO11lvDH+0DivQZJN7rVg
	D62vegOmFUS5kWc0=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr6821745eec.6.1798004596818;
        Tue, 22 Dec 2026 21:43:16 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm38946387eec.14.2026.12.22.21.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:16 -0800 (PST)
Date: Tue, 22 Dec 2026 21:43:15 -0800
Message-ID: <83d298ee0bafee27cfac2ba0d4d513cf@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Mizuno Miotsuki <founder@crepuse.com>
Cc: Icenowy Zheng <uwu@icenowy.me>,
	icenowy@aosc.io,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 RESEND 0/3] Add Nsiway NS2009 resistive touchscreen support
In-Reply-To: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
References: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Miotsuki,

On Wed, Dec 02, 2026 at 09:45:21PM +0000, Mizuno Miotsuki via B4 Relay wrote:
> TSC2007 reuse was investigated, but polling and raw-contact handling still
> need separate policy and TI hardware regression coverage is outstanding.

NS2009 speaks the same I2C protocol as TI TSC2007, so I would rather not
add a separate driver or binding for it.

Could you please extend drivers/input/touchscreen/tsc2007_core.c
instead? Chip match data for "nsiway,ns2009" can isolate NS2009
differences without disturbing existing TI hardware.

Polling when client->irq is absent, vdd/vref regulator support, and
standard touchscreen-x-plate-ohms or raw Z1 contact detection via
touchscreen-min-pressure also fit cleanly into tsc2007.

Please also add "nsiway,ns2009" to
Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml
instead of introducing nsiway,ns2009.yaml, referencing touchscreen.yaml
so both chips share the common binding properties.

Thanks.

-- 
Dmitry
