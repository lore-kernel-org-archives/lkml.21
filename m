Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603756;
	b=lWwD6dG4EoWX3jXLjaAmFAF6QCrtp8mS0J1LXnV6RCiL77ZlLRtvBwzoWpPQLR+yTywr
	 uaCxgGXuPpt/185NazfJIyWbL1Rk//b0a0ENCtHo6QqMqJHlsrEON8SVw7JNz4pfXxNCv
	 Jt/ZX5nt2Nr8fNAbO38nt3cXiLtMAflkSwcEqWVDpCC3TH5x71L7fAcL6ooXdaHpzc/R1
	 /jqxDxYPmsLxOpewDEKRo557424KjVUk9oBsdRklOmGlSAosr8Hw1cYbh7i+ybB1b3jHx
	 HWo2jfh90mCGW6MjiuJMjrEswRdPylb4x8f3Qs8KAdK7yR19rNVuiI7FMEhop5h4u0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
	b=5Kx33aEvrvUyD1FOOnVvvDfMetFuhI3fpibSWoBt1GD0/ZXexX0z1rKdPy/+3VuvbJ+7
	 9ARuggCPYD46r7MpT/pM6Y7ed5ITIviwYDFkxmiU7Ximk1mYmV6Q1X0l745RVz3OEhE4x
	 d2yEe83U+0p/Ti/Y8SHuPLqGgQiAWqsz9ZR2eMPUwQV/jNBSUVrt50r5Oy9MQBSKhoAPp
	 Yz93hTcXBYX6ObtrbG+xxjCpCPDiIRnNRvV6JMdoKx38Gup0AhJNS4JcG7ffe9o35FgeW
	 aiufuE8c1eK2mJzwYjkUVce4E5d8AjZiri+5Dzz8Y3fs8N66IOv25qYvqdyvBAo2Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tyu4n0gv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E16606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tyu4n0gv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5051155e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603754; x=1798208554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
        b=Tyu4n0gvEvgDiWwwaVXvx6hOXhHWRaB2XZcok+g908vDKPdS+RjyEpjdgROH/4NpFe
         w0sz57QXibIRfjYQrqlAu+G5czlIeYhQlWbc7hTPj2XS9ovPl9X+5RsB3tib+Dy/M13M
         LbNdu3pxVzu2ypmNNiuYPO9osyGwaCMopHDGWFYCX0neRGOBRpKjOD0cjEatbLng7VyF
         M0Fgl6haDb+6oCjtefi3QEsD73v3CPpsgVp/ngR1pHdihm68GZVdTIHwYZ7Z8nEvgRMt
         iwv85uvdcAyO/bgmTdNH3Ny/IjfUqb2yHq6e/Ae5aO4kkWZm3aQL6sDA8lg7GsWN9xm9
         c5GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603754; x=1798208554;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
        b=FBNhZTDx77PtSm7drRHIBI6InX0Mc/jgjt6uysTWI5c8dHhHVAScIyEdWsU72wfqb/
         /PtdupPMMFpCB5EQLEZIm2Dk+IBNduZJm6U2PLWP0tQT4gOF+q4Ku2Z5LFd1z6aP6sh+
         epjXZu3xOgEUweLAUat/1BurMeTK+wFsUVK/o3PItXGcBV5TPlwdbmeAU5cg1tLh/rqA
         sZA4qsd0lCVz1U8RSkWzVjmyaRxjPmqQ3t2voO9YEJEh5T6OivdPjiTZ+uv6CzMvnYj0
         sj+akdyd4bPq/Y+TjXfkbDbWpXz5LKgBzC9Mp/JZfVimO1AVOVv1xNqpGr7OZdlpX7I4
         4mCQ==
X-Forwarded-Encrypted: i=1; AL+hErFPG0Bu6Jehx485/efZXaJEkUAMeWVRr1/JwWDqnZAfQHPPI++pLg6w5NXcJOv5farkl4mkf95yZ/STCFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLxpFVO23JgWAfRP4QdstsH0bA7ADTeCud6SVFWCGcCfLj8aj0
	BnNNB7Nsp8OIp6Zwo7LZVRfbyZ1mL74PI3STDUGutY/28gKr7jnCM1UHDYm6UROip7g=
