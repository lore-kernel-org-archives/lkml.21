Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269014;
	b=lhQvMPy5D14Zqe6Z9CbWEQdiuR6f/11msz6x7en51apLSTFEqEHZzSVHO7/tiCZ2m9F3
	 hBx36IFOYzv8+jElGFKBLvlwv1e4qmWOYty0NTgxY8EKTAWZBb8buO0PjXbmneGRnFTPX
	 q6DvRjxIxXejDbbt+O9malVwkpEKXX5iTUQWlJpnseuRIFGyw/UryfL97EHOnzFIPQTuZ
	 +Ucu8Sp4VFx0N3lPWrq57if8OysCdPCWce06RULfyqBn62n9fRiPtINDOYZBLSNTn+8S+
	 qI7TMsP59neQDecbJtSK1f5ZfatB2p8rl3j7HV1BvGooa4+1+Eq6+y+ifMs7iWDSkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
	b=obHyDt0PD2nF1O52aBCTBpwAgbvdErHZgvIxps2mirjIQyg1V9bxiS0ACHG66oD1U08t
	 A0i4B73sLbNx8EDBDNJDfD5Yu5knEJRes6JlYlJBFd1n58VVUxC8AaQOwrQCXMzQ3H9He
	 246U+uu7b1mt4d9hYayokoF+xAbH6mx9DWbPnPO/Onz9ymeVYxMW6ZMDmYXupoh7NhCcn
	 tVnOF6M9PE2SeBGPFqjqBpRlGZdguCWNnPXvqD8QZJ+CIAM3QNzmXGbjkfFNZNFwwL/Qw
	 M8888It869IiSL5q1/kesHNrnBa0+ZJmWupevjCYQ1rgYNqC52nI4lp0LeYhwshG/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Ix/lb6MX";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5196606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5196606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ix/lb6MX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso447547866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797269012; x=1797873812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
        b=Ix/lb6MXIBEeRVzn1FZu++iWvp+T8CgpGmYapSO7JeFcpc/6HaZrRDRMAtfwauQZyo
         IkjQdO4XJu9otEeo6odwUQPiSDlh92WktY5wIOvN8unzCl11JP5/mOScg06mbdQP/Coj
         mAGOOKkmgxOgnPuL1KoQ6W/Ys+DPWF8u37IaM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269012; x=1797873812;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
        b=AfN7KRObGN6kEXjKfaDSlwnQPxK9TYT/m5eRhFslzHuFSksQ8KxQPJ/XscBkX6lxVr
         hDFTzRA4AhxgAqOggE1/i0HAdli+Q+YHaXjeQCt2wdTE2Bv/wFgjpU39eBs9bht34PVB
         q3LeHzf25ElSjuO76rZ1fiFvqTjA9G/AIVB/cxCsKWmbxZe3UdIdGtdMfyrOjQNnW5ER
         EMlocYm2C+qUkT+K21I+7D2KPkXsbgK7yXOpOkJXRVfPTkhtDpL/p4t/ZEx36YZGsi0J
         Xd5+U5W+gjkTO0iy3B0Hl03PlChma2gA0JZig2tcX4FiIx034jZG1It2DoZ9kHIXYhzC
         M4FQ==
X-Forwarded-Encrypted: i=1; AL+hErHbiuodr17hqMZKj40scgo4iOBGnjoVLsJn8bm6h+dvUzUr48oyfiH7yswk3i18V5HDuQKEFYS/J1YQyk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mbXxwwElqKYVTFsdRhLEle0ayciuJcdMnSX5wm3hVnYhPGmNz
	PTsT3v/QNuXSpRuq/uNMhUOKmmcM4pN75LroUmcqSnahV3ZFKxWMLhiOYGeoJ9KZ0fcW7RZsHso
	dtvEu0Q==
