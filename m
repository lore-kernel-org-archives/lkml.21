Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077190;
	b=hAUh2YHtihR3Vg5NRZxWxK1KP3odeEnfvlNEoxc0nU9asNM+wMmw2G+xwKFAix2OL6Jy
	 SE97C4MQGNksA89uN/7aLLmy2/PJZlo4/JjKCGjfQVV+kWAmAlIbwD80jxoJl1X5W+LtX
	 SisbfZWEJ2Cr57eGe0flhcV76B7A6hYut0mNOb4YJe4ZvyE47uQwjDN537FGzW8MKee4Z
	 earhXvCHjyAO0jWN7IdGHkgM9qZetw/tOSIUwZjI9yuO82IZUGxiziV7fPX7LrhwXVDtD
	 As2WsWyusdy6JSAlQQ+kvTZVE45xReWT7jBwAxfkBCgle3HvnALiyZBqNLkLssOsPlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8uaiMprnjsP/xuR9kRSb9H1wJ3qhrUSkuLCDProKkkg=;
	b=TP3ayRYMOuOuz4/nEfvu61onTFVIIc15JJgEz1KJHQ4voR9REqjuVGLEsjJesI0AErg/
	 SYxkvYgcXotb0rOIIhnktIwzMjDs3ENBpHHDzcY5+64+2GlFkrZrS7wLbSZw8LV+kd7QO
	 Yik7DjINgGL8kg91BpZQ30N+xV9t49bnbuzyLR3jfMVAGyo7Y0culiB6UHhXg1F7KBIjW
	 5JIjkPXRoAVO0bap9nHMpf8xgc7oFPBYWDWdZWn1I9g6wwfSoQLLNt6r1VWybNVPEUJxv
	 Uf3W3ybeqh4qEq5mk62iRqAyl/qLeSZYgqSrLx0cpUjKCYOQComuqzDqyUWiJxmaI4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=geBE2i5r;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9241606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9241606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=geBE2i5r
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso102665271fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796077188; x=1796681988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8uaiMprnjsP/xuR9kRSb9H1wJ3qhrUSkuLCDProKkkg=;
        b=geBE2i5raH+22wyxdoKEXzWUyQ8g4Rjbj52tDqYX2jDMj44hmqzdK+nxL3D0BYe81e
         56wdsYEGq1vkIK9nPmQRP51VeNQoh7LUQJHF0rfsNzQtLN8WjCM2jUn6XMKRa0oZ1mB4
         eNUWyINQeN+n2cdjvm82UcLX2QOo7xdeEIcFc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077188; x=1796681988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8uaiMprnjsP/xuR9kRSb9H1wJ3qhrUSkuLCDProKkkg=;
        b=c7jhw1V4clyRfhWWaAes3e+GCkr9+woGqQEhHIqjmqqaNfPj7SBG+PgTC/+frzg7Nz
         Z3kAuKPZkPi9hqJqieMvqCAZuxLd2h2xAPKbvawd/UHOTdLLQiGZZDvlYkjIQTx0YXrI
         DRAxZktmiNJzrY8C26xMdywA8bsSDmz1XMyGcE5RuLxgZ0wfNb+Cd1ljB7JhmYLADtjf
         bC8CfVzThFds/BHTxK2r2xBdC8LLs7J8uYa6QePyFXst/kz6uUnVx5TKMFhtdM+f68vw
         z3Kwr+938JUua+1xylNH4vB1MlXlNC+VhFISKYhc3djzWLFIGPfHrrdZxgHL2nlCz7Wu
         rgLw==
X-Forwarded-Encrypted: i=1; AL+hErE/vbCtVVrHdmKIcki1fHk9LHsphjLNIVZZLrem92iYQCgs29pw7GvswCgAsxZp5wHtz9zyzZGV32laVi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l4rMgAvkMLxt9xEFWk/nalSMjZWSEDKAwNxW27wgUNoWrKQbu
	hB0POzhiRR5wk9uYjk9QtFKjgVxSdZKzV89w6sWa5wbTZ+d0FfimwtdUh3wOkcGccj3yCpgCiZa
	OO/kKbfDz
X-Gm-Gg: AZFdTZeYkrBmkhyKMIsJyGc/hKY64Kqh2QQvt7/0DSrPsoPWGkcUskhYqG2njN37ovI
	M3DBV9GpIjykp3A8QwYKczxt3GPQGVpsZDRyei5I6RuuYxGw8UdRkrYxxy7ryCjDZYfPyxCLh5y
	g/Q6ah5k5d6QJ1OY+DxfKcp4YeXj5SAXT4zW89iE2qdAO223KRO6zzbMMWWzGDlpruVTCNYeBz7
	OO6F2ChMeXe7RQa+RoEMFw4+TZar7+YrIU6Uy7+xvevKC7OO5NsQWae9gDsDtF46/zNcgRURGnY
	DbscGcRc5HDFBlR2YltGljuMI7T6Kb0c4p6IoiBcEh2MhICx189PD7A4R4SxccqfrfbMnt2wbgr
	CQO7gJpcCIIotmBw+MjMQums2TXAsMB8ss7NQW5LTfExK58vDauty7fmslJisK5NiSgWDc4vgTo
	6Rx5MaJwm2Y9ZXkpO1JHYSnfKkG6eZFNX+mS2+eprKTvfTBYRGBae29O/u7F4171jVcqLjDUKHd
	JOVKkhh+BnUPg4pTNbGrebvfmLtqahFpQu67JKW3GOUNSKPeh61eNBaxYLHtg3q0WjOKcV4XVv1
	C1kYeIsDH2kiAsad11KhgVnLInZunG9r8MC0r9kcag8HnKE5//GFndY3YEGl4Itq8n91bN2i
X-Received: by 2002:a05:6512:a96:b0:5bf:fc1b:561 with SMTP id 2adb3069b0e04-5c1b74acaf4mr9451227e87.0.1796077187800;
        Mon, 30 Nov 2026 14:19:47 -0800 (PST)
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com. [209.85.208.171])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c33fd6c1casm2763099e87.54.2026.11.30.14.19.45
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:19:46 -0800 (PST)
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so105936901fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOpmaCBWhF9wTk544TKV7gDepyfYQQO9BYXkSYjOoCaaWo+0TOVFaiko4PCC6OxtOy/WKqyF3w9jAwLbk=@vger.kernel.org
X-Received: by 2002:a2e:bc8d:0:b0:3ab:13e6:c351 with SMTP id
 38308e7fff4ca-3ae7f95f742mr80749261fa.2.1796077184446; Mon, 30 Nov 2026
 14:19:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
In-Reply-To: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:19:31 -0800
X-Gmail-Original-Message-ID: <CAD=FV=X01ZGGMo44xQa9EvAfOMPU3BHVo2QwcigboxUdxFxvPg@mail.gmail.com>
X-Gm-Features: Aa3M54qKFbqdx_aMgOOdlSMhk0VX4sabRGX4YHbZv2VatIfyVJRZg245KnluPyc
Message-ID: <CAD=FV=X01ZGGMo44xQa9EvAfOMPU3BHVo2QwcigboxUdxFxvPg@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM
 setup fails
To: Jiawen Liu <1298662399@qq.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Nov 29, 2026 at 5:44=E2=80=AFAM Jiawen Liu <1298662399@qq.com> wrot=
e:
>
> ti_sn_pwm_probe() ignored a failure from devm_pm_runtime_enable(). The
> helper rolls runtime PM back when action registration fails, but the
> probe could then successfully register the PWM chip. A later PWM apply
> operation would be unable to resume the auxiliary device.
>
> Propagate the runtime PM setup error before registering the PWM chip.
>
> Fixes: eb3f7cbee294 ("drm/bridge: ti-sn65dsi86: Associate PWM device to a=
uxiliary device")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/gpu/drm/bridge/ti-sn65dsi86.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Unless something else comes up (or someone else feels like landing it
sooner), I'll plan to apply this to drm-misc-next next week. This
doesn't feel important enough to land in drm-misc-fixes.

-Doug
