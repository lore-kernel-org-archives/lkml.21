Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912147;
	b=t8HzWOosoFTvydPEcWq1tk1KWM+3nmSR9oPR6D8dRAJUlQMlXOt9+rgypDUV0/jdy9DX
	 i5cIXorA7tbHg7dNpJK0gf6F85VZx30eBQcvz7FUOg01MRVRROszsENuJU7/5XWVTlc5E
	 5yNcFqD3Ssv5h5hCQ2sDvdsl3ejxzcgO253M1PNNF3f7td0meyz218qYbGCpEzrmVqWuR
	 nByRl4346nxkjlLQR14ZFs9jIjbm0y0Ly/c6xuN3lis6bBi0c6HSd9Xno7EDye6+KdAYX
	 Qy8ycG9XYdIBbCqz8EhjvicvpkDJDn4vcFQCyrkX4gwKvbzlQK6uwkGUs7KhXxPs7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912147;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=;
	b=H0MB+frhQPUNi5Zb8nEFclNNPVsraNnMVf82w2J2x+0mzjviQqTpNcaFzlbfMLXE79SD
	 UKY+v/N5ySAaFt1oHMHyBf0DvYWL99ApkgC6jbmn1W+Ab40u7hdAWVJ4YO94lZSkFjrRK
	 Z4lBKullc/xVr+6fSUoz4bIjNgnoNVlNDg64LP/km9jN1qSEgKhVM8S2+/RZH7JCaFWYH
	 35BHQrWhfI7gn2O+LPUb4fXWWf86uEIFc1kYX11CiaQdrUU0V8lLUZ9mg6TBTLlRvH7D5
	 R6pN+mN/CnZzoXBlEgwd2R7/PS4ZN/i/vzd7ED/SxcsP07GYgyYyubKbpmIWnxHLJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfZLB1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804B4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfZLB1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF641F00A11
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912147;
	bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AKfZLB1xGmAQcp/Ss/Gj+wbsdkv/MniDANUBVJWiyqo4ENMMJjKh1q0msBov7gFVW
	 5P+1eJK2Srb7eEMKf6LB4xbE0qJ82cvwLG9T+2VaaaLXYEpljqTIgwg+eAaP/j/CBG
	 N4k2QwfXrdhkQLOWW4CfawZipOMrykn57ovtHNablYAYeiRebH6HG7igx/UeCoos45
	 ODO8nEpZezMCDUGOnYw5/503IxyS3RGZovgZ8tL4FDrMVvZdYWGYQNxLNmmPqo88Ih
	 eYp3COQuQN360zlNY+zi83s2clo76+lQeMJJWjp6b8dtrhzYTCUdCtJxS+u2d5GW6v
	 O4h/KaxARGyQA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso6683421fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:15:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETl2Af77sfVj3pXpXyfI/8R3GW4YiJzsV3HhswqSRq4pYfb7aiRkyGD6h/JzSMFbNd5goRg8/NwUKwDlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFk0fjV2MbQYiOAkjjVVSFRr1lUMGtri/YIFeZaBTjWoYuI8WJ
	H7VTickdZpRmNRc/X2vs+EcK8UZByZ+JPMByrxAEfuVXCikZsMNPjcEDWyLSFWJxiAoAu+KPDc9
	7v/7k+V08iMpyYMLKe7lNukeP/phvBG0=
X-Received: by 2002:a05:6512:33c8:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3b4a71951mr1617111e87.7.1796912145847; Thu, 10 Dec 2026
 06:15:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179634912215.74470.18270513836413876412@163.com>
In-Reply-To: <179634912215.74470.18270513836413876412@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:15:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
X-Gm-Features: Aa3M54o8uewpq7v6D2zeClBprzzkIwE7DsofpwOTIyv44m4hpO55p2scHdPJswc
Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: meson: require PINCTRL_MESON=y for Meson8/8b
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:52=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> wrot=
e:

> The Meson8 and Meson8b options select built-in driver objects under
> PINCTRL_MESON. If the containing directory is entered for modules,
> selecting these boolean options does not build the intended objects.
>
> Require a built-in Meson core for these two built-in drivers. This does
> not add module support to either one.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 9c65441ec823 ("pinctrl/meson: enable building as modules")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Patch applied.

Yours,
Linus Walleij
