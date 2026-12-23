Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015277;
	b=U9wLy/tcrtg6sodLOVKABHfnRQXNG2KOGKhIR8TDjIyKlfd0DogkmV8Y8QgV7rxbyI09
	 JH9rq6g69hNnlxvxwFLqj/qNorFHegCancxDkMHagT/RQd0lOxXnFQgjQuRKvAZjkV/z1
	 PnMMcoa58O01eXNKVx9kxY57vkeWCKX6rMs1bUrA/O5v/U85p/42hYOvFTQFCvq6hmda6
	 VzZb6x9oxZuDcmckVLDugOWsDPVq+FxfmBsMAXwIBJMTCQJzf+ZXOho1aeFIKrPZWIYdf
	 41rcL/ZHwNUcODrXPftE5iFhiBKWn6cAKouN+Q/ZU0dQE7u+cDEAOZ+58eTziqdLfyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
	b=tMeqA1QWUI9AxL7612ASyR0t7pNklJIF4Bq+R9yWdtR4ongfv0E/DXAW51Hb5PoRum7L
	 /pDDuE0zNEh1K21MjK57UlUxhg8TXPP/KrjcEb4WyGbIiybm//erLYjZwbZaWr4OI3RdP
	 hLSGYXLijhfWlwCfoqRvqlieKJqIqs8q9RMsEcN6OAdEM+phM9bbnyYh2i+HkNNyDGwMe
	 GcrjiUXkSVTz4w70ExBgbg3k21vOse/sQsxvQjeBDrzR0iRF9OVNuwEf5ciTgojcln5Yz
	 sA9urewlAj1LnifZSBferHqBe2G2MrTRI7A6xTA6FqeUTEMUzij9mvhP5iInfMKl7bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eG5yG2w3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903A0606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eG5yG2w3
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560211b9935so13944161cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:41:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798015276; cv=none;
        d=google.com; s=arc-20260327;
        b=JQkChoAedgQN6mKoEXm2HhYL1tG3owQUzmYeMhp8/04DGTzMZ3t+oK7vQAsTUSf+Fq
         hKj41x1dfPhf7jsnnWwslSntpzjGpVqGKD0Tv6gdoTcAF9HeHXzM/PD+7ZBzd0/9Fu5y
         HvUp8+cGLl3n1ORRjyZR1fhw8y2dtxuED2+Oh26ydut7fndt2hGMnJJDWu53hMZl13vT
         e1wVoWOB7kZCJCHhhRDzr4fVAuXyQ/xPSgFP6OQnls52HAbosSDdkkL8kX61WfM44db0
         6zdWhUFLNNZvAAUXkDHk4cnr3OKos5j257Waq08WqsxTY1KqocIM7P8wDSXXFVuk+FFn
         fQ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        fh=a496Me/AL84Bzw3/NYH/6s4W3yKc2XeFViPGPXp4T5M=;
        b=Ivw5Qr7EEEVC4yKPqPXVqQqFyrHkz0jtOwzNub2jnndNZjs2qtRiPnHW9HtjoOtHPY
         DbBfdI3cZs+tu4X118nb4SedObW7TcmxOoWBa55ao6yNHN029gNKvyj9OHKC1d8llKoo
         Tj//oC6swSmre6k5ac8nU8HLwmoCx8giKsWRmsp4JlDBIuBYkRVXy4hJMQjHFL/6vXbM
         zuatpJEVHMpdSILiFYpcMK5WmY0d/8CyJLWSNFYChCSMc9tKc2bzP55K9poN3kg104X3
         fUcM1BAWn740Z9wFYpA84Y97sQLhJJecMyEA3WYzAKn3Rl99itKO5EXUC53dqC2k5R3H
         jASQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015276; x=1798620076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=eG5yG2w3FmVhTgok4SqO7q3N/IYrsFe6oyhkOMljzh3Tim1mxHrAQQIWhvtP68bneS
         OWYmnf4MT65Jzxu5ViQtwd8JxFDAEjq1ZiQk7ndQwOjkW8xekJRhayOSWJEvIDxWdcxt
         myEyv5LieWrHGA5E6tTqGJfGiGK2ZRrSAhvYL/bCd0k31RcJ+6obSTHwGDhr9rF3cvvS
         GABb2SYWGCnhuI7feK/RW++LdWZek4BrtfokqV4LgErTZMmyUjcajWEZcX1G2CBkCLSL
         hlso5VaIl4cc1GTWQfhbE56oxP3Dh6Q8NRWsUCOpjyci1IVa6IsCP4WwzpYPz1s+0iDz
         hmbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015276; x=1798620076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=F/TjAOZ8PRssSQJEO2z/6BV3mJyGw9hIzKZ10lbDwlBvnTFPSK+aVXYsQnNdp34qvr
         Jx4I2QWVBmPDeomPGY8lIS4ukd/pbdTzgJ3cIDlEOfbF93PGNxzH/wHfA94qc0ViRfdB
         Evk3g6OGdXzwuOPhktz1702yzaRc4hgvkqaKdHocmNmIQn6Ed3pwWm6c2B/Bah/LJJ4p
         c6T7PVd3289t2SV2GD/KqtXwqeuNoniK1VRYcTd/TUxnLhRl6BEHyKwLKHnSxDTBjDti
         P4bk0TCDTvRHVjPyxOpB0c9m+VRfM6sflGSwZ5yJ1La32zDERk0C3uVUePU47K4+TFLc
         GeqQ==
