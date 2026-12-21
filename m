Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839565;
	b=il1fTuyql1x5+SolSnlJQcYhd/71FlNlEMMDFIBsgH+Hvle77AYPDTBj6tHwxKz51iUw
	 /ONHfOYerzDSExeLAowHLbtU4t5BvlCnZZyFa6XeMuo+r70eqnWw/wwvUj2Z1JKXll/GE
	 wPLNXE1/BteFJX3qOQbzP+FQGpOKM2/IWHwa+5QKWJz7UHTMkzC8C49O9udzMzfA5GBHi
	 NHRgAqWabPZ8jvz0F06jN5t2MRjzMkwnZ42/E6eY6XhlSLA+LvaibQ4PEHG3XKVqSFqQK
	 kdrGMsf9bopuoQXP3KIOxkuq7FMYurTO81V6rEvw+pOhJmgLsvqnUuELiZhdnmPshbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
	b=4qWvMOT8HDnYh9ydo9S+Kexr6O7Zsj7t+l27hknASGPmzpjz0GNeg6+1e9q/b6V6K7gu
	 mM2A1hm1wsqlz73s35ayyPHz5kW814fK4hy7Yfoyece2hexw4ginMMXcUQAVm/oJdMh3+
	 ZkNVUc8NnDKPdsNXcHKvM5mGHFcbcBxmRzCR+h5dVl6QoXLSy/wtlWRn0lVNigvKvlFYr
	 bcTQ/ryY4TgEfbElZ46KWQfL28fSKW/kE5lbKX1KoQsF9CxLuqTAFiqVb0povKTnGHk+V
	 EfmZwuH/6Bq23jFplBuKtW5l5su2fNOHCyjZEnVpilpCJAs9oiNiiQrwm5nc9/UKdeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQKkBarf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B817D60A380C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B817D60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQKkBarf
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1999025eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839564; cv=none;
        d=google.com; s=arc-20260327;
        b=Eg0gvO7YJaIV8//GURqWMTbb/Q3i1mjlyv4VYXPIOg8H5lfViH53VuumrBMTU39CpL
         YCCbQw6YEiFSx9tQF4jxO/QQZHV0fQaySM69L7XoSKFnGYozXm7qfar7BaQyTLwKguLn
         uQRn+E8J60n1qe3rBIsE/hzbx2inCQKcHzGv7Qv7TE04fMNuklIUaVDGEy6A0Q1R5jfP
         dw7SLwT84dE3x7WjE/NmUhSYJsngqUR6Av1bXuin6u1r0y9seDfLv+xcwbfnbqEpxkBF
         GfKurGgIL4ln8a6UCWcuP9xKmfdY3q3E5BmWiU9vnrGUV2Qiv6RoGQ8w40BlEIa10Vc3
         zzFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        fh=9/ZoP1iAdydGqEEV9wxpFqwokWmKubddYGQ5sbN/nos=;
        b=R7zTqfQm4SpbsTlIuk1tHWIjC9jPRZpQto4LAyaPdeG8kg+kWaq5pOIUYAcutf3Nrz
         EmoEL4dvYi6t5z/m2TP58rpvp8j0pKZADFBR2pccDFSUVYES+VYpv57K74JggH+LWFTG
         +kwaXgP1yQoE5LNHpkNSZbSJtVfzjO3TJEeoTl47jw04UVks/elMEzW2LaW6oSbx/I71
         tY/F8XTDuIAz9TpkSMiJMhMHddyAPjS6O9YoqPk867UywLPNyBxPehgikYfxsFlykQWd
         8k742WIpJxxkL/4XvEcJ6q0b8C4M642KPANcCh6nr3cRums8zzQGyPKPp0ROKvD55UN/
         8Kzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        b=UQKkBarfgGapwWXO+m+mZIRTh83S+nCcl9S5tyA3RUY+WdrsPdZtNcfYENFrHRA5UV
         wKb3P81c4c4DUcL48NRMTZ2ATy+dv3kJanMUKwDyMT0zwYJnwapABdxC0yfQKfuwRZpv
         hL2IJyFdEHD5OEc/LVPAh5gX8eHXylXaN8xQo2aj0CBk0xDT2ceHCj2jM/6DYtIfpg+j
         RKTVXOthNk9nHX3MNUSefDjisTy9qQ6wDIZBfWcllbKJTKabwbq5YGzVigRhCcpnsttC
         AcjVIwzsfjalCBvfz5Y5UP3b0qDO4hxK4grynnlhDGPJvzmBFvPFPmonkqbqO2i73bsO
         Neiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        b=fVdHOS+WK5yrz7DJSBoXk/17LVxi52BahI8wpQz++n8PFBriqWv2IFIulvEtAjeHcF
         amfZjrQW+Ppr38kld4Iu2n3wk8X2s22qVxEeV3iCjZvrN9UsPhyFYXtkVsaWkO+CX6MB
         UAg2LGLiKsvyQWB4lh1ONoFXiJZHWVi0hj+kYKSEiLehRGtxRPkX51A7vAuxDHACjEB3
         kTuGAdxQ6g0Gy6faslAj2YYAkgli35g/LKLwoepP5Kw4Pr/qlmYZV+iF9bfO88lNBtoF
         mTEK/IQfz0DJqvkzke49K64MhYqdHc68qjGZ3l8nIy74ONWcMM8mQtSTYOBQEqHUAPBR
         HRLw==
