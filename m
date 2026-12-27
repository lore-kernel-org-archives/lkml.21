Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=sJhThjXfqjFPV4kmC4cWIOGFk4LZYZOvjG2Gd7DvXErAjU4fAee1Xx99jfiYIMz7+Op5
	 fL0fzPRB8O1k2vyczPE9iqB56IHipnMMCv/0Im2VOzdjoOi/nq5LBzzJnWDmq8lQ3aTFg
	 EWSUGH+0dm7UWNoNbo5qoWmXE9BdnXCp8gT/4RvDxV/xozlPKT1YIwBpNUzm2RuVDSFxw
	 PCR1bglFYZM1rnj5/XMlBm4/gjNUyZbtqux6KV7fdQe94zr4MYCXoxdLxDkhgjZHrNJSp
	 r/1jX0OMUvtt2j94ARaYExqAY6DXDl+Y22R+63WYiFfJvhhQcTI1rktwC6UZP0whl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=AHYDNhQj2t2RGK1ee4P0/0BNqUKbvioLydfYwjlpWVrepotcE4qHN/Mndm+n3UV9KAS6
	 7yYEHym+10NKLQMqCh009Tcb4Zg4FRnQtcyThGgG9v38oZpBAODa97Lzb03qN1y67YY+e
	 PZWNxZCOCPAVdUbO8KbG/BnizV3YKGjW95ZqlCYBVjK3XIF8BbmQtRX3lfzDnaE/9F4zr
	 kDLFNQRcjkQklOupcV4GGrDZjhgvSNzHZM0Z3v6KPnW8t7Kb4h1EOyatswYMP9mzEHefH
	 1T33AsxAiN86BhaJexceStxWZLNQ6ZbSHPyz+8bpRgFGf7WbMTN7Ih85cuIdptF14mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6F9606A334
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so35348955e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=LWmy4ch0m4+U38Btto1Btk1W7jTleTK44xUXNEZfG0RSNV9ZMng+5ir3RZ1rzPFDZO
         toFWVbYyOBxk6oA1aSLfJe/KxOU0F0emJfG2n4lXJ+etqbw3ukKiv97/FmoR2rhq480u
         2VZK502rJbJe24tlQgY5eYU64HocAFE5hUnHaon/mlD5xn2k16ZXiorznw1+vRaRBV1e
         en+R+CrdFjfOaS8DeOzBq1D8Mpudt7kNKQEs8xLOmbbSUzbv50wWKy0a3xqK37laQUo4
         ZkmTdkwhHT24ZW5vG3VyZzNQjwHZ4Ni8Kdh8iBZRnE8DHKET+/mXj3lVrWCj9H8NHJ7e
         InNA==
X-Gm-Message-State: AB4q+uGUtw7tHxcdTF77i++QVqVhAScHo0lKrU+pO1Dfiii1tUdwZK1w
	wkp1fYz+ppSdWGk9CnqY3UJgtG1+JzQl7zVi2SbZvi+zxs7AZk/Hk9VmUmFha0io7LE=
X-Gm-Gg: AZFdTZfqqOP+PKKjhRWF2iDKqbQnUyzOqxFmIq93xc2f5Ox/3PcfEd800cIucfoY/lD
	hSOteY/F8rebDIg+t1eNm3Ldlxx0H1kzO2Py8rVa3sG0X2fDok3VuQ8wL1jLr4kVCCyLq+pKAXS
	Og4oIn809DCYceW5X+iXOUwfSaYEzfwBSud28l+kvNZ/YA3PHnPVa/B4iovNMmvzd0TmPc9Qg8I
	BYlXVJta2K1JRT5ywLl8NsjyDg17FxttBbjGyHv0HD3lWBP9/Qy57wlV2RQp2ZAAFRFF+tByp21
	Mg4HllIz+nVW2WdLXYef0Oq1pftTfti2GYS3mlL7CtoIDRCLrXVE1j3iIBrTaBtT+08IK7aGbPx
	LRDJ9TjDmRg5bAms5u6NzMjbxpj2EDdv6jCJNiYe5y8gZYGzo2FPy0qdeZpsGFfTUyTsRFF3suH
	jCOAWmHdnoAqhVOT71gO5THLzIOpPxVrompjylMz/ESocOdoLxNYCCbiXa94GYoOUXbZlMQaMmt
	tr6wbUlN+pbLXSj2U+DSWGrldGT7Zkk3KfUDedWN56BqgqkUrb4w1aTNcKsJUj3SSpH76gtLWfU
	uq4GFvqCeFAYMsn4vAdoNnptjUg06N4ygZqCwTlr/wXSlBIuCmvSKEetXLgfVQ==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
