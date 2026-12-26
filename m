Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305511;
	b=48rlUGzYMQVROHKqaque3sLPYVI1ziMxr1CdcCHZOW2OY2mj4z4A+QxYmlVvEMt9N9WT
	 e6rvwYYMHBuKwRiqjLQX/6HHMTX/F02FKmGxtu2cCNflfkqPMjApk/a8+/Fy1VuvLSNQn
	 942keyeW4uem2AoF5YWA8K4CR+KTs5hN0jgjNDqPKcwzBSCxZTKDIDhcxBztXV9PuelTw
	 gm3jMLyyDxpO+wSuEkGP+DCGshp322wGM+u3MX2PDc/J5bZtbV2djtjAg+1TIC+tDY4UK
	 UxBDtSj7gYU7Uw3FsYhnc8wP95xxzc5dknAUq4WQLcyOoaVW0tCYwUsJn3osi3rXBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hExjkWrOgmFAmc9VpJKMOHGlTrFDPBcN6vbld7E9QNU=;
	b=GhPT+WJ0mQ0Tz7MxooLy2rofJgwyP27kXO8FEYarBbgMpxzqik2Gf+Mjq5EB1i4tM2h1
	 nMNf2bKNJQepSErcf8ZN/I7zuTkuUFCl3hVNBcoRFx9+cjDOqFDELtWbHCOp1ubjSN9Jh
	 7NqJBjq4cJUQiyjtXzRn93czlcM9LHesmyNJ2Cw/Dt5To4VkMCbHjHOV/yEHDVkI6c8O1
	 WKQnIGvArqKi4b06Uza6XCpajDQ0enpIaQP0T0CPUX0mJiMZFL75TI2+agB9ZPxPG2tIT
	 +UiMOa+Wp2HlwBcvVk+tK0Z1bvqIeQFAPZM6VC7LKhfHEGKe/rhFqLyg7TyiJNzhtcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyqYctmQ;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02259606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02259606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyqYctmQ
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3bec8902627so40655771fa.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305509; x=1798910309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hExjkWrOgmFAmc9VpJKMOHGlTrFDPBcN6vbld7E9QNU=;
        b=HyqYctmQ/mQ+0j2NjWbo/smYYv8Y6TMD1+cdrvCtuB5Y8IZYt7ca4UzYpO3GNS2yE/
         y0EEV1xbUQPBRLhDuH62CEwcCIF9c60DBOEJR6aih8rPDu2G2TMQWEK7C114iTOMHuy9
         HQry+Pr5yKEZUOn5RiiH2JlKwg/iSONpEl9D6/EDvVRQEcfLuqyVkNESRjRl0Z8xYGqC
         8S7W7yvrQOK92/7NE8cMmmZVIekn0ULudV5+9HzKod+OZYtWoRb2K42vN18OUNscjafI
         EfVb6NOeg6ktjgbHfxu9dBZdoKRdQgndqiCgxXWutyHy72a5fiDPZioinGWpf6oKCqCf
         88eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305509; x=1798910309;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hExjkWrOgmFAmc9VpJKMOHGlTrFDPBcN6vbld7E9QNU=;
        b=DKFv24uC744dHvyjne/66Cbj3k12+Gbi56WLpCa8M4iJJoGKYTfZv6V6pr04inRZxx
         4/wsU7SRf4E/0q5JJoBpfsTC6eGZwUZYubtz1wwsO+Be2/MQprLDwgBhCRSkISa7kjjc
         9OTBvtSo2xFMpzpsinkFqSUrfN1tJmT8ZXJb5/J/iE4vmhDgu1YuAXHIIt/8inSGHPCs
         mBdGrYvegE5OP8ytvAWtB7RZl4lFoSJPOmAUe62MVLJ0FmHzWMH/dckYMGesKhqWd+O+
         xCFwXdtn/8jR/Q+wvVlFetjlFFJ/Ar4WuwFNlsmFTCz8+ork6H3vDTtecjn6/HMqZJSP
         dR7w==
