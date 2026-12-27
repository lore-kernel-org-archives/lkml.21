Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=B9+yd8R4vT+65rCW4mpONOmVHko0ds6dozfbkUW1TmPYirNtnUJKuyybUYh2WeNaXMnQ
	 AI6qrEr2pD56ZbihzySJYoCg2Is8ClfOTgCA8BGz4huU9Fm5OrwksXdeDUJcHgdk29Nry
	 /CB+VtutyHQA25swj+IXjWTOdbH2BgZoU7cZ0Gx7dNcVxqxfl0vNPAFaTX9u/fZsZgpEJ
	 mRxqk7fF7gKADrkBl9onO+9zkaTahB61vP2lSDoWQdRaR9+zQsz4iedHwysTKrpnJt19v
	 VC7wGCn2meA90saPYg5YmxKzyMFUqz1nDxc/TqBuJ0z8weawJ3/jYtVeVxZsBPaFp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=NHPg5A65Pul0VdjDrOyzGaKrQ8NYiWcJamHDd7bg3CYG9nGcEZr7ShND5I408/8fM3mI
	 zjHWx/G2huYhC5NIs6lzWRMj770Tx7OMTt9AypjF1H5ZOBt1+TIIWGlfmtDn6A8DTLu/b
	 6TMlkC8sZXchVZ73P0yy4dhOz1WWTETfuff8TY5U80wxCXEdXvhDSe0qEZZQooCopfDsR
	 ktvgGUaB65akahPLUDc/opae0Akjx6KlGkrWSDfQJxfp5OfFocfw0kC1ITCcVB+pa6KWx
	 lzR90Acyh0jPTEpjVs+NKmPNrjTIbJxbdw4Ph2CjRcvr4rvOcN/mCc7tgLggSboHfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC71606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC71606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff4679153so4083111f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=Bom41La17OIWrQATNTvmQftoSKfUflKvWscLv5XzpJDnH9hMBLDobpIyjemBkxHkSh
         5fW0ZaT0EQ5hEVpNIgjnX2ZC6BW53FcR9WerW3BvKTF8dVC9Jy+nAPlCdulGkr7lKu2f
         JjTGmDrJci2ojQJHjT5Dq3PObcpTTJ72NwFSDhIpbKYyC3f0acSupQE7ea48/OGOXRe4
         CD904WJ58axTycRKeYEXyJRSw3GAiFHmXYdWXQUgsbko0QnT5ubuNVg5WRSoiGwCg539
         sC2/l0kL5waSgq5Xmmszij0DmVxJJBZR7FpDsB/jIhMA+y17OvgGk1G1gfR8bykVPVIo
         dLYQ==
X-Gm-Message-State: AB4q+uG/ROkccamvQgBAnLy+lX8SHuCyKjDj3iRR+/NynEg2iGyBmixw
	cDod0fwNBVYHarIQ+W9gwCEeS5pfjhTNPJ86BQVlFfkYslDfZBqJ0BAF2bO5rLW6bDc=
X-Gm-Gg: AZFdTZdHBOCXudx89PD9o8ncgcIWPxZmURI51yOiQVc8yLy+wWu003Fs9Ie/SZ9Hzd0
	jDfZgvKeRQVkZcYtGRqf5oblmOdvBREdP+Nscdy+IMEWwBr3zbQ6ZblCAnjgcRimtU6cBeshOiF
	heOFf8wkqZ7aCzuzLCBRGhA6+zW9JxccfH2FYzQoi9KUZrUZhwpqSzWJZWoec18u/MNUou1nLtl
	ef15i7RmHY3MxDb1s7h+Vctz7fSpZ9bnjDimdO8BH1ApwF1Bq35Q+JFq+Op06gID2IvPuOfMVev
	09itz4ZGEYhh67qjkihxC5lzlJvfm5gNI8TYch7o24eTETxRVoNaBYe2ZdlqLu3l0cEYyv+arr5
	TZuXacUtWJm3yjFxuzbayF4s7+v10U9kUAhZgDO4AKdEiF+scGclckk7BHFkwCAmDMVG1kkrePG
	T9FhrjuZbvEWDsRjJeTKKFrpAN4Yu+Zk5PZQD3ncAM3FO3kN33qlwz3JI2rMuqMTmUCSR6SP7no
	0eDXjA3xEVg6EfS0H5zLR8QTVxuBh1Jql/VyFjGxT670bD4FkE8MU/rFerU5i2WuScek4yapAKi
	0zAaLf1Qe19HAU4gwQ549LOVAuMkIxEPlMuHTTSe5XzXCc1CYW+kO7lDIdC0bA==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
