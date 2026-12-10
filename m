Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935678;
	b=Qaot9AE8juqxs1LDnk0EB8virOa6Tc0lNXts6/NFqfruolIK5eOCUCY0SOkqsbEDXSfy
	 zTjF3s5DMsde2WgtijMPN3MJyGAfJBPg6rudo0+CsRfudwl0MLoFgWoYRjTvbMxLxqLh8
	 2VH4eWRImXtyjKZcZDh3QC3gtCEVLt/iXaGMMHrm11QSa5pAzElwqBGMvC0jpxx83wink
	 rfk0Afm9iOqa5htU6q0xGonFsqukMmZonKUEUdo8yqJuLn3NEJwDJxcbPMhUeyTRogvmg
	 amSM3VdoUCQeMm/1/gaQgwez9z0CCS9ol3PVUFmESk2VRbxwMB9GcpGoqvGE9R0dBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935678;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hQamjJ7hF7H05/VRMdXXluf2MYk/ql4azRuxR+YPGlU=;
	b=ToCc5hlvJvPM3oyLt4K4bOANqC3PRtcasydyaTst4RvSoGOExgGxUt/mJ+EbTif8CAtg
	 v22dbAnMkWTdBnHoc70UrpOpB/VSaOUeR9DwLpBOsu9NVgOhkIltOVsdlHs6DsUhzktbm
	 QfFjBODejIcv+B1y5P35MfHnE2qOCrgb6AuSfIfAOjlitRRF9V8srdbdJBpLjOk6EZsgg
	 hUuky78wvAfgn/gsvBRilQ3IKTZHezGETrZOEcjPoEv2G7mbPwgGw4m6ua9vBHiBbJnBW
	 hOK/8/XcOIb5zi1ZyWYBveq7eo3zTDrgcljZWALgVDuUjJ71lSqxMnqJspHBDOvKQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLoSggAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F44606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLoSggAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E98B1F00A10
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935677;
	bh=hQamjJ7hF7H05/VRMdXXluf2MYk/ql4azRuxR+YPGlU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QLoSggAySKzA+C5xhIJB/anr/ossvDg9+rBlew5czHsU96+go2o/3VZzJnq1PQfqW
	 iIGVT9j3/I90sFSoUSe2hKO7tTqguaa3efTl1hu/rP3lQGxsyJxJv2AhTUuMZn5xCk
	 5Wmh8F178e9irZcPUjYWKJLrWsFOSQwVffHg4/IWdXJluu/tfZJtKxEwRnThy12BLy
	 h0BROaaTi+PBQ7EmDgO0AwayFFc5CDoQrjQXcGVsw257dP+lkzcWeN3LkRGVBvhaiI
	 vHayG2kWkoH0QxtnagX+R9JX4DT6YgoBYy3Je/0R6FDfUbbtFNQn6szX07moZM0siE
	 VyeKz/iV1nY5g==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c344258d79so1205399e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEar3STrqIp3X8S8V/Sp1TFt1HeTVngmnKntv6LzSqZjnuab6HI8b80Lg/DwmjvU9ifdcIK8auxR4GuCAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf+gZBSCul5TkrXCKaJU/98f8UAFPUjM8qPHtabE+INFb8SMqk
	ZXLnRrkkAeeAjeDpK7NesCrd0au+sWMCyvDWnIZQse1zjN84BpfqqoseVTfLMbF7BIVBxKUTGmy
	j8sD0bUnFjLQ0Yu+Rs41jwddvCeqvvYY=
X-Received: by 2002:a05:6512:b9b:b0:5c3:a2dc:1728 with SMTP id
 2adb3069b0e04-5c5055acb89mr80670e87.17.1796935676367; Thu, 10 Dec 2026
 12:47:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
 <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
 <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
 <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com> <axq36MSgIlkTG1En@ashevche-desk.local>
In-Reply-To: <axq36MSgIlkTG1En@ashevche-desk.local>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:47:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLk+-X1ySWOA1sS3z6zOVFQUELN3dA5mRwTndK2E+mCXhA@mail.gmail.com>
X-Gm-Features: Aa3M54oSoQxi-ZsF1hlTkbjI9mmAO44Ci0xsuuWkBypfAGOV0H0rgXxhWOyH4hY
Message-ID: <CAD++jLk+-X1ySWOA1sS3z6zOVFQUELN3dA5mRwTndK2E+mCXhA@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>, Gary Wang <is0124@gmail.com>, 
	Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Daniele Cleri <danielecleri@aaeon.eu>, JunYingLai <junyinglai@aaeon.com.tw>, 
	Louis Chen <louischen@aaeon.com.tw>, BillyChou <BillyChou@aaeon.com.tw>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:32=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
> On Thu, Dec 10, 2026 at 03:29:01PM +0100, Linus Walleij wrote:
> > On Sun, Dec 6, 2026 at 12:25=E2=80=AFPM Andy Shevchenko
> > <andy.shevchenko@gmail.com> wrote:
> > > On Sun, Dec 6, 2026 at 12:12=E2=80=AFAM Linus Walleij <linusw@kernel.=
org> wrote:
> > > > On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com=
> wrote:
> > > >
> > > > > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000"=
,
> > > > > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data=
.
> > > > >
> > > > > Signed-off-by: Gary Wang <is0124@gmail.com>
> > > >
> > > > This is in series with Intel patches so I hope Andy can pick this o=
ne
> > > > too.
> > >
> > > I can do it, but they are not under Intel realm, it's related to
> > > specific CPLD on the UP boards which are not made by Intel. TBH, I
> > > prefer not to mix it, I picked up Intel stuff already, though.
>
> > OK I applied this patch 5/5 separately.
>
> But there were two patches and I asked for a split, so we are waiting for=
 v4
> with three patches against pinctrl-upboard as far as I understand.

OK fair enough I dropped it again!

Yours,
Linus Walleij
