Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800448;
	b=LEYg1RtGVnjiAvkoVEAoixQftnuprOz/M64/ZCwMFCA0u6Ewuu7Iw+ypV2T7l3UMJbwQ
	 kUCEaFMZqkbQJQ87YxxP9wcQRRbrYtU6r2EjF9py8GxHrOJ7H3Z+i6jr0XHnRFhuHPpWs
	 E8DQ75mv1VqY6JYzBnLez28eh+22J+AvqP/mTHOghmJRS/bLjvvTo+4ul7k05XFBPLNuP
	 wwM7Thefr7hSPCRk0yYrqqDi2QdVofT3OIVZaZQLS9WuKVry4SMrFL/uLYlVen8utfLvN
	 +72TIUYlIyOty80J59sKQZaS0en0cRFnVYWlQba4NjFcPZQ4hEGFNFNyME3ixIgyRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jgwWYILFYXXCE3onEX+8sTH0EfgdH+P/re02hhns+hE=;
	b=Pnr5Wf8vMlw/VwCOHpdZvRc5vShu7hq0N/myTaTJdNYleGWCuJVz6PNNZClY78H/8Lic
	 fi4t8oLJS3zwqXUqT/WHpruO2ZvGF2JsqJ/rpqforvwLpNrqOurz3HPgte3qUQnNGl7dP
	 cse7pQt22NvI138/69krjnyyryju0NdRjZpPo0YQVYCLdk9o1MUJk6cLRLcMwc7Yp5jgy
	 d/pXofBOCwElrQhhXuFq1c7uHuN0mEbh7n0F12X66isSwkrAF2JQM7p3XY3wlgw1nDUFP
	 0V/F2ZOIR0I9zCVRRs1teA2JGSv2HlZTCQzCPCtOjm8DodUjYaF8eyjeYNIMP0BqO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Wqbi+eDm;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1865606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1865606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Wqbi+eDm
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so329159a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796800447; x=1797405247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jgwWYILFYXXCE3onEX+8sTH0EfgdH+P/re02hhns+hE=;
        b=Wqbi+eDmeghh7gJvq7PAvr7ruUD7A5+rCpyQgGQVN63D0rvRbKxCcHEShI8WSCzcOI
         YNymzaOL3TApVIXfuyI5jgCoHUwDzlAMq7auAFa8PFp7aqPeM0unDfQBzlklODOXlEUN
         6Gals7UHoreb5Mfx0Ln7vBYF1CCjlHhbBh4Oo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800447; x=1797405247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgwWYILFYXXCE3onEX+8sTH0EfgdH+P/re02hhns+hE=;
        b=QzdYTYyPkHvln381wNBOVTfQOMPaplZobfirlWSOtDwwJGd3amqyVswpYUBKRJlxB/
         v2eXEg7A3ZeNB2Nurbh6x0AgZyOo6XYcJON0a9VUE/egXxkwrMpWwN7CdBAwY6LnWA/b
         jY216rHvTm2uhdQ2DmECadKq19+IDlAY079XMvhljgs7I4qS4oAJpzh0hoD9ZZRlenVJ
         St+VypiBNXN5T4SMP9j6MDTINNyjfIgVW0Ifo2tawe59MXl5pIJraWXwORac9pcPsc69
         8Q227ww45xcFXd3HIKZO9F0xekheaXHcO6oNfxiYFxeWjbBhJwn9W4JMMCfj9mEXiDhX
         aUqw==
X-Forwarded-Encrypted: i=1; AL+hErEpyqSWpTHI9jV8USMyXZS1C0ZuJygrhW3acWM0B5A8OY3lsVmi+yH7tSVbzfMcPBoz/fi7BTsOIGMooeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5g1Cs34TctJu2ZfirEWmbVwiM8qkdJs23D54vkKgx/cZMlXYd
	uskAgvTRoUq9I8E/iZVA0AsgE3SK3xWH1aeHncBLOZnUtR391smBpc3W+F1dQ44bvXKcIKDVE3F
	pvT7Lmg==
