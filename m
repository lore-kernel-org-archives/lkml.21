Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970864;
	b=t5pmdkSBuesj0Hi7uJe2WRIlYbYdpbDbxuG42pGSkpHTJ2Gtr8OIVO9wur9SzXkNkvnz
	 jiK0xeLNyj5zqDJIRQ8oNK0vWcEkgqhj8kynnk1sLwJu2q9bpTnjgM4rWruSkrK2CZy6u
	 PmI63yAKpP5ZILsVqZtIFoZaTV+3YwaHJkhZCTAa3oot0kfp/sXEY0B26OsW7gyn2gqTz
	 saSCw1qrUIhgiKTJxLbdjBRm8Yk+er0JMxzRnUbGjDN3xckBSvxV1kd6eCGqzNZGOLabT
	 HwqWo6VS7bLZE4/FrLp8r5nC2nAXonah5RL6tUMhig98tNLxg5TB4ffkiG+mTcsF/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gd9l3gHCeWwDiz/QHWRMT34Hejx3H5f7SLoVEeLbLl8=;
	b=eqyZOoYSc+lCpz/X4Rt+JxFtHiymmeJU0Lj7FeC3foKEEiIEkfguz5iQ4so837km86Ve
	 QURmnEMGLhS2AQjLAygpUlYRHHUbAKdxzBmXR2aMLIownS/eXfHThYcs1k+wI85Vwnd4I
	 6NzPygUnPnjLl70zv2HDCzArDk5+Hwpkr3wbegwuqICT1g3VpnOLDAz/a6/ZiqrJySlY9
	 vXdxcx14bOaM7tu+vfcAdzQaXfx8RhpOyZVUUP+fJy3DWl+eTth7B4BtE/F5d3LfAwFMQ
	 gLNdWiGJAbtM22PDTdK8sLfyT3gEuBTr7hYh0zsTaipHAeSuEsAS2tghxqIpyCgvBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xw5aiBBI;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F464606A697
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F464606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xw5aiBBI
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681efff34e1so1139103d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970863; x=1798575663; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gd9l3gHCeWwDiz/QHWRMT34Hejx3H5f7SLoVEeLbLl8=;
        b=Xw5aiBBIySYqKdOxGM1SIpGNHHNnxIQl/L7SFxIBnCkjHI2crTbIbOF0QhqSoybc/Y
         RBBSDhI5EZS1pRxxyBXErg3Z6Cy4Ki8eh/0iQ33HjAsAaV4WosYpWWYnbw2PWYSsAh4y
         DHHkRvO/gOlur3LVs3TUAYOSs5TQlP9BmlGyCr9PUGjypQ+Mx/gFuksfBzgd5+gfNVjj
         mLTQJ1bZML//sVEN6LdqTAnAbLgkH+PWwThNqBGbq/Fsj6zPjkjKG50pAYKSAgsZ8Igi
         lpg+UIEkPnWEzZcNchmCfne8bQ+/Ynt1L/2SPjivmvQ6hgiqH8mpjclEJhTTFBIXfIfz
         t/HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970863; x=1798575663;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gd9l3gHCeWwDiz/QHWRMT34Hejx3H5f7SLoVEeLbLl8=;
        b=bA9yVpLhiSn5UYtZGqvqRgjFAXjUP9N07roExfEo2pbsGXroAi45Zgr7ll4bTyXy3N
         JwMC08m1lHKf9I1dEPqc/eG2ENeL1RC8V+VPfLP6anKuVxtvU/yb2ddJTvbg/ZkiUvN4
         Zw8VBeOtXnT3BAdTR9ui/BWti6Ec/LXBqbWuXH7HpuFmtLMua/hhz8udCKPwGf/yRyZV
         +z414QIoKfv/kz4il8x/zlgsshPwDdUmNeicpSauFfIsSucka2LATURq5DeBoGL56Ylu
         8NUToHa/l9/6Y2Lrr+rYTHS0TJtwVGCk/ke7f+RhqnhKalKHaAZ/vgIfJf1q7h/l3GP/
         Ay9g==
X-Forwarded-Encrypted: i=1; AL+hErEfuWkLcC4ZCbvEjcvvpVpeC9slXqiS71dk8wcTuFKrc31Nag+1cN9UBIXz+fYwsTMoWWi0G30vyTPmHRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSxHqnMRDne4rkeC+TWl4znGm4DXub5DGGUiRdzpgncETj/OH/
	kNs2E/q6IsY69DpsJ6+/uGDTVR002vfb3sfR94CaesVGFmAnNPjKsgIA
