Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008941;
	b=1QfQow2+LTXCmChkFcfxh3asr4V16eS15s51/BaY+Dy3KMI+TMCUgSL3IwMi0ZoVNlty
	 Uj3djB2eMyFlEq8Xijpr58FbXN8m9madfYq7NI5Y6WI/rmTQg8943GxsunS8F1I16AgAL
	 C5MGK3qJ9Xyj9uHyYIgyzoycZFcEXSgTcTPThySEABhIiyaBYNhgHRaUsmuuoyRYNh8SA
	 SCugkriXPeVI68rcTS8IeCOnYAznhAbOkrgYw00JhyyD9+5rYOVUmq5giZ+zsMRXrTumB
	 peZlsWzbRjq3402idjl9Km+qX8AG07cyXSNgb3nYM6LAcXOtnc161IohW9u6tv3yRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
	b=3wIYMF3aU3zGFJjF4b0EIRSJsgeZiN7CPx9I6rJDgP6jO/PbEcpfnz1la3JF9642R4uQ
	 tU3gedyN8bVuiCwRldhMIKMTJd9SrzN8W1dpHGcwjyWU53MoPD5vAQKsumJ67nxpKQFzh
	 qnz/QKk92sAMeVWHf5EPb2rxsoKisBUc8kUVw6wtVqH7lHl5/S4K9fRvv6nDmk6pyf9ZC
	 ndASRtKQrkGKaK5K1zZBIYc+Cfm/Yx1/rqO7sjTTphaUQCM02+P3S9bAEsznSEB1n3rw8
	 mnfnkVAUfWgGR76gCCIllfJAg1C5m5tSBiaadeBSyxWU+dxO1TOxEgA1a1ZYC117v8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZkljPV+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE34606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZkljPV+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8643665e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008939; x=1797613739; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
        b=VZkljPV+zAxxa2oiG3qDbSQUD9cVvXjf0brTOiM2NFnybjqocRIBn0+S8A3B0YHAMB
         T0L8c9duN9iqG0lcNBmZ2phIVthyQcOKIQIAbk5ApywjFhY92lcmsrxhe9+W2xX9zTWR
         V7fCP8LZK62yipbdHyFsZ7ZvAaEufc+ufZfZLR2XeQdnXP/suiyMF4NnhQ6zKrPUuG45
         isDXdzWtrlFlXGFJjFVmKFFjeBlK9E54LU5cRnrJNqeOtXuXYWgn5Mi2mQl6oj7kPEDe
         2F+ziZqd9bvmoabHqUHoQTZdz+K7SWfqmVIJouvMfOHco4gPirRWSwS/07SqFqrXv5ox
         DnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008939; x=1797613739;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
        b=cNneL6D+QFIy94w5gGjkNDJw2J52y8pqUM7i6zORD2lK17AC/I5/QlzJLZm1MmkUK1
         yLf80q4T5kRWb+5yunz4Ea0fHjzwK2BAUCZfEAwV8HfS8o1B6NTe+ldcvT06VHQE66O1
         zlJ1KwhTCc3LHQvZ2tQ8HSr4PKRxylvm/8r0cvte73lts92yUvYvU4oiSrDGKq1EGeTv
         AhB443oDRg/E9AB9w/Lterg/hofKp3wIG3+NZnsg5wknR/y0mDtsnNL8IPDTq6cV6EEt
         Ly1FI0J/qjY0M5rrGRvx0HoAWykDNiQ0UMyep1W3kGYdPOSix7sS3JxbWOnYRdndLxhi
         uWWg==
X-Forwarded-Encrypted: i=1; AL+hErF7pUJ0UwYP9bNie4M8PFBHKtAbERlLmM6UNJlfyp5TjWQNtZV8H5zU07iy8XW9ZivMDbzeRPRdhBKSg3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vm8QV5FaNAIO72M1b86jfAaWMoWj/4JkGboDk9fon2a0NKKBQ
	NvaaVtbCq+Gio03drN0xCzXV7fpRf5ML7h1I4SkSu4C9knmze6gpFSr4
X-Gm-Gg: AZFdTZedbCjpsGguNx+6HLNuR0ejlbCm6zA+cFvIg7SK+UeJ3Q9iymRyLBwgk/CJLKk
	jTAcUE21Sljj6wb9a/0o0qJoJ4wQFL9FYPgWhtBHFU2GO9iaY11i8iud0GYIbgEHrKDhmIRhXZ+
	H17t3SJ3vekcXTyFHLXbh6cPItckO0D6PfzSS18wXers/5tU28Qy84d6ngy7gQCj7bvMR2GMh3g
	ciwrpZ813eXFSkpKCDl9cj8eaCcwL17w4wXMqv/QLPHXc5L+ui63pNt2QTwZMiqYFtRjN6NzOo3
	Pgg9lCo6VCLksUPt5mztbbyVJZbSA7GrWta9Y1I1W1/3oNNzFxwprlechlyw79gXJR5PGENh1n8
	nxqljUWVcasT+D5HxTj2bz5xJoqUpRhJtroc4alhvb5S2YZnhA7+XEq7aQvXNGlrtV4V0DT5lQ9
	HNj1rwwmLWm00fr1XYNTZ2EiaV2mtyqiPZt2CrR2tUDtEpdHMfLQ8cjNhQazp1qdouLNXym9x28
	i7/dnzRPuA+RiueCRR2kUxzqeJgnhv2aChfhCjqSj/r0/oouhbdWzqoQkbdhKB8JYOfi/uklEqe
	IDha+dH+rS8WnlMXFwWkism0j7n4bntCfe4iJza7L4tb5Xevp5LjQ4sCxydDQivql8HCv4uKrBR
	C6EMFzMmwp84KmT1GNOVCP9UclQ3qIOgq23zidjXY80lr+GWTcBSLOozUys3h3nC0rNEoxmFvQb
	njWyYCmhkTO+lRg1qcR+QUyW2YpBOCdGNauxaIRGYMPAW/7XIbq+zlIiEWeARI1/kxdti7G54oL
	3qDoxDw9YyyuJLfWf1LYWk0yD3RJFCQV9/dEuNj8e6ZWInMRD10J/zhNEMl2DHiGQ==
X-Received: by 2002:a05:600c:a4a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc318b3bd6mr1377025e9.3.1797008939174;
        Fri, 11 Dec 2026 09:08:59 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm61076475e9.0.2026.12.11.09.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:08:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yang Siyuan <hsyysy@163.com>
Subject:
 Re: [PATCH RESEND v2 2/2] drm/sun4i: backend: report coverage blending for
 alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:57 +0100
Message-ID: <6_kpeE71Q5WpEQ7eDUkLTQ@gmail.com>
In-Reply-To: <20261210132216.1032735-3-hsyysy@163.com>
References:
 <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-3-hsyysy@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:16 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> The DE1 backend planes expose ARGB8888, ARGB4444 and ARGB1555, but the
> driver does not create a blend mode property for them, so the new
> validate_blend_mode_for_alpha_formats() also warns on A10, A20, A31 and
> A33:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:31:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The backend blends a layer onto the pipe below with the layer's own alpha
> channel and has no premultiply control, which is the DRM "coverage"
> equation.  Advertise DRM_MODE_BLEND_COVERAGE for these planes as well.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index d65587d..0e6e0d1 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -228,6 +228,13 @@ static struct sun4i_layer *sun4i_layer_init_one(stru=
ct drm_device *drm,
>  	drm_plane_create_zpos_property(&layer->plane, layer->id,
>  				       0, SUN4I_BACKEND_NUM_LAYERS - 1);
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	return layer;
>  }
> =20
>=20