X-Gm-Gg: AZFdTZcSlI1BboLjxWIuWNRmTKKVYm/aGkXD7C0EIZ1J2ByplmE72mnqWR45eRy2Kw7
	hzcy+M/cTkumF4erx81jj7Fy+yN7ecaC8LuseMogBn8rYtqOulXwGcl7FD5dbcY65oskpIwN2qq
	0sHpVW2ZtAj2pnWhedmIXfh/Fi+/tBzymPxd6KdlNfIh0xl2ZBxj6teI4dd6hZEW3ZyaDyJQOka
	8KBtz3nNSBvgyilSU5QqQqXLBnPsZ7Z+1up/8l8wz1O3AzPyDMy8af4IJHEXLpcp78Gr9RQAIFP
	Hp580MIFdlaWnSq/ZPxxQ4r3RKvgH8sn/dD/vALnhtE4fDtqmvk8myHp9AEBcj2F1faNaOq1xkw
	HMDj6BG2Vw1+1wK0tt08l9IsYzRCmFpQ8w6zU0KNj4SpXAyzu+JEijN9LiTIWRlvh6th3OnWsFp
	GpsFdAQcjKSRRqlMGKeAvXcFBORSIlgQq5UKSOynmLcVeZeXtEP0/iYWNWc2ZlXWKWcpzncLr4j
	2S4si/GS1uP+I4HjTM6USqjHGmrAj3entt7NNWS5xoSkNP2/95k8u6a/fCPCJSMENxIZaPyXBlh
	3pY5kIXMeyoCFLhxJlPfZip2qDDGyp1P3P3dT0CVUTUv///Mm+n1cCNY1xiGmHJq283ZwQo6c2c
	1GYN67By7zQEE1S4rQ32rZjMqbD5/iA==
X-Received: by 2002:a05:600c:1d08:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdadddfd54mr1141385e9.9.1797603753513;
        Fri, 18 Dec 2026 06:22:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1? ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20244994f8f.33.2026.12.18.06.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:22:33 -0800 (PST)
Message-ID: <af956b31-e133-42ea-ac54-f62d259d96c0@linaro.org>
Date: Fri, 18 Dec 2026 15:22:32 +0100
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
Subject: Re: [PATCH 00/20] (no cover subject)
To: ao.xu@amlogic.com, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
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
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/18/26 14:47, Ao Xu via B4 Relay wrote:
> This series refactors the Amlogic Meson DRM driver to introduce a
> block-based VPU pipeline framework.
> 
> The existing driver handles VPU hardware configuration across several
> large source files, including meson_plane.c, meson_overlay.c,
> meson_viu.c and meson_vpp.c. Hardware-specific operations and SoC
> variations are spread across these files, making the driver increasingly
> difficult to maintain and extend to newer SoCs.
> 
> The goal of this series is to separate hardware block implementations
> from pipeline management and SoC-specific hardware descriptions,
> while preserving the existing DRM atomic interfaces.
> 
> Design overview
> 
> The new framework introduces four main components:
> 
> 1. RDMA
>     The RDMA implementation is refactored to provide a more generic and
>     maintainable register update mechanism.
> 
>     RDMA provides the register update mechanism used by the VPU pipeline
>     to synchronize hardware configuration changes with vblank.
> 
> 2. VPU blocks
> 
>     Each hardware block is represented by a common descriptor and
>     operation interface.
> 
>     Individual blocks implement their own initialization, atomic
>     checking, configuration, enable and disable operations.
> 
>     The initial implementation covers OSD MIF, OSD AFBC, OSD scaler,
>     OSD blend, Video MIF, Video AFBC, Video scaler and VPP
>     preblend/postblend.
> 
> 3. VPU pipeline
> 
>     A pipeline describes how hardware blocks are organized and
>     coordinated for a display pipeline.
> 
>     The framework manages block initialization, pipeline state,
>     atomic checking and hardware updates.
> 
>     Block configuration is performed according to the pipeline
>     topology, keeping the hardware programming sequence independent
>     of the DRM plane and CRTC implementations.
> 
> 4. SoC-specific descriptions
> 
>     Hardware capabilities, register offsets and pipeline topology
>     are described through SoC-specific data structures.
> 
>     This separates SoC variations from common block implementations
>     and provides a foundation for supporting additional Meson SoCs.
> 
> DRM integration
> 
> The final patches integrate the framework into the existing DRM driver.
> 
> Plane atomic operations populate the pipeline state with framebuffer,
> source/destination geometry and blending information.
> 
> The CRTC manages the pipeline state through its atomic state lifecycle
> and triggers pipeline atomic checking and hardware updates during
> atomic commits.
> 
> The legacy plane and overlay hardware programming paths are replaced
> by the corresponding VPU block implementations.
> 
> This refactoring aims to improve code organization, reduce
> SoC-specific conditionals in common hardware paths and make future
> hardware extensions easier to maintain.
> 
> Comments and suggestions are welcome.

