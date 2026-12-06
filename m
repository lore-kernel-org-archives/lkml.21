Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796545285;
	b=VD+lPPE0bcVgC9Q0vPZrZmQjb60tgC1MvMduOsIsyo+YMZiTf+4EIIpQxe8W/FcjoJ3z
	 SqmYCAwpO60hRbi5jbFzw++CK8VbygJ8pG7hSn+vuP624mCHSRY5x/31mUb2acEVjsROD
	 hhNp+uX4sktda/CpB/wXfckYeZN/zouLh2oKtYDW351JjKQsbks1NAk+g+6s0pAD7vMvR
	 B7yEYTTLnvUf5R6D7xH5sQTPCFY3L69L8nmV+Tv5Mm3ypc+RpJ9BSX9Wj3sLmr/c17lxy
	 RPG3lFQ4+ac1A2BkEGxM02q6FNCzDss5OuVIl22jDIx+us5ydfTXcBCNGP3OYQzjVOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
	b=CV84UqCctHiYvWy/gyaKWSTJqZdDg4jEgY6ZfxVBDvRzphoEaS+e13X15dGuTtd5iBVv
	 mtG5OtcD4/GRG2SovtatEXETY6oVsj9w8AtvsQa24EfPMkobycEPeLh42XkyRivEbILT3
	 zwBrsT8s4DmfEtnqNijEhIrCozBHfR56Xromcpuq8Qv8BtCAwti+29eU769M5blwCJAaG
	 BQ1tu+VxE9LX+YfhFGe/XHbUoZI6ApweIpSQMjvbTOKR56rNhbfOLxLnowcurvfUtM5Mz
	 JMj+9ivpn1lz3S4lt0Op8pzAkUQldaou7CLFwqoAB4bl1qCD9m5gVpLm4g9U+lQYmpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qet9Mr4v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAB3606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAB3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qet9Mr4v
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so3053294a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:21:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796545284; cv=none;
        d=google.com; s=arc-20260327;
        b=MY8rBVzo9w5FzllikU5LfdiBOElFjBEbQNGfQSN47dO85Gw5f45MFO3Amj4P46jG5h
         xSBP8O1Y6f935AjSJA/JIYbcQhJBSV/wBAsDbIK/M/vTneJV8FSBSOb1yT0bDn3ALRFv
         KdxjQDEHbLCNER1Ox47KbxRST+uGBtXEsY+Ig/QhJwC1CNU9syWtSWeDrcOooAF8/p7n
         a2y2v+EFDJ4P762RsNyXS32urkC0HLhNSbLJCm7JDdjUrO1of1+lwID14hhKKbxGJgn5
         /MLkQ2xHGqpOSOrLRGxpRDzKigDCZWXSDvYfLaM4JStckVWIz4cXkpkwl4rBrb5So6ZM
         p1Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        fh=OZbPXfL2Xlksk9DbhnzQLKVrkA4hGNT6iCno5eDtR9k=;
        b=exErLVFIjWPN8OgCdsGhninhoUu68c/gekQCGfweRuIQlCm6luHLuAN7hnT+xnUXgy
         omHdI1M5X8ff5fBhn5487B2RfMAruMiH/IsQ/opbuU3unCxWT7erGSWmEOu/k/4xxEar
         +XCpUCOEINPFeGmfaLG4j4ueI8p4BwukJ0xxGRNaBBOLN5W8Y8Dz3V89JHZSJZ6OO8ba
         o8sX4i2m0SDVBjqvOIeGiIEWB1FmTn3mZK+SZTP2veWBKSWJiFYfH+EpFX9Oc77wQgZC
         8TuZxgvitBC61ReE7s2CX3gtWiXFOp/2NHFWxKMHVjH8x+B2CmmRroHSLdI5cUwnjMa5
         3LuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545284; x=1797150084; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=Qet9Mr4vuadYIv9dLlen8EZ5Po7hWWmjJP0r6ytXrq1W27hYaRHlMaZ9KBYEtUMnLY
         RobPIEKQ64/NuVFzPOSsIZQEZb5SZ6sLrcB7tQFo1Abd2V1JftkpARe0hmIax1yWZEUh
         tqB2v8H31Yurv07LISKpLwdjNuyUnSTMXowEqzVQlnA+D/vHmfAWa3CU1UlQ7YA9h4iO
         s9p2RGDAsG/TRrg9glYsFeIMEwn1dqlaRHmO5NZM4JHhin00PlW+mXm2Gaeo2/pWFRbx
         4S4USnGtQdpCR2FTQNOKUfhPUKLytxd3HLLkfzZmHFH+gceJmfndqV2x8V67c9l6O0KM
         isPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545284; x=1797150084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=STrDo/k4uh6rYwcCASdKNw308qHB/rfkhLX1dnIQCBsmhz4DZuW3vl6CRUGW94D3zI
         I5ApuSFAAisrAfmXPOCWhKhUmMz9jm/b3/sPCO5BQ2YsfpRgcM5JBh9cux7/5pE0p1YS
         VFmCze9Isl412CHB6FhY/u4kpfl0BF4+N1x2g4BaCUg9Qozgj4E0whAHRR9YoeKF90Ny
         udb8CsJI7vpJ++kUmZQ6nmgzI9VtQtfDR2mLdnrXQAgU+iCbBitt5YlG1nlifCaLgEf7
         NpjRv1kLenPyjFngsA0HaUS607Te9ojJWVEg0pbLUgmGzpDLVJFmvPZIKA9Q9L0vM9zv
         C4hQ==
