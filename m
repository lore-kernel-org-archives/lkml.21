Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293616;
	b=JvTMNoTUlPze4gukrhCbAqGcBowE5Yp0g9zMbYgX7ZMPSIAM4n5Uc9FB0D6yzWvha/4k
	 MsQDpdi0vsapniRhBPIj7FUuKWlzTfusGv6ecFZQNJrDHMdYmlZKjAT2rZxr1uHTWoTvp
	 sTavp8CxxmQnV3MPkgdQPTfzSiBrAe+B8b/4GtSyCjLm9N1WrSTJmgM39z2sNdBx8KlKY
	 XDis0nfQCmp+37aHI1NdTKHLZf/bLixdE5QkwEA1fYOtnAfL+ec/W4/4bZ3d0o8SE1LUY
	 9M4v3chrhSd3upOamuRWVuNLfKN6hJhHYpVEj+bL5Clps3ah5T1FGh+heMiETHItaXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
	b=So4FYU95JwWDgCv0lybaXTmKXp/ibZof5Jy68+Ps9fRCTzD1jCV+56HZ4fTKezV6NYXq
	 FwA8LjeW9JuinwquqCSf7t7Udw5M49pcXU1kfG3dzQMISjT4soHCgNS+Zzq8gaSx/o3DC
	 roK5oa+VdRlYu65y8CgMWiR5YvZLEr7mrhaEbcYVaFuW22TWf87/ZfvR1o13QDwxpS9xE
	 zOJTaliVdOaB5ZaSOHdr/w31IvZsEx8xLLNsFm4EoPzKVgi3mRS9VrtyuW/NTpj+MdML6
	 Tvj9wI/z0cn9ejrMILYd3khj6l3FVA7Ou/zb1o4C1gvCpmqLG/FjdHZvq+Dv3/M6wTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E8KrBZEs;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB0A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E8KrBZEs
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so8715061f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293614; x=1796898414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
        b=E8KrBZEs3jUcj46WATR/x8w1gAdckEnHjtm7e8uQ+LoyQnPLac+eY01qn7sFgzJFTd
         xEFL22WcL5E3MPy9bguqM9Aq0gLFNxVk/8QJ62hnxqQOGu2mEY4wccPNAuDFFo5g+/rx
         itPRPWGuzcwwiEcGzoGPhvJCrk4ErWY0r3qoL1kD6o5MdejIvLZM3AQ/vwmubeD4eFD+
         I2Cq1TRCg6nEQBA4AVCXHvKCTzb58VMkGl41Gsn+EIsOxZ3GvREUxN3rMvZVsZstOzld
         UVB7AUDRPQb4GllqiMWSXboKkMEp0jckeRSf2i4fZRH/fmMmbis58sap3zz0KNNzYuCe
         R63A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293614; x=1796898414;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
        b=H3af/9vp/EJAPns/orpo/s3rM7we4cbK3lNbmZV1IWayMgRVuVcHqmLnkQ2pmGyfB5
         U5lviRqzd+OAD9h2fNvpW+9PpdPQAbRNXPjm1dqjuwPB8UCkpj04VNxubJaDu2RQ7KPo
         ug8iQJlPGPcTQCDquOwrqt8Ap4Bmu+PXTESQwF9NmI6TvgQl9AA+bjw9ybrbZXXTEHcd
         GXVAoHozj06rmxhAK5K/uUlwge9yax1V6MQm3KGfFHDd9anwDQHrDb6XQYeMmxny8DFh
         ZoOMFoiejnQZT/5rsFyVdAlLhsbkYhsGcwN0CSxVGoqTGMLbm13e65ZD0+MPnLb4R6b2
         srZw==
X-Forwarded-Encrypted: i=1; AL+hErHBx0bpTrj9bUoORFS3fszSlaVwRK4RdTCkZaOjSf1XR/GpkP1cW1uY4NKoz9zqNMbQaEp/JZasCyjNjfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R7PTiOPliv62a/Qz4tN5Lic84yx+Jc/Kh1TPf3FA2MepU+4XK
	kvh+l+Pd4kOw+6DSjGOyXeLnzIV3WhPDeWYZ+EKixeIIfWBB04P82/JtMJ8aqs9hlf4=
