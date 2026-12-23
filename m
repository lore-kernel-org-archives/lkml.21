Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034910;
	b=EzJOft4Z8KpAvOvwg0Utwut+OIo9rzJZSiBJ6T2oXZwEkHUHT6L0OgIsVk0lt+U3PU3K
	 6buFllskLz0TDMliqxznk5VKtrWFx1ryK7ehCuFwAxyKxypmpT6h1iBTPojl04qxABFJt
	 g2zelqySdrGAlhwSZ08RKlVhDh9WfU4CCdVBMmVYxu9t3ItNpVuU0FVGP7rEgvfKIb7op
	 obrXeRwAILdiXz8GbndMT+NKf4DO5YlUatrki2JTDnD3XBb3vjR4iwWQgttx2s1jywXxk
	 UCoY73cS+TouxoG/4BwxCEjf8QI2darTI1VL6Gm5N+e71poD//+ag+Ey6l7QTVaQXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
	b=0sk1Wu2HUv0rbH8Hj//xEH3MrlHYi+fFo9QEOSi/bUEgC1tQ3rPXRWIDbRmc2mfUcSqJ
	 YiuqV9op4JQ0y10EUd0B5l1Nl0SOG3YGwKpCac25PGuu9ml7sL8HHQMISKJsyJ9dI1amo
	 zoeA5PTj+0xSkz9NywFyAGcbf7PILY0DWQWhW2GAsYZxFarKwgPYTup9vR8n9Gzh9go/0
	 aYBSDHqXmD5pfKlCovtzMZJ+ZhMut8UFPn3EbcPzts3oWZ5uWb+CFqXkf4dTiwNfidpZl
	 3kI0TOuw1kuY4XMT2U93gTFoFL7SeFlgiKf/mVbhvK3RNdRfij2NXiDM7iVb0RKOtSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F5C606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F5C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso13881035e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798034903; x=1798639703; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=MSuRMBTO4BL7k74OeRTc/yLHkHnYaOvbY8hFPSh/wHcnJLZBtA7FihWG3DolGw5Fdq
         xHvu0+nt2r2pDYL9cbj/0RYn2REmJItiDoEmqDWkijyV0B6BkyGwwFt1WR/2Lv/smvAw
         58o86PGz8ve2Bur+JDRUIrUr55oz4BBTCjLPqPNGsnQI6pXuoLetlBAudL9ffDY4kxpd
         YNp+qO6AodrmFOPDZfD2JY4QJW1C1va6lomLg0i2AFG42YkaDye+E4muaCOv4FENoWxw
         zY0+MBmLZxzvTnN20Bgx2VvFE675uddHZI0ROMzN7Z08tqEauw+FkWEVwCiDT0eoaRwi
         8YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034903; x=1798639703;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=E8EGz4nMc85/7aOuj44hRonU4qPUedQXZ9kltOfcGqgohqTRY2gZyp5KR9JYtlAOO8
         mHcWf/7OHqhtFuXFFVs/7pYUdZAU0V/oNnrR9kNsMODDldHLBxYZmNZnk9PYUzGeCtMH
         v0YiUmWwv9adFGes4cRpihu7tDEFSH7rnzbDlsZ1edV7rOOU5gM8qhtQrVKfQPvqXkTu
         NdSsM/nSn/9RqL3H+w8yqnen1pY9IT+wlMhc2e5xejkLHXogjqxq+K0I+aP20vsv0K3K
         PLEuN0Yt3UL0LYZjFGSM8kHpxetoIu3BnJuo0Dov86Kg7J20pYydtodzcP4igMS8ifLn
         dRIA==
X-Forwarded-Encrypted: i=1; AL+hErFS4LUSTWmeYqUYmTZYqq1CKNcj8FshNUrVfD5pL+cQdlZ4krDA3mP14Ap0dKtIxsmif2CHEL7UorEEFJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUymbOMOcnSpltdJWpRsnnWtqXpjeRhIKeYy+t6lHOZR8jW+lH
	p6zX+RKwj8q5Nbz6sFBizuBsmUpxOa3DHRef6JCr4PRmmYIHZDoyji6Xyq7qlLaLnwQ=
X-Gm-Gg: AZFdTZd11AnGJB8Haj4ZuO8pPxR+P5oTSHKntmRVvwuIcXd9lHLfJXNkJngZDRJSjO1
	HP6819WBetAa0mueJppNSklgaGicMGO7RVj8cRhrz8vXa8ecn1MMbIrZzxu+ax2D3I15eBdqsrT
	zFjpPHDR0CR6Xw5xnxipSP0ka3G8pT5nwGA+a4SBfZO+z7FK15K47sRzcD7cWj4CMznoBw5OUK4
	waakftKLnDLTImSdVFQyqOLCJuyad1xjWhTucPCSv5/kLLJ2NzNyJzrNciK/ozpBuJhPLF1nFzu
	KbEA+cTtsTcAV78IQ9qo5WoMg99re8SkbYo2lqO8n8U2qJv1nTMilH/MuILagQKxpISgNkADEBL
	O8vblhg3BDRr72ESn9m6+eCDTo3/G+nt4XcLLQZ+2UHgUiVn7Z4tqBygHrsT5eHzYdrA9LchQNJ
	HpdO0uIye7RsyAaEefq3Tzi4dKVv5PKIfNtSz9g7EChmeOxzhqdf57ypIW721JJ0ltauzzOaGxZ
	/Xl+jLdUvk1L0kYUtEKk/Wb1wd+fSHYqkh3BXKVV2ZE9JT/9CYwmDsj/0AZ5sUpnB2xxx+FG2Ll
	x4nguUsWwq3ob/jDwkJ25d2dkzaAl2WTzfvCbvVO0uyy/XwTCD9S/zSQ
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr74964775e9.28.1798034903492;
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm21902571f8f.6.2026.12.23.06.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Message-ID: <4f47f7c134e9184df8bc10056172a8804e83bed7.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Wed, 23 Dec 2026 14:09:10 +0000
In-Reply-To: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
			 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
		 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
		 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
	 <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
	 <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 05:12 -0800, Jiang Tianyou wrote:
> One small detail: since INT1 is clear-on-read in Samsung's vendor
> driver (so ack_base is omitted), would you prefer setting
> .init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
> performs one initial read of INT1 to clear any bootloader-latched
> status, or keeping it omitted to match s2mpg10/s2mpg11?

Yes, setting .init_ack_masked =3D true makes sense - it avoids
a potential spurious IRQ_NONE during probe.

Cheers,
A.
