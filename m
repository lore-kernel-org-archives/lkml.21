Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798259985;
	b=GyjhQSrZgbo+0GY5fxEt7pm5TVxEg14REdYbbXQrj1hC48inWHxT/0lxMaF5O4KoORpE
	 496PZZn33avDs9MUgJ98SszEKmaPNsfyMtynpG9IaT8dvZV6ow1uACOor6/OvYn1Xj3Tf
	 3fbZ31JbjycaDAiDnWgfIMHA1+YOYYoi5PFdTLW8pEwsaqvR3E+8klMWC+EU8o8WGW7hi
	 mRPRdGRr+meAbmvcvNL5NTknjGUHR9H/A18tgWTfor+MyaAJbtyDUOGyDm27x5S1/pq9r
	 mfKGxiH+Oop6Qn6G+IfSl0inGuRg5ziIzxAFcQlMcEs3ebKI2C7shFMPjmRYyvizSNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798259985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
	b=ZbNmsOwYHId7Iry0ZN38SM3TA5pdGF0z+mAIhXRIVbLKXAtG/n4APVNvKYRaaBKnaqEB
	 kBNW7nvPK13OIGvgjU8dGuABoOpUg+taUhnGK1teaqGMrRzfdYP1ChnlT79opkAHbxHsA
	 3gRtGTuioWBmvOQPQ5wZy283puw21fRXLGHLXUMwbM66Rm5WSinpgrKLvlHhvD5lgk1vu
	 2vyBAJLuRz+gfPODqHbp0gdcAng7r2vtt98RN7kvQMJO9MKcmTeMq9YRDmZQgEOpYqDPj
	 J/Zv8oMk3amjzGTUh1HzGztFshyRBVQMeOYbA85UzkO8l7dIjvZDdYM4vyYY2eDmmLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=LoaQY+rf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7199D606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7199D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=LoaQY+rf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56ac34384bso583821866b.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:39:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798259983; cv=none;
        d=google.com; s=arc-20260327;
        b=rZENVGAdKPpTSgPrVknlUrSKg9yvM0EeMbedSZZC6rqz7Xin626EN5epghqdg3WU9u
         kAfIEQFMQA63DQ81uj7rYXft3IRrZnfpyNT/ZdcctfqdCFjzn6F/kth1EGo5ZpyqKCgt
         WsoEcon+QHKFbrNVD34zplwJRlLImTwVCtSYaTjc5RTQ/0T0gEdO0k5WohdW3zaV+PEp
         VKx97XV22t7aG7taNi5mFqRSOd+nvRy/FCb4NBIufcKBlRnpzYnrEDXoEAPZMfh4oZmR
         D+/XfgTY4MwRNgs7EGfVnGdkNvBMMR1KKJcSN2OcdrSn61o8uKW+sAExmgcjAkvF0OUt
         eGNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        fh=haCs0QrTJqWUkXccizq8tQN+BiAVZ9YG86UjQSG9JMo=;
        b=jn4SYkdclCiIJoWF9+BtEjWqhGQipBg2Pk2RVyrhVwkJhSKFbrJpdwV8x9F+XgetyB
         OZQjiWkaun8zx6xrhwEnC46YE3FVISkRL4zhvK1v8t14iy3k4Jqit59obORWtcsQxmeM
         yRHOS/oyZg1sQH2iqowRPB66isD/2vltnWM87ewwvzbiSBzSOOxqv5SBG0ybOhUu/nbG
         NJjMrJhmP4oS54WMjaOrnEm6fIS3FOFBhTpfXXhYir3tsFa76OT1ZnQqiJZAS9jFm7Jx
         jJWKIWsWkLKqwqru5iDpTu6KkbFNO3tNb2wUffMSWcKILJhdSnSsWXRZH1K5/JBMaXcs
         sEKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798259983; x=1798864783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        b=LoaQY+rfOOgSCdDqy0IpUm5anSlb0aa31Kj+yqDjwG3UY2JoyEaBEQ9QqkgMHCf7wI
         Exnlqmw0PWLQtMpwI2+ziue0TdLKNEydvAc91Z1lnSXB6+aLxG7TK9zjgZ3DagmCCb6v
         0woL+EA4vAB+XkSeQFUZPHqA+P1GHj7tMwhjd4ydcBKWWegqjoN9x3JkrXCFFQZMo3dI
         vuRFnC5etImtRE1cmIULj79qakJ4Xa/twj+implDIa0RZcaTza9sQvjQQ6So60oql62g
         9+51OhEl38zb3B8/txXdWL8/CUFcMPGLGSP9tsA1Q8IwLXcMz8O9hsI4S4kcHdzs/v+7
         WllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798259983; x=1798864783;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWLqleVrUAgLCfn89p6Q5IvaXRkFCHRja9PxjksIW9I=;
        b=pxV6ooVMqzewXRve2BZNzRMkjny/ymPS08M0tcdVph2CRL7Hv7Y5gCe0RJ9K9kSVOi
         oDVRB47LX9jdgr/FLOCC2Fw1GQd9d8s31ff8CFjbE1bX3wCyxupssJXdr+qscRQo2aCH
         pvJOIYNz3NajQJW3wmvHHUNIano9xnbQNH7tOst2FcSGHI93ZiV8gvug6wjTwzKLJkej
         XDuQlvPn4WtjmvObxUA+tLJpVDl6ma5xzZHEgBghTt8zMf75ffumCL8CWQpOxdy0KsU9
         szYt4f14bOEjfrBL8+Efbqfsn+91xbCUaahUMWLeALOGZfrcTQiABru6wR7AwVIJLzFz
         D8hA==