X-Gm-Gg: AZFdTZcwzdSU3vO3WzmakPSwacgtpI3Es86X5rmtnh5VOK7udUD4XIeGIfU7C/x6HRa
	6Muq6DWtZ/AqvPDh6CzcxWTi4Vpso8HghEot0W37dlqr5KDSTKKFM+K1mo2R0XpUlXy9M83KmWg
	5uJq93oeEoWzQRv3jBkO4D2cMPa0MPlOB2B1Ezh1uN6J5/1lmxm96vLtxtTF+xq7gViGfF5qpIr
	WC4kaAxHyTyGkXmnS6CaXn3d7roDkGWrW75U0F1fnca3GSd1T+drEJElOrJ8fWFqmoLkqWacDjv
	zLJlR+WdKzf5yIm4XbBWs0ZKEOLBTw+OUBgs26WHW+UBs8D1XuhXozmqugt1HHQeTnMtoBGx/S9
	y+TrrvJvjC0lIULLnPaERap4RmfQncno6ESWzvr+MojyFZd2TvXhogZuraxfgdKHZQ8GLIJAQsi
	UDhMeuBPLKgOKDjNETVC4aU3zK1ngX7dWB0vdmWH+aIjADOP7Zz8S30cZ1T+iOebGgNcYIF4pMi
	1qVEBIuS7k2j9jahZqsx9VHvwz1NdDzDUttDB3Q7weRXd7jGvrk/ABu41dTu+H9b0PZlgSj3/Ed
	K/EC23v60535LvvVj1CdLqQ9HoKtjZcoYCHF6eLEjMZpAt+oRctHbZXjXDsWhptXnbCBQ6Djr1x
	suvonHCOOgntysg==
X-Received: by 2002:a17:907:9414:b0:c55:930d:ff34 with SMTP id a640c23a62f3a-c55f39db6d7mr451843466b.44.1797269011992;
        Mon, 14 Dec 2026 09:23:31 -0800 (PST)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com. [209.85.128.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fa4fdsm199425966b.67.2026.12.14.09.23.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:23:31 -0800 (PST)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so19928505e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:23:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmnzIfTBR6hytloIlswwUc7ljQyAXJbDp2WwsgGvo8LfH+s7By+/8ZYfECIwDQeanzZk5Cdf8ownc+sSI=@vger.kernel.org
X-Received: by 2002:a05:600c:4e89:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc368bea5amr122368905e9.23.1797269008796; Mon, 14 Dec 2026
 09:23:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com> <sashiko-outbox-267975@kernel.org>
In-Reply-To: <sashiko-outbox-267975@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 09:23:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Gm-Features: Aa3M54pvuksFZa3eibH7ofyQuYIvKWTBBDD2C2kJ0ucK200QX6Z1zuJOmePF4Nc
Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm <linux-arm-msm@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	tingwei.zhang@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 13, 2026 at 11:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
>   hardcoded short delays
> --
>
> commit bf94fb289dd351d9e94c40399230f806b7c71166
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
>
> drm/panel-edp: Add Chrontel CH7513
>
> This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> delay_200_500_e50 timing profile.
>
> > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/=
panel-edp.c
> > index 66bef06f2c5e3..26c288af9ee9b 100644
> > --- a/drivers/gpu/drm/panel/panel-edp.c
> > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140=
FHM-T0A"),
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116=
WH2-M32"),
> >
> > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH751=
3"),
>
> [Severity: Medium]
> Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> with hardcoded short delays?
>
> find_edp_panel() falls back to matching panel_id alone, so every CH7513
> reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> desc->delay struct, wiping out DT HPD delay properties as well.
>
> Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> require longer sequencing delays (for example 200 ms enable, 110 ms
> disable, and 1000 ms unprepare), forcing these short timings can cause
> visual glitches, power-off display flash, or failed power-cycle recovery.
>
> The commit message also calls delay_200_500_e50 "the generic delays",
> but it is one of the shortest panel-specific presets rather than the
> driver's generic fallback in panel_edp_set_conservative_timings().
>
> Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> and panel each enforce their own power-sequencing constraints.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hamoa_co=
me_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=3D1

While I haven't dug into all the details of your bridge chip,
Sashiko's review here seems sensible. If you believe Sashiko is
incorrect, please let us know.

-Doug
