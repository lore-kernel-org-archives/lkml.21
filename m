Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079754;
	b=GCI5l8mfV8XUSeo/Kfkbh2jtmrpdqIymVvxpvfAybQzA4xhhIub33uG+gM0OqDtByQNj
	 rqwEK9IdfqWlqticJlI7e7/mNUepmVGIw8tn5hk+Qu9KCo0nNyocXJNEphRoeAjT09UcY
	 e1HvbCkU7tVqgtF1YZY9XtVArsbFqneOGUJ02a+SD9ZAypIEEePiPI93rIWDdgJX2xAhR
	 WpGwayjza0DPqW/pgt7N5ck+ypkPtJSPcwew+XWlgpbnBqetODOsC6eyWh3xInaIrH9p+
	 qDkZ13xHZz7CCGzBTl6YBgiWPaybMO+06+9R6X7hIxKEtK8h1nkpwE4Ml3D+gWPLWNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
	b=aQT9nXq2sDZwzqmcDDX8FeYvFfj1kme/ECdj/VxIcbw14NOIZap3sRP9DrqYSXR7mfGD
	 98kMyYxl3iDhfwZqo8meYW8/WVoEZpvh3L6WF0Lo2seen872FzEHq0JSIst2r3OJzrrM7
	 wgw8T4KcONN397XW/SKqO2wCau9jyyUvGqt0aL5qT6eJ08cybWqr1FQaWjpnCLUEyVKqE
	 cHSw7GfVBgk3KkwYOY0IfZ/FVbhts9rrJXf3OEtTffuRP1QoJS/nLcxsp83QWGK+2i7CD
	 +PsfICbJ7GNLNfNqvZxStlnnK3UBoueIQPeAi/b+zRqwhvPPwSYIK6oXGR+8XPrBV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtZNjo0h;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0002606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0002606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtZNjo0h
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55725f83eeso261841466b.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079752; x=1797684552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=XtZNjo0hiO9eUfo/udXzyHhIA8ikBKymgE+9Kov2W3VaBE7vC0Rjl3Vq8fzxDIB0MV
         GyfklGZahhnxCFAGzRZZAnuufcjd6VeaK1kzexwUaa+pPo0RQKGXbTIYENmXqbf0ALvG
         vJCgM+VOBdNPSBNEn+Kd6J0A0DZ+mj+hffZ9FJCrbIZ0Uqa+TVis/s/DzgEBgy7PnkpG
         MHTh8WfSJRCZ2F7+pK5Euem+Slo942tyvsCnWJ9LezYFOsyTiG7HiYfvWcMo0trD+VWk
         HPxudEvNqzaoiyGFKqo2W6thBxdNlZjblhOxBRK+uBOazm4mrifwsgw7fgXcCX2L7b+m
         rtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079752; x=1797684552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=bXDsSf2duFH5HqOnuvwPq0Eg0zdExtgdle1ufnFaA3Krd9hP2Knq5ntq2MnBrW11qW
         7S0ZYQk49MPPWVGU+5uxJK9W1PAOBLGkjzAeDJHwvr5Kffkos6HcQb79qrYo0stxZqXb
         OOjvXYDIlLrKr7Ai7M8FJ7XcWj97T3jhbr1Bom+5UWFBrZqUIOT6T8HLsq8ze55+6vRr
         olUZBntz2hQMAVYDMk811oktxkoCirdcn4jZmwQMvF7ITeR8YBRhNdMgT4D34YCnCEV3
         WtFiz/3wXoTKC8xVTs/IgaSAp9aBUfwFOILibGI4apcJlGukwwG9F5/++TzZbImC6+V2
         xVkg==
X-Forwarded-Encrypted: i=1; AL+hErHcmMoc0op1VVaqaTkJzK/dgyEPDbiUJcRYGLW4vhCSKGXui50gEuVm1EPFUF0YKSfL1ekYemtxP8LKf2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0+2msXscU4nVUDqK6B7g/Lu8Dkj73gCIDiK6kzE3muH9caKpF
	pRDRszVc8NffpyK8gegRqQQ+zdB5SVECgHFCiy3AntiQV/Rf6Ug9qiG6
X-Gm-Gg: AZFdTZcVUBGejtBWMcFMxSt2E5/NV/AEiV3jbNO6wGbyb32nwIovtdSnr3aJh/fT1NY
	ZEYvBCk2Zl7kIkpEzAi5iIeQuEs+65SSHmg9DK9MDtsjF4WcW4ZXXWY9Fib02bPOdxslop5Qi9m
	O4zvE3plrpi17myOEcPdTfUErjR4wj/vnt/1fm1fRfNH44wk6AACVBaZzUaYq7DcmymLFIhc5Ku
	fadodv8XiDlj7YVldPRaclDS1NaErKkxBsLzrOPsVVqu4DsZcR35Sr4yhlnEH4dAUdps2gXkmdn
	nEp7NFsS/I8Cz+l+Cg/5V24S3HUhwkIFRv8DNkOBs4bJH8La6ob+qA7uih/rHkppRCH7ttZgTJE
	5ReMdFnjFKY/GWTWaRSI+00BLFatHcf9A+TLiZevaWhDx+FfC7NirGrnsKxnZbfKjYzmrI5Y4t3
	aSFoxE6rh9glA7Tkt3mzHlmVjSXXTKdpM5Xou7ddy/0gPqs0CodqBF4FLbEkMIO2JoK9d2TkVpW
	AjnLRoBFEPyhMLAtZgMSlz1JvmDjvaFNNbOEPAVmzMtU7kw2s+QO4RgbLYypUmg/B9qrXHjXMW9
	7fYyaP1MFCsCh/9ayWtlG6clnlo=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102483466b.21.1797079751922;
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm189985366b.48.2026.12.12.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Sat, 12 Dec 2026 13:49:08 +0100
Message-ID: <20261212124910.1492548-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com> <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com> <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi William, hi Linus,

On Thu, Dec 10, 2026 at 06:25:36PM -0800, William Zhang wrote:
> Timer and watchdog are two different blocks in the bca chips.   Agree
> watchdog@480 is the right way to define it.

Thanks for checking. In v4 the watchdog is its own node:

	watchdog@480 {
		compatible = "brcm,bcm6345-wdt";
		reg = <0x480 0x10>;
	};

like on bcm63178/bcm6846/bcm6855. Then nothing uses the TWD node, so I
drop it and also the brcm,twd binding patch (1/4). v4 has 3 patches.

Thanks,
Wadim
