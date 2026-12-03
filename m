Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256237;
	b=yrDzxuLTDOO24LBPmghQZqRSDzRffL+E1nsWMbL8c2V8i/zc5HWJ8QiHzvetVNZMluvi
	 e7qf7C3YS3r6tv4sahVmTGa4dBKRLJ8KMXJDxLfTD/cnUBCEbui4zj5BQRr1RyoAT6Hqw
	 J7RPdLBc5UzWrSGbIAXt9CqnuIWlLy4LeCWoPW/0KKboW2/0IO1JEmQLp7pFzRL2ysZb3
	 JxVRzyM+BpjXG9e6FXXQVXbV0hCfUHZcUN3y48Hfoa/4Lawq6cBuugnmoalEDSvQGv54U
	 jPqtAqGKNmmM84E/rPjcg87PO+if4kDThP+WJw4DnrpHwH4ptGmHbkpAmWa85gn6lhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1jPqdV6C1LrSBRqlAwvwHeI5HvBHIAOm6qxplQeDLE=;
	b=cstlhOlutTF8ieSJV6cGijVIJ3ycyLdBCExKG7WJl9PforH6Kt9L2t1kqzhEF84XlDU9
	 jWMYnB8TUkuXmMxZ1hEKGmYZIdBoz0FxYdHWSt6MEpUKF4YlSTqXo49ZwQAg6S9jOriYq
	 uCMnwqVrxnYhowLp/EXBvsJa0GZxfzmhrzhceh8pCCDWDEr7bsfIEzFw9EInPL7hcX06C
	 RxzOyZL270yrIG/8IpIlNxLlFYxZ04rpBL0+ZRZnWCUPp6yVwm2Hj/MZ2fay/Hqc2DVMA
	 7FgUkeWjx9eGkl8+I4PfVWnL5zxnbcP1ej/lT5Z1ZCMot1XVnbbjM78kQi/oWhyEp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvTmRnuz;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7645D606A691
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7645D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvTmRnuz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so13056979f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796256226; x=1796861026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1jPqdV6C1LrSBRqlAwvwHeI5HvBHIAOm6qxplQeDLE=;
        b=SvTmRnuzjmlfREIYMHhqn56WGPglfw6rhp1ASFJekn0MIgiIceiaYELRJoV8llpIXX
         ZfYL9I0Z0MDCzByhirYZg0RNy2VFC2GkRjhS0/L+IN+ASiqjJIseX+AiGDCU7ZbP3vlM
         6A/XyHs+uhdc0ooBmawCwozk/DMCbwA45coi8Z6yCMFLENapyjyXt7NaFHaXFDghlK44
         z9OtzCfTV0ogvJdXhkDxZ43xC5ZOSytTKksSFDZKTY/EhZcWVOUrfrzooSNDjHs7KsIq
         COkphZwlzBW+U3e5PMiG5zJ2ngx2toTKMiPg9HQwRZc2xY+32PEQoKVuwEekIMf+6/re
         1qEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256226; x=1796861026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1jPqdV6C1LrSBRqlAwvwHeI5HvBHIAOm6qxplQeDLE=;
        b=NXPX4VwmCy+nsBzq7OqQPXL/H/ACuyrKIQHsiCXY5OKGBiQgk62yIvxnrqVnAN6p82
         3liSmehNlv9ZkxSK/IjC39Dc6r1ewPAhjaYo8CBKCfUkic7cmc6wfhPayw3wlaj+oj7u
         awbAV5JFdPB8k4Cx1uEwy7+a1ExkGBqNkp4dnNx0+pgpbXR94Cy+4TR9saxGwLAQ3Ngd
         Pxg4WEExyNESScR+dwnvOdGvAg/1hf5jYII6CY07ptYzUoBuJJPRjF3HhuoOf1x5E/4q
         UxVyuQG2vQOGqICwkGhXeQLJo4qc7eWJyCIirE3tBZuBW2XhNYXD4DpF0ou1HuaQhQTw
         toXw==