X-Forwarded-Encrypted: i=1; AL+hErG+6mhoCo0bF9jTUBDsrsfccvyham/QgPXMYQu+k/TN14PvTeEiMTz1laBBJ1fetnzZnPXVFDtKd9kSF+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS/4Ku738QuUFeomTEBpC/+M1uuPtbGOSr0tVqb10PiGva8QvL
	TY4xU0XTtVkouN2XZ7qoaRHpRj23i+OkUL7GU5nYYjRLTwlAPpgpsFUU
X-Gm-Gg: AZFdTZf81JcKsVEmJzRErSHSnSQaWsuEbKZYMAzLrGNqD6maFIrzqVquTV1fsuSakz0
	v+acPel+HwGzuQQtTysa+YPw0ovsBz9y+zVrkLzB+E8qP/0pFJ9immLL8JhCylv/JPlVRv2WmKs
	D5KCliy61WYBYgG82m51aSUxG/oVuFBvh0zt5zq5WxkyZgtlZcHZPAMd66l0sYHgaMNxwy4vGVg
	gr0xCeehGJgU/xJM/TpSnYqejUELCOWihwr9pUXjmodZ7+xPcDRb6TM6BLi7xvhcujgr3KG/YBP
	OcsW3oN/ywipvYhcS1+IxvQKcBLZYiH7/6rpG+RyBwgerAX2/UqeqVeahpC/UHH8CTOJRu5oMd0
	/4ukurc1cXbHXVN7ndfyp8l450cbBRbJG+752NcdgNBnncJlPn4y7JuWQaC1DlZozFPFcdl/Ev/
	iJrk0SGVuRW8x4IunkiOepGAsJfsDUj/t/7YRapcklLTF+Bv2cNuKVbhZOWrgD3i/sKT7FizdIQ
	jE75ZWrF1HJl3gE+Y/cLGzYwSBx29RRft1OvbMhFvhCNWH6I7v5EeTAnxDbpblUhWpRWzgVkC5Z
	mzxK4Xcs35N+F4RQQF+4gvsgP1FRdwdSZh1Jgp3f1fKoqQBV2Q8p9ISjeK8hzXJoP4MTdvr5+yz
	CKKfuR2/k7n8ioKzRHO2wPvnpZM0q5zqqrNdobRXJJRTNUGgjMb0=
X-Received: by 2002:a05:6512:3047:b0:5c5:80b8:cf1d with SMTP id 2adb3069b0e04-5c5a3d0eb7dmr3237837e87.37.1798305508815;
        Sat, 26 Dec 2026 09:18:28 -0800 (PST)
Received: from ehlo.thunderbird.net ([178.137.164.210])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8885sm4215184e87.24.2026.12.26.09.18.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 09:18:28 -0800 (PST)
Date: Sat, 26 Dec 2026 19:18:26 +0200
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>, dmitry.torokhov@gmail.com
CC: linusw@kernel.org, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_Input=3A_isa1200_-_only_?=
 =?US-ASCII?Q?look_up_the_PWM_when_there_is_no_clock?=
User-Agent: K-9 Mail for Android
In-Reply-To: <20261226123506.111265-1-luciano@lucianonery.dev>
References: <20261226123506.111265-1-luciano@lucianonery.dev>
Message-ID: <70BA6468-CB35-4C65-855B-7F988E021EB8@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

