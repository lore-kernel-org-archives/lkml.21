Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416902;
	b=ZNPiD3mfViSHU9ClAJkU9/6AycoeoxnVRm2Fq4oOjGFm/NUSuu4PegPSUINO97a7QyX8
	 C2iEf3SqBRZiuF/6/DCpbnQS91vSRcD2lgD43A6BTtmREYBST2vx33heMAF+1F6r0N39E
	 YLZSCN/OI6d8RJVe7kHy6e7GHL7HVLJqhl4M1oYMFQ1zQo3klmr6o9hzj9ApbW95xrrdL
	 ANCISvKJjLzUUl+YhULc+rRc0sHptkG2aS4gginpEtgf9MW7ORhIeuvvnaxd6vert/pf2
	 /tHN9/w5PWYcvHudBQfybQVnjRayij9K/hPJ9ypTrWogYKcFWVEzrGI+U4EE1fX5aQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
	b=NSINflayCdiO09Ps8GfXXeIdxNe/kJROx1ctCckfuRnDJytmABNQMcTpzGyhQc8oBZMX
	 cnOZpXJtEHb0LsuUL48FI12FTv2rwJOdZ317XH2AvwKOqlr84gNCY1xrIRjgXr7zej0h3
	 HFsRZ8RbzDgvwmZ7zgxQUBSqpEFZHaWpwaU0ajIHRRQJHd6RuiRlpErEa9fWoInGnxpft
	 A2KVTIeEaPLr0rimeVROFt8niUbPv6OlAzKcrOzL1ZZGx4HCqx8/5IKVmz72v4hLrSG5R
	 YQLbLawlF2/014YO735o+ZWcSUfjWBDgYvScsOf/P7Gocr0xl/MLrVPi1WqySPIsYzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WI2h2Vg6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78013606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78013606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WI2h2Vg6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so4455684eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:28:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416901; cv=none;
        d=google.com; s=arc-20260327;
        b=YFD5orcThPuUj5alGRF3ilnrffL8Vjj9c9RtXAbfzbrlPc3IUN1M39hIxDaOK14BFW
         AmaV66WLIZ3h/dGuIhmlUgn7yDerJygyhecP8WLNJVBye/JAZ79p/XTVeXFz9KKhgzt6
         GAoZrNdY5nK8mkBONZ5c/F1cE7JM9fsYdUkuVInsmd6h7rBExokKA3s4ivwV4dIXLV3Z
         jkYB5w+GJ6Kck5E/o63kdxT2xUYuj3LmV0XGArmUZXDf142dBJTnJvhX64wp3tXln+uy
         kMkYC0ZYQVb6SJu2JAC0xPJ8ccEqn7lR7+IYfNeT5IvGLden0/ypuqqsPJZG6E3jVKl7
         3T7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
        fh=w4r2qgD+JmbUeyvSNO6TXoqrWN9U8Ikz6XdXWT47uQE=;
        b=H2vZznJiu1CiUlnj4ZdOj4EdeaJ3IHeAxdRnP2Q3X8kYR/+HYlyh+f7nseGBuMG5IG
         WSGYXHVY3cETTQQZmqtvT6zsRrLqqeJM3eITvZdgtFF3f7vnRrR1W8VNw/nkt4wnlheW
         asIYSiVmrx3w9qmBfLOWzFSd5b76zU0T6P42d5MTYOFUElDSGdnPfA6GpE2wel+Fw+Xt
         CqgvQLFV9gsZhCfyLO2wFW985rHsR06VC6Q+9Otqrq2GrsAkdK2XdzHaqQDJWopsekRk
         VdzDDza7NB4sgfFJsis6Kf1ugefZoZisg0qRjRnF9MMQuAoSArBSafQC9cSEwfXqAy2Z
         sYDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416901; x=1798021701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
        b=WI2h2Vg6sDy6ikANweYxue+3YdMpeFmNIfwI2juXOGk3vcJqM3U93m/WWR95FAejIU
         09KzxlzPyUCYuXGO1iYS+59BcFycLUqXs7xJ85K1DYn1hklCWtxGFvQZKu/ri2kVDJlc
         kYwo2srQn4GqgStPSQNTzyrcLGdL9zQ3ygXAsxf+uBwN+nb1EIDPYTM9i5XedYGiysbK
         +OD5BhN24ASlnvrbrVLwR7fli0vtS3/RCgGoAPiRKdkjtLrsSsq6LtGTte2rRNsle3Xw
         lOknmIQRvqu7rMR3DN3+qHWM3K4q9g6Pbuf1Nl50SnBC6q6NzIcuKC5Xi3MRPETG+W6o
         dX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416901; x=1798021701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4onPQdgho+vhAG9Rz6pVS+vzPbJOknM5omCQtd2kBmU=;
        b=Q7zQ31WZPxLN6h4wLpKihKndrMSUNM7Xun54XddYw/Ika/wFsngWN092K8hkRXKXxL
         UlRs30O5EN6SEJZ+J3CPikt5OsyLYoRt1Hvb1yJGizR/scLFPDv8GlxNUSJwOwP79ggh
         a6NM0n/QCIa1RAZqec+YlLb3x0cIE3gX4sSECWPIsAK9lo8rTzEWBNP5aEMhpmSQlOxO
         m6fr7WRmFXSerThECnpd+JaFPrCJ6VDz3MAa0ntcaBloMRTkI5Ly7wNS+fP2gPp1ke6e
         YzKxeUhKBX0iNni68e7JDrgtnKezzgeoCHN/8dqtHRQSSa6AbObcv7lJPkgFBevfgWyY
         wPMA==
