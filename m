Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797417137;
	b=mcl7pgsgv/PsessgXEvDGlzCldUJtped7V+KqHs3ZhMqPlYwSurFxcFDsnTyOq8rszbm
	 UpsKg0syouBWfq4qKbeNEJ+G2f+Vh1Ea7BLleNQ4xI64Aa1M+Qo1uQHSEi/H5UWWb7Q4e
	 74oMfYibh3s+X7o6s/4xjS8NC9HkGrLLeV76ggvL5s0va0DiWpw0rRC2qKlkGOhAygqAI
	 BjO1GGhefCl+TkAowztQosV73QmYtLE6PLLXT05xmSjthY7ZqY77V3cczPg/LkazVaUb2
	 Xe70nM8OO0Zyf6omURH9h27fYWJNPrbNWMuz+D3zoIlHGNmSG2jzbvpy8OMVmudTDwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
	b=uShlCUTSl44GwlCxQQ1XoNOOKRRGw106Z0d5K4KW/oA1fJaUMtxCBg2FGR8kfliJmHZ2
	 znX0p/gRVVWICG5BlRE8XXgoD5/phFFFuhQVJHDYYQsDN9YPvTByi4d9cE030DuvqHE87
	 EMi8COFHt6USlTtHAY8+KVyPpfPI1IgjLpdpAtSGYwtlr58bMx1zfXatKf8JwY1JiWW2y
	 a8FbRxJsJoLp55KJlHGJBr3cIg4+go/02dt6cHZ8Epj1VQJfei0YOu3wbviCXh+Rpsjm6
	 WJkLBO8m7ogO/F/nc909PmUJomV569ny4pYzyBNivSG/XBG8+06G35HN10qKULcfmsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nadox.se;
	spf=pass smtp.mailfrom=nadox.se;
	dkim=pass header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=HzXmD9Ni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D4A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D4A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nadox.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nadox.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=HzXmD9Ni
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2063876a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:32:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797417135; cv=none;
        d=google.com; s=arc-20260327;
        b=jbtSnPQtuQoUVBkNpiTYFPvVsOsZtErzfUU9k5VLDgdajyM6CXuv7wryX1zfQwFz7p
         eYpUxNBP9HxqwLkp/yqIe4lKED6B29k2x3BvcbJV0lJBfLYc/2sfa1XnFKM0SHOzjUbG
         xC5gW8Ojt8M7Bdd8qzqcyrEFEWm3mzK8sR95OaK6t+ahAQUuJ1HURWaUzYYDYmMPa0Xr
         +MFaGBqA79qq5ABzq1NBR+u06UZNGcPC7DEoa4sHYNeHFRmtivvKgEebBgH/KMowNaTy
         4Pn0/mwF2cQbEyhWyfIkE42U1q3s6xHczrFemHSsADeY8MlNCItKLTrjMgye1BfNaW+R
         6O/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
        fh=BeimBZLku2ECm2Iy3v7ZYqsqaccTGxmFUWp/MspDhqY=;
        b=ZrZziaX+zRf6ySYPbzQr4FoU6U+3E/MYbwulgXEh+UBTUEp/zjuCBX/LHMFIT7f2Qr
         WNoq4fwXNmPcyiI3iiIkkesgjd7pNyKScZn/SOSOmuxfHnJAEGtN7i20DvasxBNxavHe
         zpMEUWqc4N3Dt9RKrjFBSMkoSi+bj0d+zKJQajYHhSP7Sahxa2/ITswb9MypkBHPYKAt
         ySdmJ66mZuO3TtJTMp0Noo+NZU6qrUe+7UcQ/2ByihZKoV79AiH0v2IfmgOm2z/8rvil
         jsPegEZhKrMJ+axP1k501voPwm4yMi1JkFXGjV+T07jHQnJBrfzy88wDctYFkaF7EZ8l
         oEHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nadox.se; s=google; t=1797417135; x=1798021935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
        b=HzXmD9Nic9qPvLGnjdMbWOCH/TpLCt8b2pI6Co3VkqsXl9wak4iUa80s06YfWhsEyg
         IvEJCQfo8P9zaoYXHy5unRd9olhyUmjFBtPU/y+FdyR2czPsxLOfWoONo6cZopCChnoK
         c0aNUFCpW3hgrehSgaMenq89Jdz0QQTW2wS2mZjrBj3wbGItxEr6B475JrqQITKQw3c0
         Y0W9RWpphrcD+i7G5e8VvJWu+CXGOC/V1hklopUc+buDq0H344/78DukAzK7gkMDPMlc
         yj5Cjlum93L+QpGhGevcyICjnjDWFRT2Go4jgQ61z9hbUgJbMjhv4ZzK3Z85OLv4FW0O
         lYNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417135; x=1798021935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
        b=OYgxDW16biY1Y93Ru18cJpntQV2/qD9f1Sf3nO6Vi1hjttHj+Jxmx29XNLPIDzC/Kg
         BZJ9vHnNgqwKNDdLNN9C9Dr7BWtkbEtKikwbQU3k9oL+RBTj6cqysnDIJRcEE0Y2Lhyv
         Bq/J37wtTsg1vca4YN5aJYJN0HlEiQuAAOG9walfpFE9s2oygden+HIZ0HBUfni+UQuR
         KAoOiEfWd9B2zofAF3OYhBsoCvpciSwXPTdK6LnjmYxbO8bozuR8ipjNF+UT85LjqQbC
         DP6gNTOLuqfaBjZpAlukCFBZuWBLO8TcGNk/1yS4cDbc7JQcjs1UTWUjF2Sfg8RFgpAM
         qD6g==