X-Gm-Gg: AZFdTZfIzsyOJPLQkrXmR08ffORKcD9dH9uWWRF0MscMbQD3/TPCwGNis0LiEUpEr2f
	VjUe3eilJ2le/HMI213K/s/bMZm7Y3Om4VDYH5r1JX5EfCSp3YfTvHQ9ro8fgKOFfNq/866zovm
	XaiECztHIEIsJHwhxHALqFt0kk9Z4iah4KYmvbGmrVL16o1gGXOQ1Nhf+XKLJQUC/rHlcEcC9vf
	p5jFjavKjnXSuaIl8qTmqS3S1Qx+QlGCF1gGE+Dv7pTWKmlHpiRqAGiPx6FOppMkzFQZvl0ATqv
	YYP2DhlqTDM9XGvpq+ElScPLYrXFhL6j/76sbynIN7Qgmm3jrMqmVV5MvjhWymBLnAuhFLBETf4
	iQ8IS3F4cznrIvWqqHCzfwLJ8nGGonDBo7f3rJgXKC78DIBqYx1lw6eNvM/arOX3IoV7MXodSvK
	GajBUEAC/WmeJvAOrKVhCz4lSASTAURINCBa6brTL2TF1qkL3wWBXh9NbG5/470Snrn5smfcPeU
	CJ34mRXgl3B9t7Cz48DwwGpi9CNC6T9k8EWQtji1qCvj07oQJEpMtJgzDJSjd8pbcf/yf9c0+2t
	xNUrB+Hp3Rx1zYxuIFo52igYkIHHQrcZV4uR6lGT2imk0JsTWgzltsaY5yxagu5IDLsD8TtGJyv
	ECz4LUzEjjNAYVnandUt+J5GFZH4ynl2vK3sfskZMIudwIpFG33aDXApPHNPm3hw=
X-Received: by 2002:a05:690e:b88:b0:680:2988:8d9c with SMTP id 956f58d0204a3-6820ebdd429mr1427696d50.86.1797970863141;
        Tue, 22 Dec 2026 12:21:03 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bd9b0sm4593291d50.9.2026.12.22.12.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:21:02 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:21:01 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH RFC 0/2] drm/radeon: vramclear parameter to zero new VRAM
 buffers
Date: Tue, 22 Dec 2026 15:21:00 -0500
Message-Id: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3SQT3aLElNT8PN2yosTc5JzUxCLdZNMUA8uUNBNj80QDJaDOgqL
 UtMwKsKnRSkFuzkqxtbUA3jx3hWoAAAA=
X-Change-ID: 20261220-b4-radeon-vramclear-c5d09df437a0
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1403; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Jk/WV7ObUCpNNPgl4eQs2Kp9DrN7E8pEXtW0IqdLq9Q=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bq9dUfyk9r/MVzvNaew9AVzHjmxZ9ezIucXM8r0Bk
 4I7Fc8adkxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAprp8PsM/s4lTko3lcm1fTJ6tlb3xVPHJo9dytKR2/Lf9fPRTZ9TLxwz/g/ftSX/
 tM/NK807mfoPvnp/XxJ8Ke2Ht7PlmzSYttXNybAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon doesn't clear VRAM before giving it to a new buffer, so one
process can read what another left there. These patches add a vramclear
module parameter, off by default, that zeroes new userspace VRAM buffers
with the DMA engine. Only rv7xx is implemented.

Is this something you want in radeon? If so, should it be on by default?
I can add other families if there is interest.

Buffers are not cleared when the DMA ring isn't running.

On an RV730, creating a VRAM buffer takes 115 to 137 us instead of about
101 us, for sizes from 4 KB to 64 MB. The fill runs at about 12 GB/s, so
a 64 MB buffer is idle after 5.7 ms.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (2):
      drm/radeon: add a DMA fill hook for rv7xx
      drm/radeon: optionally clear new VRAM buffers

 drivers/gpu/drm/radeon/radeon.h      |  6 +++++
 drivers/gpu/drm/radeon/radeon_asic.c |  1 +
 drivers/gpu/drm/radeon/radeon_asic.h |  3 +++
 drivers/gpu/drm/radeon/radeon_drv.c  |  4 +++
 drivers/gpu/drm/radeon/radeon_ttm.c  | 33 ++++++++++++++++++++++++
 drivers/gpu/drm/radeon/rv770_dma.c   | 50 ++++++++++++++++++++++++++++++++++++
 6 files changed, 97 insertions(+)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-vramclear-c5d09df437a0

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

