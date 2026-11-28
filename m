Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795889999;
	b=Qa+PNWH8uNPC6DcWiuJU4CMPrs/3RsheccITSN8yDzEDAKBtgrP8E3Ip+IZ2vFBSFsFZ
	 u2c9pFSfw766VWS4rY1JImW5X4Ot0vujUf4u6k9jFLHhMkcsTawxN4dDueATpTiIsaVpy
	 oy7o5mZd/uyiPMfzhN7wlV+18NtuDhV1aJe+51n6uAJcKV2PVWTkBg0EwU2slrzJl3HRz
	 u/qqMvQL35NWOqI9p4VRQkXjwxRjfUzu4TmZ88rF396sEeduMIt2HKlE4unRbJsgq6Gkh
	 /NKDeloeuhUzjQGAGowlsTdycWINczeua+tooiwCAWoOW6PUdiAT/ZPf/WNdwGdbqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795889999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yMtAp9YhJ+YKKVJQyODy3Jk+vt8QEe9Z2UhqUTHfTDA=;
	b=oJcwyVGnpDyjC3IqF8oV5glAt3nPVTGaH5rYWplzv5wJygjBcPjRzOEgUIHpFXnXP0Wj
	 OOT0sICop53Jtx9R/v4D2zH4vyzwVanej7OGA/X+Rodx50HHUf3pxNoX/6cbUJ+DRJOVW
	 42iktkjiQsuLi+TB3KU4Q2AnCwxntjrTzeAasayXdQfMHhFVh0uN2sttVh6c72Cc302Xy
	 VXxp5CdOp6yZ9NSmEWtXnButxRplDCyjkXAmLbPUEr07hKSDvVcIaU8NsF5+am4PWoIa+
	 DPJKWclwZX/Z+xD2PpkzN3Pf+EYEog7wwbJWuTtRVh3gmz/jqdu2QA3oboZH4rh1UwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/Pef7ZN";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82375606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82375606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/Pef7ZN
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso5732380f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795889998; x=1796494798; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yMtAp9YhJ+YKKVJQyODy3Jk+vt8QEe9Z2UhqUTHfTDA=;
        b=m/Pef7ZNay4HZujV7PEpYbS9oaEIqf6e634vhNaT46s5jKEVbRGA0vgNm/b8bmNwqT
         Js2YBktufrpf1SywETsAYelopcC/lqgOlHDyTkPCsKX/v1gblEauG7Mi90VG7VlHWcH2
         6Dyr/nTQfzWAuwNLZxRtAJrG+KgtFCkaaQoMR20iljLUUg2p2ieu+rjwovmLdCSTOy39
         OC50Ir++LXj+rsQBokwfVOEXDvWqr7oegpJZPAmhEYJ+eUKqpyqus1O63We0LTz0+ovv
         yTiRe+YjRCEJGyhd5mFcb2O/fkhFt/iVTMhY/e4VonD/SugDWI7qvzkbBng8UiShzfAS
         xanA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795889998; x=1796494798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yMtAp9YhJ+YKKVJQyODy3Jk+vt8QEe9Z2UhqUTHfTDA=;
        b=vpLDdgw4MSF0qulFEPnZSTb3Mmv7M4deTJ1mE4J4kqGX9sk3KMn/iQF/+KPTOdOnvR
         bXquNF197Xz6PzsIyjfBeE/oBU4gxAdE+wLhlTEvfYK9BkSV0Yhc9PQFOakELsEEh6q3
         v3t6jXddQABbfWR3V8YCIOT08+C3nZGSoPVOtcDt5xnwyv5znPcy8j4ZHm8Kugeo7HQP
         d5AxsKIHwrGG/ku3RHa5WBogiPmG6I0PHYkgT2xscijy7pKxtTZj8A02/i3egxFv8Xin
         +ZBNXABz6/6zJc1GN+KielZqlzhgO9FcyErn6aN7j+0cYolFwZyB7K9m4LX1FWzQr5fy
         nUUg==
X-Forwarded-Encrypted: i=1; AL+hErEsFf5GSv/JST64nym1JbKhR0ZB5AzWachgbJPWICL3FfNgo/utFyn7cujnogR6sodYbCflXkk1J8DuTmE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jpxy/5GDOolWMrezeVbY7zkDaAkD8OHBl3bfuIyEwzmv9wZpf
	5cts+IMrtSr+tkrnrbhO1qi0VPwsMq9CSvTKmxONhzbXrdyNkRIrSqHl
