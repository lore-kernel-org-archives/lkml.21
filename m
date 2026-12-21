Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892303;
	b=zf4uPwOUXRmIMv7iBfS7m5cDEJVL8Yrz1DXFqUygdqk65uE3isaDDS5p4+JIn++AtNwn
	 9R6wigeZjuHFjZKOH3N2ku61fZhVO23RzHccw89ZsEYvxPPekGteu4hWJRVbn6eLd6xhF
	 06ItooEu581YVZh+JHnvp6+wr7mBgEkGsGLnr//L3JY4iakyCCUVP1fp8VQCeoAvhbGKY
	 8JEhso8VQWf0RLg/KsE+OeLSNsLKK9GsdO3dVMPfC2ro0gTSTa0ifd2Jamz35liTU3E4h
	 oicaWHvrXrltRBPsXdheVjCsNnwR7k5uI3ax8vjVHUbiyWk9j6IZkAhC7gLBN6jGaiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
	b=VobKAUQ6bLOKpAo9qg2J7grpOmplz9XSyVteHfYLAkre79MqkNKMDyGCcbJTNVLHlyTa
	 JUnwjXQ1vmRdlFz9MmzVyLeYu214zAw6x3+mMvm1CGUG3kLrCUIqSTYUz3okNgQAt+LI0
	 jviNo1u11iyoDG6wLLSVMm6OGBjG3cSo1v1FZl6enF30HCy+K1QEdUhd/ZIIxn6CRJEsv
	 erCVjK2RXyzJWdyVjftzlC2THg03C5A0V+mqu6/AXGnGcz1hbchYJqdISqvHB3/QB2U6e
	 OHzz4mb1CUVZ3mUzd8PZV+h4G5xEqUia7xKLFZTnOLm1sycVzNYiptnFb9iiaI0xlJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0sOgqvH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F17606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0sOgqvH
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso2930151fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892302; cv=none;
        d=google.com; s=arc-20260327;
        b=MI3hUiOVdVBOc1jmpvdazVtD9jN7AVNx5zP68q3vGo+cofw3QMx4oAMejeNUHTL6t3
         2iMSj8wSX2nGIVtmDrj7cgZ2/OyLwjzk9dzyLosCzy3DVcuWjp9Qwgaf7TS2UgPt7rtF
         jahyBRPvL3vCtmCLiA/DfBNnSDrbI5cRwa4qzJ3kJFZFoQf5Pfned8Vpl9OsRacERXZe
         aKCLB8+48Vlh5aklen/JVP/WxO+1dEV3SBLEMLmWWrsvz6Tg4QkAiEMXtcJgQurT6X+e
         ybPZI3EygFCCrS5igAOmVaAHCmAHBIkh8rGfhsvg15sv6z8rPYwfqCGAcId5LkN5sPfS
         dcAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        fh=XUtRxP7uAYCI1HwhAP9qFH2oZGzCfGpnsts5aOWlm3g=;
        b=nlR1Q/jzyaLWvPCMf7wTD9HkurGVR2NPBIPw3vOHhQmioIX5YZLtbGvce/u8Tm3CDw
         BfcroAsOaS3A1AxDI5oWGvBbekWa/Nwy6W+7XjFHLJxLCWkuRD3ofuqgn4PW1BrVNry/
         vQh5tYMBpc1AO1982lzl+fP2kX5UO5ACpLxPFbJ8D6pd92T+1TSTFoRssjceL9bkANdy
         bSSIvkH1KzPDxVuqi/4ERmWPP1VEH1bibGnaZoR2oRdxMO8fB5rDvxb+WcVUrClSimsu
         FTPr5l71QJwpKo/L9bPw/YZpNGtc8grWz0Vq7Dvx75LSUQXiDPbCVwyEOk+nlnlTZg2X
         OMAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797892302; x=1798497102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        b=h0sOgqvHpIfyEAa8voPCykmOLUS08e3zglW1IkbsPukAelo8qNIeB0E41Nm0SffJf2
         lCz1bNnZr0uGscLq8saxyK8035QslUesqBiYRBUlSiE1pPN1SDlwX8zou+MbC4HjRpVF
         3nMSX2KCJtBdw+7o8/gbKg46sKJB4Ac36rx303RK7XUrE4gKi6KtLesQXIKcaMRr85fd
         Oz226ZXmfpSKIZEY0F0p+CQm1jd+FMwJ88z9dcbqfmjrUCJ6XnbFmERqADDr1prwvKyQ
         P072ckoQUXdZRjKE3WO3cTjpW8h5iH6R4BGGu/h9+MNtuLKEv+HXxcVV8vQp9gCCPq6M
         pwpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892302; x=1798497102;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4uTXLFXnoJVOmPIfZoasIz/rrzQth3VzNCLzl6bTf0=;
        b=237o7X/CSDKBQzcPlmpg1KzqZCs/EjzAH85mbQFsr33ypyTNBCSQFqgnFE0ahNz/YU
         qGnPsXmguKTug5cNhJsUL2sUavkiOCDUeYz0IPf+z/t+DdCBsxnBXf5L03Bd9NRxWo25
         hVSFH+h3JVZSns4HK/kZCQm7K6+NxVpn/NqB0elyEi/4dQ4pMNkPqtokSQ6kVhPqEfOX
         MHcmQINsoKwRKSW5m0EHpndcP8TKL8dLDsOZrKwZAppRSUHqQ/bQLV2JUi9HoCY4lpwP
         Wvqf4FdO4TJTxWTGxM3JWhD5BG4fIoUTXS7R6ahZ3cCPBcBNl5Dw2G5qIGv6KosQTk1H
         ximg==