X-Forwarded-Encrypted: i=1; AL+hErHg8L40xlgWBuYKEgI1In5CTRKY0DalCw82QbWBPYXz+FotUt1TLyHG3EbzwsA+JIFu4OUuRTfz95EnhQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh3rTdTjUISyhMepVD/da3kv7fp8WU0B6+jVVuO0nxVyKoFtqD
	tZ4O92Xct+o1uV5xWUMoHz0uaMWrUgA7clz20qwHWHLt2HKL2lQzJ9Y748tfCEcOR6l+DMyBF97
	T6p5uzeHiOhI5qE6WSZAo2D2YzkUQVr7lEO0OC+zx
X-Gm-Gg: AZFdTZfaPcZ+1xAZtNiEoVBqx1ig3aKVfZzOQuk+dxBE3Ah3jDDckoJ8As+6WUijUil
	6PTe/gS8OhAcfGYigTfF91+5ce+anjyeJHif/xVjyN1TLirLnb4IFQL/KJL/Vj4kRHhEheYruUH
	DrBABfogfYbF1tmYzhqWc2bsvVOQ00WHmlHKb3TmI42k6+A5fdcUapvyYsHYpHYPNz2A/wtZ6IO
	Np3JfEMpbNGLh+d6i4c8KBaILQf4LI/cjJ0h6V+Nafz/bP6TDSyP3EiEbBGdzrqxwFHXIzs+C4a
	Cp5ooppbaG3KAogSvrKx+YYthXoabNwBv86epHmEfmZArdSnzPus2aTvYkpFmp62q/VT1wja1bU
	RVOaJMKdL9CeinXIFkBq+X8TW+hq6YCUs8j4+v2FLkomjIeiR/O8Humviw3NggFnIRVObaYV8S9
	+8GyyzEs/ofvd0vnc3ExqFyfCiGfQfukiO4taV9x16FKZvlRRrs8EwHPBNiLCQu3Bb6SpvMe+NX
	O9q
X-Received: by 2002:a05:6402:c881:b0:6bc:2073:15d5 with SMTP id
 4fb4d7f45d1cf-6c92ed30908mr1216722a12.3.1797417134998; Wed, 16 Dec 2026
 02:32:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com> <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
 <ayG9arV1OfGdru4j@intel.com>
In-Reply-To: <ayG9arV1OfGdru4j@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 11:31:55 +0100
X-Gm-Features: Aa3M54q4cl7ets85TnNjfIDUmsRqisaQVt_SHwIN1YJER_JxlAbQsDKP5vE2vhA
Message-ID: <CAMN5Sja0OYb6oA1SPcEYUxVFQpZDx1TfgacKE6gn==w20J8aHQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
	joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
	simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:21:30AM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> For eDP is should be based on the combination of VBT block 40
> ssc_bits (we should rename that to ssc_enable) and the DPCD
> caps. The VBT block 2 ssc stuff is apparently only meant for
> external DP, which I think we can ignore for now.

Thanks, and thanks for the crtc_state->ssc patch. On this laptop the
block 40 bit is set for the panel type (panel_type 2, ssc_bits
0x0004), and the panel has DP_MAX_DOWNSPREAD_0_5.

I have a small series on top of your patch for SKL/KBL:

1. rename ssc_bits to ssc_enable and parse it per panel
2. for eDP, set crtc_state->ssc from that bit and the DPCD caps,
put such a port on DPLL1-3 (DPLL0 drives CDCLK and can't do
SSC), set DPLL_CTRL1_SSC, read it back in skl_ddi_get_config(),
and set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL

I tested it on the X1 Carbon Gen 6 (KBL) with 7.3.8. At boot the
readout now matches the computed state (ssc yes, DPLL1, ctrl1 0x13,
same M/N), so the initial commit is a fastset and the panel stays on.
A later full modeset also works: link training passes at the first
try on DPLL1 with SSC.

One question before I send it. The GOP scales M up by about 0.25%
when SSC is on:

GOP: data_m 5734864, link_m 477905
i915: data_m 5720564, link_m 476713 (no SSC, same mode and link)

Plain M * 1.0025, rounded, gives data_m 5734865, one off, so the
initial commit would still be a full modeset. Computing M from a link
clock 0.25% lower doesn't match either (5734902). The only formula I
found that gives exactly the GOP values is M * 4204789 / 2^22 (1.0025
in .22 fixed point, rounded), and that is what I tested. But it's
from one machine only. Do you know how the GOP computes it? Or is
there a better way to handle this than copying the GOP's rounding?

The pixel clock readout also has to undo the 0.25%, otherwise it
comes out at 246114 instead of 245500.


Andr=C3=A9
