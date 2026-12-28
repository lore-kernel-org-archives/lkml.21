Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486283;
	b=e3tjt3QyKib9jry6sskV78h5iM5DpdYEXla2A36sunEA+CqwstlE3br0xt8qLByVw6/I
	 JRQN/3xNp8B2WZnRC4wfFEoTw/IrV5vrhjEUFTPwrHrbTu4AFVDMCLb4DLl7wF3ObDpnL
	 /Qj18OeOrDgdgpMz+qEGUmHRYn5dc03rAq4w2fMfjMKhOWccCfy9yJzwc7ZJGPoXJqqjD
	 Bv9I5rSkumLUFg4x1VlEMyshE0ZsAtseW3YvqvM4IClYNIW4Smq1RbxmEAeriGNu+0dvL
	 dNICAv6POqNtzHXw/hYXX9Uc1W6XQFKgns8EsRw2weBMnadPm2qHqPmNhFa2iz5yuzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
	b=Y8LbrQNLtrlPHOupT+LQMjNmriwQmjlDxia+bvGUCd4V3H1Q2PWh5R1j0z2Tk+hhEH92
	 lB262HgSfxNvNk5C+xFxoS+JiNQh7q4hViERSURVz1/HOdajxnRFxkb4CO68PgMLiujWH
	 cbEZxvv3fqh6NrgSkBaeSVZ4Pbt0en39Bgd9iMTs3FDnE2gDoPtSV9r56CNkej7EZ2Hx6
	 ULI8nyNnHGxfGpOmOlKndRsf4Tnb9OYs44FjHMaHf3p8L1cfJLGuUKFInZsF7I3VGHUwp
	 ggEE/sZeisIWN536UwZ8HpoMvR2ENYHbEDQ2mlz3a4bQlj0ChGj/btEwjREHR9ykQcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dKXa3k7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEE5606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEE5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dKXa3k7G
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8f6f6b224so49663897b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486281; cv=none;
        d=google.com; s=arc-20260327;
        b=HaijE+brBYEUdZZRoRN9XaAbvPY8Ti0reLlUnftwvRrO/KDDgMLbmMAC72BoLXa5Bu
         u3OJvA16J8NBWHZO7xBQmY+WIDme6k7HUY4EGRMxMLcD+pQa4sk0Pp7D6Bqp/Rr94vYB
         aSOg0c9qN2bCNwrQoV8XHOdbb4z3mnuC0que7fJoBBF6SEr+fyMGJVD0To7J9JZ+gBXD
         El9aK1vZ7VZSjEaDvpjOEeEcURrAxpHfwV4C2LfPYuI9Z+Mhop0MNOz+XOz9Ar5b/ReS
         S55RgSXKeu68BbTMyYUDNURtjqh7+jDd8AXfbXZSWMR878QZ37eUEgpkV6hk5YGPLVSD
         hBog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        fh=V5Ws7aVmSQhBcb/BUeKdDFc+2lLLh/E3lgHe14BkHrI=;
        b=U7M3/E3Oi6/1AX/qN8CxNjBbDen7HCMKEcAfeZpvepzKKQc5dZzXC0Q7YvAKIaI6du
         uzkoKdIQoW2QHsmx8EgRrPzFj9lpTmZ0OmU3P3YioSh6HpxLuOPl0V/GpSszIpetts+j
         KZyFnVgh5HoKhH/fTQ9gCeb1aIZ21Rj68jbJ/7Dl+u2T35w5Qekzz8PQmn3vV8EW9/Sp
         t++/o3KorrC6wPuBqijc/y7XVdDfD3HJN0fmCiufZ1070/09dmsbyLJCPQyk/rijJ4jM
         DFAcj0ho8Z47XWsowHe8Nxn3WAkkeUpLfM8n+r50wsftaSfSnU2QamglUL/M1Kz7vN3K
         SXpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486281; x=1799091081; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=dKXa3k7GBcKJ5FDayrVaaL3D8NrbF0diuWHT4CqFiKz3k0DXR6JZ+MZ7VhuJDgpYqI
         V+ucbL+JAkVrM9UZjeeI/vOKOa5bF5UMXSBtTEa9hCFyGvLzIBqEyBzjzOeCv7cWYyQC
         RS9aVIQRKhBzVUD/SMjLwyV7k6Hc2z+RCY0u+67jdp+W19tD357y2UfdGAKVYB/czY4q
         jawdVDx4NsZxfhTZgSrziIBtepFavSrRmj3MF7XLP1Jzb0gPzH2p4w0hW7RrIdoZDvdv
         CVJkVXhXUvBwTyyRioXtJ24ophotj5iKtvdrXX+w5w2cdS6eWbx898AHSnce6GwpxPuZ
         wV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486281; x=1799091081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=iTVj+4kFzKw4CJQ8DzGL7AISIss+xtjWwav+GCM8uDWTaKZ5RAc6yoNTaXBVVWi9h0
         sLjLJi1bXLb1GXLlhTPK7F33UiYB+Ho04w1lqtJUc38WKcva3N+wODBdHiPiZv/aqUN2
         lJg/KpEtGkjDkEucjbABtqDYIa7onorzw24CeTufRqwOvc+orm2DaprQwBStxYlFh/NG
         xUofPRprb7R4uWEZi47Y1qMW8xzTDtkKoUMBYAVZh8776qMZswWyixVTXQhMC8LtaMEV
         C6WnZjZdZzeciWv3H+3yHJ72JpuwU8Kee8rIC+caxMOyvR0yDhvju+tON2f8DTHDsaQP
         KFlA==
