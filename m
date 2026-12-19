Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654630;
	b=o+ntluWMiQtGr3oFaGZ/ayB5HbvAHY7JhcI0aq0KV5dAFVu6ri+up4EDQUSGgu46kFSW
	 g+SkZzhMfh3WyIcjiSKbpzpEyt2K1bx74sIV8m3ZsGvi2c4XB7uGN/uJJWRkreY5E+fwC
	 g2faHwfES34Jw3Q9CX4UPaz+mK7ep4LnV4c3daiOZRdol2MG0sU1ji8ePxe6vpjX2Gesj
	 FsJMLB2UhvWfYJcQdBrp8PNmPs9XqAck1RFl7zJFEh5jC2Rkqyyo/5R2ZuxBpgxrrEPBm
	 Uv95ec0u7Oc+c6NAgZ4/CMKrkHIT4egjBfhPCKIGcIj/tRmILWimJQAWHo95jjdiGuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
	b=D4dVrPoAfZXIUzCJXvtJBDBuXIw89uXVssFebb1seLKztk7Wihk4+VgdNxtyrTnZ68TT
	 EJgUMgTqP5sYGgq2g1apF0Je5KbPS+lPh/KqzvCx9GT3Me+I5NMKfJa7cULk55pfpFnF7
	 X5HMguYCeYLBtfZ3jiG3g4NMnY4Llbubwdn1/v5eRth6iNNKD96TiF555xcFoLn3A1z9w
	 rgYeW9Up+VEZ24wHE2NEvCieVNMZ1ikNyLVl4XWXUOZV5mr7LxKu+H5/21fpOMjRKimYf
	 Uqnruh/DJSuUwIrnHCTMg8KtT9WlhDoxPLWsNA5tFwhokGvRF4wUIIiqTFyPyrtTrUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZqLq6sn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B66606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZqLq6sn
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b049886bb1so20608241fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:30:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654628; cv=none;
        d=google.com; s=arc-20260327;
        b=Sn++Yvl2hJfnn7ekJLO2r7F/eEkehSpwzeNT9OFcm//KUHW+zJwg7ec2qcGOslrQR4
         UXQtwIbCSd7YbVdBiM/eDjc3h25DlqDuKOYYFmQzg9t1peV/N8Y+PwfiNVtsRxTBv1Dr
         OmYV8KDFzRU9YZqJaVvO195kjlV9hiJ5kUBfc1rtybEZjttmOz1/vlXSB5+rALBNyaKM
         MZ30oh+r2ieskjZynyLtw8euUYuRkxcj57UfnkFQfUWw5rUKKA3juxajrx4nGx8PRRZs
         7RrRJ2GtpMnP//3W4e8/d60zztuukIXlgDF7bJJP+GxhXmLIYNssnMpHXIWSiMHzjhKU
         cfdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
        fh=70iZj4pQ3XPx4U43MKouorvBTYFuTj2GlYn+J6Suy5I=;
        b=UPAz74P+L/vagbxkQyQDgDpCYz8Uo18JjiGq26GvdOAhVS1RLnNK4NhOC6H075E8xx
         222fJRBmC9kDAAV9P+PWiGfcB3Sy9sHwiPtXWUMzTZiqxaAHMHGBLWMK3ksOoDO4K4XO
         KDN/GerWi5j6jv1yt0xywaZjbw5YGt8tOcGmVU3K8vgh8RrI9WPcHBFVX6lgZRGm14HZ
         lyk2xqU2uy3ESjQcAmbSyN6ouiU+g8Uc8dynhVn5dhTPD7n1Iw/4GcOr47TT+7ANWrP/
         Fei7zDOyz+OtVxBAo6UL495yaT4gixK6gJtdelHzTGYsru4ZCcV+eoTtm0OEig40+PDS
         h9Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654628; x=1798259428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
        b=OZqLq6snTsz6HJ/NlSdJVfnlol1BtWh7hyuwh0pj3iTjLqyi9kUQmo2gq6k0AIp814
         l3rulVav0+/V1l2zNNotvRiINjSi+7jFlF0sJT0FLKa9xknQTSzh2fDc0xO/58fIHt6x
         6RNjEJHziZJ3wuEqnoW3jdvNGAqJxYc6KyRrt8beZ/sZm4HAvYMyqIt+uM8Zwg1VcA4c
         mxooYQFeadCsRKLIbemO7Ts9zJIMhH8ARGmYCAZsizgKLr2VP0cSoNxisyEoyEowMTaO
         6IKAmtF/YQ6+yhOjRx80l9qf4ovbLNNlmgm8WOl69qBlUlDLNsZxWY9hEjqTuB4OFPi6
         vtPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654628; x=1798259428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
        b=S0bA5OW2pZUu7pPaGp+PhSmzdlFLqz1wQfofvGaQamK19cOb2v65mVcVIOigXB8ScW
         fTeXbOZ70KsX26X9HamrUhBob4WeIEXfjjkzadpCBsqLrQqUyX+n/QyloiYqJbJuE2NB
         ToI50AzZsz2lX+4DFTcPBc6dwBBSWHd8cTiQnl3UBkdy8aYPP5WiWVdkIY1/LzBx7kTu
         dki9kazQ7fo3gsQobtBRdOWZfWPbYTfv3oKET/wbZfSprtEf0QGWM+aQpPdDrqmNiQOa
         f+JZtUbOAEKp/Uo4CgNLVJUY7aqzxoqzruOVzghIbvZYz94UxmcDSbTjqUKkkwmPUkFn
         9JpA==
