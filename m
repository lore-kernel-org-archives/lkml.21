Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182453;
	b=RVA58R42hPNiwhzeuW30FaPNZjT3MGP9YkRCWY8DlHW0688f6gcYwzxEznPxeThK6AzD
	 xXPEuccCM7xhhB4zWgjAHyb5vvlW5R9IfZN7GPujCeYQB1FPEpSiDjBRym14aQjyOVh5U
	 nY4nIxOI6mn7/h/sVBDX5aGYbxgBdneZcrdHOI82OcoD5KdpgyQDcRO+Js65rHzMseOn7
	 qiTZDmzICa8ZFNvNlLS345ItCVedXJx66NMOLD9moMb1Wek1kV/ZG88NA6jC+oj+FiPas
	 PnBq72DPqEfGDThBtnLv8KVSIHIoXbQ+vtBv798sJ8m/rCH4WidrcjYdU3pbaZTtI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
	b=T9VJEHK1L/1SwbE+eAWMdVghpBbLNVXNJSdugiryuouxAnvyLZokDy2X8bv9QfMNI1gu
	 F1S/S7/2BiO6rTuYpWfSK1bGY072r2/HbHY48690gxAXxEYqvO27ai3scmadZ7A4S5e2s
	 RaRDvw0u5mKPme1eHcCNjuDGHYxL5tsfmUyR1UzHfnO3uRtVHMikER9l4/Q1I41ZMyAdx
	 eCcjo4rpP5BpCK7Kn1/CN/UgZjIXBf6W6lXDHrKH5//+EQUThcz578mWwacG3vGQmIIP2
	 xrPMx/3og55mgQjaQMeC3fhNMlroOY0ARQCOVJKSu1Dif2ML+z87e/9N1RPCxYCp5Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bXNt8mOl;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AF9606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AF9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bXNt8mOl
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so12407581a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796182452; x=1796787252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
        b=bXNt8mOlrZFH0uwulnXTgnlfBMEgeyTRZPLA5ZRsPVMGRDBjatcMHaeknPfNq6tc7c
         hCknF+8MQmVedk4z2Or5QyiXZ9adcuyKoXu1AEvs5D7P/8wQqYqKDQA1+H5y4ij6A+4F
         s4iXtnoRbF9ms3OVlrBJpkK7arMJmGKmHilbg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182452; x=1796787252;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
        b=xm/1AUf64o3h0TesqDZv2IdYyh8TQatu1tOpiOuq25Uxqvji/jIylYc6f0o4uIiqzL
         Q9T6++6337vpB9xcTDoFRFhdiGWOzLk4GmTguZ/NgtGCprAc+N+qJOy+7IIg66zGwSw1
         CApa05tIPYIIu5Ju3HdtcNt3U6wKfGTuA5AVeJbOawucsAMLLD4yZVHBB1gutsPQvtDm
         Cx2NUy8syJtg8ifoKiETL6lV1XZwA91EM/KRxwzamGtozbXvMUwcaSQGq5+n6fUeXK88
         y1z24YmROmF4itYN6XRRWhyGSdbi/AOFQXImP4GLJn6xk72XnrgCC2xRTKprUoj6Crc9
         6FuQ==
X-Forwarded-Encrypted: i=1; AL+hErFXNZDd5TSxSLHEiztZD4XU2yR31KjZTdcsBYYHLsoL9AV7GdW7liY90aSM9h7ATaLta7tGebm+YT+SL8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z95sq83FCN0ghUApajwLuOLe4FmOEL876TRPS0HY6wfpIQ9/1Mn
	ft1mHV4gmI2Gt98xG4ddvxsgWJJrOIcnawtwfuY50HMa/XappGAFfLFPH7MIPFFxCHivOfXbImK
	vHr/7bKS3
