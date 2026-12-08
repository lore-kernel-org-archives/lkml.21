Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747308;
	b=E+gfbteAqdYvtTxy//QZiduZRQNsR0fjVhbweXi6b6imr+b/+Hr3Ave7GTcVaYN34hi1
	 zDmJjOlQ6jBajSedKoMX9eWaYseC039tUEkdSyjOK4ShTIxhtjel791JTMGA5mRZnZJd/
	 kyTBjr7AkYLkgyaHNUk1DVF6iZ8Nb9HJ6KI5iEnGSuspevoW5Iwu8zDXdWztSV7dKEHvM
	 YRWT7IrU612rSM8HxMg/n2no8GvaO/CB20CYhxSqubvvr2PyuPxbEtDP5v2a3pZevjOQZ
	 0bY/pF0ey3awBvfBTe4OZQqLVDah/9Dlrl292V622gCjbE0GkYMJH+i7152iKfiggzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
	b=HHU0IkeGlmwla432l0CC5JoVh4wgmjLj81OOgiRB34oddQpdWUQGi5dSyXKOLx3TG809
	 y57n59duIARylFzFg4ONcSEi/CZzS83cs0Ph0wAQ3TkaKyOoklgCkv9YW1CDCMkXGgrHq
	 3Peoi7rysajlIP/nnBR/bshuHc46YfWgW7RkWvgaOPtDQoMR/4a84rM0BbJr/LCoL2nx1
	 IeN28DyP//2O1i/gt3lVMaixGBaGr88arjMU66E0FCYrHnBvhYNFf6iQ2RJv3qp9L2L2U
	 Xk4UL6nz9AspBwDeLcVNnsxjESHsYDNjcwHG6VLfCYc+hyRVuNGryUj+mLNn7UHyR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="A/9LXG2B";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F26606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A/9LXG2B
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so34747105e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747307; x=1797352107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
        b=A/9LXG2B5+FggIew6f8Iv3MRGa2zal8H5qckG9ylymRNxMq8Iz4klrFq/JmkeHSxmn
         glAqOpLTqH5l4v+FFuAiatHcciXLjjqKQvEW8uzrgkQHQRI6btalQTJNAMCFUpuluJ8w
         Wi8Fc5QoTCIvemYKRcZu7RSfiFhoz07xatQNLvGXUgf0A56rVO+sifsK8aM2zKenF6lx
         N8SuTrBcLkaGdz4i7wDGJ6n1t9oYnfx9XD4cIe1ENyeiUYpofFYyXpRmd0JnOQKjPOGR
         fzgFUMIvk1B0TiKhDM3UD56cg7jkI9RfGIKYzDOkojhN+eZ7hBo8bkRaqh7OiZqfx1rE
         1F/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747307; x=1797352107;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
        b=yd12qjYsAEjfZZHR3LwBrCGgpYo6PYk1DElJSVxURQkn4p6GrKHGh69QEwMURVWqTT
         ggGoNdUjWiatFD8ozyBiU14fJHL7p++Y2IXDM9XfCBO9NtcOe5GqOGtYBL+SKer0f/fx
         Po2y3sJPMFAcKuRCN7l4E6mZixcsLoFT9oJGqzaF1ZJ198iu2JYeuTFn5aDi1Dl2HM/q
         yrFC+ih6x/HQ16a8CCtOj1kmT+VcUv+sMVQwPtob08++vg6QY7cFiTAW261tof5rxAzS
         Jzd8CyhprDNQuYcSVUvxFMAu53nPX7XhXi0SXglYhJ1ZNtVLfwTsk3ZH0VQP+P0NAg2b
         HoHQ==
X-Forwarded-Encrypted: i=1; AL+hErFCkRj9rn/KYM6BDjFWlmOsTf2lXZjdYrfDbYUaZS3feNw55MrZAOprwR+w6Y0JJGdV/Bhl/eHaC6WpAJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/85jjeRjoIZGAR64TlKhypHdyDLW1/blSgaxQskPnGrBv21bZv
	nq40SfTj3Vu9pAQ6Z3W7oMyQRmBbLzTSTe6A7bqGwWqiX1eBpXGs/wCwVzB4Wxf80Jw=