X-Forwarded-Encrypted: i=1; AL+hErE1PRU0ltrRDnov73aHUPnTLoCS90CPEjqaic3tkBKEe4DBIjsJdvFAKy76+HsiUgO8a5bhLpKkz3drHpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOceU53zAAF+hU/6oeBtTFV0LglECfqfTgOUPb8gwyqv+2gQdv
	0/E4qxgqLXsV/ce+dDmYC9scS7uLUunGbZuMeG9WSmX0Bo9LNbzHZazVWDBdY4QiRjhhOraHVZt
	JpgYj7omufV/8qobf4AdE7Rrz2NggfEWDeg==
X-Gm-Gg: AZFdTZfbqpLq7PngrYQfiZeLcYncu2ivEHgqYdzaXtapY97TUKwMy8K5GLwccJQAkOY
	axhkL3MbX1/WZLfbXp2UHleql6byFTrqD03zfyvac653En7a6GZi63YOcp4x8rB2+2Mim9jObqS
	D6MKlNkP+h1aQmQi8+sA4WNaswucdg7wwhlwNvamj1sZXxJTMT2eJKZM/E+NvqIR828W63/hzha
	IH7BdHNNV4YcOXH2N3jfNHfjzhtVCSvtLA4evAtk79TDDHmBUUvfvzRoUvIQORXyVjWCefIsa1z
	5BBFDkDZWgIrbACtzc2dLnNPMtcdXZUuT2RDC6vRs0BcxzxN7Pa3f8ViKkOgyndT/FWDi2P5ACb
	Xnv/ATpvA2N9Kxo3a9Yhw0bOgFyZXEkdsdOv/kQM8d9KU9Qojk7E5nfPjmzCU5nilsfPKOZSq3R
	K9dBOsLUQCLBBHJQTzuyCfm4K0HaEFgZOO/x/EvDfSg8bIai3iPWOg
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id
 5a478bee46e88-38aac630ac2mr3835630eec.30.1797839563805; Sun, 20 Dec 2026
 23:52:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com> <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 21 Dec 2026 09:52:32 +0200
X-Gm-Features: Aa3M54o7MPD_ZdNTbEH5Ab_ObrDcj175WzEIPplYvCwlH-G2nNpGJoxzuMJDUW0
Message-ID: <CAPVz0n2_mRLg5b_kTLm+o5+2z_vbF+YLXHqq4REcqn7X=_WDOw@mail.gmail.com>
Subject: Re: [PATCH 3/4] ARM: tegra: roth: Add the panel reset GPIO
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 20 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 06:5=
5 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LH500WX1-SD03 reset line is wired to PH3, as in the NVIDIA
> downstream board file. Describe it so the panel driver can reset the
> panel before running its init sequence.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..c73894b3e830 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -45,6 +45,7 @@ panel@0 {
>
>                                 power-supply =3D <&vdd_lcd>;
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
>
> --
> 2.56.1
>

You should squash this patch with patch 4 since you are making
adjustments to the new layout in the same node, changing it gradually
will cause problems with application and bisectability.
