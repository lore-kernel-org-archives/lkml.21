Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746591;
	b=gTpfWP0RMEz3lOVgFJdSUABiU0UdqWKNo/Y+76OJl8b+vLKy5qDKfSPLv23Qtlr3mMNY
	 1fAMjuCUKkO58fKY5XhflxfaDEarFhyzN9Xzmjw9AXIRybj79gcwxMBfqEuGMG2IQw5dB
	 HHJNzucigxbTMn20XaW9GK01DIGwFhJIoDKmb+uWsF5B/qefzOZHlAYYWNte63YbUet1J
	 y7oibOfEtRioMvm5zI7am07NtmaAGIOI+FD0y1EZTWdfs0GiAT12YrPphW68zB1hrELL9
	 Rz5qHj8DxWXiiVZMi5n7MY2huzgguhvccPRxCswftGYwSraRZmilI/7cR3kRtPzbabg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
	b=IiuhBgTUU8b45bLDBEGHXSQXxXpowcCDBS1m3VZn5GrP255d+i9kTYed4SAeTHTyXJmy
	 h9J+iy+x9gqxGAMBF8SRIpcTeO8NyfC0M0mQfYNWbI92EO1eHfgaiuT1BBKL1zBpJhnhK
	 wap60whJHVXqDIzfkuaL/xvwkl7rsDhI0JwK4lhhwOZpj0ixdFe0b7WvBluNM3JQjAmsr
	 woKQJjGrSab0oaA2XJJqp03FhHAgAzrAj+0GhWVfd5LmCDRYYgOIlXtxTMDzYsaA/V3hD
	 WNxbNbEpWQutVGWJ4GgF9JVVJg9uchOQjB3lOfr6WXzL0UA+XneRk3oalw0h6cy8GNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZnpizP2;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E38606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QZnpizP2
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94961d90b79so1381685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796746589; x=1797351389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
        b=QZnpizP2apEn2rdv6gwW4ujLFuVqmDWEt9abRKTKePsAVSn5YPa/d1JIETUNUuWg3H
         +LTcr1QS3Qvn4MlJ1+08OmvNoYKG+wxua8KhcRyWrpdGWZMSpXZSviu5wRWK0v/fWWdG
         YiXUCUL2LpKmVe0FYpGPYkAm04Y/Z/cM0mG906hWZLOot/Oos2NLUQHbk8h9Y4/js+D8
         EAtsZiY6XfpwyBe3MamQvDuEYhnefa9MlpbvINZz+rZmVN3buNd3K2dlwTyZj0NPPvaL
         coOzkn/9gwuhx1ThiIBtG7krf4UcR2WT31WB0RFFDler3gFGlr7z9rpd7nJFbKQ/I6jQ
         XZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746589; x=1797351389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpIcZJ0AMpyl22su+l5WIcS2TfuQL7oJs27ORbCIlXI=;
        b=H6duqiGrxNIXW4rsqrd1E6IkkOEQZfLZRh/S5J3J9t5TajoQ4eM/TV4+OM7J6jQe2p
         64nwLpqvELLM/aYyd6RERL+WVEIVAM8Zcq7WxWaYKImDJrCGbia3D+YwTR+bT6AmJSSb
         Qb9ii9wWKlcpS9y4ZHveWImXqvEqgtcVj+l+BabmKaBiultwg//6N3EFUvvjJ15nCgPR
         KtNxS6b2hPuBM095lGePEjw2lIqpPaY0hyi8eaA7w1qQTDwbirgdnTD/uF+z8QdTH7Z3
         cmaLY+TwczjOHYFvIQGuxI0YB+SrFBiRwIJaSUTbnO0HS63fqNTHP+ySBSgmrPpN3CqO
         +RPg==
X-Forwarded-Encrypted: i=1; AL+hErE2YicY1lLED41erdyfnPrVpV6cu3/W6YE86b4c9v1bSixaSBexD29iJWR0YPeWmqsOzjIgKvmDNvxSic4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PWyy0x10PVmWZF3reNzwuQHH7Rw7mmHr6DLj5OmHirtqEGUNR
	PSkSxV1bV5SCsaFt93kjqBYHni7su7VDFTy4l0MePWgR2VpRPqnEkUhCjUf7U2MIqIQ=
X-Gm-Gg: AZFdTZePs7vJpcoAQYJfx3rBKcwr2ZU/WibKCLnW0l24C6EtTtNH9mTcZbvCvD9MSSd
	Q8z1YKm5diMFO4XqJwm7KisAhp7eVJ8Q5+tKv3GWW8299kbEVvyi8jTFWKObd3jmdXje373muGy
	NweLifvt0SLzi5OAV5lDU0s2E37fLdCyNCw6XBgxxZBX9HpLBAfCrf1MoUoiIDbpAdfnbu8BDNn
	vIcTRPqdFyRgcVrt+pNBGpo7fywlYJQDTZN2KOR2al7G4pFvgbVqApLLWuKSLGEPQYO0XH3+iao
	Xrfy7gW+3BvaV+mWnTGxXGjtb77eUy1WTfK8FQQoX0lWuK9qLlcwwSf7jgl2n0RGZSd5pOlkw1M
	9Zt1egN3gw3EzLS9U49W4XJUonQ8xWpi3TPXC8qSXoio8uot/RU9xloJqun8zWHfiqHcemnrHXe
	hyoopU5l06h15ZAMmNLy73gc6Or8Iw6Uhp9Wb4zi3KEygjLM1h/4wstQ1jcbuFuDpaoM6RX2J6V
	m6d36TyVg/FLGmdL1dQxW4OjqUU9e+8PJANbIpTR9JfvvL1nTMQ9/pwV7T7qXYtf3G99HE5czOD
	BQJ1XN1DaA==
X-Received: by 2002:a05:620a:a986:10b0:94a:73ef:e002 with SMTP id af79cd13be357-94ac2e49fbfmr6248585a.13.1796746589321;
        Tue, 08 Dec 2026 08:16:29 -0800 (PST)
Received: from behemoth ([2605:a601:9b7d:cc00::b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4dba49sm1202350985a.27.2026.12.08.08.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:16:29 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Lloyd Hazlett <lloyd.hazlett@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
Date: Tue,  8 Dec 2026 11:16:25 -0500
Message-ID: <20261208161625.14341-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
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

On Tue, 08 Dec 2026 18:23:51 +0800, Wenmeng Liu wrote:
> [wenmeng: use bias-disable for CCI pins]

Re-tested on a Dell XPS 13 9345 on 7.4-rc5 with the board DT [1] and
bias-disable on cci1_i2c1 (GPIOs 235/236) in both default and sleep
states: the OV02C10 at 0x36 probes cleanly with no CCI errors and
streams. The carried Tested-by still holds.

[1] https://lore.kernel.org/all/20261011204125.8357-1-lnicoara@thinkoid.org/

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
