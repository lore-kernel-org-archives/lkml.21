Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259693;
	b=1Eg55EQNfZYN9OAaZmi4KN8uDFFAXaVC0M+NdsTgP3Xogcn6gcK861ZBVUmN7rOik52I
	 yD3kZ9tIbO3vDIKSBR3chbq8NywMWVO/KgBmX+UxwrJxrfe1+YYxNbWMfe0D9T6c7+VuE
	 oPR1WN2785sB7XmTcXPqUkMWTauA/UNGGanB+qdVFYHy3xehI3XSiCM67F+dnTRU8/FkC
	 NeBObJ0X8bZx4EGxfI1swjjudGZr2UOeAYikSQcTJPKhInVuwkHNiXKmU+s6ujF7z6+qo
	 8ta1/59pdxhXYw9sWqT3ZvU/zrfWpaHuOlyf3FAIcMkNCvOtF+JZDtn0USsA/giIvGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
	b=g7wHsfosTSOQ52SA9Ly/Iq3Ke8b1YKYPjN7Xr2cL9Bi6ScgqpbNARjfnhrCbnUMduCy2
	 hlAhEUR+/K47SIGu5J/GIWgBFfwgsXhlAebvLhU+QLNF78cb7ocb5IHRFJ1hBdle0b2wN
	 A/pOF6RIUwzDF5fpgwChrVGTZPrp1fIipLBSr2YdUbtd8RBOeFrrqnPROcxZ6cc2JMgWL
	 5X18ZJldO7imqP9BGL4t0wn0YF4Dx6bKFTPMN7DsmWDYhxtxpLQqzmYZjXw+T/dYDn7y3
	 Z/tjDGUgUSek4LdLvocKETfHF5ezGxsbJBSnlKxGOuvBHmdequLNQjXDbMslSblPhIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vq85EpnW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6F0606D34B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6F0606D34B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vq85EpnW
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67921b515a7so3481746d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259692; cv=none;
        d=google.com; s=arc-20260327;
        b=UafBnAZgGmnJQAqSQ2YIBRkJSPjq8+EhsJAZFdYMQGKkADoCvU7RQXHUoioEL+5nvO
         jXTlNo7ORkomwIo26nlIb2wu763qwQGeKDiWAeh5/mj3J2w2lxLbhn+azO1F/y/Eb1xF
         rB4GPVZOn65SJWpHL0ADxSjl1GvVM3A/j1qno+A3iAUYNJDzZm5WD+LaYiRsjZYl8lq6
         27WQNuCnKBn7M9+327qEufOSvdLU7imTazmFT8Q4yXzTrTHT7+zespyC2tUOHdVTJXnd
         QHhg6V36PVZtqPwyjfUBgJqZ1l5N5c8DOOfaCbpiXaYT3lE1p/SpVMw04cqN9NJGBJmK
         XSLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
        fh=O01S5Mw8wtfnBAmVEmrrvNFGN5GrRe95Wm1EUwLQDus=;
        b=V3xdh1OkTzVBI3Egahf46M1QlcdXbBq2Ev0SGsGZxHsNzvtSrxiUykWFSuVGrnHUZf
         LtnoWxOqSyAgtnlWntfp7fYuEPs+8bS6EFlDzbq36BsBMUyAyf1diSbFUuzvCj/1Kesk
         1kwTSKN1lgJRx88QM9bAYn/eZnGR3JffcWJqSvlojVV640q0JPp79JTJ9XrxQ0UdZnXi
         khzf/XyGLFdvfffpQVm2/9VVAFWZfXzPaWwVQ5Ftvyt8DfvxYpW2s9VjccupjwCPRkx9
         wLIKD1KicG0x283IDbt8ISLnhQP3ilPTtSBHUoDzXE+Fph1n5PX5ettxKKrJ1hfUXBSh
         EPQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259692; x=1797864492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
        b=Vq85EpnWeEkKwyOCObuG28WGli3ZK0aMWHH3LaKnC8HQYNP3WPwymfiEotVPHR28JK
         Obq9mOxZfb7Z1qfp9kygq2z5d5MyQgCLn0QggK4Hnt0JTTV6IkPgJ4r9o2l2Fgk/Ksk1
         6dAUwraU3pGGui+4hlXEkoEdJFjvm85LQq4wLRM15Xy3ZrmnocrSmE/yXpuKRSy+bDIo
         etWyvLuPYMRuc1qABTobGiZ6N1/SWM7VXwTErvpHhhrb0i+9XxvKx0fJIsErn+6xotTP
         GY99Rryj4/cbUHn2j2vVd2KTdwcSQzfs6XT1pc3kw0tFc0ctUDndTeBNGn3Sfu+CtnMe
         /XCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259692; x=1797864492;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/b76zZfPZzAXaRXPb2p2Bp1QJp+xSCTGuUEo0k1iKs=;
        b=fyXtN7WmvQTZaNSaIBTgHj4wxm8DhkakSZL2mglSio1oiPAD4n/3aRbK9C9DMqj30t
         vr7ke/wNPF0mFds7BiB0ADItsQ5TopU9e5Fp0q20ucrDJlmuKfX4s7snvexyU0gjBM9O
         xnHNq3orEah2FKf/cPp7g+OA1MHfdIgxZUJ36+LbOEcGKgtX0zxqc6b4OGYtIAi9rneU
         0NLUHD705COFPQCPTXrXXxgAaiiToAURec3fOUe0jhflXnDCiccf9AUloH77194HRvq5
         pa+bDc4XjibAA0Z6YNgWabMOOhgvozxGUJu3Qbuq16sHJZXjua5ftqVRrKgMQy7/n7XV
         gkHg==