X-Forwarded-Encrypted: i=1; AL+hErGVHEml+07uaIHC6gFRl/5A2jEbtNwBF3Vkgg+7BFNsL851yxB3C1TBysSXdWGkQ4PkKFMUkhj6uV5OIdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT6W3RTCDq1V99sKpz9rH8dIwyv4TYiHrVoonOuvGmH43H+voi
	kb2YpSgzR3Hbzn4SFqUJqYsXVbF95EpKllCID7zedC6mVn6WU3LJReOQlHPUo7vyewf7qwEONLG
	dR8v2nnbMkx+RpO76wbHMVRB7SU9m7xswRvYJjfA75w==
X-Gm-Gg: AZFdTZceojJb6hNyvn42uvuhjFpNjQIm4fTWn6sVpddoX78cwqrU3LRHg2kdNIDJiFc
	i7ZHqPop9QGBXiuPVmU9yQU/VED5VOEMdyPH7ERCUfS0syM5i/AWFjAS6bvEIu0YKpVet1NIgvw
	BOv/OJhRF/B4waojM5Gs3qCFos3Mt/gMnOcqaPUBkvE9kkrVR7wU4QPQfU8lveld5XDZPqQjn4I
	ytiJjg6zsa3Wi6RP+AzKOdbixcRC9SR6+UoiUROjqSXKI3KYagSrI9zTitGlS2tbzWNOizbqx2V
	eGDUHvadl5i/cqUd2z+MbHChz7nMKi19ncO5DE/kbDeEPcfBFlhoESSmKXpRFRD6Ans2cRyJM+l
	HBI5nGZe0kR894Gt2/Gel9CaH6yg4zYO1TMeLMgbK2NtaM0c9VhbkJEROI0P48wt7NyAbOoN25t
	Llnx/ma110qjcgqL4=
X-Received: by 2002:a05:690c:7108:b0:8b9:4c25:4ebd with SMTP id
 00721157ae682-8b94c255108mr22776627b3.20.1798486281266; Mon, 28 Dec 2026
 11:31:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:30:44 -0400
X-Gm-Features: Aa3M54oNv7HKafsVPKXrIbUIzG5mN3-xk4-Ny4D6d5E8O8yXUOxtsf8pVD3pjfU
Message-ID: <CAPGwodp8xgVNJ4CpCMYE2eVLLXzshSpb1Sww_3-qs3r77wEvXw@mail.gmail.com>
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
> of the NPU power domain.
>
> npu-supply is set because the binding requires it; no driver uses it
> yet.

If you submit a v20 for other reasons: This would be clearer if you
were to state that its use is for future voltage scaling
functionality. Otherwise it raises the question of "is the binding
wrong then?".

In any case:

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