X-Forwarded-Encrypted: i=1; AL+hErEKEAgDdo0zvtCfR0lAFUN57Ctkq3ILuZT+k9E/gKamfIzeG1PbC8TtijEDO3yCvtWbxiDMBpY47JPjF+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHERBZx91JhdrZSnOx8erAu9RpVGMH57flPi0AaoubGY6oKikMA
	36btvIGeebzJrAwsy34R9sgY9Gr75ehf0caKn/wB081GTMwKxJ3XBhE8ii+6jZ3+r1/iWOUOEEd
	6d49gKy7wC0c33xvcFCdi+U0hhs7b5S2GKzr8FGA/
X-Gm-Gg: AZFdTZeougmRgzIQ+RARKzejMDTHT+d8Sn4z2VgxpKiHV65FIuFpnbWxOBA9VOdLg/h
	LXpxerHWx2Aouxlb0soTYgAdJh3xXBI9Dt77+VyYER3mxVilx6vD3YHqyZnRqQ32U1NJZQWe6Ir
	eCITBDTfz6J4r70AOzPvZjTscb/tphoDCpPgrD7QBVHXOToKQdwjNIsd2bxHYEgW/fJ0le/vljP
	MX5VBkwj1LdxdLgGycQB5sf+zAigFUAJzz9Mgg/ZpvGQJemfzt605tThJ/0ptQzr5lLUCPqEY12
	+31/FpH7qcA+nGz4nz49c2MKs2GPxSpYZOWb5UkcObMQj9wllDL8tVpk/s3AJWF5QdPA5QUwwch
	WoZcEwEuskBeAfFpGrWX6ChUbEVzTWezlQyCTpjyNDzNXcb3qEtwFBDtVDjFPH1zM61ME/pJtSL
	s+9FPBhH+XQgxwggVeG1RqS6hJm68xnFN4jdgs9u9L8MwPoNmDMOPamTxW