X-Forwarded-Encrypted: i=1; AL+hErGdG2zKpYaT1hgNu2s7nToKpT4TwSIMUttij+mZWwqeYX2xHskuG70UDmhv0oOJ8B19Fh4jPLU7IFzt28w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Bu8eO3PvpwRKuNWPFjzbGAqfFUC07jvFi1OZdOJO3fxFAzND
	ZTQ1ISP61yM3Rdz7nEPC4OwW8BH9dE/UJyxcgdFvrWKmzJWV4vM9DWWnklShYZ+eh2p54a++AXx
	CjTE5rICfdfwkAoFL9mv1OZY0noEtGqC/QKXTb7Vx+A==
X-Gm-Gg: AZFdTZdPBOoPJnUMaWjUTfXiJnNfTXTIu0GB/OE3+RXnEszDt95HgF/PGdCyCei11wW
	QcIFW7VOu1T7vHppVbTRgeN45wYhAcxnLRRZkX1WtaYcv5wZPG3GpR4OrSJC6ltfAHqGx1/NGJ4
	Qc6gFhijjPm4Qrdhm2fzpbJ3WoWw/SPbToXz5CtxDrNguXynh5hr8lgNj+hdySHCelulL17NIjQ
	vVhbGkHRVPhBqvUKH5ObhnKR9yHfZ9b5TXPvb5rd9NfwQhyyhnY/sA5cO3m9xQGj8FKTsNUJsjy
	Mdc7RYwOPu8mqoOMnF6xUWpMWt6W26QIdKkc7NF6oq/zeHR9h0fkrTz8rlOhQ5MO15UmZQZU5wN
	Ii+x0z2l0ZMK//klvO5Hexp6gDe1A9Hw3OSp4sksNmg==
X-Received: by 2002:a05:690e:128a:b0:67d:a8d3:ec67 with SMTP id
 956f58d0204a3-68067e27549mr2478605d50.86.1797259692060; Mon, 14 Dec 2026
 06:48:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260727-sm8650-7-1-bonded-dsi-v5-0-c042266b9eeb@linaro.org>
 <20260727-sm8650-7-1-bonded-dsi-v5-4-c042266b9eeb@linaro.org>
 <jwlmzhhgpvbi47lt4biwn4razrvbf2rfi5uyyvfhjomzo7uqyh@ahf4ubqvegst>
 <CABymUCP7DMOqN9j2ZWEtDxWpZSbNWbrYzdJ57crsR03hys67mg@mail.gmail.com> <ojszylphvpite2r5hoihwcusm5xiun6rjgxsw5kdhvhh3yhq5x@s747ah6cxukd>