X-Gm-Gg: AZFdTZfiwr2NWbM+nKvGsGYloUgFpYJTKw2JZMkzL7QdGrIQbOcfI2XSYAS4a1JxRgA
	33EagYQuDp88L+Y39Fesz8BAejocb0hKOVAbLxgOElkMsz5XjnxoFPPpgArIO9qsxqdyhvPQlR8
	QIMfwDDTRqzLGFzxfX4LPaPZm67ehEqG+NtaeOdt3wxALZZteIAhcm5IGl2GiwQJ8NVCL9Uo88x
	nvW1TUOqwLlL2OE/hucwanaXVDe6umHH+l3IEecKVo42+EEqGyaAtIoMLkbpUitk8vk3Zb2OAWw
	NLuwTyqyLVLucq+o1M7dJ3p7Qow/5nRChMJOFMarpsqHj2EL3DnZqE+O6F2oRZ9ta3cpnMKPMpJ
	xDRffyR2/X8+9BM34hCKGSfaBZs+5RUAOWSd7BvDikcjCvDumFhJrQTxBhd6fuv5R1nF3C7JI+z
	HSENBKUwceXZ3iUM7q9eQ46qtfG662nNA0W5HlHZ/nArcfwvFI1FqJx7+H400Qu7rv1cC7DdgSC
	k0hlITfwTsP6PRaxFSu1M9FNyahMSxIFFihLmARtD48Y8L7+3rLN4sWAoerG7k7s0mnHC6gZIva
	OwaVtWx/cYSbnYgocWKp8R1TSiPtyDmrciW3ow==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr568148415e9.14.1795889997759;
        Sat, 28 Nov 2026 10:19:57 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:19:57 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/7] drm/vkms: complete the plane color pipeline
Date: Sat, 28 Nov 2026 19:19:38 +0100
Message-Id: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQ6CMBAFf4Xs2Rq2xEo98R+GA7QF1gAlLTYaw
 r/bovE4ybx5G3jjyHi4ZRs4E8iTnSPwUwZqaObeMNKRgedcIGLBlB2tswsTsuhyFA1ehIZoL85
 09DpK9/rL/tk+jFrTPBkD+dW693EVMHm/Ki//1YAsZ1pfpUTZlZy3VT81NJ6VnaDe9/0D+e98v
 LAAAAA=
X-Change-ID: 20261113-colorop-693f016a156d
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The vkms plane pipeline has a fixed matrix, two 1D curves and two 3x4
matrices. Userspace cannot supply its own LUT, do a 3D lookup, or apply
a gain to the channels.

Patches 1 to 3 fix three bugs in the pipeline plumbing. Patches 4 to 6
add a 1D LUT, a 3D LUT and a multiplier. Patch 7 adds KUnit coverage for
the 3D LUT and the multiplier; the 1D LUT gets its coverage in patch 4.

The color math has KUnit coverage; there is no IGT test for the color
pipeline yet, so the uAPI paths are not exercised end-to-end.

The three new colorops are appended after the existing ones; their order
is unchanged.

---
Changes in v2:
- Use 64-bit division helpers in the LUT code for 32-bit builds.
- Compute the 3D LUT cell once per pixel.
- Record the colorop states at atomic_check(), before swap_state().
- Only clean up colorops that were actually linked.
- Link to v1: https://patch.msgid.link/20261128-colorop-v1-0-dd79919f822b@gmail.com

---
Oarora Etimis (7):
      drm/vkms: add the colorops of a plane that is being enabled
      drm/vkms: free the colorop whose initialization failed
      drm/vkms: use the colorop states of the state being composed
      drm/vkms: add a programmable 1D LUT colorop
      drm/vkms: add a 3D LUT colorop
      drm/vkms: add a multiplier colorop
      drm/vkms: add KUnit coverage for the 3D LUT and multiplier colorops

 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 194 ++++++++++++++++
 drivers/gpu/drm/vkms/vkms_colorop.c          |  73 +++++-
 drivers/gpu/drm/vkms/vkms_composer.c         | 327 +++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_composer.h         |   5 +
 drivers/gpu/drm/vkms/vkms_crtc.c             |  60 ++++-
 drivers/gpu/drm/vkms/vkms_drv.h              |  61 +++++
 drivers/gpu/drm/vkms/vkms_plane.c            |   2 +
 7 files changed, 669 insertions(+), 53 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261113-colorop-693f016a156d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