X-Forwarded-Encrypted: i=1; AL+hErGy70Znf9A1dpLLdA8QsdMPxvbAX7rNw8yCSg5yWAO0oBNpSNlYWXxwZBVrKeL8OoX998bnZ6+Qm52IXb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUBkajK42xmFkrA7QTII8BjeikX4OttXdQqHq+mrS8jN321nCZ
	sEL3iRAHQRPII3tR0r4Nz/dpAU40XFDP+hrUdeHvthaJCjYMm1gVBljOQk9GYTk9xM95JIrGpia
	W5zWds7xHn/GWGjDQz4jdQ+ExCo/aTCk=
X-Gm-Gg: AZFdTZcyH968d0VYcVx2qhq7+Co6M4XyzGsv1NpvANrZsdeErplSsILOwr1FKcxRYVH
	T2ebQ16jLXq+K9hnhQQsz39bahyV6lDjr5K9/LyGbAo8XeAEMzKTOeHgEAKAKTyZMf3Xhxk4M95
	jkZBhgAZOc4RByDWNQOG0081gAp/+Qqsfg+p4N6F7zCHyMPd8VG1RiJhBGSgMSHNDtDS1DxQVHz
	Xjz7IuJsCT0Ef4/P7LYwj85sKSOzKVRmbnMuWY6De3yhRnQvoIVDUzXNxQFm+ADHbo1ZixF+108
	TFuOalinMENYlJDvpL40TOjCHMnjPE4Sa+zhSlUlTPQUeC9DJOenZbGkf32/JxGiC+Jl+vMPakP
	7RW3XyuBLLYzLSpSIKCJQmAm/FrqIKU5M0fo=
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr5483546a12.11.1796545283551; Sun, 06 Dec 2026
 00:21:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
 <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com> <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
In-Reply-To: <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 09:21:17 +0100
X-Gm-Features: Aa3M54qudOqB_Wj9SMtcl1CMzEyl8qgSKknl9qcq1TTEmQFtkGcM_JT8IL2PHxo
Message-ID: <CAAOJLPF-WW58QQ+dU136ZZxOKqBdTukz29P_yyNb_HraCAer6g@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Guenter,

On Sun, 6 Dec 2026 at 09:08, Guenter Roeck <linux@roeck-us.net> wrote:
> This has nothing to do with preferences. I said I _can_ not apply it.
> I did not say "I prefer not to apply it".
Sorry for the imprecise wording. You are of course right, you said you
cannot apply it, not that you prefer not to.

Thanks for the clarification (and for the Ack).

Sander Speetjens
