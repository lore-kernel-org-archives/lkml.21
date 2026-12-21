Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861888;
	b=xE5RWRbU1zg40c1QaWCLCtecEIR33LKdgehDb47W8BjFADU0D2H7ooWAD6ofN4MwkMph
	 baz2a0Zqb8s0L1lM492AlSuaV4Pziv5s5VfvvGF1mI1LANMUJByeHXEXt+CMF1HJ2yJ5X
	 NvK2qMUpvQoJvEYlAGbQtQIybrmmg0oK6yQKeZ8/MqWNovQc6L+c46Hb9dI63XvBS5NwD
	 nKzNX2wiI8K+zgkn3MvpKfBeYCxLE4JKE9uJQxfGI24zp1pZpQgTncPILc65miEIgFB+r
	 JHnvMvnqwu/heWuTGfZHID5WGkYZkhryhbnmz3oudbTcEF1RRhBflCV4glXI5DYZ8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GcvpuWZJkzqIAXojuYxLIDpXfNEQAI5TBa0uDu9PJqQ=;
	b=ZpmXGT9h7PhKL5ebuj2V1G02spou2cmHVG7irAekIsYtiiHK8/MCWPYvQQaAFqulclA3
	 lfd7UT2wVnQ86bUK4fPDRWO88Hbk4udW7bWnesJd6Ycuw5IgqMiwuMPoRlWBpkN+EB5hp
	 fyYMNLtt4P3XWExbjXLa4KcfX2a+InonmuTGFzlvnVNkbD0kyHsm4Mz9Ckfy9BFWet9Td
	 oeJkgnYxFnxdCHCtbEcC8S9dpkWmn4H0b5Vt17orYXnatX84KUPXzOgg1XGq9JGI7GOhB
	 L0r6fD1S/cn/z+gt15bsAwFYfpKKKL06uL8xbHhnsCiVrQCN6mlj5y4D5DjG5BL2ezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjIHgN3R;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF5C606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjIHgN3R
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso9425955e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861886; x=1798466686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GcvpuWZJkzqIAXojuYxLIDpXfNEQAI5TBa0uDu9PJqQ=;
        b=fjIHgN3RybEwOHg+DmF0ae5+SKj2qggEtaQ2n9SlpWBGLs0DWMYf0oCbdQfKCo3wII
         oHLcc0Pehs8lfn58yt0wX1IaEBa3m6StPEQuIoSzb0hRYPmH8e0etdrZnY4+QM0CyxTi
         GX6aGEovJsXhwVya/fxLxpm6ZTVy9p7V9XI9VRedtx8hnpul1MvOsD+/b8b5JIhh5zfb
         6SGBFEYpX3bg9pSc92RIIxF0yHxcbZnSArHGfuur4ts1f1tGXyOyHlvoO5FryOBWz+lz
         7EDLLpaxYrvy9BobosyHTtTV7jHmMgqCCp0sEclcNjn7kNKNRadGDmmqVI+mA5Yl4GsF
         lb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861886; x=1798466686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcvpuWZJkzqIAXojuYxLIDpXfNEQAI5TBa0uDu9PJqQ=;
        b=EMJz0GaWi60WkmVXSY4BUu9vjzCMIx/LYjvPDehhSJLYKxk9M6Q3xzl+jHkSNxKOTs
         RDO2mWBkJXySSf0H8Ex0mAa+vBlJE5fCJseLw2u6rAS/sWYVRyhGzRP7VGKnjHtVecSW
         QcMvsz/uAslrrsM7g3eFEv3+AKTKwCcu1vpsfjuByS9qGH/vQykwLFKyDxiuJ7EZZMHd
         QVIxNViau74M1b9zmouw8Gsg5kTyxTYZoXmMq2jlSlApXBH4FmtzvOn/pt3zUaOXLYE+
         MrRn2zu+64IB/uO4UjCek8WPqEaRSPpa/IZrUeOwIXsd9CgW8CLaQQQN3gKiGvk+uUYX
         cpCg==
X-Forwarded-Encrypted: i=1; AL+hErGa/0tkPuvM/zyxhmClrXPtBtm3cbtinpdhLqfqzsm8eBNpaCFq/O1pkgdn7TKgxpnqISx/RulbTOTLJhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXeloi04829/ksNeg62PazWcYAgfp/LSY9Q6EMbgjOpL/zfU4I
	30qkmDUpFFAL+OKfzIYJwTc9KHCl6XsFWdL4kPcaf9HOpqF+E56jWnz74HfMdA==
X-Gm-Gg: AZFdTZeCen+nEDYo90VyBOEk6v5RAr6EgdghrrpBw+763WDE2rXpCFWDOoRMqM0mXNA
	plkowlC7AVFhQySgapzUlAve3EY0Pq9ThbkkLzEzLC0tu9RP5XiIvcNBRZ5haE8NGuCKLjXjDAF
	cejHHevxWZr+MaswOCr//PCvyDDzhykO+R4HRHBzvLqDtxripuFoo3VLy1ibHrmjGL4aXkUmPID
	myWNseMaPwtERkDhXVIP0xPpxPdjbk+YSC2aOSIrlDUXJAsnt89sGVArB4Ae+zNwdnPI3JNLqB6
	BVbWm0nbr8UWTwGVxE6L0B+emg/2ZKFV5AWpTqPLTZDEW5MiQjSN3hU/JinQEXaidHtldggBWVy
	mSCixncrVPCb/u128If3pgD5O96E80Flimm4N9YyGHVFqv5Zkko+8HUtcq4B3PCsYInDXQ7dDjN
	jmF4Ph9pu/xJ3jZEip1MzQMu3qQbjjdWyHRfDvUpPmycUfVblUPHgale9ljtWpDObw/We51E+pw
	VHll2RCX6Xl/6I2ejYPdDB3visn2Jqn8akaZrsytVBR55v2yp4UzBjaLoozgirxeYrJasnEc8Tg
	rfJGhmk6uKVVU3ZGHkGSWzkhRD2CFcs43tvRGOdfJB4xe6+VVLDn2UMeamz+wIW4QoYWkxLLUbH
	2KqhTyUw36g==
X-Received: by 2002:a05:600c:4f45:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bdb257a0edmr122486975e9.33.1797861885994;
        Mon, 21 Dec 2026 06:04:45 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm217970035e9.6.2026.12.21.06.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:04:45 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/panel: feixin-k101-im2ba02: Convert to _multi
Date: Mon, 21 Dec 2026 16:04:35 +0200
Message-ID: <20261221140439.916486-1-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes an error path in panel-feixin-k101-im2ba02 and then
converts the driver to the mipi_dsi_*_multi helpers.

Patch 1 makes prepare return the error when the init sequence fails.
Patch 2 converts the DSI calls to the _multi variants.
Patch 3 replaces the init command table with an init function.

The changes are compile tested only. I ran checkpatch.pl --strict,
sparse, smatch, gcc W=1, clang W=1 and coccinelle.

Michail Tatas (3):
  drm/panel: feixin-k101-im2ba02: Return init error
  drm/panel: feixin-k101-im2ba02: Use _multi variants
  drm/panel: feixin-k101-im2ba02: Inline init sequence

 .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 521 +++++++++---------
 1 file changed, 253 insertions(+), 268 deletions(-)


base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
-- 
2.43.0