X-Gm-Gg: AZFdTZf+y1HPQQqAdx0vmyopmyu0GOoxiLLzAbnDKZKV41LO2vokK1Z4eDXy7KmVnkT
	+Pnu9aSXSItG6RPDnMZ4bhSrUo5z+1pDogSxBuyc1cs7wfOfF4W+3dwFBHgUiJums9eP+tbZ6cq
	5ityxZylhG2Ov4ElfXYtC4pe9/NkVqyedqXw1dOaN0l4G8kH3wMILdaZWZdiEVAkF7J8bf1gdyk
	Q3+g8ofHe5dZn/wgntICmzaiPLHEkHuJWg1eH0ivpNT/zJ5CB3QQyCyTJcJlLukhlTqliIEuNhU
	6nIXWcyYh9JpaUHy1SH+RBewnrXkwmA8SnnvxowFNi7TTc2JsrDcnzjrBIRw+zt5dnBbsUja9Nq
	2p7B448iIHsGAq3CqfdE6PtLECINA9o/thMb3Gsl8eBzQP01GdCsnTqQjVSqhyn9jtEdFJZoQ+i
	y/D0Rrs2lDxoZDgwdwyFmtJCiivfXlVg/T3QwPa7SusHXGxDnEAq41mmD3K/kO5W0lzoka+gDs8
	qtr34O2Fkn893R53jrbfv7gpi36/zeUqfawrsodDmAlQFhk2nrs9Y1USZRLvxvTMQriF9PzoHwV
	tqGHJmAwhTUGBiy7ibezWMCAHww8fSYBwV+xVFpJpUd03T5h1BESojvLChd6hRlW0YORVVp7Ftb
	Qo7n5y4o=
X-Received: by 2002:a05:600c:8b67:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbeb6fbf6fmr295715125e9.4.1796747306415;
        Tue, 08 Dec 2026 08:28:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm32906835e9.1.2026.12.08.08.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:25 -0800 (PST)
Message-ID: <d9d3ca4b-76a2-4581-b34b-fbcdd2bb2c20@linaro.org>
Date: Tue, 8 Dec 2026 17:27:19 +0100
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
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Jourdan <mjourdan@baylibre.com>,
 Chris Wilson <chris@chris-wilson.co.uk>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter
 <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 17:10, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on drm-misc-next at b5a1ab58fb65.
> Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v5:
> - Sashiko found an early canvas release on unbind (patch 9) and a clipping
>    overflow at INT_MIN (patch 10) during local runs.
> - Check OSD1 address alignment even when the plane is fully clipped.
> - Check the AFBC offset and size at framebuffer creation. Use the
>    superblock-aligned height for the G12A decoder.
> - Send the flip event after the OSD and VD1 updates. Keep the old
>    framebuffer until that flip completes.
> - Stop ENCI on CVBS disable.
> - Set up the OSD2 canvas before enabling the plane.
> - Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com
> 
> Changes in v4:
> - Reject unaligned OSD1 framebuffer offsets.
> - Publish page-flip events with the pending updates and clear pending
>    OSD1 updates when the plane is disabled.
> - Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com
> 
> Changes in v3:
> - Rebase onto drm-misc-next.
> - Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com
> 
> Changes in v2:
> - Address Neil's comments and add his Reviewed-by tags.
> - Keep the AFBC preparation in the OSD2 patch.
> - Lock the legacy CRTC disable path against the IRQ.
> - Split out the OSD1 pending-update fix, which also applies to older SoCs.
> - Bypass the OSD2 RGB-to-YUV matrix on DSI.
> - Flush OSD2 only when its plane is part of the atomic commit.
> - Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
> - Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com
> 
> ---
> Guillaume La Roque (11):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: publish pending plane updates with the flip event
>        drm/meson: release canvas slots after stopping scanout
>        drm/rect: avoid overflow when clipping distant rectangles
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
>   drivers/gpu/drm/drm_rect.c                   |  19 +-
>   drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
>   drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
>   drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
>   drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
>   drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
>   drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
>   drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
>   drivers/gpu/drm/meson/meson_plane.h          |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h      |   5 +
>   drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
>   drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
>   drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
>   include/drm/drm_gem_framebuffer_helper.h     |   3 +
>   16 files changed, 743 insertions(+), 335 deletions(-)
> ---
> base-commit: 215a33db83473a5e9826301b7648084d1568092d
> base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