X-Received: by 2002:a05:651c:b08:b0:3b0:277b:5632 with SMTP id
 38308e7fff4ca-3c253f37dbemr380271fa.15.1797892301075; Mon, 21 Dec 2026
 14:31:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012-feat_link_cap-v3-0-7517f4aba0f3@bootlin.com>
 <51ec15feef9a88e460ab6fefc48b5b982f4857c0@intel.com> <dfe3ce17-8153-4cd1-b9df-fe0d61cec9c4@bootlin.com>
 <20261116154931.GA1763340@killaraus.ideasonboard.com> <20261117091117.GA1851633@killaraus.ideasonboard.com>
In-Reply-To: <20261117091117.GA1851633@killaraus.ideasonboard.com>
From: Manasi Navare <navaremanasi@google.com>
Date: Mon, 21 Dec 2026 14:31:29 -0800
X-Gm-Features: Aa3M54ri7kI0B-Z5kRK7HgzeuIXXB0nK4xz2iZBWWBK4Q7B6xN3viOUvGX79HYQ
Message-ID: <CAMNLLoRuiwJiRnYKwCDcffmVSp8i8xp5_S9ZRRmNQmcABfWGeg@mail.gmail.com>
Subject: Re: [PATCH RFC v3 0/8] Add support for DisplayPort link training
 information report
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Daniel Stone <daniels@collabora.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Mark Yacoub <markyacoub@google.com>, 
	Sean Paul <seanpaul@google.com>, Drew Davenport <ddavenport@google.com>, 
	Louis Chauvet <louis.chauvet@bootlin.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you @K=C3=B6ry Maincent  for the RFC patch and thank you @Jani Nikula
 and @Laurent Pinchart  for your feedback here.
I think the effort started here as a requirement for our userspace to
get more diagnostics after the kernel has successfully link trained
after certain fallback.
This is useful to even just pass it to our UI in a diagnostic/debug mode.

So to keep it simple, we would want the link info link rate and lane
count at which the link was trained and as Jani suggested
it would be good to have info like max available bandwidth per
connector exposed to usersapce, this will be far better useful
since the userspace can request a mode based on this rather than
playing a fallback based on atomic check rejections.

Regards
Manasi

On Tue, Nov 17, 2026 at 1:11=E2=80=AFAM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Mon, Nov 16, 2026 at 05:49:31PM +0200, Laurent Pinchart wrote:
> > On Mon, Nov 16, 2026 at 04:13:52PM +0100, Kory Maincent wrote:
> > > On 11/16/26 14:10, Jani Nikula wrote:
> > > > On Mon, 12 Oct 2026, Kory Maincent <kory.maincent@bootlin.com> wrot=
e:
> > > >> DisplayPort link training negotiates the physical-layer parameters=
 needed
> > > >> for a reliable connection: lane count, link rate, and optionally D=
isplay
> > > >> Stream Compression (DSC). Currently, each driver exposes this stat=
e in
> > > >> its own way, often through driver-specific debugfs entries, with n=
o
> > > >> standard interface for userspace diagnostic and monitoring tools.
> > > >>
> > > >> This series introduces generic helpers, for exposing DP link capab=
ilities
> > > >> and state as standard sysfs entries.
> > > >
> > > > So how did we end up with sysfs here?
> > >
> > > In the first RFC it was in DRM properties. I presented it in the disp=
lay
> > > hackfest in Nice last years. People suggested to use sysfs instead bu=
t
> > > if the need appears later in the development move back to DRM
> > > properties. I first though DRM properties seems better as it is the u=
ser
> > > interface used by distros but I had no strong argument about the chan=
ge
> > > to sysfs, so I moved on to it.
> > >
> > > >> The aim of such development is to guide users to select the most s=
uitable
> > > >> DisplayPort connector for their needs. For example, if you have a =
USB-C
> > > >> hub with lesser capabilities than your computer=E2=80=99s native D=
isplayPort
> > > >> connector (such as HBR2 versus HBR3 support), the system could rec=
ommend
> > > >> connecting high-resolution displays directly to the computer=E2=80=
=99s port
> > > >> instead of through the hub to ensure optimal performance.
> > > >
> > > > I do wonder how all this is supposed to work in more complex real w=
orld
> > > > scenarios, though.
> > > >
> > > > I believe the user primarily cares about *modes*. Which display mod=
es
> > > > can be used with each display/connector pair.
> > > >
> > > > With the low level link information, are you proposing to compute t=
he
> > > > required bandwidth for modes in userspace? I think it's going to be=
 a
