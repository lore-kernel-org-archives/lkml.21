Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340979;
	b=gF+FIxzFK2x8fKay7lZMS6fHkp2eQck8NymZDvmjFKbmGe+gPCa+8SnJDro5EeJLE0QR
	 VkMH/YhYF/aZCROwOb6b2JmdOlRfSrbPZY3dugML9Pwfc0qRJjsb2ODPabL8a7q5kStsE
	 8ky7rW4xMdbaiMOArjLVchLsUEPRSWPH+XI7XVW2L1CfUDExAOpp2soF2AMYwp5aFznqL
	 17xipALcaIWXj7TNeTIB1Xsw2wQsDxAM2xwMlANe8wa0V8nSqmozJmHKIR8SR6ycd0qOM
	 g3BGL8QWd0lgS6k4h4EMKXu9huIUzMSbobdL30dp3iGLzqa1RxhQka5fRN9I4vXTA8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340979;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k0lH/LbhwbWW0rOFellPSEzUBsYxrieIN3KhSEzlMjE=;
	b=rAkH+jMNfR786uUTHZqBAAGdxTwtVAP/XfiLA3jeoNYJE+7XiwfAZe0/6EE1dZuDaxRA
	 5y80FE8Lf9nGiR6CVQDLb4LUbshbUKrjQ/PpFW2YfPbFTNvE+8MVO8Gcyn/50Wpo6iNLJ
	 u3lKi0HkxXf7gvZmTr7M9HFOsev+90RRL2jJ4+1qFIGub3I8FlrnlAOFqYsfRSE5hhO83
	 zkKKzjGXbY4l8Dnun8VTWlqS1Ia90vRv1mmiR0n2CCe0w+jhjdkImlfwmdUTa8+V6zrLi
	 KGOYktvmJDFeD9NkfoawAkfnWfFzO4TB3k9C2Ic+d0NWc8el19BGSAZ/1xyzYOJdipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fEZdA/Sd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B3196606A31D;
	Tue, 15 Dec 2026 13:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEZdA/Sd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 942321F00936;
	Tue, 15 Dec 2026 13:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340979;
	bh=k0lH/LbhwbWW0rOFellPSEzUBsYxrieIN3KhSEzlMjE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fEZdA/SdWwcZO/LTQ95L5fz3t6ANGcrJxT3MfeMjCuo8WQ1pyzS2CxiCylsHUhMO2
	 eJmSeyxE+/0noz6mhVhuzZICVrWv8ITT7l/AbpCQZHqpwinkEzXUKw5jHdFjwdhVHd
	 SDs7sVbgZMb3tzOmPWnCsezrZsJiHwtwMasOacUUJ9GfosGJlt7GWvggJTQX8XOpgC
	 K9pcwC+SZgiUWQFpBNtLF0CNggjBZ1q8M9AImL0CWNSufnrmV68NLuXG50HGH3W9Ir
	 JgbI72fY3B9PqlnYElO54YqAtsCe2OWZp94HeT3m6lTLHar5GHfUdsVyBdG2Yd2sqG
	 V7tI4+VGsOKWg==
Date: Tue, 15 Dec 2026 14:22:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Sridhar Kovuri <skovuri@qti.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <nlmvpgdzup4tny6c4rjyrewpp4kxt2fpqww4mnq7v3t4fqaw5o@4viomfzrlol7>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
 <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
 <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>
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
Content-Disposition: inline
In-Reply-To: <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>

On Tue, Dec 15, 2026 at 08:31:00PM +0800, Shawn Guo wrote:
> On Tue, Dec 15, 2026 at 01:22:52PM +0100, Konrad Dybcio wrote:
> > On 12/15/26 1:19 PM, Shawn Guo wrote:
> > > + Sridhar
> > > 
> > > On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
> > >> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > >>
> > >> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
> > >> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
> > >> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
> > >>
> > >> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
> > >> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
> > >> the controller is wired on this board, to USB_0, so a single
> > >> usb-c-connector is described and port B is left out. USB_0 is configured
> > >> for OTG with usb-role-switch and its HS and SS endpoints are linked to
> > >> the dwc3 HS endpoint and the QMP combo PHY SS output.
> > >>
> > >> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
> > >> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
> > >> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
> > >> additionally supplied by a fixed 1.2 V rail.
> > >>
> > >> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > >> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > >> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > >> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > >> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > >> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > > 
> > > Hi Bartosz,
> > > 
> > > We found that only USB-C port 0 works on the new RRD board (v1.1), and
> > > all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
> > > that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.
> > > 
> > > 	usb1-hub-vbus-det-hog {
> > > 		gpio-hog;
> > > 		gpios = <169 GPIO_ACTIVE_HIGH>;
> > > 		output-high;
> > > 		line-name = "usb1-hub-vbus-det";
> > > 	};
> > > 
> > > Could you fold the fix into v4?
> > 
> > Make the driver request the GPIO instead, please
> 
> The level never changes. usb_1 is dr_mode = "host" and the hub is
> soldered to the board, so the line only stands in for a host that
> is always connected. No driver has a reason to toggle it. So hog should
> be a good fit?
>

Yes, I think a hog should be enough here unless there are objections.
Thanks for the report.

Bart