In-Reply-To: <ojszylphvpite2r5hoihwcusm5xiun6rjgxsw5kdhvhh3yhq5x@s747ah6cxukd>
From: Jun Nie <jun.nie@linaro.org>
Date: Mon, 14 Dec 2026 22:48:01 +0800
X-Gm-Features: Aa3M54p_W_2ibjoY-SxJ8awmpCg4AI2P4Ez7uIBW0POSLEB1ctIXFO9lx1xYEjQ
Message-ID: <CABymUCPe=+hsJWVW_suQ1KQU0M-26VdC-jPfNU+Teb3Bwv66DA@mail.gmail.com>
Subject: Re: [PATCH v5 4/6] drm/msm/dsi: Support dual panel use case with
 single CRTC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B4=
10=E6=9C=881=E6=97=A5=E5=91=A8=E5=9B=9B 08:23=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, Oct 01, 2026 at 12:10:13AM +0800, Jun Nie wrote:
> > Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=
=B9=B49=E6=9C=8830=E6=97=A5=E5=91=A8=E4=B8=89 00:20=E5=86=99=E9=81=93=EF=BC=
=9A
> > >
> > > On Mon, Jul 27, 2026 at 04:08:43PM +0800, Jun Nie wrote:
> > > > Support a hardware configuration where two independent DSI panels a=
re
> > > > driven by a single, synchronous CRTC. This configuration uses a bon=
ded
> > > > DSI link to provide a unified vblank for both displays.
> > > >
> > > > This allows application software to treat the two displays as a sin=
gle,
> > > > wide framebuffer with a synchronized refresh cycle, simplifying ren=
dering
> > > > logic for side-by-side panel arrangements.
> > > >
> > > > At the DSI host level, the frame width for each link must be that o=
f an
> > > > individual panel. The driver therefore halves the CRTC's horizontal
> > > > resolution before configuring the DSI host and any DSC encoders, en=
suring
> > > > each panel receives the correct half of the framebuffer.
> > >
> > > I guess, the flag from the previous patch should be coming from the D=
T
> > > node of the DSI host. The DSI should then get the mode from a single
> > > panel and then set the adjusted_mode for the CRTC (note sure how this
> > > will work for the compositors though).
> >
> > The original information comes from the panel. Panel driver exposes
> > the flag to dsi host. Because the panel driver hides all dual physical
> > panels stuff and exposes a single panel to DRM framework, so it exposes
> > the doubled mode to DRM framework level too. This simplifies the
> > handling of 2 physical panels in DRM level and compositors level.
>
> It simplifies the compositor, but it complicates the kernel code.
> Handling this exctra flag becomes non-obvious, sorry. Also, how does all
> of this map to any other vendor? Or to the case of non-DCS controlled
> DSI output?

Not sure what's the case of other SoC vendors. But this use case is only
a specific usage of bonded-DSI. So other SoC can support this case in
theory as long as bonded-DSI is supported. For non-DSC case, there is
just no extra DSC configuration. As the data is sent out by left/right tile=
,
wrapped in DSI packet. The VSYNC/HSYNC singal is sent on every
DSI port, no matter it is single panel with dual-DSI port, or dual panel
case.
>
> > >
> > >
> > > Also please note that the are other possible configurations. For
> > > example, for some time I've had a setup using two Raspberry panels
> > > attached to two DSI hosts for exactly the same purpose (please check,=
 I
> > > think Neil might still have it, or maybe somebody else from the team)=
.
> > > Each channel is an I2C-controlled DSI-to-DPI bridge + a DPI panel. I
> > > understand that it's not your target, but it's something to keep in
> > > mind. I'd say, the bare minimum would be to resolve a second bridge (=
be
> > > it a full bridge or a panel bridge), possibly create a second bridge
> > > chain (remember, bridges don't support branching, so you are a bit on
> > > your own here) and at least manually call the callbacks. This would
> > > ensure that the second panel (or a second bridge) is properly control=
led
> > > (and thus would get rid of the second reset GPIO from your patches).
> >
> > I asked Neil but he has no idea on this. Per your description, you have=
 2
