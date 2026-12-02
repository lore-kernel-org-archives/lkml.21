Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246069;
	b=GsgcTcv3iW503yhoqPRaVPj6B34TA4iUo4XRbULDzHmyX3WKni/AHTmfPQSMVsFiVb/U
	 zj0c9gA7pN8eoM2VhquoPM3fL3TB0T9/bkEoYX4GyvwTCzQbFOG+uNbiyUqSGP9y4n6u3
	 EvFY75CF0wZP33Wu06QYHqloE8rbsVyeLQXSgUc1hMN2c64oyGIhEYVGxABBlt6OVEVrY
	 2g4btu/XaFn3U0aOop5Yv2OMrGzavr3ePBIlBS4D9sZ2cHh49+uSCSxW/IznTikr5rF6C
	 /PB5SyxSJTQHTMD0QQANaRhHDteE2Z7heA5eb2jAhc7RLWb3+O6lbDPanSIFwQrj+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
	b=rJ5FBUUTVSh7iLrC7RDaL1wei9CwAjxsN5erQKGIit02OCixjJqIsKMEaNr22IC8YnJz
	 ue7EZPd7w64aFSvaih1dx44/6qtmyHZ8af0SuNIyEaNe/M8nNcSYuZi0jWFU/Jw0ecqYH
	 IVGclFnya/I0unUmQq2PObmlhYn322MQMVxdt8fKXrsxUYHIeGkAg0JyYDp7NnOWfGEKh
	 qAznepPvK26cC96QMant2w4k/riLJf456ezF+nhh+gbteSWwHo+TFlP/yzkSAPolGbMx/
	 KkTyyJUdrm+BiJkZ3Pa8i4RwKzc5num62a6d3q60YbqUIpLK5QJZR2K1yb58nOmb40w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYZnRMKS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19756606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19756606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYZnRMKS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso72388065e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246067; x=1796850867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
        b=XYZnRMKSPvkJw2taZA4xKGz6Jgk4UchMweNT1onuSBSKbcpSXC/bJl5ad+pHAnXOI1
         NRQWnY/c0WtbcVY5uLjzKavWKn+b8w4BsA5TxxiD8rzBQ62QEdghUJrlx/1MbmYlGX6E
         CgsFbOrqsv6zeCraG1bdS0sxkyh8VXufDGctdoE+fWfNZsWhw5+ejHqVllDGnTl/FmI/
         rvXmoLHlsLlj73WhRThN3jS6bNo2DnXJMUoqUMEowsGGGJFo7UcMRiPjs/nABT4HlbnK
         Xxt2RbQbylQI/XJmNf0vz+k+fmDVkunnT+//1yixFjU05c1Akc5riS39ScBJKugozeST
         EHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246067; x=1796850867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
        b=xvwv5n7/p3q7Hp5I4m6W3c4dgJFlU/i4xOGhNEylxPJCpybdR3c3I6m2+xstl3wk90
         Dxs6Y/klyiKkhL26LMijrU+Nb5jB4HmJj3ZYXQV0fMY/VhVee8reuGAX39wVcWnh4oOt
         0eM5DfFUe7ABshu70rQW2jiRk6ySwz7kZ0l9C1PEy8nLtjmJC0F1atjVzUkuJ83AYLqT
         L+5SXJGHLpECw+g59RzyJ8nzN4O08PX12iGacc2sFK5+dzRb9gLcv2xxjuf8Ky2C8Jxz
         I5n4x7FsABJsx/9aw36pM/T4Vgozy9Ee+XnsOB4SZxfmuBrkscsh/i6vEBzTCSO+wCJ5
         4C3g==
X-Forwarded-Encrypted: i=1; AL+hErFSZjis0+0sIJDNoUw4smLlBNcILjMAk6wlWupaUlhMfVEJi7UkX8z7+CNiQj56n7Q+5b3S0spjgtpl5l8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n4s4i+63cVUbVIkfO1SGrgkG6wdVOzz3lrntCzFuoMxDaHSWm
	xNVU3RUiL2FQG/5Wa4cyOJghN9G5icf+qfj2+3GSqlBOELLAOLiuwh39DhyBNni/
X-Gm-Gg: AZFdTZcWh5dfWincdOgIj8489UCFU/eWC9zwlf9tEWAuw6gYLPXPU6rhWmM0FIsfqvy
	6ZfabuodIErAMgeVbY/LfwFNZfVjTo+nFSI57yN+1GniyYe1PkevNoBMz6aHLqbdXTtmNtlrdMR
	rGUhtVctH9Y1mCsU0A3MaDA3ikbL4SPNMvOSHvn3DwDH4DnIh2oY4kNtbHEDNnlhbEQwLJzd77s
	FG+wx7BgzaKRdVXz6F5FN6luygOQQ7mLY56tENNCa/6O2DXa1BJpeBT0uprBHR3YNP/pPciMvDq
	LL+awXwqMAHAYCRsIfofeD17cBHVvI09pJsIJds/kjHuVWitBDNRZwxITYcbzWaFoWlNumeqGPB
	XB3vpR9OXMFRFdiCXW4PlRH70a1asVnqqn4TNvNnp9cp8RG+RsSJee+h2DDWUjyVJ4v/DU/P1Xg
	xUb7cpVA0Jqm/RZuhav4ZMQkG8WSFeLyPyp3pniudCnJUkmZpXXt5wbbXUVYt72dO3k723F2uyx
	EQ0GLCQzPcHeix/5XfxtsSZlDaAJ20f7nhFbVm+h1LeMPPy7L7eo2suQjjswedvwLFQDoCDno7q
	N7GFgKMjG6kpl8PMR0wFOQpzTFFp/FQXirdSQJCvQLobKIHJj+2LAyTBMyPGillyhd6lZCqc/fO
	fzcm3XYc1DaG3RKcGQykuVqECriyAmuil1GIGQjQwBuYfgvp2PL/XjDQK4N/7MATJ+Gz91ZH+gl
	AMXD4p12EK8Ey5
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr812530825e9.3.1796246067403;
        Wed, 02 Dec 2026 13:14:27 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm16085235e9.10.2026.12.02.13.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:14:26 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andy.yan@rock-chips.com>,
	Liu Ying <victor.liu@nxp.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the hcomponent lbcc
Date: Wed,  2 Dec 2026 22:14:25 +0100
Message-ID: <20261202211425.3026105-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com> <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn> <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Icenowy,

> I wonder where is the panel driver available now.

Just posted, you are in Cc:
https://lore.kernel.org/all/20261202211233.3024959-1-romain.tisserand@gmail.com/

On burst mode, I tried it again today on the GPD XD with this v2
applied: the panel no longer stays black, but the picture is striped.
Non-burst with sync pulses gives a clean, stable picture and survives
suspend, so the panel entry stays non-burst. If the datasheet shows a
flag for burst mode, I'm happy to test it.

Thanks,
Romain
