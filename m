Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797876745;
	b=lFPwcPZNYbWtcS7sZHRc4rO9AabYYkmz8vaFHdpaVjOm4AV2I3pW0tZ0shDdCwGhG9Q0
	 qTNVEvHa9TgxEk3x0sLHVEqVqFviqD6C7EoLdnYGtDfhdQUq93F0mcOqFaWvBJTS0apyU
	 CkIY7r1JWj1/Pn5gQSfTytZ0IU0KJfU3cBg88DHfP1orl8vV9tUTpxlqTIjF/dcm+mK6G
	 7GFT9f07BvXbqBlchFAUKVE7eOanpJpTbPAc+/Mma8O6IJ19S+vw2XN154/kZFiog2sWF
	 yeopKcdWiv4TpnihinwzkGiMICIntLYeO9S/Sh4XEQgRACVsEP9I1m1KR1bftabvB+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
	b=ZsfRQ6qQem3eWiqIXxBIHx21e0Q/ESfufT2jS0NBy3AW2BZ2BqSUlrXPTAKNzSiDqcaM
	 br1p4waG1ghKjAJ4S5u0fU+vp9lFprBSyrFMl1JJ1oKnEzzCGM9Vnjmnn4dfj6skBQ41H
	 EiY94z/rs4FsvJzoN3nR6AOh3A8avuG0BrlTGWmMqApwlEjwaEvJFKW+JbfVuq0XgKdrJ
	 IQ6hW/ecRalS5IeMTsPjr2x2O14EK2s+YyAKnnzCzpW7kfM0oeT9biNvGanjMyeQOboZB
	 h2waXIf4xGAUlf5p0jLX9fDbhxWE/urYdkLXngEsZDGf+UXrnWNzi8vg5gsNIpwN+kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b;
	arc=fail smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC41B606EB0B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC41B606EB0B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681d7999c8aso65838d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:12:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876744; cv=none;
        d=google.com; s=arc-20260327;
        b=Qx9iXMG9shzfdGVZc0IeDzJXcweaB+oCBIPwRD8cJo/wM5RZC5oFw3UaWB0ludTyfY
         38KpigSb6FcW3lT1FlVHhoX2+vSAnw2s2cFcHkIA7EYd+D2hfIF6y0u6btZXxiHuAbLt
         LVwvn9jNGlmSyzJXYcio3bu3d8i+8h67Sqgz+JUBwVu1sIWzpstn6uDNRvo02OymC1hY
         OoPHy+xCEv/FnLCg6erMXr22cecpnrOsgrDF6nTeguHtsWmexIoP6zR5l2PeA2YsYoqb
         bOAp7LYHOJUuX0wsjj85BEVbLe0ETyR+wkz4SnAa9RQsEJLTKO48eZcv3VvnJZyNapLg
         nYAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        fh=DXhvI1daE6wzarXJt+H8tJtZWxXoHYuG+sxmfJMEuLA=;
        b=Kj3EIWr9Yne16HlOJnudh1cFtJV+Dc2gwIvJb9iRGMZ7lHmTDEIwsQyp7tMYaRbTCF
         qjpfpPLIbcbQ6ImB0Q6TmsKuNks+yooVMzqfbj3wldrU+SBRc0es68rioudQyJSzaeXx
         yh7/DzDoz+2B5uBLirSLUAF02zORhW9yQ1AWkMzjT7peqOjXe/nwsX/XW5kLIYVgnpFO
         zDeHJUCn5CvcKdF3ObiGKVbvw0L18LGmtkAhu2d706wUzn+QiIUAvMST/Q6eDL8theQR
         wAHcV3Z5gVv9YrlT+yEPKnDQqQQawuvCYZMvEn5quMsE4cRWb6GGzrfM1w7UhZUWbZoG
         1FkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876744; x=1798481544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=wMfiV34blaU46OYnd6z9ZA7TUbXziyV92rBkcKTcprduZdSAVSNX/1Y1OcjpIQqOVh
         J1M7U+te9cWoBdXALqVyl047gyicfQ5Q7o7iaqa9mmk+X9Yw+gP625Sth3wk/ZeG7LdV
         Bk7IBKaWeNvAqQZurvXeE+L3sG68qYFx5rlSjMKaXnG5T2VTZyjvU6bbyHOOt8+gFmC1
         QuttjTKnCKidvuFNx1pAx/pYAQ/KPBeF+M55wQVXofp97FaroZNxvP6MlhgVK/o/3R45
         OickVtv//QGZiyZLY6DwvrorWt8QyYXkFndl5xA0au5uF87G3lVOAFo0cF5lVVRwCCQZ
         WyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876744; x=1798481544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=Qz7SZma8JIKGRYro2xGiy+ZLDq1mlMZ7NK1hGbNkVyAhoYau15hXFEfQAAHvorIbKh
         /cm7xyA6w6BKJm9UjT2SGXkC91+iJoXxHHRXj9cVmPI1plNJWz1my3TfqnQb3rDtZ5vA
         PPh3W9b04Jr/T+PUBx9s9PUTJcSN8VlKFLMArW0cRixmLt9tVnWsLteMNg6KrXwiN9XT
         LNerifAnhGLv0nm217jg/nEspu12ZBRuQbVo0ZBlAnoYhJGYJrENuXgta/1ffnJGr3Bg
         3w+JdeubYBi6Q8IuiDS50Fe6HDjJPEw5uxi/aifQveFL90ji/Gt22HUelwNBRXncHA+q
         8x/Q==