X-Gm-Gg: AZFdTZeb/PzI+Ce7YSVYKKNkEYFXhrDM4h+vZHBtKXmwe38c6E/DiNEehTGNbjcaMZw
	/GQnjHq+voYhUwWurmZlhyyUi+fjLCxDRXlEG/zzgHMDQFisG0RqtzmhpESPUvPNq3h8SZTkgIh
	L+3TQXvXy2Xk1EmWy2Lc2lHQl88EgIiMvl8t2XkMX1k8fBwFkd003PpwzuDg2/c3gMO/fRpVtTd
	+iS8pbZuVx3R9exIi4fdoTvaBQ5+01o+j0GnhOrrstwJ7SCw04txr7AuUF8tDAKYQyIKLWGLV2F
	l6HWFsAgUMy3Inl4hzbh1PF6jl1TSunQm3rB3EUa49znADbTe/VqhEM3knOi6Nz/Cf22XkjnVjG
	4i/BiPGQbjnznkTgceVWrnaDz7bN7N5g1uOGFIpe8RFJjdcarGxPSmmWZnb/STfQiCAy8sjTf9L
	Yc+FHqcgx/Z9h7stjcpLattlJeSx9AE7QokPGQdlsYn2SOym7TMMnO5yH7MwMf3g4/Jjzdu+Y++
	z6P1nOdYCLCHyWWC7V4z6jBSrKXc04wNgcpYwmqnvWHu8VF3v3wXfDae0yCA1e0sqcxfGZhKXxq
	rpuxsl2dvczD+zAq/5f1joYmevj3557ukdE3W4osCdJN3NctYNGENo2bwhaP7ltMpS08wPhos3N
	EARc8c50=
X-Received: by 2002:a05:6000:4501:b0:4cb:7c18:892f with SMTP id ffacd0b85a97d-4cb7c188eecmr8002908f8f.15.1796293614458;
        Thu, 03 Dec 2026 02:26:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm83820694f8f.3.2026.12.03.02.26.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:26:54 -0800 (PST)
Message-ID: <16a3cff1-d0e7-4d41-8131-6a389262c955@linaro.org>
Date: Thu, 3 Dec 2026 11:26:50 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/5] drm/panel: s6e88a0-ams452ef01: move display off to
 disable callback
To: Vladimir Bely <vlwwwwww@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>, Michael Srba
 <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-5-vlwwwwww@gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261129130026.581466-5-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 14:00, Vladimir Bely wrote:
> Currently the driver has no .disable callback and only sends
> MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
> stopped the video stream. Because this is a video-mode AMOLED panel
> without internal frame memory, leaving display-on active after video
> stops produces ~160 ms of visible noise/stripes on every screen blank.
> 
> Add a .disable callback that sends display-off and waits 35 ms while
> the video stream is still active, keeping sleep-in in unprepare().
> Tested on Samsung Galaxy A3 (SM-A300F).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>   .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
>   1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> index a4063a5af..43502a3ea 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> @@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
>   
>   	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
>   
> -	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> -	mipi_dsi_msleep(&dsi_ctx, 35);
>   	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
>   	mipi_dsi_msleep(&dsi_ctx, 120);
>   }
> @@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
>   	return 0;
>   }
>   
> +/* Blank the panel while the video stream still runs, it shows noise without */
> +static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
> +{
> +	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +
> +	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 35);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
>   static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
>   {
>   	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
> @@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
>   }
>   
>   static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
> +	.disable = s6e88a0_ams452ef01_disable,
>   	.unprepare = s6e88a0_ams452ef01_unprepare,
>   	.prepare = s6e88a0_ams452ef01_prepare,
>   	.get_modes = s6e88a0_ams452ef01_get_modes,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