> > DRM connectors/bridges for 2 physical panels. I guess you have topology=
:
> > 1 CRTC + 2*(encoder / connector / bridge). The handling of 2 physical
> > panels falls into DRM level, not inside panel driver as this patch set.
> > This 2 methodology does not conflict in theory. Do you see and conflict=
 in
> > implementation?
>
> Frankly, I don't think that the fake-double-panel sould land. The device
> has two actual panels, tiled into L+R. So, exporting that information
> would sounds like a better choice (I might be wrong here, though).
> It feels like your patchset is trying to cover a single usecase, which
> is understandable, but it's not a typical way we work (or accept
> patches).
>
> I *think* that the fact that having two panels should be visible.
>
> BUT, there is a more important part. From the userspace point of view,
> you have a stereo monitor, supporting the 3D SBS full mode (and
> hopefully a single non-3D mode).
>
> The compositors need to set DRM_CLIENT_CAP_STEREO_3D, then it will see
> the 3D mode, etc. All other compositors will see a non-3D mode,
> outputting the same image to both eyes.

I am confused about this. Having two panels visible to user space, do you
mean we just exposing the 3D capability of a single panel or just expose
2 panels? DRM_CLIENT_CAP_STEREO_3D is the flag to notify monitor
to display content with 3D mode, not for 2 panels use case.

If exposing 2 panels to user space, we need 2 DSI encoders. While only clon=
e
mode is supported with single CRTC. So we have to use 2 CRTC pipeline
for the 2 panels, which is complicated for composer. And not sure the 2
pipelines can be aligned in vsync timing, sharing DSI0 clock to DSI1 is
enough?

Wrapping 2 panels under a single panel device, and exposing 3D capability
looks more promising. It is a very specific case for bonded-DSI, but
VR/XR is ubiquitous and can be matched to this bonded-DSI use case perfectl=
y.

>
> > >
> > > > The pic_width is used to calculated DSC parameter for DPU DSC contr=
oller
> > > >  together with panel's parameter. While panel driver that support d=
ual
> > > > panel shall provide slice_width parameter of single panel. This pat=
ch
> > > > only impact DSC configuration, so crtc is not aware of it and not i=
mpacted
> > > > by it.
> > > >
> > > > While the DSI panel driver should manage two panels togehter.
> > > > 1. During probe, the driver finds the sibling dsi host via device t=
ree
> > > > phandle and register the 2nd panel to get another mipi_dsi_device.
> > > > 2. Set dual_panel flag on both mipi_dsi_device.
> > > > 3. Prepare DSC data per requirement from single panel.
> > > > 4. All DSI commands should be send on every DSI link.
> > >
> > > broadcasting of DSI commands is controlled by the DT flag.
> >
> > Do you mean the property, qcom,sync-dual-dsi? It is QCOM specific
> > feature to send DSI commands twice in host driver. It can be done
> > in panel side as well. The bonus to do in panel side is that the
> > panel driver is more generic and can work with other SoC in theory.
> > And the DSI commands can be handled together with regulators
> > etc for 2 physical panels in a centric way. The panel driver is
> > more self-contained, minimizing dependency on the dsi host.
>
> And then the panel driver becomes specific to the L+R configuration.
>
> >
> > >
> > > > 5. Handle power supply for 2 panels in one shot, the same is true t=
o
> > > >    brightness.
> > > > 6. From the CRTC's perspective, the two panels appear as one wide d=
isplay.
> > > >    The driver exposes a DRM mode where the horizontal timings (hdis=
play,
> > > >    hsync_start, etc.) are doubled, while the vertical timings remai=
n those
> > > >    of a single panel. Because 2 panels are expected to be mounted i=
n
> > > >    left/right position.
> > > >
>
> --
> With best wishes
> Dmitry
