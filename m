Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436015;
	b=J4ASk6xdLqf8a9mX0eMsb3MpC3XDbJ0WrNk1g5Bpe0pp6QCV6rtKAydQIn87DYaUIh/J
	 NpXeHRaDRIX80QM14BWro90e1HWMhadJmeir74xx2+XclYUlRh9aKDAbONJMMEEU7RWV7
	 4ZQSx84qopwqsCAb/2BXW9l7OAwi66cL6JFgzTd+ruIE5vc0KKjO9CGZER4UoWG+eKxM0
	 DdXEU91mGavdZMLHq8ph76Qup+avUHzYebHDnBncn7njvP2tmg7Kjmr80sPNOk3ZRBgEf
	 x6lTOZCpnvHbLHFNhgKwiGTr9b/HEvzVba7KkXI+zB32jIZjmMvdt/Hsp1oAltyHMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
	b=YJgLo3wClGPIwxNPffZocMv4b5DyJm0XM78j2E9zuM6ICPNbA+ScCUOQSB7zT4CvqRj9
	 LcQ/Zsn0Z6Y8p/xBUC9cePQe3wNcgH8fGuOd461svhpArH2JFuGJcWQ2zYZ+uXbWqC0QV
	 9qVQ3Eqh7odbZx1Ybomj612s013ijVOpjukBNKJyttj9uGgRJaIDOe1n05FldCE3SgkfS
	 j0rNwdgBuHprmwstWnq8g9hWVWIvAWK601gj7pQIO9e6fo8GKZ9ePicdVVx0pymXmMuDG
	 cRDXBInaxZVbJO+xyDOVJhLCIFOs4htoDSfAulCHazX6SUysGshsQHCqUWyiA9IaaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA63606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA63606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so127644f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=PwTKhJglwRatf8iIpZie9QQaELPXTHDAxDhzMsElMwoibSoj+L8KEx7cpIzItSUCPr
         AmsBkxv9eZR6BW5cKN+hBE8AZAkXlIWisMJx7940fKRPh9oqCS/jncVj+PqipxJl4rgs
         eYEhGLcQMk9AZ6elByvMdh0mP2NFKJIFoScpeDXqR8+5AAHv5QQ7kyUsP4WuV4z/W3ds
         /17JZ5FydxdE0Y7An2aRyVRuussb2Rg+xW3rTVh7b3wVGPmYCb3VIViWKQFnQkPIcl7E
         aXry8AcvWWObQT7gBHp+LSio+jscLYA+S1+1uCrzM9LXmXpMmq+8s8RMW0rZ16wxcaf1
         UCDQ==
X-Forwarded-Encrypted: i=1; AL+hErFlmsPE6Lm0z81cJG7GY27k7yJRBYL5xxTAF5N4r213NedOo86n94W4tJQJnHMw+8hmQf/nqf42Gbpy1pc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6EbHGcnlD/THV1d7477cJt8WhfR0grs+pJ1kLTxFb8ggsv1/a
	ZEnQFFIqaFeSIAYkjJaKTeMf/g9PucgnosRxhb/3X/BDh9Ikl7hDTHam
X-Gm-Gg: AZFdTZc/3QBcmnfJctcqeYkaNfU48cTSSYeJg8WjUW4fiGXSQHvDrR7+lL2++TmK5Q3
	16N53QiIFfKWCHXHOTuSNFDsdSmHVQcEmFBQSqmK60+iQgJoIm8XAlybpuMjOd+AYjFZ920CJ6m
	xJ/52ABb6xlNbAtHBjcWJRcjr7umxRCL5Pe9PNIjQF9qAXv82QGHYe80Ozfre5qmMrKs7kSM8VZ
	h+oiaXcrXYcFJuZ1SYFOBfGMfbv8LXFRqmVb/bhNNbkMUT1B5fFmhWHe0I9oy/lUD1+sxEXnraW
	dpiN4G/yqZ7ANTxm/fCbdPKaQuvxRlLSEuNUcenX3Hk6IBhAmD/jn6BF2Br1eF9mNobWNuPxEZC
	+knmpUAOlEwT+22wH2i2h/rzL2XOzVdeoqsl+QWaVL5m9HoKes+0I04zxXFmqTJWKXwAOeoRMHf
	xoooLWh4P6+CgNLtQM/4LkG6DYBaB3hH5/Kl3U3ugKG42gJYMnD7Lj4UcDuy1I3Kb61UcTX+AUg
	XxeogvJbDzzUKM5OgaVVYtMFGBUtLpW9MBjCSpn4xePcyrc5gfQjlVeNaOsBkpZGW6qH23iOV4H
	EnzM98N1xIE3xR/rC+auO68xfmbmfHfqw5l8QvxPUFF18SzhbdJT7tGnkE51LuJnk4JvFFGykIt
	zIVVYAv0TqhozYWZ4lkfdoUWXw4RkWgFFXnH1kriQ6XnhbQ==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas
