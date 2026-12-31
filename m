Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713687;
	b=YU2DIQ8yAvNn5HTAPvWypXusQP5BUJZ0EHKencuFDpMXoeyBq4fH9x0DXUm5JURre20U
	 /GyQSX+OYeLNQmf8+WYejYW6ptEy3ykoibSbvNSceRp6PfR9Fq7p9FNV05I5AaQi7rmfZ
	 EyXhGZQY356tpafhQNeb+7621P1iD6Yons448iUESQXzZ61G3kofHZaENI9dZyJr2wjCe
	 zUX5meOUtMlpZlAc0wmuWjNQhaNfwCDSO7Jo6bCyXe1x4o8RZo6Z2OJgYZd6YicOMNt37
	 dUP3+o4nEvkLx+A5BmSmVdxWZRgOpKh+1l7AzMRRrPGkpreAkK7IHTEIqlYOA8rFw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=n9000/mHK/i+ymcx5ZgL2UmITP0SurS4GYZpD9IPOX4=;
	b=svHQORqBCjUqSDof1IJV77eO/YCoP2D/Z+uyc8wiOtwYoWAU1Im+dWd8CRH3o0m6JVzD
	 x4wS2iW9dhbAQzIDmyOPsxFMc7J4Z1FjZyj6isq2mLm0AKoY4MU7svD7Loiemvg/X4QH6
	 6OjeLg2eE1cCVRXYvtAlewxl5o9bRHHe4TDYg0EWjNo/PpvDH1BRca1kUg018pi27aI+h
	 U4Fe3BNfQHZqM4rIyWTn5MoxyhzPUgYbkjOQy6/G+YnMkcrHMw6ORtkbYGaNSI00RVn8j
	 CS0oUNfAXBmLa87CskVBAvJJFXRK65e2R1gPbD1QvEE2dTX5y2EqjWl6GzL0Lwbgmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H++DJMd6;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCCA606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCCA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H++DJMd6
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2908837f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713685; x=1799318485; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n9000/mHK/i+ymcx5ZgL2UmITP0SurS4GYZpD9IPOX4=;
        b=H++DJMd6YZEaQipvY02FQx9E+gErTI5mFwis1F+qEFUwq4XayfQa0Uh6nn+Z7da4QZ
         Y5z/ZThVhexcJCyiF6KUtH6AAhWEDz8ozraz4Fq4udqpEcWBRq0jCzDDr25wwu8kCXob
         MWdZJ5DBTlChErMp6PLSuBh/pDCeLbpk+r4uh4B62piWanMxaxTBiyEbikLD0ZR+7ZQK
         CxUrVx/8G08sWjkInrolDIg0tLpDV1SjIN63VUXGHXxgTBnSB77znYVEFpHMGTk+on2J
         14TtvxLc1neZTX5mHaUZypLqV0Auz58F7gxMrq/IxuKCUXF6uqKoDwQcjKh9w2iGAaw5
         WZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713685; x=1799318485;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n9000/mHK/i+ymcx5ZgL2UmITP0SurS4GYZpD9IPOX4=;
        b=C4+UTZRu3on2HPfal4lrCPYVRlpCiUAYgNyivisL5qBHmd2BDtLOzmTXwEEEVOUVu/
         Y2YMAEYL1rXv5HR+OL3YReXLxM9Cozv6fnqDJgwBVzq6xwZLIfqLrE/JB4+GkseqmZog
         usyC9Lg6md4kKIrF8WgD/8M78DZUxOi0lx0+yzI4bsjBUUIbUjVdMaQgayZKJhE3guqe
         LZFOGjnotCzKwvvnukwuXtPF+IZs32PukisPM6Dpsa6nFqxW957W7D8KBIIMn3czmJDc
         gi6eSkwA99Vg0HXN0goj78s6sCa+/on6stVzXlN3yQDzIrbBWbABrujWGgmBjBAtjQ50
         EywA==
X-Forwarded-Encrypted: i=1; AL+hErHNNepxQ8ehAZJhbLXZdMAVU/Mc9GO55Ap1mNNkRR/emXkETjunvWYou5SpNbd6UtmQ/1fal8MsYFxLMD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdBmCacFMEAe5kqmWY4vtfB4FIcmu6dH8DjjW224sD5ze9PSu6
	Vypb6xUMQG8+Jlq7ZDnDPEBT7NF4hrGw7aglYFZNa7VnDyvQhOf8U+J3miBkzaKfij0=