26 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80=2E 14:35:06 GMT=
+02:00, Luciano Nery <luciano@lucianonery=2Edev> =D0=BF=D0=B8=D1=88=D0=B5:
>The binding describes a chip that runs from either a clock and
>"imagis,period-ns" or a PWM=2E ste-ux500-samsung-janice=2Edts and
>ste-ux500-samsung-gavini=2Edts use a clock=2E The driver handles this cas=
e
>by treating -ENODEV and -EINVAL from devm_pwm_get() as "no PWM", but on
>a device tree node without "pwms" the PWM core returns -ENOENT, so probe
>fails whenever CONFIG_PWM is enabled:
>
>  isa1200 0-0049: error -2: getting PWM
>
>With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds=2E
>u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
>on=2E Neither enables this driver=2E
>
>Look up the PWM only when there is no clock, and treat every error from
>the lookup as fatal then=2E A clock board no longer depends on which erro=
r
>the PWM core returns and no longer logs a message about the missing
>property, and a real lookup error is reported as it is=2E
>
>If a node has a clock, "imagis,period-ns" and also a PWM, which the
>binding does not allow, the chip now runs from the clock and the PWM is
>not touched=2E Before, it was put in PWM input mode=2E
>
>The bug was found with the help of an AI coding assistant, which also
>helped write the fix=2E More exactly, I used an Opus 5=2E6 orchestrator w=
ith
>Sonnet 5=2E6 subagents=2E
>
>Tested in QEMU with i2c-stub, a fake PWM chip and five device tree
>nodes=2E The node with a clock fails to probe without this change, and
>binds and plays an effect with it=2E The node with a PWM works before and
>after=2E A node with both runs from the clock with this change, and from =
the
>PWM without it=2E A node with neither, and a node whose PWM has no driver=
,
>do not bind before or after=2E Not tested on real hardware=2E
>
>Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
>Suggested-by: Dmitry Torokhov <dmitry=2Etorokhov@gmail=2Ecom>
>Signed-off-by: Luciano Nery <luciano@lucianonery=2Edev>
>---
>v3: Look up the PWM only when there is no clock, instead of accepting
>    -ENOENT, and drop the "clock or PWM are required" check (Dmitry
>    Torokhov, also reported by the Sashiko bot)=2E The subject changed
>    with it=2E I did not carry over the Reviewed-by tags from Linus
>    Walleij and Svyatoslav Ryhel, because the code is different now=2E
>v2: https://lore=2Ekernel=2Eorg/r/20261225173501=2E3334027-1-luciano@luci=
anonery=2Edev/
>v1: https://lore=2Ekernel=2Eorg/r/20261224102310=2E1983759-1-luciano@luci=
anonery=2Edev/
>
> drivers/input/misc/isa1200=2Ec | 16 +++++-----------
> 1 file changed, 5 insertions(+), 11 deletions(-)
>
>diff --git a/drivers/input/misc/isa1200=2Ec b/drivers/input/misc/isa1200=
=2Ec
>index 8885c13c57d5=2E=2Ec2042edc87f9 100644
>--- a/drivers/input/misc/isa1200=2Ec
>+++ b/drivers/input/misc/isa1200=2Ec
>@@ -311,19 +311,13 @@ static int isa1200_of_probe(struct i2c_client *clie=
nt)
> 		return dev_err_probe(dev, PTR_ERR(isa->clk),
> 				     "failed to get clock\n");
>=20
>-	isa->pwm =3D devm_pwm_get(dev, NULL);
>-	if (IS_ERR(isa->pwm)) {
>-		err =3D PTR_ERR(isa->pwm);
>-		if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
>-			isa->pwm =3D NULL;
>-		else
>-			return dev_err_probe(dev, err, "getting PWM\n");
>+	if (!isa->clk) {
>+		isa->pwm =3D devm_pwm_get(dev, NULL);
>+		if (IS_ERR(isa->pwm))
>+			return dev_err_probe(dev, PTR_ERR(isa->pwm),
>+					     "failed to get PWM\n");
> 	}
>=20
>-	if (!isa->clk && !isa->pwm)
>-		return dev_err_probe(dev, -EINVAL,
>-				     "clock or PWM are required, none were provided\n");
>-
> 	err =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(isa1200_supplies)=
,
> 					    isa1200_supplies, &isa->supplies);
> 	if (err)
>
>base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail=2Ecom>

