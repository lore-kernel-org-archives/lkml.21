Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178365;
	b=Ksy8PBa4R1nq4tCrMs0CdlUOcsWLGVlsCZ/GwNKqw+fHYWKpJsLk/EcROF3t5JBX2M89
	 QuqmhOqYQEoP3MUppkZk4MUrhjaC66HcHt8SgWpZPhd6Nom82oJoTSw6OPa5DFxY8KpsK
	 WZPONC8yL0yfV02EFD03+EUpn/73jEpttwLHSoOMirxX1khS7IdopJN96UX4VUs9OUsJy
	 t5/g65g+E/AEp7a+Dc76O2a51R+4o7stKv7ekeRMRfUZgUVnkBTr0fV+eEq6FN4FRlQdC
	 fmU5n0iiuWK0TiNVuv4eJnM0ceuCRahPfTEHJE07t0YheuVOgaFp12V3lDhcZ75NEqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
	b=dTinTFxafoLTaLY/Zy4qfEu4Y3otNsy4FMEMGivjhPz5Nlp9OcdZrUvBYzEk4+h6bB6r
	 SIF4R/9JlbjYuNKGNtu/90ocdHkRmZ+Poo7rmDv2Cg4rNBlZvd77HbhJV9GJi14PQyQB/
	 /23gX1q4FVBPl7bhtZ6uf9UTQtotlz+vX7/+QSj2Dz4avRskklNhh8in5F9f5NLvS8Y3t
	 W1OwbdHOBJKd74DS7LlGLMuXE8HgHdKvxRJCRmoD8OccWBu2WXeEN9XBf8w/6ts/yfSa6
	 Ie4h/TzVB9AGufTrrCFIzKw+yEXaSIK9XVi24OgHfaqUF7nZTX2cejc4iio5D1ups0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DA4606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55fc7e8596fso4510461cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178363; cv=none;
        d=google.com; s=arc-20260327;
        b=mBlOUKWSjza0f+7aXNzBQ5moM2xf9ehZGaOv7n0wnI14FbDEJ5gbyjKhSOp9VlHf4o
         5/TXacCcf9dhTB/PgdZwDQWfKk4yVUOn0kDUSova6PHty1p2pHuLTM8qo7pkcOgbnLZJ
         ne2f3hbkuTw4QX86Llz6E7ySLHVeTP0vthMeoXT71JU679FcRujN9oeqmQwCKXj3dYNr
         kqyg99WzfvNLbFcnHUpu9LtNbwSv363G1OFwXqQPC7wEoFYgAvPy+jkUDodaC/10eVkc
         0msTfOQ5s9PnqCMTPnqL0A1/eaaZcah1E24LlQtdKin9RENtVc8lpiu77HsNGoVUAL5r
         EX4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        fh=QIEoi4UAq1CskH5hr2uBEt7Hr/hZt/WXEbegVdmy0RY=;
        b=s/utQpg69T8/ioWJ/rHXPtCajixZqxzkr6X36uE+97eMpLb56uYZJTd0gSE/7mF8Tx
         IinTTNRnYqjSrer4Q2EhkSGgI4r5KH6ruikIqQTy/G/kNWrEAMoEivupxkn/vf8MXbWj
         u+f4qKk8ILZCYHKB2S9vHUF0F64gUIZYYYH5c1NukfS3Dvty33edJxWRQIGKGNgSW6Ke
         0prjZ84ZsnrOo7yLgJsHrjFOGNlDndtUvprk0UaBIqv75T+o0cQqMZlfxMhtq2QAnKqz
         sBdcE0lBNe5Y3nufl7QhfQm/1Wfxny4GWebOLt09Am4dMVIctJXGnVxR06fyqDqhRx0F
         PWWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178363; x=1797783163; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=byp6jcQxQsJkRKTadYiUzudhUmWVkN45lTLBJomguhhTQjOWPbQhWwxQ9U5gLyHT4U
         bmThLuIQxzSSX1/BFbyhk7PYN2Uh1BQKrGjCBR2rZOR9RYs6AGwPTQsCjpj6Hzu1rYWF
         oEDfxsbjP+z91Wg5zfR6ZTyN20ESYbfis1apls5AjLEjNCHIplS2/pbAAML/4RHQamaP
         /FxP049JCXusTWQukFifJltSHO0sEpwFRpKccL6jjR3aAPd4NHtgwQt131PKSE2fxUQu
         mu1ROS03JojSl9QiQc+x3rRdFknuoA8GXY+cAriNA/n8t9xxYJ4fpzQqKuq7TsAvTyua
         nKMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178363; x=1797783163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=nK+7FeVGsY1VljHXC3yEJyk6nId58tYiYV2yvykuB47arBfhIvyHyLOlpp84iB9nmv
         NXiODQv3asKbRvGeTjycMGTahTZFdu3TBw9/vGr67Ofr7j3tDNvDHe4+/tRz8h7A0rbY
         BFJJNoyvM75L5MD3ofKSIIQugVsLnoiBE7Kg6QWNC9s0wu1cVTghh2hRx6+ydmOB1AwU
         vSzJZbSR+h575gMHFOVMLTZRUbhd8K3hnLy5sIEv7NALKmhEXUOaNTVbAcjx7aLinOAP
         BRxovGeK0h8ZxQyuRoJ0OHwIk/cnnBXMauKXSdTSl0Y8oXf/zSzG1kwLJQHyOBFqNeGl
         2Y1A==
