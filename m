Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774720;
	b=f1zF/xXg263gyTpeREPZdmF1AnUM3Ca76IP+o+wTjlMtofP1naWnGD0h+GyfVd4TO6lR
	 BhW7MmDh0E+a1uzBmTJfp/6pmy+Y19X6kVZYxDp7gAmexOwwIHZcvz99+64qC8wfuotfc
	 JiFL+FjLykqIbtbM+S30xR7PyJKEZtVjowmJQU84NXFyo0e5PVUVGcqA2sR4PZWRDe59I
	 dzHgCnV9WfOOiTpGR7VbsICOhAz7lWKZO+muYM0MW94vC5sVisfxo3umWqxX/BgTIo+2k
	 s8retCRzCP73tI8tlGZdD9RzoSJtFySDVMli2ldnhlQLiZQLV2UNTjZCzgOx5NcQgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
	b=oGRXRKI80CCP0A3rjZpvGpQgXHs+Lw1rO5feDMDGbnguT3TCVZSSD3gJcbIKZ+7YbR5y
	 aXxPUadLNr3f02b87HQedJWZ6aoFGmr9Lj3kWkJ4TuAHdLMASce6BiD2N32LOYISx2jlO
	 Z3MgmUvwv2QizExYf5j3bW4xYdMQK2H/+Jo0zp7Vp6lyuUHlCWOni9i5YJ6zXKKr6S6K1
	 8abnAIHlf6YABFNtnZf6ymOt/f0p34B7h7yxnNH+Y10/5rgwTsT8kbpjKm6gZ5KBVpRHW
	 RX+YEiazUa9vozSP4RMwEO/y9xwM/IBlb10t8DB+55r3UNgAK01hiVnLGBxGiEW0jug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5mSXAul;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D284606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D284606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5mSXAul
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d97dcfddso4248556d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774719; x=1797379519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=H5mSXAulqpojIYVmYoUMNaUH/V3ieWqCulGolxMbOSWuUw5yx3R/TPm3i913aAqp9D
         0EnSnLsOos7+rB6s2l2UA7c00OM/h77TPg9odk0pNgY1IQxHiKhqTCYexD0en/8aWwZ1
         0M9eOuRF6L8yaXb8fmiWRVfpiKsm84xW3zQ8k24EWCVaqwJMxcV+oBzcFuv16ZYXM1d6
         fzSCyP6rgnotWTgWSTmp58aLR67vDqQedDfy9aEpjKExJ09LQF0KY/A0EziRi1cozgF7
         UksaB36r6m0ZQf6cV7Y0ycrTfmi48hqRYgcXfC3xtieoO0qkYap86DWY5nmyBoFmYwEE
         FomQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774719; x=1797379519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=Qy2+uHcIAUjtClcvvMSe4ZnJryfx6NTbJtlSX2xTnbk0Uvcpuy3Iv4sBCJXaEVEnLj
         vUPIrGLRHrc9V5CtKmqKEFarTDZ58bAJ0hWOpP7qVwc6JA+txQGtBuprY9S7CDBgsirT
         tDeldr/gQRsaWnDhmRdVwCa4bh3ZHJ4YjZiIwPzoSnLeCPzFr/AjTnhUbwosGxjF/gT8
         U/laP9nxj9wRYcjAlw1HOFEP/UwlZL0+7DJxdNTJqO8H1f5W0fFCgAAm05yIGu0KpR+5
         kHHqctDVlvOTKh696IrvzeVBTY5dpvs4Temaeou2yYHFBts6IEfvdlU3iKqcrrCIduD4
         CN+Q==
X-Forwarded-Encrypted: i=1; AL+hErGP+W5KmgLqjRY04h52t6JPudEeOzRNx4yea4lRmLz6kI+ZhrJ9obVvJFc/vdtyZaD3/Heap+L768d/ccs=@vger.kernel.org
X-Gm-Message-State: APuU4Z90qfyTXFGF6CrcbmgEi/x6VEQTPL0DIqVC6OGVHpQtbV6pvLat
	qcHroTTGxvvQtlN+UMUBBNJ/Lzi8PjOC79WZt7wXph58CPA+fNGmkfqk
