Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796449;
	b=rx8n7O8ExQQcHpB1HCrFRwjaYM5euQcAhhnoVBMDGM6R3RCl4600+mX+dd0X+fzCNxiS
	 +g07IJ4LFSexou0MsFwxFX2O2KZKZ7stC4/5M3p96Rum8RnSCjGBKRdhgt5rec3//hRnM
	 RWj/eNuaUhKEuZT8eyszNoEFYjzM+RMQnY/mSUwxMSkGDmVFmrvUv85xZh7K+d4mgIHMk
	 AsdF1ckBU9Qraw1o+clDTVGEUF5l4o7y2zTthgqPWzSJJ9Tt2hHS344bF+lqxTPcpnuSB
	 RSlagoirMtwke3X2M2NCMubIqpb8306ByLVWqI4vZ40eECXG492s/a4d6ElYBvgryfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
	b=iaHkDVPEFTI2jdjoV7cPYWsc6Zg2n0SANt5KRcBakoOcpiuQJRRx7tIW/cSMYIClSGp0
	 M1nWJzzbzzwKxBRXuLJQ/hceWeoumYHL4JX+zPI64Mv6ifR0uooIxpCjvdNl8BRv15y1r
	 e2vYMyRQIO/rRsx4t3OTjZPU1d8YP676qN9q2AEVFhUcDWAaFTHRciFi/zDn9fcUItSpH
	 W8+68fv2arkcRp6SA9bh38bnhyPXibIRAZ1i1gKVrrgli+gwcFaz8MtRmZ+yoB+IstEGi
	 0bsIvmVeyZc1Dq3nAjjFXe0e2H7nhJcfKzSWeGM2U08UEZ03KemdH/fq36ajNEd2s7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bFh3J4/D";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8DB606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFh3J4/D
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so15466555eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796448; x=1799401248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
        b=bFh3J4/DdpgzsiluIiseDY4d0mCUhkHyh8NZTeoNgPTSHA7nXgE+3PRh/h2n+DIz+I
         B4DvJn0Qghcg1qAa8qeVoDTKStyWsw93kjK1/CkbRHzrqKmgtIznzEZH+U6ZGvmcUc+3
         yAcxH2F6LC1mQc/gPXFZFlt09ZFxOWgF00ZH6EWpRnPJh7RJ1nFqbS9AXgqrVzyPG11A
         1JBD60Kt6wzUlCzCjAxUL7/Ar3xzDYtwo1B+e1TNuLnhfJ6n6KUon17HCjcb2ckXdg+l
         H5YrYR8SxWBgbASZ4k6HwXiFYlH7U6RIoKdMYkZmS/JmD1wyCJwXdmRfIHipt12ozHWT
         GFAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796448; x=1799401248;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
        b=v9vgM0j1GdXt77jS54CWBR/ad6G/xy0uFIQgNLtktQofUvWo2xH9Kjme63eOQuJiW4
         zga+YKYi3nPurYtPVQZ5kYV5KAs2ZORHwKugp6SnVxMYDwfSzmU4WoPb5oWL1pYLTs8w
         TbF1MNBC87C7Swn6se+2Uts/vSDhrW57GkD6QHvJXIF/CyYfcZrJHYAf2EjFrEFyCtOn
         PC/yFJxdQ8rYFmpsAMNycteM2dr7/LrB6aKl2xUWt5dKVPrfbkUCRE9u75Jcm1TZI6gh
         QUK+Opc5M71Xp/LVAz01vHgXeFY0/Oat2QnitaKmHpa7G6dgJ0M/TQm6PTHznA0GnBce
         cF2w==
X-Forwarded-Encrypted: i=1; AL+hErGLDVa+OeuC8MhYSLQbr8ur3+x+L/6JVN08WtPc7Lz+hJF2hWc9QBtNPlhH8g3ebrbVaXwALG8grN2nuZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTHjGpsB/XM6H8w13tVuHoxuNZ8dGbGkfOwY7EPafoQBe4tHAP
	ON0ozLAJlI/xghq81+iPbId5jpgjKoZyQQASrV66BV9neBNGTkAqgtxn72slLMC4