> > > > lot of work to compute the bandwidth requirements, taking into acco=
unt
> > > > DP SST vs. MST vs. UHBR and DSC and bit depth and everything, and y=
ou'll
> > > > still miss any driver/GPU specific contraints. Or are you just prop=
osing
> > > > to match the physical characteristics only?
> > >
> > > This is a requirement from Google, yes they want to compute the
> > > bandwidth for modes in the userspace side.
> > > @Manasi could describe in detail how would you implement it?
> > >
> > > > Given all the connectors and displays and their modes on a system, =
you
> > > > could estimate a) for each display, what modes could be used on eac=
h
> > > > connector, and b) for each connector, what modes could be used on a
> > > > display, if connected. From the user POV, they could be shown why s=
ome
> > > > display mode is not available on the current connector, and crucial=
ly,
> > > > on which connector it could be available.
> > > >
> > > > In general, I'm wondering if you're really after higher level
> > > > information, something like "connector max available bandwidth
> > > > with/without DSC", that would more directly map to the user needs a=
s I
> > > > see them than low level link details.
> > > >
> > > > Do you have the userspace somewhere? That's needed for merging UABI
> > > > anyway [1].
> > > >
> > > > [1] https://docs.kernel.org/gpu/drm-uapi.html#open-source-userspace=
-requirements
> > >
> > > I wanted to add it to IGT GPU tools, but I was hopping for community
> > > review on this RFC before the IGT development.
> >
> > Note the following requirement:
> >
> >   The open-source userspace must not be a toy/test application, but the
> >   real thing. Specifically it needs to handle all the usual error and
> >   corner cases. These are often the places where new uAPI falls apart
> >   and hence essential to assess the fitness of a proposed interface.
> >
> > I think think IGT qualifies. An implementation in a desktop environment
>
> I meant I *don't* think IGT qualifies.
>
> > would likely be needed.
> >
> > > >> The new drm_dp_source_set_caps and drm_dp_sink_set_caps helper exp=
ose
> > > >> source and sink training capabilities to userspace via sysfs attri=
butes
> > > >> under dp_link. Finally drm_dp_set_cur_link_params helper is provid=
ed to
> > > >> report current link information at runtime.
> > > >>
> > > >> Three drivers are updated as reference implementations: i915 (dire=
ct
> > > >> connector path), ANX7625 and MediaTek (via the bridge connector fr=
amework
> > > >> using a new DRM_BRIDGE_OP_DP flag).
> > > >>
> > > >> Here is a sysfs example:
> > > >>
> > > >> cur_link_info_dsc            sink_link_caps_nlanes
> > > >> cur_link_info_link_rate      source_link_caps_dsc
> > > >> cur_link_info_nlanes         source_link_caps_link_rates
> > > >> sink_link_caps_dsc           source_link_caps_nlanes
> > > >> sink_link_caps_link_rates
> > > >>
> > > >> 1620000 2160000 2700000 3240000 4320000 5400000
> > > >>
> > > >> 1620000 2700000 5400000 10000000 20000000
> > > >>
> > > >> 5400000
> > > >>
> > > >> This series is rebased on top of drm-misc and may conflict with th=
e
> > > >> current state of the drm i915 tree. Which tree should pick this up=
,
> > > >> given that it mixes core development with driver changes?
> > > >
> > > > For development, please just base your work on top of drm-tip, and =
the
> > > > tree(s) will be sorted out later.
> > >
> > > Oh, ok, thanks you.
>
> --
> Regards,
>
> Laurent Pinchart
