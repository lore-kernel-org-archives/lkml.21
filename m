Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830091;
	b=iLrxZOfyOcSMwcHXlUmP6sLMOgQCDPlLCkdlDIoxz1ehiQLDVPu+t4Uz9u4x4TX9JoC/
	 44w3iAe0rkh1oCJHVAXudVYuDDb9tEgWhjdmqFY6iVlXmMzTpG1YBC5W8UTMoEzhMGm8n
	 21iXOLTGOGEaKZU/g7DoVcd3EovREF7FxDb1pu4ZsWnIk3NFp2UolQRVyOUK9h4tTUkmv
	 dFLzRmqtSPhJHzLRpNKwp3qoeBUGb+XNQgKKLvqQbMfxDA7BnYFRU7sZ5/QPC6gSX03YF
	 3PqLS9310pBntLyiLp8zfKcGtyBhV6D/ihB2mbz9h4D8tHkkoQi1OgHq2gH94RzTjuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
	b=rDzjKG22kKCmgKW+VoOwKfhoLdz4tYWtToSQs7TZ1wkrRNLMde8xCp5VKEJswTFGJ7QG
	 5FaMch/vSEfBstT+LJHtsuY6bIuQDRRLY1NsuyiUrYLnCL3pCnEXnOh677YDa9+7JvQDh
	 BjXASLar+eljV0xgGD/Sv1m0Kju6lP41w8RyfBFV2jnbPeOI8/35NfXYAgg14bfSY0Ni1
	 S8d75SH4FzNZd0hAqi/mntil1T0j6tCSKolyMevlPfFbe253wOw3oHBugYE/qnEXfOe2y
	 JzHMEImOMA/gU17YwKQD2HeAOeHGZn8MQbnJLD/k53keR7QKTaXTgr7FWu1PHubKprw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BTJzQfF5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2660606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2660606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BTJzQfF5
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5c0d8a835so11975747b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796830090; cv=none;
        d=google.com; s=arc-20260327;
        b=q3SLoO9QgLYGUXDbZCiJQFDT/ShRFzLyz/jJcBKYskjSd4nTu0NCIGFcpF/2EcA4Dz
         whDPh64Y9CY7E05xvQJChbsh/MVURC3C7L4PKif8QIMcvjFHXhw9lgSC7rb96AQc8ko3
         OURPBmGDzAd9FS/3fhv3oUuweIbZPhGADMFtajHqLb+qVyKeJ3NMyXqTQ0ds7egszZgW
         irtoAwHHXAfiCvj+6fo/mYWGMyOxWE/JIjc49fl1hn7/aovIbtWfGg59Jy6ey5M8dj+U
         XD9iWkRB/V5dOefSfI/kJsuoYOsth6llt0dAbKzju6tfLaH+iBvYMPFdhSuv/xUOIhGm
         ACHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
        fh=8PQMttxgionIMCp9w6oztKaBO44LKljdZ4rShrI0jEw=;
        b=HZerT6O2kyWtTZBXraCy7YuhR96Ne0gjhdYR3tfekpNQly892vGZjuYRO6cx6G6p2E
         yWgrUamRGlu21V7eTac9UNTN7cDN4Lhbu+369CkCAkGLxF+ufIDv35t6dwJlonanRayi
         u2EFv8nxDTeJbPKkar4MbRlm501HIq788//AJTbv/ze2j22/iYMJdq+TkA/mWQNgffen
         Fxsuzl/w4rfGg+9JIIuWSU4MiBiDDa/eVouTabzbZc6TsPbLkSBYiInEaV0OGwqUL7TG
         OlcVJ3RVXSACwFVWHTZ2XU5Rx9CTdiGvqhqG8umKWLAC3XSxwuQ0MFL30tUDzOj7zGvl
         i7lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796830090; x=1797434890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
        b=BTJzQfF5ScexPWklBrJzY9gIxlkvLq1HivS6xNEhuWuRCt62QEnyw8YEXZFiAMkZyF
         upSfaOgBJSoytWxWqWKkKVjEE8JTetj1n2QtFh/xvjBsWGGFhvGAPjXT4THW37Eaznoq
         K0nZtqqdrieYQo+C+hHVTL4b8ZnGtmx9IF0ls=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830090; x=1797434890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
        b=HkEo5SCczIy+VlLA7xsUD13cVECseFp5bz9cVPGkyj2fRCYSytFkrDVavVxEb9+Epy
         v8nuq3oiqMrf7MQVlsxw+fiSW+jj74YQxyfYsByFh9THxvdOsDcF5UK+WDG8ruUUzoJE
         MDnE11cRHkY9SqaKpI8762J54t1f2NCIli+xxS/XEOmowSPQLMVls0zGIrAt++s1PRc6
         FzAXjmWu0y1of03P+K7nXfnkRQUg4YqGtzvTXByILtYvmjqnsrSiMDohe0HJeXikqi8g
         dJlLIQducw9FCV5FsILCBwBLnXnzQKrb3LltIcJ+eW8gngroh8yNrjjUTarDeaZiIXO+
         Ma5Q==