X-Gm-Gg: AZFdTZfKBkD3gOpttWIhoF4iv0rasMwje7WJNsIF+WFZTFteYx1sAzOUGViQIx0Yg1s
	2ZQ6pCUM+95ymjz+KEvCkVm37QXCipVhH35H2YJN6lNhFob9BXr3vCt87F5vIOD0s4aRGngPVPE
	wLWMZhHXyuaQ1/whT47uMh/SSD7PtzjDpYZkYN2ZbSBjbr9lIVfDop+Xe8LA/ZAvh/7OAOkwsq7
	Fghazvp39HZYDvqqz5gEPbznzI5ASEVw2qocckzQ8F1Juh06KqiMw9hLalolBM3G1Ut0lZrTHsk
	+pm86xVtcgXSEKl/JBbN3Gjjx0CrBVumaFWY1dYxSB6K0NGLykyZ5F8jkwDtdvqSalnwKx98t3D
	4kdavqWk2ioNcBSF40w2SIp8keUC2VFdpOXXSKbL6v4GtHB7sA/BKw2QWSPQlO1oJYG7VU5po31
	oNW1s9AAMGu6hHr7oaMEwGGK5cty5Q39wkj+NAyLqMGKsxaGoUFZz5P0GAYpvF0lbqvkNHTrkAS
	87o5yFF4zUAQCZyrQ+g/Vk7zjS0EIbpuKpTlzvldxTZ/1y/cEZN0VnuqlleN91SRowAQu0nFpY8
	yX6CL93F4QKK807QZrqlbTgQu+akfWBblnEs09C2rjllMxDvMsflh0Ju
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr402127205e9.4.1798713684854;
        Thu, 31 Dec 2026 02:41:24 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:41:24 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/5] drm/vc4: Fix async page flip lifetime and
 validation
Date: Thu, 31 Dec 2026 11:41:04 +0100
Message-Id: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAyF4atI1gY0WBdeRboYZ5I2IlOZWFHEu
 zuty4/H/w4wTsoGXXFA4lVNPzGDygL828UXo4ZsoIramohw9Q0626NHmXRG0Y0N2yCPIUjFTgh
 yOif+D7nsn7ftO4zsl98XnOcF82o9zHgAAAA=
X-Change-ID: 20261222-vc4-async-flip-fixes-6df5bdf0eaf2
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

I was planning to complete the vc4 async page flip support, but once I
started, some existing issues surfaced. Fixing them turned up more:
checks were not strict enough, some behavior did not match the
contract, and there were other problems. I decided to fix these first
and complete async page flips after that. :)

This series:
1. Creates the workqueue on first use so it is destroyed before the
   vblank state.
2. Validates that async flips match the current framebuffer layout and
   keeps them from overtaking pending async/atomic commits.
3. Fixes the GEN_6_D async pointer layout.
4. Rejects atomic async page flips with -EINVAL, since an async request
   must either complete asynchronously or be rejected.
5. Rejects async page flips on inactive CRTCs.

The last patch was added later, after it came up in the review of the
separate vblank failure fix:
https://lore.kernel.org/all/sashiko-outbox-293754@kernel.org/

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (5):
      drm/vc4: Create the async page flip workqueue on first use
      drm/vc4: Validate framebuffer layout before async page flips
      drm/vc4: Fix async page flip pointer update on GEN_6_D
      drm/vc4: Reject atomic async page flips
      drm/vc4: Reject async page flips on inactive CRTCs

 drivers/gpu/drm/vc4/vc4_crtc.c  | 50 ++++++++++++++++++++++++++++++++++++-----
 drivers/gpu/drm/vc4/vc4_drv.h   |  7 ++++++
 drivers/gpu/drm/vc4/vc4_kms.c   | 10 ++++++++-
 drivers/gpu/drm/vc4/vc4_plane.c | 48 ++++++++++++++++++++++++++++++++++++++-
 4 files changed, 108 insertions(+), 7 deletions(-)
---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261222-vc4-async-flip-fixes-6df5bdf0eaf2

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