X-Gm-Gg: AZFdTZcKAOWVlO9mc5siJZ6XrfzNWmpM6/mwZDjyEctV/++qY0SKz678YxI3G9uC6P0
	9HvWYo4hW6+oMsp4giXALQuJcStOybYvkoDyBEqL/zqMb4CH2R0GosllYqq9N/gMpn3jZsz0SuU
	bU2n40DWhrsbQIsuQ4gpKEUknAooqIDmuSEAAoiilzPMQrfrb/MCm7VxX6WRSyvXsYOkKNLwTl2
	PXHPF4mnDuvgfLl8JA7D2mCAaXiX05AQciFlpGAvUg7NA/610kFZlKucC7uRl49psyk3Deb9Hwf
	Z8GISlC0hn6HQpQ9VQpGhbQyA5sGYCXzfo5hXHWCRN66Uui6LEnFkoQ/c5zvks3nND6abmz5J7D
	aUhLeBQd+p3NF4zhNxtKpS+TzM0tDcP7xf6SRg8DRP5Jlh9CQd+eu8WL3aqSHT3ceB/SUouVHu9
	twu1bvhZ6x3siKJcs2OIGU32kd08K/mcu9Dgc6kWQzb28toNFSI7KWISElHVvSjiqsYwk6zZ144
	/FMJbu/KK0k4RTDh2edIVHbWY7CiMW3oMJvGTMXBANLve7+LLNMbjo+pBZs/Y9SawbIIg5Im9Rz
	OFOkeIxTk2IAR2yWub4KLnMvwD0G8vN26gIutlXK1p3W2hx5SrXwovB0Ak5bOV+gmMBuX60bS18
	4N0hY3/Scio4Kxga0q7VaUpx2qpDrWpS730u3ncDzVESiE1mcLpQ=
X-Received: by 2002:a05:620a:2b96:b0:949:7b15:95c9 with SMTP id af79cd13be357-94ac2f4276emr190193985a.39.1796774718982;
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f90cbsm45521085a.15.2026.12.08.16.05.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Message-ID: <1890c707-ff83-417f-ae56-a94f5dfdb321@gmail.com>
Date: Tue, 8 Dec 2026 19:05:17 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, jitao.shi@mediatek.com,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 justin.yeh@mediatek.com, jason-jh.lin@mediatek.com
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/16/26 7:08 AM, AngeloGioacchino Del Regno wrote:
[...]
> For the time being, even though the latest MediaTek SoCs do
> support DSC v1.2, only DSC v1.1 pre-scr support is implemented
> as an initial contribution (which is rather big, and 1.2 would
> make it even bigger - but that can anyway be implemented later).
> 

[...]

> +static int mtk_dsi_set_dsc_params(struct mtk_dsi *dsi)
> +{
> +	struct drm_dsc_config *dsc = dsi->dsc;
> +	struct device *dev = dsi->host.dev;
> +	int ret;
> +
> +	if (dsc->bits_per_pixel & GENMASK(3, 0)) {
> +		dev_err(dev, "Fractional bits_per_pixel not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	if (dsc->bits_per_component != 8) {
> +		dev_err(dev, "%u bits per component is not supported\n",
> +			dsc->bits_per_component);
> +		return -EINVAL;
> +	}
> +
> +	dsc->simple_422 = false;
> +	dsc->convert_rgb = true;
> +	dsc->vbr_enable = false;
> +
> +	drm_dsc_set_const_params(dsc);
> +	drm_dsc_set_rc_buf_thresh(dsc);
> +
> +	ret = drm_dsc_setup_rc_params(dsc, DRM_DSC_1_2_444);
> +	if (ret) {
> +		dev_err(dev, "Cannot find DSC RC params\n");
> +		return ret;
> +	}
> +
> +	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
> +	dsc->line_buf_depth = dsc->bits_per_component + 1;
> +
> +	return drm_dsc_compute_rc_parameters(dsc);
> +}[...]

Hi Angelo,

I ran into a related issue on my MT6835 tablet with BOE/HX83102J panel.
mtk_dsi_set_dsc_params() right now always overwrites dsi->dsc even
when the panel driver already populated its own RC parameters.

The panel on this tablet hardcodes its own PPS/RC table instead of
taking a standard PPS packet from the host. Its expected table matches
DRM_DSC_1_1_PRE_SCR (except range 14 max_qp = 13) so neither the 1_1 or
1_2 helper tables match the hardware.

Would it be possible to skip the drm_dsc_set_const_params() / 
drm_dsc_setup_rc_params() / drm_dsc_compute_rc_parameters() block when
the panel already supplied them, e.g. if (dsc->rc_model_size) return 0?

Perhaps that could keep the current behavior intact for panels that
only fill in basic geometry while allowing panels with fixed/custom RC
tables to use their own without clobbering the SoC encoder side.

Thanks,
Haipeng
