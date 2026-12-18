Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618602;
	b=LD90zTNPT/uzj6YsV2xsym9CoUMjpXtyZEtNeTLTDykr3oQemOGMQi8u6dwWKHQRXcJO
	 ftE4tkKZc/vCHeX4T0h2A5khUOPbwPNmIijh9a5WpMta6XtKD/XiCLlurzxgZe5YQflOB
	 PH5ZmS+77qRjqBYz/C208xJbI9mKp8e0ABd9PGoLA2OLCtyZwPGr71AqdqHxj6LC8vtWn
	 4wiqg+QbmKSBf34HLY51Nm5XJ4/n2tdXnc+4R9neL5RYW1C4JbP6+gzkNdOoeOWQGRsHw
	 Xt95Q6OtxatEPHf/iEENzZ7VOy0E0VeIQJ9FNlh5o8loUITAI+sEKbjqs1f+KU/XHDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=HY/JPS5ceVxiA9n/6awHZDbsrNdvYGE01l+lW0GpO64=;
	b=iE67Pdaz7RO4AjRGmv2U+hXvzWFxY/PjTKAB0rL8hUIUn+L00l2g24uJVrWxd1xxsYCc
	 KO2haPGtflgM9umLToXHl0GSUTbbhlxfoPgPeweyWSy6UxnphdqWGxn3YrecYRnzM45qs
	 GcDkF12ZEpqI7YQIQh7E345rYjyJPR3mzD6W1lglp1uIPJUlXDR2wQNLjL/mjhG8MsRaV
	 MeBBehKDNAYyGceF+I52YVEyvY6Q4bn0RduRuTOIzRHhzDBqX7nQ4DQz484FzJB25anxh
	 1EazoCIYUP8DyXcKGrT6msYMSPoN/bsH7ZfBRd5UicNuXXH8ZGcAhnAZ2Vo2G8paZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WucQusl4;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31D8606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31D8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WucQusl4
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1c00498b961so867333c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618601; x=1798223401; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HY/JPS5ceVxiA9n/6awHZDbsrNdvYGE01l+lW0GpO64=;
        b=WucQusl4HlU9Tc+C1cSscHTBT5uyJGAbfdA4q/3MF7VUEeC/vxmtLJwNEMaMYqZ3xs
         9JhscWIJOngxgKFayNETno585y4whGK4e/lFBIolC0iVZVVPnQflpPuaruhbrU97d4tf
         CN36/0IJgjSQw0Qox+Fom+dVNbdVP2y/p2p306ZF7Ai5IYw4lhHU/VOgBEnsfL3CPolR
         SM60Tt/rgXiw3XdNfjmmAr5EaOKk23X9mfs/ppFqqjr2oL7gjQ5DM7js6/l4bOfOAbmJ
         lsQzrBlqx+hnnytslL9Dby71tLOUwXOkigyza/wP1NNfUjXgBUNzbDB+bOlenLrKZKvG
         o7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618601; x=1798223401;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HY/JPS5ceVxiA9n/6awHZDbsrNdvYGE01l+lW0GpO64=;
        b=jA7Vsc+zz1OlAgC/0VFJjUdjK0bLKgCG9aFyCP3JJqNH2pTCe7YbYte38PQEfO+/VJ
         PhWKpbemEPZBw2u9ughupcphGdGoxvC/93bzyLxZ942XE7RLL79qEtNjqnWTi2u5I+nV
         HeR9t1x8U1kuCpXF8sLc2bIySnhqWnLmsB7spCUMu8OM7D140DMHnSJ7vQWD+UklRMKd
         AHihSpEnI2c+kv42CxGDcyxl4sgcVF6W5KLiSH8dCGEiWXerTHPfWJdw3OmLrDjT4EE2
         KZmLkeHM8thiv/+g7CMANh18srtu8ceYS6Ew46ksMziB6+gMsT0j/i4aoBwmNOoa0wcz
         xO0w==
X-Forwarded-Encrypted: i=1; AL+hErHKAyks4x0wHVEFVp7+tcqlEhavkYns0iXZNfZCjd4kMV51LQPQim3xCSlPypChAyvBF+f2qs8xTnKaZ/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uExK1Z3aYnhdNtXmGtX5JdKObbeko0WqWgLh8i2frWhFFm1o1xD
	Iz29g53kCyx13QBrIMFVk0IPvnZ23Mso/C2fRyp6RQeYWsN9KaiyuXM=
X-Gm-Gg: AZFdTZeAgEfkU53oovskPph/KYWU0nEDzCaAG4Dj+zd6RaSKAv7OpehBgS3BV1Uwn4l
	HxudpdzEStg5me4pSRfgaffYxkQJUltNaqzVO+6Z2EbvICrdHJvbHNbAbwA+WnsbExz8Ki+CfiJ
	3QgkrvdYEmliU1EQv4lmBFj/t4LjChISz3WgYMBrW2MWmxXsvi+CKciQuR2gvbnNOKVLvtA6CSa
	LODiDr6XDNPwMS6x1e/N6aTw3XJJ8VDVhUz1lcQP6tb8J9wqp0cR+vFtNZTF3+KU4fBZZUkvJSu
	vT+GUq6Z9czoGgjPvjC0SBjHCoaDMf47bIMdct3/QYwPYbHFsE0FzsvzVxyR0JCj1ogngwov4he
	L+u9b14THMNSV5vy0eqfgCNEbpoamcSF18XEAwpLOfIRbSjyeny8SqsMWZAGHfz26bqUIxr4wo+
	H06SYm9UTSeibNd0pLnuIz0pxUMRkynbhXiIMOo/mSjIeo38t3Cj107PkXp3U9rOUNdfqX7LKEI
	X1K0Ta2mHrnIVodNIdjR88aUECzi5sPWPLKcqmziY6Qdo4pKs950kszmvJ6CxHH0bABUum8clWV
	XLH+YZTKoyOY6LWikXJnxsOr/bPOuwvOV7Fmb42bikgZbByolhe8bsNObZR6Ejg1Rv4rC7cnce/
	a3fVooXz60Eqkd/xrLpKDaESxxOdPDcAKigoEceNFFeynw4J3sh1uV8c0c2Jl5En+m5Y=
