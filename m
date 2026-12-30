Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627693;
	b=1SyScOooW847xAqdTUepJGRLcqq4SzIJKRSGg8rlFyu+YIKo3I6habfX5Kh6NUmdE9YX
	 KnSxdywEQDUkRcB93Er2/KPBCJyYP4Un5W+WcaLJtHH07vIZbn3xiOox32EaAqZPfj8zq
	 SY0lL3D4nT1hDtFNfqZQ6MiEgW/wV85EdBf+ufasiWtzw6mCDaaP0ZfW6UOi9ET5cxP3M
	 GVqQ+UjxhJFj7I/f/9T95Z0/7uNxSfpV6ZzrijucTHpPIsZZ+FlKEWDXhAlsh+BR8I7tZ
	 UfR7FYKLRjGeeSvi7KMO4ZI2dXZZ4zcW6Tbvxae9RjPCyVi8syZIx5wYf/PMdSSoODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
	b=18ews1UWaM6pbk9GVcAbnDmAiGpu8RmlrOaa00TidSVabKJdwh5alB06cNZd23zWmhfj
	 m73llgq9a1+OgI4aIal5vni0P0lkyf7m03Wv36Fk1B3nztHi63NkZwtKaUNGM5YMSICqN
	 7XyDSowUHF/w3AQ2+YgV66K//ak9mMlgtykncA87K7wmavRIuOBIfpWwGlOTPKo3lbdJk
	 ThE4DpjW1oQ+G7QCmtC/QzJHxDLepeZPRevKo5kA0oHy8ZTFEXLHynJdidlkYsTwMMv7a
	 Zn1dIkrYuVz8CF/m+Oz/fJT84Ice/bQiJAmEVl9Nmes4EyQx69cf5QLxkUWhPaIyU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlMxkGuP;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D398A606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D398A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlMxkGuP
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d46385cc5aso1825618c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627692; x=1799232492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=OlMxkGuPbUnz9XzHvuG/xTztTSCx4Iq2WorUJ50n8StMkHs7NGxsci7KMrgz3R+z+7
         Tqs7Thd26/QbYbD8YKLMIXQbfYQN6cLDi67foB913BbnXkVhXGONqBdfMhFS0vF84hiG
         9QYIOQOkmQCS6MkXbf+D0IrOgTYPZYODwYB9TfruS43SIfL4Nq2y0Jk0Ac0veU6HtLiW
         qjAteDqofIJa6pKDyMAvQcMY5CWSAuc75FARxglGDmSGte3RssQBpaOV4ohpqdYlcFF4
         hpW/X3FRfBtgq5EslutyuPG3RwCSal+QMTGTfUrAykCPtVnljY5WVqMk+1uwmVFPftB1
         uyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627692; x=1799232492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=Srb8V96R4GZfO7ij1qEPwZiUrCHYo3YmLy7mzd+AdPS963ydiK5iylDpQMx2NPCgVj
         z6vev5nqY8X49SjH/9FADva+EgiglKk9bXlQEtYbe8qvZFLjuJlx71EqKnkg7zFB3+Wz
         KLFmv4H5psSiaoD/MHjYKCmXj3K3OMITNjft+xugu2uJ/NVBnOlf6YmvDrrH9jv1WUm0
         FoiPXHI88uCFWybWChNz0wiVFmkGbp75Y9n6A2POuVr48B8sD7OLSp1sDFAjo1P9tVpf
         PPOCCHMTBzB4/efoDbD99Z4XGugOc0T5LSblYgMUJ1NVGApEGkbL3mT127zQy5hUIv2/
         ehaA==
X-Forwarded-Encrypted: i=1; AL+hErGzOU9/B19Jv/inOoKpn7Hm1hdBkqdusglV8BX1ezIA7H/N0wUK7/n6lcW3zRXsE1glaVv405bYKnjqURg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCf6G287bM3+5AziO4ncvwUs8dtJALG0Xi7BLmHfSttweWmK9d
	uXSVkz+5AfAJIFIIhJH71LKGqzecUlFcA9oB9TZ0DO0F0/uNR294kpPi
X-Gm-Gg: AZFdTZcoHtfZQr3hiAMDZIKug1w6/uqmJh7AFPXuYH319BK3fRtUhke5+7TA1B7Uag4
	FlC62Q0GV6DVZFr0y0P3Ksegl+SnAqGPplC9bZcZc2DXrzcgAQ1ignr8nsxR82mn912+hskBjMi
	ji2dugASU7RcbtPX1t4xXo0aRBQ6xYVR2PfzNCq31efL6ujAoy2Gdo7DDj3Ztl4hVRayh7NDwLF
	EIcQ3zo0UQOGecQIe1/5U03vtDB/soXBaoMDnj8OgoQzv3vTDAHapROZ8qL8ZLgK9W2cu2mbuLJ
	fvajUIcTvCP/oQKuMO5I2bTw/HEJ/f1Nvd4E6QWO8bh6wq/ViqHrUJdkMR/5DHrf1l/hFJUDyyX
	iq6Lvu8ryFbR7pJKfB5GOax/9I9A2FQ6AJjSQFyIMgfYk/03JBvUQtVpyLKmZuZycsoxM5xR+Hl
	B5wMtJ8MIa7Yi/V7N2cSj4X9Usx23uFl2BzXdqgUOPd753fBeABVcg1kAjB9zvNAZ0VoT4zgaGU
	ILnHZWsd55yt/Qx6kbVpIekqPOgcRDkZLvjpLpZ6k4v1lx9y83qPsw6CxVdRxb4uaHXvno1hdUd
	bseMoUDZaDsPXvKsTKEJBdoIqalT1m5GMJbBKudD4QHTxumRKBdtj3xs6EcfYY9x3DDCuPzM3Gd
	AzHuarKpQ/3h+FBNW
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr25453010c88.15.1798627691699;
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm97859539c88.7.2026.12.30.02.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jakob Unterwurzacher <jakobunt@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt during system suspend
Date: Wed, 30 Dec 2026 16:18:03 +0530
Message-ID: <20261230104757.11546e813e24-utsavbalar1231@gmail.com>
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de> <avUGEQhSKlko0Fm9@google.com> <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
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

Hi Jakob,

On Fri, Nov 20, 2026 at 02:42:57PM +0100, Jakob Unterwurzacher wrote:
> With this, rk805-pwrkey can use dev_pm_set_wake_irq with no issues
> (tested on RK3588-Tiger).

Same here with the RK806 on I2C (PamirAI Lapis One, RK3576, v7.4 plus
board patches). I use what Dmitry suggested:

	err = devm_pm_set_wake_irq(&pdev->dev, fall_irq);

Without it the power key does not wake the board from s2idle, with it
two of two presses did. I have not tried deep sleep.

My tree also has IRQF_NO_SUSPEND on the i2c-rk3x interrupt, and I did not
test without that.

If v2 of the key patch still uses devm_pm_set_wake_irq(), feel free to add

Tested-by: Utsav Balar <utsavbalar1231@gmail.com> # RK3576, RK806 on I2C

Please keep me on Cc.

Thanks,
Utsav