X-Forwarded-Encrypted: i=1; AL+hErGj/tNc7auqoxHgvEgTOUVTCVQcLne+tI5N+rYB9/vW5Ko55dxyqE5/vOT7QujbajJTZoLVyCBBrEsWg4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVftz4ZXRMSeyFvsi6QCuaaxZxEmg11VB+xqzseDb73/eAbOlb
	KiY7HuV1UytyT1cbhe7m17ScbDN+2NvAYdt48XnQTKTN0lDtL3aZ8233kfrCMEgDiGHEFXWrhXD
	/k7kpHQ/B57srmBeTShRM2siyhOT3xxM=
X-Gm-Gg: AZFdTZdby8sKp643/aaHJfWKbho71w1aeRBNLGX3nUaQs7KoxcIPtNzzAhObefrh5tC
	l1REGNX9gT8KLWkqju2A6Da8F4+EoIKhHRedBs5jQWAXHE7pLYxMFpyXl6SuiO7528QGZvallX/
	O4WDZ8ktG+rxgkptyo5PBG7etAY/W0g9DdT/+3Bmf8DLXdUiyyyr+Edi9c+Qlyx6L3ngF6AzgTV
	32cPY9WdKt6WF5jsdWJBZGPkItfjKBYdwKuAmpH5lGNLdPBrcqNX2x9aiH8+AIfX/L15l+gJCNB
	nkq1QU+W+FOe86KWW5hgvkyGR8quKJvS1aantYZQL2oBR9utLna+6qjgtQOfHjAhQY0smayie8o
	iozV8GXU/ig/WxwWq45FrBbdOb3/2xLmOYOXld1j7w/iQQaVHpi5B5Xq/dYyTiOcJ5HpDCUYV2F
	9h2OBc9BRWBt32bg==
X-Received: by 2002:a05:690e:d53:b0:679:a03c:3cef with SMTP id
 956f58d0204a3-681da7b2f80mr1672883d50.102.1797876743796; Mon, 21 Dec 2026
 10:12:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
 <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com> <20261221-determined-elusive-smilodon-b91bcb@quoll>
In-Reply-To: <20261221-determined-elusive-smilodon-b91bcb@quoll>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 21 Dec 2026 19:12:13 +0100
X-Gm-Features: Aa3M54pEEtPLoeukANnH6JowdI8UyyOyAXlY3Nbt0lF_U61iSM_m6ZSr2XBHfGk
Message-ID: <CALcvxfHqUdZd7XrFsMx4Qzgrq30zxCd-PQC-St1PYwoeTdYTOA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, 
	Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:47=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
> I still don't get why do you need to express internal supply
> dependencies. I don't see DTS, so tricky to judge overall usage of it.

The hardware does not need it. It was there because the regulator core
finds the supply of vcom by name, and my board renames the rails:

    regulators {
            max17135_vposneg: vposneg {
                    regulator-name =3D "epd_vposneg";
            };

            max17135_vcom: vcom {
                    regulator-name =3D "epd_vcom";
                    vposneg-supply =3D <&max17135_vposneg>;
            };
    };

I will drop the property in v4 and let the driver follow the
regulator-name of vposneg, as axp20x-regulator does for its internal
supplies.

Regards,
Michiel