X-Forwarded-Encrypted: i=1; AL+hErEqTiMbBKuJv+Whvt2fRT8XrXA2HplBL+T9D+o+aRIwoGDZdcR0rZzD5vYusRK2y3ps8sjcPe5hyRcwj1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDRJTyF/F0NXh28Rc1flAPBkklMhJjm2V3Uf/YrcOE/AremaoO
	z9h/M/U7qIwdNR+KU6orOQVIVqEhkFs3DVFqBvb1uf6Azx2znaLNM96rvag768+pcgtksuAt+wP
	QevyOSCADxLH4O8j/zXKrfzPHOX4NhxKpcixiLgrhTQ==
X-Gm-Gg: AZFdTZewm1Ardb48PlP18YgpaD9SAUsA1dZBTSock+3dvwo05AlgxD7/GINiTc7mo2o
	Go6MIVDYzPHps1lKMLoro/9GiqXRpC42GqGDuQ9BQfTh5jMeBhTquW01g3jJlBi+WX2aEyreDLP
	94BRE+MCDHNcugY8xU1FAfhgBOUUtnh2NsJGwtj1CnzWGlmwhlS6/amiDFZ/CyEqLitXSs4lcO1
	Uo5S4FHau5PYAwm/PeCWG0oiKv5bNpCIQrauY8NF5+vwdSfi4rmbuqr8q4y+yBJ1Sh1/4MdB6k6
	qtseLHK6KTcju0y4m+n6dkOKzA1aVD4/I1e0pQQ0GMVZ/h4OGGm2EXSo33lcfQlEsULOZt+BT7d
	YaWfQf9f7BEOi9LdScr6uTlxDwdy2ri9nMyFN/DV6ZBRLIt7AKBCwr21qMBsbEFFffpti6/4iWa
	uNAUJCGm5P9YRmkmY=
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c59ea934c87mr762695266b.45.1798259982834; Fri, 25 Dec 2026
 20:39:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn>
