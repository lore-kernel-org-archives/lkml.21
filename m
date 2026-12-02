Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205889;
	b=NIjNYOOD89na1gxNvAbtxUqLRD/65pnGBSjSXi0yZjy6D+Bc2YhNd5c0R4fUdqXmZg4/
	 DhFsDo7MtXMAd49fDpABXuxLnJ0W/ucq9HIwr9x+8jlBHiGMCdo51Nosvw9a3SPWTv/eh
	 NCnkP1D5E1M2iZdSH/8SFwzKX7e7Mq9CGbkygkT+I82u5d8pNUd+BX27kvtuaQ2SxLwxb
	 d2IXqt0vXPyYkT8zho2L46AuP4/MRLc7cT8lqhI+iIQ+j6ZgSWF4uUt3+iVw4pykDxfcj
	 IAS83phh7LBjGm+w99RL2QGzsaVPik6k2sxVcqAwYfB06qxFDwDokRrhEVpk9NX3lSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zfyAvsdT2GAU0sNcOvonuR0zg2PG65f7SO7vSXhJ7JA=;
	b=WBCb5WXU4Tjeom6fYuRa1UmZONMSr3EGC8Jq/QRx4P0gxK9I/lZuiGyv+2V2eamZaIow
	 f4IceWUVQM//2Tcl7XyiRyvxN69xxIwK99si24/mCrqu/BT3GfBJ8Ct2tU1Der9ghcH8f
	 53vPDQkrn+m0zoVtn6KrLkcBHltl5l3REAN8Oy7groamfwNtwd1q54ZmmoFqfi/EBUAIA
	 nRdvAC+bDrJsDP5ds4fud76gSDkuADK9t9ulv8oQXi7ATkWYLuzJHVJOD3iYq3NVBpKTW
	 9OoWyZEIL4nL/aKc0WoF9obUAVe0KggoMKWACqUBaOjkvm0535pnZF8UWG4O2HzieEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="F/GwIqO1";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80280606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80280606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=F/GwIqO1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so65139575e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796205888; x=1796810688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zfyAvsdT2GAU0sNcOvonuR0zg2PG65f7SO7vSXhJ7JA=;
        b=F/GwIqO1QH1KSGAq9uNwUikmyUsFVjIzV2WhwaTY1K2fFzdQU1fsl63vH4MtO5JEdj
         ae1cDhMbvFzjLQsLKYGM8eEDaLM9mrHhXar2JNFyU7LNVnIoVBFrnfwIyON64iifNcOK
         TbEKLNE0N9QxRVa9aW9b4mSBesur8NtUHPBmU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205888; x=1796810688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfyAvsdT2GAU0sNcOvonuR0zg2PG65f7SO7vSXhJ7JA=;
        b=p5eweeALkL4xn5HQ0+ySHGdPFmHHCf3G+F5MSSN56kD5Y/UgXMqQQgeHwWrjWRfO0E
         wAfX+gdJ7Mx1QWlrK9NS5IHLIWcUhuJBD6rfDYyluKU7lAcCRZ3dExXYoP9MAwR3dWiC
         GnBgFA049F4ay8/kUyvJhGqYUAouNeUK5c7nLUKF85ElZ4DoCPKlxbF+aOyZDQ8D1xOG
         se9Xxb9I0F4Xl5QfbYULcENtfeFiNtwbjv48xxWwLW0L+Rl3jtoVEXnbPLJR1h6u7YZh
         dbIBBG04RftezQhi0GmyEqWCuwzNAdvyOPytlGTMDALxzH2bg/XdjLA7LlQugBoAlJW6
         lgTA==
X-Forwarded-Encrypted: i=1; AL+hErEetIcmFTgof1xOr9L0MBJrrXenbRjmvUC6b/FbiOYYEm4Dp3+a09Buvn4Ie6mkWvIMWu8ed8orbOkGpcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XEgRD/Jlti1cFwER/8hWXJsiKtKLv3cW8HPIPMyYnsw1qhO8w
	qMlAgySN0YvkjCMa+3N8zvLtFTochSh6EqpYFXhc7LRGFD2lP5AxZKlTntgWH2xQjrfhO0mhGW3
	NsBd5
X-Gm-Gg: AZFdTZc3ykc6xfOEY//IM2XTWezX07jsTo3mEqQafknKsFrHMODqGuy0+f1N8JsTPuw
	JXdNHLOd5RLfIPw5flC4PR5RAbTmuVbSzQrZJnu65DE9hkVpgT77BXbRazT6QSTSZDB3VEIKpwO
	74mfG4UN05YFiAyQvq8b3a754cuxbUWX3nXRkgb07SNDfmmtlyOgIs3PqqxCzGAF2VPi8WC7roF
	SBfftIcTKzIkG5ir+Sxt68TJLfTO5sE03vxo7ZbM1CKiD89uEONsCaYnwzOUdS2VrIVHqz4HL7Z
	Y/t+MX2Yp1ZBkqUzeS7PvIMci3/lG2uS+0okEpPVH2J5hAnCnmLSpQL+dfr6z1E0uMjGJJFd/Mk
	pN9/aAnnPE3ohLHqszqrJqJ5u805YCWA2YABSO3teT19ppPl623Fkn3CX1n5OVHRXhvFNJsnfld
	NWOVSbGoE/pDXX88BkDOyzGjJRI/WvtdFWaYs9qJFMvhPVmuhKqyoTBfbKHoMtsk6fxuVqHbZ9s
	YSupN+/ml0NRiBb8kXOoqhpvqMJsoKX6bF26sop0eNf2HiWcMUm4cDwmAtV73+JF+U0D3txorhp
	FwLN31pGxcHnWpsf6iUltn4kLY8v5UYf5yuiQcZPg233BGBY2sszCKy6AYGGJQJ9ez6mRyH2EUS
	dRFI1d95S2+AWS+60NONF
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr846828575e9.29.1796205887478;
        Wed, 02 Dec 2026 02:04:47 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:04:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	simon.holesch@bshg.com,
	Valeriy.Yatsenko@bshg.com,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/panel: synaptics-r63353: Sharp LS068B3SX02 fixes
Date: Wed,  2 Dec 2026 11:04:20 +0100
Message-ID: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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

This series aligns the timings and the power off sequence of the
Sharp LS068B3SX02 panel with the ones used on the BSH products.

Tested on i.MX8MN (BSH SMM S2 PRO).


Leonhard Hesse (1):
  drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz

Michael Trimarchi (2):
  drm/panel: synaptics-r63353: Fix the last line of the display
  drm/panel: synaptics-r63353: Fix the power off sequence

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
branch: r63353-timings

-- 
2.43.0

