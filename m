Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293047;
	b=OZon0i2U4oQls9PcCZVt1cWOYiAsN4YEjxfvbr79681ltg+NXGQ9LUTnVkT3idgvz3Ig
	 GUKicTT8EtJLENcP0zGP2R5/K0F0kbeDUm9Th7ThdHPc6h/+s4JHCtom+YKVbZSIEyItj
	 zLgnKHP6HY8x1QyuxOrrvS817Aj7ikrHWevPK/PkXEgwAW9CXYAgLc9NgAg/z/a21BU83
	 k7sIa830bAsN+iWcTUKzryy0aDzSEOhDfeVl5vKVpGWQ7Ns9NHD6kEwPBo07oH5x9W74Y
	 sHp76pYN1zgLEU1NTspp8Y0hWVFXHynZZx1+pdvWTJP4xAYLKwCIBnvbjX4OBY0H+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=72JP7cY19emxrwYXhtWpcoenjfwClC7atPZhRwsUMKI=;
	b=QGfqV/bfozYnNm5kAGkn7xdwTFdu3FiNZAQ4hO7XAMOwc3OiiA8MraUj5esWfifioME3
	 /FW5htvros/g/FKyrgSnUPRKIu8sfnBVAC3/ZmbU0zAhFGeKznMhAYpHryH9a1hDCtdPv
	 moeZ0LyLbijP5AWVxQNbLlB13wzWul95y6TLHpADAWb74j8DM0IzuYKCjUeF3ovxNjetY
	 BMZUa24S5PkWaUIrpw2X++DssWrlLHlsYM4LjuHs6QCfFvt5s/Ssb+7TbMsu8aSt2qkso
	 xBfaGwLd12kvDIaaaEcqSJ28OxxrvsmAnIUyTVUFRXorpswJzyCeGXML2HoTvd3q4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yx9diAdi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FEA606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FEA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yx9diAdi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso134468515e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293045; x=1796897845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72JP7cY19emxrwYXhtWpcoenjfwClC7atPZhRwsUMKI=;
        b=yx9diAdilRbnCa60xz8TK34mp5KDE0hTKsaxzpZrTUplm7SzlmABCYIOx4/Pm7SvKt
         h5z7+6H5UGDRDGV2dyKGJ20ATVsW93cEADTbV/38SIMVubUunJBHWVrPzwVS8CjzTywO
         0K/QOK1c5uHffueHihm+/Uc1y0o6R/DsFr/5mx+63tid1LZ3FMa2EO8jJeENSruG2MvC
         GTfB7ijloSu1gS90AbUxhrKZuny4OANHZRUE4sCdgy4npIzTw6R99YwvjoVj4+7YaCok
         BuGA7MwJmVzgEMzQ9/EKjzdxfosvAR17VmeEfO7img78dd4Ygsipj3A0J+9F1MD1ODp6
         xTSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293045; x=1796897845;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=72JP7cY19emxrwYXhtWpcoenjfwClC7atPZhRwsUMKI=;
        b=eGdVFNTL1lxwdXfjz0m66OFaJojt2tdmV7RQWDH3/ebfyMpxxEcbukbMXCxS0nyN2p
         /lbwTBYwkS6rYOi03381iYYRMTgyvxadqqeF7mnlCKAW/0xIa2BcVJr29iyZvmQJq1IX
         Y1tUQU0gPCHosDxx11xBpxnmM4vNmsveTgMfgQT715DvErXsS40AqJ+tuyYds+LabRcM
         NRslpJxb0gY3C5bIyBjPempezAdSYVwhjGNdNV9ZT0SEshqrtyBGhaDjrriF1LrXt90R
         LHmWG/a0lqU0HPdc3f7ham8vekP6YYYSGygIGMJTVA4VMDTn2LeHsZ78qIp9TXZ+YMpd
         e09Q==
X-Forwarded-Encrypted: i=1; AL+hErGLvlklsO0nXR24zsvhjHvzQ68kVHxRgPwA7VjKrw8uylPfgK3kdR8hPtlNXc80OHOU9F/HaiS9Tz7j8+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pyj9B18Qg86UwagiJzBNtydWy8fdp4fJJLf3cD82v+lbAZYAy
	DsErW4isD7AnyIMz/05JrtHl/gpAMtWjZEYky+EueRpxAUTwtJFWXIJSS3TJ8yLlBaQ=
X-Gm-Gg: AZFdTZduQiRAQFr3V9kN1lem5uD+UYFdSU9wW4nvWKQrremdjHZLIMY4cQM+Rk6/xvs
	ex5KFT2Tzb7zJ3nQFytcsz+/dpyxQzXp/eDjwTULU0V4gLMWJgdSUJ6d1C3rs6oqTqQxTlsyrxG
	4XupSAHUcvnH+c1AncRzm3q8hnRod6zQ7Im258ygggZjiAfF1AaKm3mfBB6UY4VWYl6XEfAplyM
	8mWau7/ugv8wL5pUe5u3H+lGDFk9V0ALMOmZY/7ZaHF77lhzlPEiGN2aU4yn0I9cC8X1OHrN+hy
	GqqpQKW8M2vFBAf1W992oPDZELuqG71zjkMKPLmEMs91Qc+EwJ8OsAIqDVOdyuGYMisg3aSJXQg
	RUpE7mlPVabJRmdw85NgeKEcsr2CvOqyXo6Ae1BMZdCTZbE+V9q7suF0GTxo71jTOK6SNUFiG26
	qMgk++blp0rQw3hrhWJXdSUxDlVUnrjCquIKQYGZt8ue6Av9HmSXUZsUUwqmIrmxL43mqtn7CuP
	86uJiPB1gh/BFUqC41hfnkW84WBUZaj8M3D8GKWqAZUWF7r8v9h480SMQSTeDjcFpOv0iFMUiWO
	ysl3TvO370gNkzX7CtLv8J/bSJBVVgajW/dsYWQBVxG7o6kYz1YoOYAXwYBuJvJfQTa+CQJYC+T
	1yW5WLQqj64/V7AwjJsN63Lk+t9vD
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bb88800134mr834387415e9.11.1796293045126;
        Thu, 03 Dec 2026 02:17:25 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1176766385e9.2.2026.12.03.02.17.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:17:24 -0800 (PST)
Message-ID: <a883abbb-4ecc-4c22-8fe2-0ba34f5bb894@linaro.org>
Date: Thu, 3 Dec 2026 11:17:23 +0100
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
Subject: Re: [PATCH 0/3] drm/panel: synaptics-r63353: Sharp LS068B3SX02 fixes
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com,
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:04, Dario Binacchi wrote:
> This series aligns the timings and the power off sequence of the
> Sharp LS068B3SX02 panel with the ones used on the BSH products.
> 
> Tested on i.MX8MN (BSH SMM S2 PRO).
> 
> 
> Leonhard Hesse (1):
>    drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
> 
> Michael Trimarchi (2):
>    drm/panel: synaptics-r63353: Fix the last line of the display
>    drm/panel: synaptics-r63353: Fix the power off sequence
> 
>   drivers/gpu/drm/panel/panel-synaptics-r63353.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> ---
> base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
> branch: r63353-timings
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