X-Forwarded-Encrypted: i=1; AL+hErHYxdgbJjHqas+aKxccwt8p18zZZh+Zx6t6eG018sAvNj+QVhOZGjlYgOV/q1NIG3APFyGtZbw2YAxXbb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/FwoTbjDeRgpZECm33LxQAtVayy+KOMPbarh7JjWgmXn0LVO8
	Ol/4N+D6e0LZOxAkU11KpLdwj9UM/9i2reJYWvorL8yysrSf21swADcyyDe0sZR1C1MrLMfarxz
	QW8dwO+HNduM3qOYDqaw+sE6853hbbUg=
X-Gm-Gg: AZFdTZeOFGaPpQW4Q2qEd1CctPBui8yLV9N0cqFqo9w1zpjiYVBCAey+EQQFmK0QyXt
	u85k2d1RcTQKNZv2QaEKPbTkE/VEXrL3pl7r4e74o5v/sJPLz9mtbFzRxvxTNzN/ILHUB3bmhHP
	iWedf594n6OjSHtGY+tMCbgA3Dp5at0w1hq7SzVhdm8Py20gCMwbLtRKeIOH+gndE2bRAca8Eo4
	V/kQ1J0NzApfyWQJdpSxUZZoF0YCkq0emPeT75mkd92loFDe+zz8vy2uKWQ1ShzfXRDvsZ6b/+D
	Mh8NqYAnyV87BsLZ85jx2ZiXGBiDSsnt5YXa5Bm8mY0PzXkxD3kGsuHykTM4kbjrvaryNCYTTIu
	WlcPEf48JpWNmI7bB+IRlwQfT5Vb1YQiSHlAxzdrodm989w7Ez7uM
X-Received: by 2002:a05:622a:514:b0:55d:3682:d238 with SMTP id
 d75a77b69052e-55eab5831admr66041761cf.16.1797178363434; Sun, 13 Dec 2026
 08:12:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com> <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com> <ax6a0ngjf6o-lwEd@qby-laptop>
In-Reply-To: <ax6a0ngjf6o-lwEd@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 00:12:33 +0800
X-Gm-Features: Aa3M54pzmMENvWTvhc1EeuhHQUCWp_av5S3r7SgbWBm_M9LJH6h7eVeve75BrBc
Message-ID: <CAA=we4_ZJHiLYqW6Jhdsxhq0KcA=aZ9JXFJAZXekO_GeK7rK8Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Yes, the kernel community doesn't accept anonymous or handle-based
> contributions -- the Signed-off-by tag needs to use a standard personal name.
>
> Also, please avoid top-posting on the mailing list.

Got it, thanks. I'll fix both in v2.