I need to more closer review, but due to the end of the year vacation,
I won't be able to do a complete review until early January.

But I have some initial comments:
- I just merged an OSD2 plane feature on drm-misc-next, so always base your work on drm-misc-next
- I don't see the current RDMA code removed, so I'm puzzled here
- The "old" DT should still work, so in this case you may need to still
workaround and add a irq-less version for currently shipped DTs.
- You didn't indicate if you actually tested this implementation on GXBB, GXL, GXM, G12A, G12B and SM1 SoCs
and you found some regressions, or lacking features.

Neil

> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
> Ao Xu (20):
>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>        drm/meson: Add RDMA channel management
>        drm/meson: Add RDMA register buffer management
>        drm/meson: Add RDMA channel hardware configuration
>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>        drm/meson: introduce VPU block definitions
>        drm/meson: introduce VPU pipeline definitions
>        drm/meson: add common VPU block definitions
>        drm/meson: introduce VPU pipeline framework
>        drm/meson: add OSD MIF block
>        drm/meson: add OSD AFBC block
>        drm/meson: add OSD scaler block
>        drm/meson: add OSD blend block
>        drm/meson: add video MIF block
>        drm/meson: add video AFBC block
>        drm/meson: add video scaler block
>        drm/meson: add VPP blend blocks
>        drm/meson: describe SoC-specific VPU pipelines
>        drm/meson: integrate VPU pipeline with planes
>        drm/meson: integrate VPU pipeline with CRTC
> 
>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>   drivers/gpu/drm/meson/Makefile                     |  10 +-
>   drivers/gpu/drm/meson/blocks/meson_block_common.h  | 240 +++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_afbc.c      | 426 ++++++++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_blend.c     |  87 +++
>   drivers/gpu/drm/meson/blocks/meson_osd_mif.c       | 265 ++++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_scaler.c    | 254 +++++++
>   drivers/gpu/drm/meson/blocks/meson_video_afbc.c    | 177 +++++
>   drivers/gpu/drm/meson/blocks/meson_video_mif.c     | 233 +++++++
>   drivers/gpu/drm/meson/blocks/meson_video_scaler.c  | 324 +++++++++
>   drivers/gpu/drm/meson/blocks/meson_vpp_blend.c     | 143 ++++
>   drivers/gpu/drm/meson/meson_block.h                | 135 ++++
>   drivers/gpu/drm/meson/meson_crtc.c                 | 736 ++++----------------
>   drivers/gpu/drm/meson/meson_crtc.h                 |  12 +
>   drivers/gpu/drm/meson/meson_drv.c                  |  98 +--
>   drivers/gpu/drm/meson/meson_drv.h                  | 104 +--
>   drivers/gpu/drm/meson/meson_overlay.c              | 738 ++-------------------
>   drivers/gpu/drm/meson/meson_pipeline.c             | 315 +++++++++
>   drivers/gpu/drm/meson/meson_pipeline.h             | 113 ++++
>   drivers/gpu/drm/meson/meson_plane.c                | 458 +++----------
>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++
>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>   drivers/gpu/drm/meson/meson_viu.c                  |  97 ---
>   drivers/gpu/drm/meson/meson_vpu_data.c             | 202 ++++++
>   26 files changed, 3906 insertions(+), 1915 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-meson-vpu-pipeline-38ded32cc133
> 
> Best regards,
> --
> Ao Xu <ao.xu@amlogic.com>