X-Received: by 2002:a05:701a:6991:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1bc0c203f03mr6159859c88.32.1797618600979;
        Fri, 18 Dec 2026 10:30:00 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm27426654c88.6.2026.12.18.10.29.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 10:30:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 15:29:55 -0300
Message-Id: <DNO2LY6LKBKQ.YRQPPQZRNXX3@gmail.com>
Cc: "Brigham Campbell" <me@brighamcampbell.com>, "Christophe JAILLET"
 <christophe.jaillet@wanadoo.fr>, "Jori Koolstra" <jkoolstra@xs4all.nl>,
 "Shuah Khan" <skhan@linuxfoundation.org>, <devicetree@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 2/2] drm/ch1115: add support for Chipwealth CH1115
 OLED controller
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: "Javier Martinez Canillas" <javierm@redhat.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.20.0
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
 <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com> <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>

Hello Javier,

Thank you very much for the review!

On Thu Dec 17, 2026 at 8:04 AM -03, Javier Martinez Canillas wrote:
>> +static void ch1115_prepare_buffer(struct ch1115_device *ch1115,
>> +				  const struct iosys_map *vmap,
>> +				  struct drm_framebuffer *fb,
>> +				  struct drm_rect *rect,
>> +				  struct drm_format_conv_state *fmtcnv_state)
>> +{
>> +	unsigned int dst_pitch;
>> +	struct iosys_map dst;
>> +
>> +	dst_pitch =3D DIV_ROUND_UP(ch1115->width, 8);
>
> I think this needs to be after you calculate the rect? And then do

I think `ch1115->width` is the correct pitch. What is set as `dst` here
is `ch1115->hwbuf` whose size is the same as the panel size.

>
>         dst_pitch =3D DIV_ROUND_UP(drm_rect_width(rect), 8);
>> +
>> +	rect->y1 =3D round_down(rect->y1, CH1115_PAGE_HEIGHT);
>> +	rect->y2 =3D min_t(unsigned int, round_up(rect->y2, CH1115_PAGE_HEIGHT=
), ch1115->height);
>> +
>> +	rect->x1 =3D (rect->x1 / 8) * 8;
>> +	rect->x2 =3D min_t(unsigned int, DIV_ROUND_UP(rect->x2, 8) * 8, ch1115=
->width);
>> +
>> +	iosys_map_set_vaddr(&dst, ch1115->hwbuf + rect->y1 * dst_pitch + rect-=
>x1 / 8);

Here when I set the starting address in the iosys_map,=20
`rect->y1 * dst_pitch` sets the row and `rect->x1 / 8` sets the column.
When a new scanline needs to be processed, adding dst_pitch would move
the processing one row forward in hwbuf.

In the first version of the patch I used the rect width as the pitch and
it worked only when the whole screen had to be refreshed, I noticed it
using the panel directly as a TTY (characters would not show up until a
new line was produced, also the cursor did not blink, I thought it was
normal given the size of the screen). In the first version I tested the
panel using ssh and modetest and I did not notice it.

>> +	drm_fb_xrgb8888_to_mono(&dst, &dst_pitch, vmap, fb, rect, fmtcnv_state=
);
>> +}
>> +

>> +static int ch1115_mode_config_init(struct ch1115_device *ch1115)
>> +{
>> +	struct drm_device *dev =3D &ch1115->dev;
>> +	int ret;
>> +
>> +	ret =3D drmm_mode_config_init(dev);
>> +	if (ret)
>> +		return ret;
>> +
>
> Since you are using shawod-plane helpers (DRM_GEM_SHADOW_PLANE_FUNCS), I
> think you need to allow the max width/height to be bigger. Otherwise the
> framebuffer can't be bigger than the panel size. I suspect things like
> console scrolling with fbcon to not work in this case.
>
> So you need something like the following:
>
>         dev->mode_config.max_width =3D max_t(unsigned long, ch1115->width=
, DRM_SHADOW_PLANE_MAX_WIDTH);
>         dev->mode_config.max_height =3D max_t(unsigned long, ch1115->heig=
ht, DRM_SHADOW_PLANE_MAX_HEIGHT);

I reduced the size to the actual size of the screen in v4 because of
this Sashiko review [1]:

"Could this calculation result in an out-of-bounds heap memory access?
The damage rectangles returned by drm_atomic_helper_damage_iter_next are
in plane source coordinates. If a user sets a non-zero plane source
offset or a framebuffer larger than the panel, rect->x1 and rect->y1 can
exceed the panel dimensions, causing the absolute offsets to point
outside the hwbuf allocation. These coordinates should be translated to
the plane's destination coordinates first."

Although I did not use the sizes you suggested, they were the max width
and height this kind of panels accept.  I did it to simplify things.
Testing the device using the console, scrolls with no problem, but if it
is common to allow max width/height to be bigger when using shadow
planes I'll change it. This will also require solving the damage rect
translation to panel coordinates, my idea is to develop that and check
if the damage area intersects with the panel coordinates (as the ssd130x
driver does) to update the panel.

I'll send a v8 with all your suggestions applied (I won't add the
'Reviewed-by' tag because this point requires a little bit more work).

Thank you!
Nicol=C3=A1s

[1] https://sashiko.dev/#/patchset/cover.1787321297.git.nico.antinori.7%40g=
mail.com