X-Forwarded-Encrypted: i=1; AL+hErFproyceBOQDgLUbGlfI2A2DHQuuiO7AobGQWoSyIp3LeWp2KZTr/JUhzZzH41APBo0PrdUjp2usTkPVrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5V6kme5uxrLWMQzfEJTIKMj8cpugFh1XHK9CX60Kt/hxq8/rA
	ltY43kzfzLJyYViBPreN/QVEN4vw3D8y3H/lDmmPvGGTH2SOAKT/WFPoYzwPyGV4fQiYL4ueEWz
	QTjJbjf5T/LENxfIVaaPgvrwKxi7vu+8=
X-Gm-Gg: AZFdTZeLtsbjvIK9Zyy3VWlvOINjbpqNn2oF5LO/OnUNZTwdxhokMA3BUnRQ6WH49cJ
	AKeB9I2JPxoMHlk96lmzfRuXhcOmLlzavParjeanK/Q70wVApsWzUu+RuhDksvOU9PE8zYkzxFZ
	onsg9L58yDMiS3OtcId5CMDzxLFWGqMJHVM1Iw7c+Zl0rv0FURLbwY8601LtuD5NVlqjacJZA5+
	1p5WYpiwdugtZ2KaGVA+uH0IOq5GWke4lOAySg6/cgUPunaxi0liG76jmr88HQMgJ0pM3DuRfbf
	EVzDK683cmK1dzg/ysUfVkQMkzz77WMFiWL22dqSzC+hIIwr7zkBjIKPzmCceahRN1m7ER0MD84
	SbkTSeGHFia0VteflGvF4tTUELG8MAFUME/uM++owTd9Q5uFsn9E1NWIfn9UPkTj74qkmpfnfPE
	I=
X-Received: by 2002:ac8:5f82:0:b0:55f:bbc0:7d22 with SMTP id
 d75a77b69052e-5608f525c8emr92473731cf.61.1798015276636; Wed, 23 Dec 2026
 00:41:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
In-Reply-To: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 23 Dec 2026 17:41:15 +0900
X-Gm-Features: Aa3M54r1JH_EmEgsPOatdAkkkP4K3N4fLkz9ByWqdguP8cxV2nz-xJ1YJE9eFe0
Message-ID: <CAKr_iV4Xb+yB=UP3sq_Jdut-pxSFeuT8Yf=aLuJFLJ6Zc4-FKg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] watchdog: mediatek: add MT7629 reset controller support
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryder,

On Wed, Dec 23, 2026 at 4:10=E2=80=AFPM Ryder Lee <ryder.lee@mediatek.com> =
wrote:
> @@ -68,6 +68,7 @@
>  #define DRV_NAME               "mtk-wdt"
>  #define DRV_VERSION            "1.0"
>
> +#define MT7629_TOPRGU_SW_RST_NUM       13
>  #define MT6589_TOPRGU_SW_RST_NUM       12
>  #define MT7988_TOPRGU_SW_RST_NUM       24

Please sort by model number.

> +static const struct mtk_wdt_data mt7629_data =3D {
> +       .toprgu_sw_rst_num =3D MT7629_TOPRGU_SW_RST_NUM,
> +};

Best regards,
Akari