X-Forwarded-Encrypted: i=1; AL+hErFIwFGpSJYpcrQLqc1Svm9E2v1Xh4w7MbuS1oyg2Aaw7QZLbDsJS7Xr5UwWq3xauz95cqsZLq/FB71H/Lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h/FMmcSL42AuCgHQGYP89hD6XtzR8EtxO/Dh8GJyK7lG3owIg
	99oBt2j3i1197gb3HL5ucX/yb0swGjONCrk6N7axH4whoJ5Yvr7kaKLEoGJwnuBfenIKIWFnXxM
	RKVBSgiC8CCSSr6IB6CnYT8Q+4vjLcq8/QBUZ1ADNbg==
X-Gm-Gg: AZFdTZfNpYOeKWG75d2zf/dRKk/omKyvJOM4oTrKtkmYJK7xghpE478gi5TQEWIaBmM
	KglJ1eZqtdX7LIyBNpg546RbkJ3JnTJdC1cP8Yzi4P1ClkPQwzhcl314gsJHl50Q1iyJlSMGhEL
	ZZcRGIeAWUZ7olb31yszpsAh1nEA+WStPU5hEPKPFRu9fg48dvfWtwMt5DG3vOLvRVlPXaOgX+s
	pxnI2Zz20GKOSGxjOLH54pgXeoA2TpiaJkRw7yeVhVzFR1iFMk4ELUHoqHuTbdGpaJ6cs7etYVd
	iCg/OdD6qqLW9XdnhKpnNDl8d5FowfeD+R6J0012AHkj+EbqhUfb7+lueYH6zHN0K2Q8VtdZgve
	51TI/vViT7xTclnz9YVubjacxqxiA7Ks3W6TVs9dHUHBITQMVO8eLVMSxvroS7xyQutmUaixZz2
	nIYZFczl8Fseg=
X-Received: by 2002:a05:690e:488f:20b0:67d:c61c:f42a with SMTP id
 956f58d0204a3-6802db226a9mr941167d50.39.1796830089512; Wed, 09 Dec 2026
 07:28:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
 <CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com> <44dae7c2-fdf2-4b88-b4ed-bdf610e4fef8@foss.st.com>
