Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797498291;
	b=2Tjwi7Mfo9QvLJoReRSG1cL1Y73trLizSuLStd51OkNKHc6UDrcShDp+qa/GtbLNeCnM
	 eGsPivLFN12W1WZRvwBo6ccaPCRsm/VkHf60Yrjb/FVT7043zrvrxmE+StuhBir0Y6h3i
	 o8kY6LKEcLLU0dgxMwZsElCkY1EbfCy60gleVABUJ6gkw/xAyUe5in63TzPjs2eU5uD8z
	 uwGM4qoMmk0xAJxvJ7vMeiIufURSCToJRHMc5KUw3jqilOOBWDx1zppb1GVNZjeQxKhks
	 2jrlq4rtorAmf/neFeoG/0Wb/CH3wzgKIb4qbDRZ4q6HgQT82Uq5OCFu22tmsZegOSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
	b=KUpYRQFsXrkYd+xJqocQMkgsnKMvG0+PvH1RNuHwuQGC9rw1VM9i7OoxOEKpY+CpokK3
	 8fjFCc2B98F9OtdMIEKXCTY3Ff8EPdFcqHcGW4mBg4Yoapl5jPmBBnICi4R8GaYdgfhI9
	 at/8beW6FFsXq1OvWxNoU9/VJHDnMOua4ZjLQkWJs2DVdWmz0vG6JeFi4gRkmyU3ACFZZ
	 Z3fNYM14X7VblVzeNgWoJxgA8EeBgeqGmRjpnQIp2CZTAT+PwFNnss9I/6GRX1GXBxNaQ
	 pc9vl4psee4TyaoKCUo7pEZlP0p/iBbv1o8xeg5xb6aIYREjQhIw8P6Xe46zh5aKD4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel;
	arc=fail smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BE8606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BE8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff917a861so4474581fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498289; cv=none;
        d=google.com; s=arc-20260327;
        b=mv/8qrkxCNa9ekh9DqDxRJ5scRMsbrDDx46fLekajXrdzPUamHIddAlRe51alkhdUG
         jUs+k56wDYAXp1sRLAEWKl3No4YCtfp+ZpCuUAV9Qw1OJPlXxzGNhxCMZiEBn7PTtumQ
         FcMHJUYA7q8EwKAl+fUa3hQPSeV/yDDpiugnqVDcldGftG7Mbhaj4LjAgNinLu8PRbTh
         aUJjM2/P6zvIvMxGEfBi4f51tXZuBLGqAsrIWlyoGSPm8y6H2aJWBoDH0J5skSRV4zk2
         6i73hIE9h386BwJdtp+Oxk8EWrHiDkAoE6TPEJdEbjGHlmK1yFJxn6QboOyRqxA+HViV
         aF3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        fh=7I6eFwelraQyVHlw/IjmHOcFhobKtrftoxUHFj+9/0Y=;
        b=ezT1DXiOID4DBJ4YYm4F9ArY+DRBq5AZ/2dzKL+5FHCn07V4sMNpUpG9qV1MdhQuuY
         i/aps/Kda9TeJL/4NXvMq5HPP2bjSdVQmtehfURqxuSKP7qBMx22JzRbAOl+b7wa7y26
         v6dsem8Y/pBRmUx4k7wQU6eY0i5G+xf1LNp8n4DTGNlvuWb3CKKTvLLOeoFl97aoSphK
         kD/tZAuG6jX+rKWNNspxONeO7CVkYGh9MZJdTEG5P4c+ToK1gy/EPANHPJS4ueo+axVH
         xI7iVZDUQMofdkX8G45gI/kOTPfVRtSoZzLJR/Jpm9NBhvYNaXteDfJTUre0dC3b40CF
         +JCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498289; x=1798103089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=dG66ejelMLcvBnwNGtbSzm865Ss/qO3gFHfcZNx4sPaeh+o39z0Wl3NsmUlkuv7vIK
         o4TsbZn4dZ37HAuFRTQNpdivEMtBUVjNOsEqmYtRHxSLawkofjBnr0ahQiiFYJDqw5OS
         9JC9zdi+/zLoihGAxSpN0hTwFllXTsxKoDuLL/EGEVQkwoufzU996QaVuRGt6MT3jn6D
         gInL372x6UhUzqpMd8URUV8S2S3N3Vij0jFT9ZbiuBRVNcYW3Vc2+Z5de60sZqMEmKzj
         tA+rHlJYwPgXG+I8P+WxrSH4Hv6hzXzApLyFifT8SXNsg+8a7N7aX1HdJYRp9qPAJU0k
         Iq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498289; x=1798103089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=THYn/G7UmPqSNih2d4W5xa7CaIWluXKcqaXAlD1VS2zZ0aw5Z2BbYaT5wtdTqJ60Ei
         OEKAeLenIGF4L29KuloHAzoY1RCGf3zpo0Irw3SysPCRgNMkZk8g3WbluSY1iavR5j2B
         2b98MAmaQwpWBimphm0nMzkJqag4qlfWPnzYbmqBT+aXMDW58Q1HJCV8Gpf3+MzOw2eO
         Mz5w30M0f33YnGX6PWq7v2zOCChSjBBZ8b88QnEgVW3JQhsz/0OApnubQMLLVR4XZu7y
         gqMqOlbiWgIqyN0IXZKKrzvFDKqcf0ZmWwKrEOlpXEJBGm64ENYT1XU9jflCmIhVSClm
         iBvA==