X-Forwarded-Encrypted: i=1; AL+hErGCUA6WzV6DD79oECfvtzIhK6cCMl1eHBEpFZ2lMT3WvcWjwWDLsnAOLd066KCUr/YQISyMVtFIVjJxV3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdY0ADSfXQrvjtj1sq3DAoGVW/zSKU1//qotrMSVqFDamlF70I
	jgigoUgXbKDpNWpi+6ZOqRBB3iVsK0unh9QkM4rMbrGi6qEf78k+7M5W8SeW9oJIq3zIYBi2p5Q
	MFgYskywttYa+h0/a2t7n4Kw2nFarZ5Q=
X-Gm-Gg: AZFdTZcIpiLRB4IEbm8B8a3gwH3Hq+3EZZhS8cLAQOVWM97zH2eGpRW5mbqzGmHPSyo
	C6/TuWxlOvT5CrBzngSA+CIIy0oBLU9BGGNKdMWwhNkaIo9R0XWgIZvVyiQOJJh+h/utkg5SY6a
	w5oDrqnL8ZWMcc7c4R/0y/ap1HAGXPHoiTbpAqjhsar8yxc8LG5H84CwM0IZSm6g1zsnoNTPy7b
	ALHzQHhZ3mw4MZUjKW7hBFLaKvOdV1v2slQss82hS15YDgopuluVXu7CiaPTSjHqtYW6itbjcQR
	Gtut2b97Y4xmtNpmnEDgF1/nV41G+ycVEUOY9tmrgZLUJBt+oCJ84xdowSmZkegMNAjqa/o2UOV
	RihjbEWQa4DG3vNae6+pP6weCmTAPEvG4hFUzWcaj2fDjkuh0xnhCxH1Z6T6Meehbg8AtEBi9ZM
	uoM08ZIw/EEVctu0+ntQ==
X-Received: by 2002:a2e:a813:0:b0:3b0:2810:8c45 with SMTP id
 38308e7fff4ca-3be7cf8d763mr816981fa.10.1797654628253; Fri, 18 Dec 2026
 20:30:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-3-holofermes@gmail.com> <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
From: Fabio Piparo <holofermes@gmail.com>
Date: Fri, 18 Dec 2026 23:30:01 -0500
X-Gm-Features: Aa3M54rziLyb3RPbYr0Ak6zQiW6-KV-pFkpIZ1b5Ao30h2HSyYkgkvraiiLv-eM
Message-ID: <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/ssd130x: Add SSD1322_FAMILY and move the SSD1322
 to it
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Amit Barzilai <amit.barzilai22@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Javier,

Thanks for the detailed review, much appreciated.

On Fri, Nov 13, 2026 at 7:22 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
> Instead, what about adding an .init and .set_contrast function pointers
> to struct ssd130x_deviceinfo ? That way, you could for example use the
> same ssd132x_encoder_atomic_enable() and just lookup the deviceinfo's
> .init, instead of unconditionally call to the ssd132x_init() helper.
>
> The same comment applies for the rest of your logic, I really think that
> you could make extend the other ssd132x helpers to accommodate for the
> SSD1322 differences.
>
> For example, having a device_info .nibble_hi_first, .segment_width and
> .needs_write_ram fields for ssd132x_update_rect(), etc.
>
> I believe doing it this way would make the driver more organized. But
> maybe I'm missing subtleties, so I want to know your thoughts on this.

This approach makes sense, and I'll rework v2 along those lines.

My understanding is that on SSD1325 and SSD1327, one column address is
2 pixels and 1 byte. However on SSD1322, one column address is 4 pixels
and 2 bytes, while each byte still holds 2 pixels. My direction would be
to use segment_width for column addressing and alignment, while buffer
sizing, pitch, and the packing loop need to stay at 2 pixels per byte.
But, since v2 touches the shared ssd132x path and the init and contrast
dispatch for existing variants, I'll only be able to test it on SSD1322
hardware here and not on SSD1325 or SSD1327.

Finally, before I re-spin: Mario's connector luminance v12 rewrites
the same contrast and backlight dispatch as the .set_contrast prep
patch. Should I base v2 on current drm-misc-next ahead of it, or wait
for his series to land first? I'm not sure what's the proper etiquette.

Thanks,
Fabio/