X-Gm-Gg: AZFdTZeocHT3fin/A0iiU5y0ddejGs2IaweptleQGnc3BWHtd3ovwqxWZKzJbZc7BLY
	vo9u2SR1jhmFQ+m1YMxe9wfwA+PF9BEWKYTJ18mT6UH8DXFYxwGEi0H1yj95/Bat/6KMY4d2lPP
	Jy98HWG5lzf/neitFck392SnDp5yZC6qHD3FYoraK8HuNm+lwKAtXzy2sY83b9gZ0JeBIw+B4qZ
	V5ySK6O4eEEW8WRyGyZNE10kMstArX6K/TE+U7wTufHe+nnn1gJLaiBz/zIwekWwa6lMBDpEtUP
	38aUTYVTe3MQ5J8I5uTNfDrdR11PYzU8lq1SCDhkhyx4ckgJ7t0f4RioullebUq3c3c7R+2CMea
	P6Pw1fKKLYk47XBq/aM0UoBWh5mtN0zQTzxNL/LX6CpRGgzZlUTSyJYqJvHByChtZ5kJ4Sf0Idl
	MSb+jaNXVGpj+/LmrNK9EE5/RYzBlWv9Z5/yyRMVBfQV1Wv2HA2HpT/cbgOTz6JTJYOwF3cfKxL
	HPvLljAl62U/8WoYJaE5/obiTu2bhRDgvCGE+mf+/wWTjpsYC1slqdJF//x1Eaa+MeoH77NFKI8
	dhgjaBLpwCrEUxreoehulGfo3vH86oMwu3MI1DZlv6Xd/54hH2hGZ5bc09x7xGxZAwX3bc3UXNU
	Mp/NJIUj9d8ri
X-Received: by 2002:a17:90b:51c3:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b86f3872e7mr2124362a91.29.1796800447275;
        Tue, 08 Dec 2026 23:14:07 -0800 (PST)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com. [74.125.82.177])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbcf9asm796885a91.14.2026.12.08.23.14.06
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:14:06 -0800 (PST)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38747f42472so829008eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:14:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2UxF+zQePnHA13YORQj9rDwU7ukjKAS3M9jpaVVSeKFflfmhbi5s4xNcxhZbzVpUyGBILj7Yz0cnGARI=@vger.kernel.org
X-Received: by 2002:a05:693c:8202:b0:386:b08e:4b7b with SMTP id
 5a478bee46e88-389bc393a52mr1920318eec.29.1796800445188; Tue, 08 Dec 2026
 23:14:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116023740.2257699-1-anx-upstream@analogixsemi.com.cn>
In-Reply-To: <20261116023740.2257699-1-anx-upstream@analogixsemi.com.cn>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 9 Dec 2026 15:13:27 +0800
X-Gmail-Original-Message-ID: <CAC=S1njUuLqnA7CH=0jOsxzCU1D0LrLgUfGXRqra1V0_rPmNmQ@mail.gmail.com>
X-Gm-Features: Aa3M54oyGs_p3YikL85EftrFjQLZKsfSdScaM5peRI8CBBi3rDixcDUufS2vobk
Message-ID: <CAC=S1njUuLqnA7CH=0jOsxzCU1D0LrLgUfGXRqra1V0_rPmNmQ@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: anx7625: switch to drm_edid_read_custom()
To: Xin Ji <anx-upstream@analogixsemi.com.cn>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	bliang@analogixsemi.com, qwen@analogixsemi.com, Xin Ji <xji@analogixsemi.com>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 10:38=E2=80=AFAM Xin Ji
<anx-upstream@analogixsemi.com.cn> wrote:
>
> From: Xin Ji <xji@analogixsemi.com>
>
> Currently, sp_tx_get_edid_block() only reads the base block extension
> count at 0x7e and ignores CTA-861 HF-EEODB overrides in block 1. On
> displays using HF-EEODB, the driver only reads 2 blocks, which
> drm_edid_valid() then rejects due to the size mismatch.
> Switch to drm_edid_read_custom() with a per-block read callback so DRM
> core handles block count discovery (including HF-EEODB and >4 blocks)
> and validation automatically.
>
> Signed-off-by: Xin Ji <xji@analogixsemi.com>
> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 172 +++++-----------------
>  drivers/gpu/drm/bridge/analogix/anx7625.h |   4 -
>  2 files changed, 33 insertions(+), 143 deletions(-)

Tested on a ChromeOS MT8196-based product using ANX7625.

Reviewed-by: Fei Shao <fshao@chromium.org>
Tested-by: Fei Shao <fshao@chromium.org>