X-Gm-Gg: AZFdTZeZCOSrEVrk5OfwvWCZ2Lul9kw7PxdZrFb3eA9eeX7cFItExqRTqOvMoG4bsC/
	PJzcNnL7v22tEiZeSl+pGjvylF7NIzhSkG/6wmwQiX0xOcW4VvokoW0x1+GZaywpogTuLYsMtf0
	smwQTh++ldlrw4wX+4B/Yq0akeC10Uz7OYzhZPUd91uivb1PhSIeMNAerlDFBfvaq8kdWa6biWq
	15vDeaq5JGvyGZDA3H5C2cfEvdCIC7b8eZTzVOTq8959O727eWSJwQW3IkomhJA9D9Gtopz0VNX
	jG0rd+0N7M8aq7aBA1qqKAtMq1gJW8kEFug0sKZ5zC5uP+gqO2IZkk4zxdpldSCcrE7l5/h+Zar
	g4P3MPMZv0WXGG9iP7bJ0WswDYyvUo/jsb0EFSJG+AWJWxbY03NtUilCDbcwt0tkwDvgtkNuuES
	tyZ6sF9Pg4/rLiIEM+14lfqv+9/V/aFpUbJnKovHdYXu/ESE55u52is9HvyX7z2vIiWY2GkF5J3
	bo7bkRP7B4OhYGvc8v0VTuHZTibbheFGLPEyzYDFFXLRPwg/jNv/RzweFte8AiV9rUY2gcUECKr
	TF1uAi+0StpsP+HIz7uyrQoapSRLkX3j6d1ewPx1FQU5PSjlL7/pd3flh9uRk5h83uhPrk8ny1v
	XGLs=
X-Received: by 2002:a05:7300:538c:b0:38d:9c17:f085 with SMTP id 5a478bee46e88-38d9c17f51amr3843135eec.26.1798796447921;
        Fri, 01 Jan 2027 01:40:47 -0800 (PST)
Received: from sinistersix ([2402:a00:163:2ce9:e956:f84a:5439:4d87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm55086573eec.17.2027.01.01.01.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:40:47 -0800 (PST)
From: Shail Parmar <shailparmar26@gmail.com>
To: andy.yan@rock-chips.com,
	sebastian.reichel@collabora.com
Cc: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
	Daniel Stone <daniels@collabora.com>,
	Alexey Charkov <alchark@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com
Subject: Re: [PATCH RFC v2] drm/rockchip: vop2: Add clock rate mode check
Date: Fri,  1 Jan 2027 15:10:16 +0530
Message-ID: <20270101094016.590344-1-shailparmar26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
References: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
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

Hi Andy and Sebastian,

Thank you for the clarification.

I went through the RK3588 TRM V1.0, Part 2, particularly Sections 7.3.1,
7.3.6 and 7.6.1.7.

My understanding is that we need to distinguish the logical pixel rate
from the physical VOP DCLK. In dual channel MIPI operation, the hardware
clock relationships account for pixel parallelism, allowing the physical
DCLK to remain within its specified limit even when the logical pixel
rate is higher.

On my RK3588 setup running the Rockchip 6.1.75 BSP kernel, I tested
640×240 at 2000 FPS using dual channel MIPI DSI (left/right split).
To enable this mode, I temporarily relaxed the pixel rate check in
the VOP2 driver.

The logical pixel clock was 396 MHz, while the physical VP3 DCLK was
198 MHz. Both MIPI interfaces ran at the expected clock rate, and
both FPGA receivers passed the payload and framing checks during a
continuous 15 minute data transfer test.

One point I would appreciate clarification on is the VP3 specification
in Section 7.3.6, which lists a maximum pixel rate of 200M.

Does this 200M figure represent the maximum physical DCLK, or is it also
intended to constrain the aggregate logical pixel rate in dual channel
operation?

Thanks for your time.

Best regards,
Shail Parmar