X-Forwarded-Encrypted: i=1; AL+hErGiDr0BbsUpenNwI3J9yF6EJ+mwkdHxpOdHNCizsuntjgsa8/PpRVvQYpQrW/K4yK5K3ross++l1gqPZjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt93nH3GwSvJfTqGi9Rrzy8fNI3EgQRONOqz9T6eZUmWyOT2Lx
	XkvPxsszeaxo/vWQUBcE8/YGUIM2DK7orWeS1CwrvV3NNVlzdzyHizv+YP7m4uDONm5uxYu5LKf
	x4kzHI6sJmOJtjmTjztj3woczF8hLt+hgrbEJQ+V/9Q==
X-Gm-Gg: AZFdTZenerZLevH79LVgnEsz8D1I1kU7cKgSNvGuQRg/GDDqSfDL2QFmFwuYtAeheG0
	aWKPHOIz961Bpm9glKlLip9Q0/GfTJEKRblqMF/HfBGzzlriGo/vjjDBgHcrGIjWAJf/VWOssSC
	nDCOWzbcl8gf78YyEdUMf9OG4EuJd2nWZXaScMjsnf7+i0VLbi8AtYYqJtwLYclv2s0dZDjl82e
	sK5sDfi9CXEUY8IA2YlhQ8QevnwFI4oRESy+bb/wNOY0ZYaRc42NWzzzyhHENf04C6WHiWiEPKl
	i/ZlG6T3sKT2hrpYytnOVEzyrkziJHPyH/xhiAXpwhCRKP58EQsAvK4vsEt0mlBM5R3Z0LnTRrn
	aDXjPCSJ+ss3yd6y4e8VovnYYScxTAIR2hQtvOq4VxjyWL0WsVXjLpx3Edw==
X-Received: by 2002:a05:651c:a1b2:b0:3b0:1d19:699a with SMTP id
 38308e7fff4ca-3bba60de88cmr2879241fa.21.1797498287191; Thu, 17 Dec 2026
 01:04:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com> <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
In-Reply-To: <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:04:36 +0100
X-Gm-Features: Aa3M54q-5v19pTsuKE1O9u9XqJigjZEEzQuC5C9EWJrNGY5QBWGbNzd3i6MPWYE
Message-ID: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 08:55:31AM -0800, Dmitry Torokhov wrote:
> > What we might need however is to suppress setting LED state when in
> > K_OFF mode so we do not disturb other parties.
>
> I put together a patch below following this approach instead of scoping
> kbd_start() to a single device.
>

Thank you, I'm also prototyping a patch based on your K_OFF recommendation,
at a glance it looks like yours. I'll test your patch and report back.

Zixun