X-Forwarded-Encrypted: i=1; AL+hErFiMzK3dvlZe3FCmn377j2md5hzJrAxFws7puc1XD6tANRJN+6DdpVuV5EsrNgEMmsRJcRd9Kjaa/tksX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iyR6vbr8hjB2NyeOfcAVKq7N8r2+wdxeXODJRX87qItscRF80
	T0UvCuJmpnPfd5BF8hOU+fMljhaMB4XjmZURcHdMXik5fLdLfvN+kCY=
X-Gm-Gg: AZFdTZcjjX3DvkpZP4lh+Pf4DMtJCkAzKe3nv6U38kpZWnt6A0GCz1/DVaBrMq9+BXz
	aivlJme9bCISSW+LbTS8uOX/02xJfNkCflqrxUKuqmAIvRZIzfzBGjWhGYI2cVRi3ryLZsgSwAs
	3NB+GPSy876SVHfnYEW5ujpKe7W20GL6sDqhan452CaPlA2nh27btxuD6SJvEf5I57RJjX6B4k2
	rupjDTSN0f3KR4PLcdAp1z5KGxLlqXKXs5ycN1k/xmZymZKHrz0+bfB42U8H3+aXLrk4H769BiB
	lDmJprIObpecWr7Cu7soEEf3BAi74CSvfT61ZTTXZCAcAcRcPJk3NTM1o2JEPCcMVZS7QjrshUX
	NP8Y76p0j27zC2m9I6hKx+ZuSnScW++01tD+TrxaX09HRpEGH3L3IVvbo0WE8MU4+4UbbiJnT9H
	QPyoW6+mK9nXqqCVsxTG9SExumnHKVgK2KCwZP+YFGlaW2fzPDn+gdrID53C7f0XzhCHEv7QJnm
	LdosoHW3os2mmD4AA/IBBZ6qcKzRvumqbsGVrzok0qsS0mbz2bUWbDSbJXMBJAwCFoZR0XfO3jD
	UuGeb2IWDz8Gnb6rZgbA6Okf+Fe3fo+yQ+DHvUBUIUif5ZRFzdtLL0JJbtR/XtTA4Hf6c9axOW4
	mTYbyZLwPPte4plA=
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id 5b1f17b1804b1-4bb88817f77mr805425845e9.24.1796256225805;
        Wed, 02 Dec 2026 16:03:45 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm49508025e9.4.2026.12.02.16.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:03:45 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Liu Ying <victor.liu@nxp.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: dw-hdmi: use display_info and support non-HDMI downstream connectors
Date: Thu,  3 Dec 2026 01:03:38 +0100
Message-Id: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This short series updates dw-hdmi's HDMI vs. DVI and audio detection to
use connector->display_info and fixes HDMI output framing when dw-hdmi
is chained to an active protocol-converting downstream bridge.

Patch 1 resolves the FIXME in dw_hdmi_edid_read() by removing the
deprecated drm_edid_raw() / drm_detect_hdmi_monitor() /
drm_detect_monitor_audio() calls and latching
connector->display_info.is_hdmi and connector->display_info.has_audio in
dw_hdmi_bridge_atomic_enable() under hdmi->mutex. This fixes HDMI and
audio detection when EDID is read by a downstream display-connector,
when an EDID override/firmware EDID is active, or when an EDID read
fails after unplugging an HDMI sink, while preserving the cached flags
across transient RXSENSE power cycles in dw_hdmi_irq().

Patch 2 enables HDMI TMDS framing (while keeping RGB full-range) when
the pipeline terminates in a non-HDMI/DVI connector (e.g. LVDS, eDP, DP,
or DSI behind a protocol-converting HDMI receiver bridge such as
Rockchip RK628 or Lontium LT9721), where the terminal connector's
display_info never carries an HDMI VSDB. Patch 1 stands independently if
reviewers prefer a more general bridge-level mechanism for Patch 2.

Gianfranco Mariotti (2):
  drm/bridge: dw-hdmi: use connector->display_info for HDMI and audio
    detection
  drm/bridge: dw-hdmi: enable HDMI mode for non-HDMI/DVI downstream
    connectors

 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 45 +++++++++++++++--------
 1 file changed, 30 insertions(+), 15 deletions(-)

-- 
2.25.1