In-Reply-To: <44dae7c2-fdf2-4b88-b4ed-bdf610e4fef8@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 9 Dec 2026 16:27:58 +0100
X-Gm-Features: Aa3M54o89x3ndLwMHrgJEKEGMostotepRJJQgEfdsOf7cQniczbTBQfneJaYI54
Message-ID: <CABGWkvoEY760OoY0BueuY_11fS3TMJa--qf0ka89Xpqrs6g3KA@mail.gmail.com>
Subject: Re: [PATCH v6 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
To: Gabriel FERNANDEZ <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Brian Masney <masneyb@kernel.org>, 
	Amelie Delaunay <amelie.delaunay@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gabriel,

On Wed, Dec 9, 2026 at 1:30=E2=80=AFPM Gabriel FERNANDEZ
<gabriel.fernandez@foss.st.com> wrote:
>
> Hi Dario,
>
> On 12/7/26 11:39, Dario Binacchi wrote:
> > Hi Gabriel,
> >
> > On Thu, Dec 3, 2026 at 6:12=E2=80=AFPM Gabriel Fernandez
> > <gabriel.fernandez@foss.st.com> wrote:
> >> On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
> >> SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
> >> the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock=
.
> >> The SYSCFG node is already described as the provider of this clock, us=
ed
> >> as the LTDC "ref" clock, but no driver registers it, so the RGB output
> >> can't be used.
> >>
> >> This series adds a clock driver for this mux. It is based on the RFC
> >> sent by Dario [1] and on the driver delivered in the ST downstream
> >> kernel.
> >>
> >> The SYSCFG node remains the clock provider ('#clock-cells =3D <0>'), a=
nd
> >> the inputs of the mux are described by its "clocks" property. They are
> >> only described on STM32MP235 and STM32MP255, which have the LVDS and t=
he
> >> DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
> >> compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver=
,
> >> the clock driver is an auxiliary driver, whose device is created by th=
e
> >> SYSCFG driver. The LTDC "ref" clock is left unchanged.
> >>
> >> As the SYSCFG node is a syscon, the syscon core attaches its first
> >> clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 a=
nd
> >> STM32MP255: this clock is kept prepared, with its parents, and enabled
> >> around each register access. The SYSCFG registers don't need it, but
> >> this has no functional impact. The LTDC kernel clock is listed first a=
s
> >> it is always provided by the RCC, while the LVDS may be disabled, whic=
h
> >> would defer all the SYSCFG users.
> > It has a functional impact on the Engicam MicroGEA-STM32MP257D-RMM,
> > which is in mainline with its LVDS display overlay. When U-Boot leaves
> > the display on, v6 hangs the board at every boot. The hang is silent
> > and comes right after the first SYSCFG accesses, 1.36 s after the
> > kernel starts. Each access leaves the LTDC gate off and the next one
> > switches it on again, while the LTDC is scanning out.I get the same
> > hang at the U-Boot prompt, without Linux, with raw RCC writes that
> > switch the gate off, on and off again. It looks related to ES0598
> > 2.10.1, with the clock gate instead of LTDCEN.
> Thanks a lot for testing the series on both the RMM and the EV1, and
> for the detailed analysis.
>
> There is one thing I don't understand, though. When U-Boot leaves the
> display on, I suppose it enables the simple-framebuffer node, which
> lists CK_BUS_LTDC and CK_KER_LTDC on the RMM. simpledrm enables these
> clocks at probe, and as both share GATE_LTDC, whose users are counted
> in clk-stm32-core.c, the clk_enable()/clk_disable() done by the regmap
> around each SYSCFG access should not switch the gate off anymore once
> simpledrm has probed.
>
> So I would expect the gate to be switched off only by the SYSCFG
> accesses done before simpledrm takes its clocks. Is it what happens on
> your board, e.g. simpledrm being deferred by its lcd-supply, or built
> as a module? Or is the gate switched off even after simpledrm has
> probed?

It is the former. simpledrm is built in and is not deferred, it just
probes after the SYSCFG clock driver. The only SYSCFG accesses of the
whole boot are the three done when the mux is registered, and nobody
holds GATE_LTDC yet at that time. From an instrumented kernel, on a
boot that survived:

  1.366973 s  SYSCFG access 0
  1.366996 s  SYSCFG access 1
  1.367091 s  SYSCFG access 2
  1.394266 s  [drm] Initialized simpledrm 1.0.0 for ffc00000.framebuffer

In the boots that hang the last message is printed at 1.366 s and the
simpledrm one never comes. After simpledrm has probed the gate is not
switched anymore, as you say.

>
> >
> > The STM32MP257F-EV1 with the same software does not hang, so you will
> > probably not see it on the ST boards. I do not know why yet. I suspect
> > the memory. The RMM has an LPDDR4 with a 16-bit data bus (half bus
> > width in the DDR controller), the EV1 a DDR4 with a 32-bit one, and on
> > the RMM the system dies at the first heavy DDR access after the gate
> > was switched. It is not proven.
> >
> >> v3 avoided this by registering the SYSCFG regmap from the SYSCFG
> >> driver, but the syscon users could create it before, all the more as
> >> fw_devlink defers the SYSCFG probe until its clocks are available. As
> >> doing it reliably would require an early initcall, this patch is
> >> dropped. Please let me know if you would prefer this approach.
> > Yes, because of the hang above. With the regmap registered by the
> > SYSCFG driver on top of v6, so without the clock, the RMM booted more
> > than 200 times with the display left on by U-Boot.
> Thanks, that's a useful result anyway: the SYSCFG registers don't need
> this clock, and attaching it to the regmap is fragile. So if Brian
> agrees, I will bring back the approach of v3 [1] in the next version:
> the STM32MP2 SYSCFG driver registers a regmap without clock, so that
> the syscon core doesn't attach the LTDC kernel clock to it.
>
> Unlike v3, the regmap would be registered from a postcore_initcall
> rather than from the probe, so that it is in place before any syscon
> user can look it up, the SYSCFG probe being deferred by fw_devlink
> until its clocks are available. The driver then needs to be built-in.

I will test it on the RMM with the display left on by U-Boot.

Thanks and regards,
Dario

>
> Brian, would that be fine with you?
>
> [1]
> https://lore.kernel.org/all/20261118-ups_mp25_clk_syscfg-v3-2-935de791a4c=
e@foss.st.com/
>
> Best regards,
>
> Gabriel
>
>
> > Thanks and regards,
> > Dario
> >
> >> Changes compared to the RFC [1]:
> >> - parents described by clocks/clock-names instead of global names
> >> - auxiliary device created on STM32MP23x too
> >> - SoC devicetrees updated, Engicam board patches dropped
> >>
> >> [1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacch=
i@amarulasolutions.com/
> >>
> >> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> >> ---
> >> Changes in v6:
> >> - soc: st: stm32mp2-syscfg: return dev_err_probe() when
> >>    devm_of_platform_populate() fails (Amelie)
> >> - soc: st: stm32mp2-syscfg, arm64: dts: st: add Amelie's Reviewed-by
> >>    on patches 3 to 5
> >> - Link to v5: https://lore.kernel.org/r/20261201-ups_mp25_clk_syscfg-v=
5-0-aaf559bf6c15@foss.st.com
> >>
> >> Changes in v5:
> >> - soc: st: stm32mp2-syscfg: create the clock auxiliary device only if
> >>    the SYSCFG node has a "clocks" property, i.e. on STM32MP235 and
> >>    STM32MP255. Otherwise the mux would be registered without any paren=
t on
> >>    the other SoCs, and with the existing devicetrees which don't descr=
ibe
> >>    its inputs
> >> - dt-bindings: arm: stm32: add Krzysztof's Reviewed-by
> >> - Link to v4: https://lore.kernel.org/r/20261124-ups_mp25_clk_syscfg-v=
4-0-894d95dffec4@foss.st.com
> >>
> >> Changes in v4:
> >> - Describe the mux inputs only on STM32MP235 and STM32MP255, whose LTD=
C
> >>    uses the SYSCFG clock, and make them fixed for each compatible inst=
ead
> >>    of a variable minItems list (Krzysztof): add the "st,stm32mp235-sys=
cfg"
> >>    and "st,stm32mp255-syscfg" compatibles, the family ones being share=
d
> >>    with the SoCs which don't have this mux
> >> - dt-bindings: arm: stm32: drop Krzysztof's Reviewed-by from v3, as th=
e
> >>    binding changed substantially (minItems removed, SoC-specific
> >>    compatibles added); it needs a new review
> >> - Drop "soc: st: stm32mp2-syscfg: register the syscon regmap": the
> >>    syscon users could create the SYSCFG regmap before the SYSCFG drive=
r
> >>    probes, and the regmap was leaked or left registered on errors
> >>    (Sashiko). The syscon core thus attaches the LTDC kernel clock to t=
he
> >>    SYSCFG regmap, see above
> >> - soc: st: stm32mp2-syscfg: add my missing Signed-off-by to the patch
> >>    from Dario (Sashiko)
> >> - Link to v3: https://lore.kernel.org/r/20261118-ups_mp25_clk_syscfg-v=
3-0-935de791a4ce@foss.st.com
> >>
> >> Changes in v3:
> >> - Drop the clock-controller sub-node, its binding and the dt-bindings
> >>    header: describe the mux inputs in the SYSCFG node, which remains t=
he
> >>    clock provider with '#clock-cells =3D <0>' (Krzysztof, Conor)
> >> - Keep '#clock-cells' in the SoC devicetrees and the SYSCFG node as LT=
DC
> >>    "ref" clock, not to break the existing users (Krzysztof)
> >> - Make the clock driver an auxiliary driver, whose device is created b=
y
> >>    the STM32MP2 SYSCFG driver (RFC patch 3/4 from Dario)
> >> - New patch: create the SYSCFG regmap in the STM32MP2 SYSCFG driver, s=
o
> >>    that the syscon core doesn't attach the LTDC kernel clock to it
> >> - clk driver: depend on SOC_STM32MP2 || COMPILE_TEST, check the
> >>    regmap_read() return value, drop the redundant CLK_SET_RATE_NO_REPA=
RENT
> >>    flag, fix the copyright year and the order of the local variables
> >>    (Brian). The of_get_parent() change doesn't apply anymore, the driv=
er
> >>    using the SYSCFG node directly
> >> - clk driver: drop <linux/mod_devicetable.h> (Uwe)
> >> - Link to v2: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v=
2-0-624559bb8ec7@foss.st.com
> >>
> >> Changes in v2:
> >> - Deprecate the '#clock-cells' property of the SYSCFG node and remove =
it
> >>    from the SoC devicetrees, the clock-controller sub-node being the o=
nly
> >>    provider of the LTDC pixel clock (Sashiko)
> >> - Explain why the mux needs a sub-node: its inputs can't be described =
by
> >>    the "clocks" property of the SYSCFG node, which is a syscon (Sashik=
o)
> >> - Link to v1: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v=
1-0-667829cd290a@foss.st.com
> >>
> >> ---
> >> Dario Binacchi (1):
> >>        soc: st: stm32mp2-syscfg: register the clock device
> >>
> >> Gabriel Fernandez (4):
> >>        dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
> >>        clk: stm32: Add STM32MP25 SYSCFG clock driver
> >>        arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
> >>        arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25
> >>
> >>   .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
> >>   arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
> >>   arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
> >>   drivers/clk/stm32/Kconfig                          |  13 +++
> >>   drivers/clk/stm32/Makefile                         |   1 +
> >>   drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++=
++++++++++
> >>   drivers/soc/st/Kconfig                             |   1 +
> >>   drivers/soc/st/stm32mp2-syscfg.c                   |  20 +++-
> >>   8 files changed, 213 insertions(+), 3 deletions(-)
> >> ---
> >> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> >> change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431
> >>
> >> Best regards,
> >> --
> >> Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> >>
> >



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