X-Gm-Gg: AZFdTZdqIhYi/kpd5GIadDHDU8cRjwAQ9ZS8Y4qwodCKPjlMnw7IMuxfFKticV5ZQrc
	KftHPswqwCH/HAsklgozWKE6Z4Dwnd0ahj9urqVSwpk1f3Ox2b7n9kqpHxCg150e626kllkfy1n
	a5Gmou+rpHraeMG36PCbC825vvyK6hVRwvOtgvAusPgsEp56aeGjLom3dVKryXIZ2wt0o0pZPyc
	J4WPQaldly91xFnB9OzHu+QWLuzxDIckQVoXeIQu4+6L83aB+FOPGf5c+5RVR2oC3NNAkKKf46N
	pGgh9eWW3vHSsRAdAdmwMnBkejcejaumDzCe7nT5/2l9Z0+DTBaxc2qRidmGbf90WaUXfKC/D6V
	Ux+JSN3Vpb/37noQTq0k8NvfRtqSEoRgRNR6jJSndDkFKDwhKTJl+wjZJSkavxa1dk8Jbs8Hg/7
	tOtgdomdg9eMKRTqwNyKLCv35qDRV0X42XHIUAMG8Jlki3nK/eJD1Fb+GG+Yw0N+mjpKU8Vz2Fn
	xr1vdbjfvtpa28MMuw/Ww2B+MGIFP/qL5bgd5pOLrAS5eL+hMDQc0lWgL9BeEqVhfLGsedzalcE
	muvx0r6FBQx6Q7/1ZKzsYiTl9aWLiNddxjnIzl1zGyRPO/3LQ4GpNIM63lgYMbV/Vek=
X-Received: by 2002:a05:6402:42d5:b0:6bb:ed6b:b975 with SMTP id 4fb4d7f45d1cf-6bbed6bcf12mr7134960a12.38.1796182451997;
        Tue, 01 Dec 2026 19:34:11 -0800 (PST)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com. [209.85.128.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba6f8fa5b9sm14609658a12.37.2026.12.01.19.34.09
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:34:10 -0800 (PST)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so100720555e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:34:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEgLMfTA1+2qMn3JuVUBJiPGUl2YKi7WAp75rc3pVq/6KA/gC+4uaEbKsXucxr0mQHt1jZLcQn+jiS8rb8=@vger.kernel.org
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id
 5b1f17b1804b1-4bb8880ad68mr765990825e9.5.1796182448783; Tue, 01 Dec 2026
 19:34:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-visionox-rm69299-enable-v2-0-d4aca6d50b05@ixit.cz> <20261126-visionox-rm69299-enable-v2-2-d4aca6d50b05@ixit.cz>
In-Reply-To: <20261126-visionox-rm69299-enable-v2-2-d4aca6d50b05@ixit.cz>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:33:57 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WRaB4qLfNa08jNyBfPgX0dWRNCeiDLyvaXgbH=ryjq=g@mail.gmail.com>
X-Gm-Features: Aa3M54r1U1GTKBxsYMZCy7c1AtZH0nJ29w9dHBSa5uHKeiG03408PWrFXyRWiME
Message-ID: <CAD=FV=WRaB4qLfNa08jNyBfPgX0dWRNCeiDLyvaXgbH=ryjq=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/panel: visionox-rm69299: Move power_off() into unprepare()
To: david@ixit.cz
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	=?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Alexander Martinz <amartinz@shiftphones.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Nov 26, 2026 at 11:57=E2=80=AFAM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:
>
> From: Guido G=C3=BCnther <agx@sigxcpu.org>
>
> No need to have a separate visionox_rm69299_power_off() helper now that
> visionox_rm69299_unprepare() only handles powering off the panel.
>
> Signed-off-by: Guido G=C3=BCnther <agx@sigxcpu.org>
> [David: only fold power_off() into unprepare(), keeping power_on() in pre=
pare()]
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/gpu/drm/panel/panel-visionox-rm69299.c | 13 ++++---------
>  1 file changed, 4 insertions(+), 9 deletions(-)

Seems OK to me.

Reviewed-by: Douglas Anderson <dianders@chromium.org>
