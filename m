Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598224;
	b=fcfElFySnC5gLkXOL97uN/TcZLulXXKsXyWszeF8V+J0csfgwvkkeNv4KkungAxdVieX
	 iibYOdZVrtI85MMsvMeJPcgJvByJJAiJW40fSEFQcfQ7ckkDC/KYPx1ozIJJM33co8KRd
	 0js6Xh08OxG5rsaAScPtnef1Vu3/4qNa3TMnmPAIMgcn1O3xi3YgoDR28AgjlWq4/aGaQ
	 bJ31vFMvCwLYrs7PFyI33ozHukaKmjLwwIdTM+qmYoWO3M55nzWRSpXWSMx1cxRFk4M2B
	 0wLPG4RaZCzjtmcYaMBqzo2bJyzuCcBLKtgVaVBhyz0Vp9dG57+2tYpu7CE54RkVQtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
	b=3AisOdmFfJOA9DQy+HiNwa/+ZBxsQRgTkxINSEE2PDU2RTSKbhNX5tmTZ9MzWhOlmMjp
	 RR/fk/BRcVdB8qvA27shpxBRkDA5TBiMX0zEpr0gLi0kqCdSKW1kx0c0tOaWn5a3tTtpg
	 +qgVCz9tj6/UmSIr8zV+43OKCSz1+xVYIc+j51dEov3GkNJsnUUmbEA70cb5pX/vkKL53
	 boMVx9hMwVYNZXQDa80QW5MXyx5zs+QHb64PGkXwX9KHqRhn4aXIMSkryM7N2gNqOxT3c
	 NCH8e0WB+lnsVHx7sMYCmpXx7Ye5/8wqdiW3fupLhz+2Ku87gftGwPGod8+NVNWhMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QNppvGlQ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD31606A6A7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD31606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QNppvGlQ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b931543721so1177340a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797598222; x=1798203022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=QNppvGlQhPs4M7LEWohqBaD/DFSeCKAO0FZXxSqeBwonOcjySbP0B249Yx+eOeMSr1
         HV5yubCgm4U8syf1vq1DIRPSYjrj7xvzOsgR91H8bV6JgqyWLAnbFgE6dJ368A7XMbnX
         VxKAskrHIPXbO9ZulD1cvbu/wqVuloz28yMERml2vTpockSh/ro7zaqkY5fDD84fKwC8
         eTn48leypmLYVOe3cEj2ZgBJLZyThQb+VqsD+Ed8Tt1MFCJ0NU8b4w2j0Ha7LYUQGdjw
         8bd/if9rj+bLch6jYwFp5Cm2PEdv43F5qbl450RrtHFuTu2bQfiHBUNeEDwgx0SDN+kN
         PPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598222; x=1798203022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=qxGoQjZy91dzoG1WHnBB3xH8LYjX1OHyoMXNZmT5rdlO5mGX0GBIxswzeg66oE+tLA
         UmlMCMqlxavBqCJ+LqnzKGbAElSfo8y10FMHQdS4pWMgOW7352j8F0JdnIrPKiv8aNkH
         HE0Xts6tL+pmUWLjDtDPzcvehwAJFhnOUt8yP8ku0fsFmHSYarOWy0R4UFEzZ7EzuaEQ
         FUxv/N9kSw1z/F5RhkWuVuOjcL1SyZkRURIjGgn2/mOfdY5laCvhVPgpSiHAGXIPNkYp
         H1y6xKtwKaGzCZd3VSKrkDS96+BWu4HdzSM58lf0aOuZSi+aYXuvVJsUQxB3ZpQN52tU
         PNzQ==
X-Forwarded-Encrypted: i=1; AL+hErG8clXoDiSGwd8dghFMoE9FgPvFKLoGsu16oznTHDIjMGQ2hOjAzomdyoKuuzGnrmLOYRNdSq24+S10WLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVZkoiG6TgDHswq6Ad7e77xZ9uR+6LL3PNuOeDdxU8IDA+zgRD
	79WaRw0ifIqOuf7vpIdpwfY20my6qmXEraIyt+uWCUq+jK0QTOpKomxStcnn6x/Htw==
X-Gm-Gg: AZFdTZc+6bckNstp6BTeW8q7rCY/qJoVTZXnPNt3JVQ8FZ6iVOrd8KHCa6AvouEct1f
	w66YYhNAUl5WyJQLfwNklGFLrYGN7cTqDhDDtLWoKVWgYlW1U/NqSKt2GSHTu52q0C9YTo7ZIGP
	VlWU61jTnoD7JzIQpmIKfx0jfyVXvbr2qEH0hrOBsjl9K0RbLpxoTTs7rmmc6wfn3hr/ZlcjKta
	y8iRIT5ClQOQ8sGWjgIeq5Kn8eoF8nfL7L9YZaMZTMJaNDQD/dOG7Wg9GXl4kbZr2AwbW8mOuLE
	HxVj46x8qYoXr1bgS/vf5w7V0T3Hw2hgdVDcOaiqy8F8BIwvlObPTkQ1q3I/w84bf4QlRJtpOrN
	cdh8Qh2539TlRxUqEe9qQaI7AmIRPZHGGLyQjXaU8XGdhvKmgfq1anYJUf+riBDf78V6kBsoEGM
	lIE67uyMARWdXpD3qlF4cDGJVbzJnqzPAe8CZ3D9NUWG/fWLwrPWAWjLcI+SyUjL8fIkTZQcds7
	WCxN/nREZY58BDuAc237CbDA2Yek7frCwD6ZefdRAB9dPNm2QizqCm8yD/9t0mcskmn1FA0SJpr
	UqCv5Z7D+sCJxyaHdgCaUGG+D4EH/FpotJkNHahAiHiaEdYMgkdplfFDdaxUH1tDBHUMjOJ3C7Y
	SseuTFNdE950In4HK4c9oz56QBSlMwBIREh3n67d/
X-Received: by 2002:a17:90b:254d:b0:3b9:31c9:2505 with SMTP id 98e67ed59e1d1-3b98f476e00mr1880366a91.0.1797598222146;
        Fri, 18 Dec 2026 04:50:22 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm10998290b3a.30.2026.12.18.04.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] gpio: shared-proxy: make the module built-in if building the onboard USB hub
Date: Fri, 18 Dec 2026 19:50:17 +0700
Message-ID: <20261218125017.1683808-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
References: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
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

On Fri, Dec 18, 2026 at 11:11:12 +0100, Bartosz Golaszewski wrote:
> Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Hi Bart,

This deals with the problem when USB_ONBOARD_DEV=y. It doesn't change
what happens when USB_ONBOARD_DEV=m. I tested that configuration on a
BeagleY-AI and it turns out that it boots fine. This is because udev
loads modules in sysfs path order, and on this board the sysfs path of
the gpio-shared-proxy device comes before that of the onboard_usb_dev
device.

James