In-Reply-To: <ay8B7eWYmNs_wHuF@saturn>
From: Alexey Charkov <alchark@flipper.net>
Date: Sat, 26 Dec 2026 08:39:31 +0400
X-Gm-Features: Aa3M54p8TWG2E2HH8XDwoHAJfsb5TLZonfr53FbvddBUeckbL6uJCK-lKKYv4mY
Message-ID: <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Pnut@vip.qq.com, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 3:59=E2=80=AFAM Sebastian Reichel
<sebastian.reichel@collabora.com> wrote:
>
> Hi,
>
> On Fri, Dec 25, 2026 at 05:02:19AM +0800, Ruiqi Liu via B4 Relay wrote:
> > From: Ruiqi Liu <Pnut@vip.qq.com>
> >
> > All RK806 regulators (DCDC1-10, NLDO1-5, and PLDO1-6) use write-masked
> > enable registers (RK806_POWER_EN0..5), where bits [7:4] are
> > self-clearing write-enable mask bits that always read back as zero and
> > bits [3:0] hold the enable state. Because RK806_POWER_EN0..5 are marked
> > volatile in the RK806 regmap and RK806_REGULATOR() sets both
> > enable_mask and enable_val to BIT(ctrl_bit) | BIT(4 + ctrl_bit),
> > regulator_is_enabled_regmap() compares (val & enable_mask) against
> > enable_val and unconditionally returns 0.
> >
> > While rk806_ops_dcdc already uses rk8xx_is_enabled_wmsk_regmap(), both
> > rk806_ops_nldo and rk806_ops_pldo were wired to
> > regulator_is_enabled_regmap(). As a result, all RK806 NLDO and PLDO
> > regulators always report disabled, which also causes the regulator core
> > to skip voltage ramp settling delays in _regulator_do_set_voltage(),
> > bypass unused-regulator cleanup in regulator_late_cleanup(), and return
> > 0 from regulator_is_enabled().
> >
> > Switch rk806_ops_nldo and rk806_ops_pldo to
> > rk8xx_is_enabled_wmsk_regmap() to match rk806_ops_dcdc.
> >
> > Fixes: f991a220a447 ("regulator: rk808: add rk806 support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> > ---
> > Testing (Cool Pi CM5 GenBook RK3588, 7.3.10-edge-reg23 carrying this
> > patch and the orthogonal suspend_*_state sysfs fix, 2 boots:
> > initial boot + warm reboot, sampled past 30s regulator_late_cleanup):
> > - Static / compile:
> >   * make ARCH=3Darm64 W=3D1 drivers/regulator/rk808-regulator.o: 0 warn=
ings.
> >   * scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.
> > - RED (unpatched 7.3.10-edge, stock DTB):
> >   * All 10/10 RK806 DCDCs (dcdc-reg1..10) report state=3Denabled.
> >   * All 11/11 RK806 LDOs (nldo-reg1..5, pldo-reg1..6) erroneously
> >     report state=3Ddisabled despite regulator-always-on and active user=
s.
> > - GREEN (patched 7.3.10-edge-reg23, Boot 1 + Warm Reboot 2):
> >   * All 11/11 RK806 LDOs (nldo-reg1..5: vdd_0v75_s3, vdd_ddr_pll_s0,
> >     avdd_0v75_s0, vdd_0v85_s0, vdd_0v75_s0; pldo-reg1..6: avcc_1v8_s0,
> >     vcc_1v8_s0, avdd_1v2_s0, vcc_3v3_s0, vccio_sd_s0, pldo6_s3) flip
> >     disabled -> enabled on both boots; all 10/10 DCDCs remain enabled.
> >   * Zero unexpected regulator_late_cleanup() disables (all 11 RK806
> >     LDOs declare regulator-always-on in rk3588-coolpi-cm5.dtsi).
> >   * Full subsystem non-regression sweep across both boots (Wi-Fi,
> >     Bluetooth, NVMe, eMMC, eDP/backlight PWM, Panthor GPU/panvk,
> >     ES8316 audio, i2c-hid touchpad, cw2015 battery, dc-charger, lid
> >     GPIO, USB hubs): 0 regressions, 0 failed units, 0 Oops/BUG/SError.
> >
> > Tool-assisted development disclosure (per
> > Documentation/process/generated-content.rst):
> > - Root-cause audit, patch authoring, static/compile validation, and
> >   live RK3588 hardware-in-the-loop verification: Antigravity CLI
> >   (Gemini Neon).
> > - Independent adversarial bit-mask, code, and raw HIL log audit:
> >   Antigravity CLI (Gemini Carbon, High).
> > ---
>
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>
> FWIW the unintended bypass for unused-regulator cleanup means that
> this might uncover some bugs, see e.g.:
>
> https://lore.kernel.org/linux-rockchip/20261224-rk3576-hdmi-supplies-v1-0=
-de2670cf7eb9@flipper.net/
>
> It might be a good idea to explicitly not backport it to stable
> for that reason.

Agreed: before the affected boards get fixed, applying this change
would make them unusable, so my series (or some variant of it) must
land first, and backporting should probably be skipped (the
alternative is trying to make sure that DT and three different
subsystem changes land as one block, which is fragile)

FWIW, this PMIC fix is exactly what I did locally, but note that more
rk8xx variants are affected the same way, not only rk806.

Best regards,
Alexey