X-Forwarded-Encrypted: i=1; AL+hErEZt/rhsSBWRJ25B1BZFx5T5YcMi8pt2zbnpPagGmxnUkLabrtC/QZAPUT0aVK+6m1ZFWMHpL3aMzPmUcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBLQWzbGW5ThE71tIwhp8KlGmJO1pu0blif29FkE2kxmbFXqXz
	5Z1nsfqQ1MHyvgMiek40AFBonIySc5SLtBHsrkwiq0LAM7Es1qA4ogY6IxHZM8tdYAIAYHe/8FL
	qze874sThEVA6/Gy8TERCvp7y77qmn2yQKDd8
X-Gm-Gg: AZFdTZes9mVwu/5ThtO2gfcQAl4e8W9h1CW8J/A2aIKXpymIjzcBHlTb6DAyAU8+w+I
	1y/DPkFSSdyDek4coTPY7Pfz7X/FfbBjrmZp6fcqFxuvysRC3btnH49j27yBNj2axqW3m7R+3t+
	1ku03cgDqedUt7FkHxoTzGmC9SziCTaEavWqZ/uBc6qsm/uo94DxrHmnHdPjAjk7aV9b7dn150d
	ljzH9oFfM48EzXaQlSfARL8ZFjKRKk5hV8D23bA6XBFP7sUCNEEdCuS81/U6jTpaVlY8Z+WIGJa
	7INJlVj03qFDInCbq80RMuFU3Yi1BwDnEW/paWaYRUgoGvEOkKC5yOsvSdTanMSr7vizYNOYIzH
	rneYbAbZR3MjFERdyQjaDu8udyKB6VdtoqVzQGXepqOq1VfUG6RWQrJOZIASyJQ6yFLxHdV+3Ko
	cPmOmSq4epJUe4vqHXWMdLUe4BXF31rg7rBG2j/zDgeUAaO8PV2likTXbdOVHGvf29ac9etANg
X-Received: by 2002:a05:7300:3b21:b0:386:b3aa:77f0 with SMTP id
 5a478bee46e88-38a576a133emr2377806eec.18.1797416901310; Wed, 16 Dec 2026
 02:28:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211134049.164951-1-clamor95@gmail.com>
In-Reply-To: <20261211134049.164951-1-clamor95@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:28:09 +0200
X-Gm-Features: Aa3M54qHdXa_iujjdxVZY5C5U6erLI1GafFwccTTeCahqal8clGqLS9PAOHGF6s
Message-ID: <CAPVz0n1Ev4vowaM1G1emD9NnUnihp4w2bnZatTULvSzHMzeMOw@mail.gmail.com>
Subject: Re: [PATCH v1 RESEND] media: i2c: ov5693: Implement PLL configuration
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Daniel Scally <dan.scally@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 11 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:4=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Currently, the ov5693 driver hardcodes PLL register values in the global
> register sequence and assumes a fixed 19.2 MHz XVCLK input, resulting in
> hardcoded link frequency (419.2 MHz) and pixel rate (167.68 MHz) values.
>
> Add dynamic PLL configuration support for multiple XVCLK frequencies
> (6 MHz, 13.5 MHz, 19.2 MHz, 24 MHz, and 27 MHz) by:
> - Introducing a PLL configuration table and ov5693_pll_configure() to
>   program PLL1 and PLL2 dividers and multipliers during sensor init.
> - Dynamically deriving the default link frequency and pixel rate from
>   the selected PLL1 clock rate rather than relying on static defines.
> - Updating VTS, frame interval, and V4L2 control initialization to use
>   the calculated pixel rate and link frequency.
> - Fetching XVCLK earlier in probe via devm_v4l2_sensor_clk_get() with a
>   NULL connection ID to support standard DT clock lookups before checking
>   the hardware configuration.
>
> The new 19.2 MHz XVCLK link frequency and pixel rate calculations match
> the original hardcoded values.
>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
> Tested on Nvidia Tegra Note 7 and ASUS Transformer TF701T, Tegra 4 device=
s
> where this sensor is used in the rear position.
> ---
>  drivers/media/i2c/ov5693.c | 194 ++++++++++++++++++++++++++++---------
>  1 file changed, 150 insertions(+), 44 deletions(-)
>

Hello there!

If everyone is fine with this change and have no comments, may it be
applied? Thank you!
