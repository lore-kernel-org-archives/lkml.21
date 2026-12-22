Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961908;
	b=OdqstWJJtnk8T9ABs5NOXcs0ZYytrvXHWDKC8aFUyuzbgMLT5AaQ9qYgwu0vtCTqGqoD
	 WXS++fXaTfR+/EJWusOKoeiDvMDKYcCRf86LhDsJNfurUKSRhh5KRk5Q6jJM7OJUTUgmO
	 xTL3+l352QAjAx/tRvryW8TBWPFM+IZJXHFzCzy7U1oO0TG8HhCO5V4y+wJSot+YSEzM/
	 XRx6ZbPwAX0niP0VcQNSFKOmZiejoid9IhGrELbdefd+9OjMqkcFAMn0Z23OmNpvX2eil
	 oy0yWslzYlBUR/SQq+scaNpFyigOG1bZpPgLyA3ZfboVT5ZB6PgDUJzyamX0waK4NkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0V8dCQKHDDyDFlR7CKen5xGXbSTSugMionxEyHJbWRs=;
	b=tVLU5a9AvpmiabegVdGDpzdG1Eh3Mqk137NTxQiPaNbIbrP089x54nrL9eVP0K5Qax5P
	 Zn7xDrkqMc1uqqUXmAxuhqVpFJqy40d+HN4QPzk9v2U9Oc53TSfmRPrSBYdcFtSB2PwMx
	 lSai5ZBMI8F1WyQXCkErJulvQkZI2cVwkpi29Sth0j2RJQ1m/PNbZR72T3H3U38bDh4x3
	 IebvBJsJdFrUEOcZE5WooH8bG/7CfQ1GBu2+h+a465AV8E33h8sQdUt3HcRPavtwChBGz
	 i8mcyz3im7xQ3NKQJNr7EiMuQpFn1c8jPJDAUjoNe8ftbhbnYZpSqAFsFxfLKKbe2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0efegEet;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B1F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0efegEet
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1397ad3d891so281031c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961907; x=1798566707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0V8dCQKHDDyDFlR7CKen5xGXbSTSugMionxEyHJbWRs=;
        b=0efegEetQ6wsSjg8UtxooaK6x+qt0xSDzcevhdRC2pZ2qz3X43p7EEAJNHZNuJqrBz
         WXzfeFDH3jNIi1+qsXrSKSXl+xDYHw5x/+0B1YYLCaBDoEr/5RZtfm6vgDjiW4toTEaz
         V3ZD7VoDkqIoKI1z2TNOmuuGzNczUD3s6mEtzHB4TupotM3H9kZEgT7kEei4cEv/qKL6
         536Qk9aZnpY1eRbEJ8Kr3g36l6YiCri2ycyRUF5MmX7e2GvMW7OUR07IB6WYcq4Fs3a9
         xR/6HOdOEe8gAc444fDmY4Veoqj3W+yjf6wdJbd7nL0xMYJ71YvWKH/konxHj92/XW2E
         FQ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961907; x=1798566707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0V8dCQKHDDyDFlR7CKen5xGXbSTSugMionxEyHJbWRs=;
        b=lWyq54CaD0NSpq8XKX7opRMF2S5G2DesiFe2V+AAAAVsKQe3rp0YQnb7P5hpb2HALF
         GpXaXFP11Ra+vCCIxsxdjrSOAXx9/KXA8kJuYYgTvro9973fZ8pKQK1xdF2E/qVltErO
         xE7EWIgTBGVsrDlWP1RI6WxgVRfof+k3FShChIQ5vTjEYFuACQyCQ1YJjyZdj/noVnmd
         UMj5Ns7u0QqIs82HUOYvOfeGBBxMxF37myHOaeP6wiBHc71iR2k1g2qCvTzIqeB4rJJF
         ZjFvkZni74d2zP2jq5keTcu6tUfGXe2VjUe8uppOyCdRKmE6SpjhVfjcHO6okwAsJCxg
         BvQw==
X-Forwarded-Encrypted: i=1; AL+hErHAKSVnExpcgdBXc8W6E15WMlzg+kxGuropqghi0f5BWcOSGlyOK7do/v5UOUOa+DxVEXJMsiw1CTSA09w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTkz/GKvcAH1dyaIX7zlEh+92/2U2L95AhBsGBX/T/PEyiVgMu
	AuL64+cxLXYguCH94ZIRzAlfb+c4yy0wv7kMUxVIflTlYTJdq8DPk/4=
X-Gm-Gg: AZFdTZeUd1cF5+WhnOk9WlDdUSO0tQPUBjxSNCW68A9FIhxMuIT3Y4x34QnSHoGc7bs
	jDpYPgFYbMjzxwPU+ATu9vZ5xMkSr9B3+5d8LQty+nsHMqy4a/stpaQ7d+uRNe//c2p/MynqaHv
	z7pWFJ2swKf4E7HhW4odvVxbMSZmr8t1rZ1YNh0BF5VfbVFea8qk1xTkGBsFCi/967cYUGJ0vzJ
	aNDiVczYuzCoimi6GcM9MJ7+zxus1DyqNxV6+U6Yvb4a7g8/3odrk9Vk8r6anMRidardFAtmz46
	ehrN21UdwIDbUZ72bDo83ANk/BGpQENF5jYmuUDupLAMITlj8XmK7ogI2OQ+xTBiRVdKd9e6GNW
	ijY9jU52uDgpNw4tKqSNIsM/nZMM88AviqpHLjfs2pEMOFqwO3oFXr8ZjwGazauOD3b/ZGopTqz
	8jkObUoZSpw2REqbPu2egTZYxkc88bEzdu02D/e3qwrMfbw3N01WfTdMHW1RM0a22uOyYEpF27N
	VSgasvvptOE/lSYvL6fO4xgAADoLYxc/oA6lXOkCvtMQx8HFjYQ5nRfdg8Co8Qp7lbE6DahxNww
	TcnMkBBYniErdfd6IL/SfU9IzxzFc8sE/A4Y4KyqfoN+KYQ1U8Nu8eP1YYjdiQM=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr3400556eec.14.1797961907424;
        Tue, 22 Dec 2026 09:51:47 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:51:47 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Hung <alex.hung@amd.com>,
	Takashi Iwai <tiwai@suse.de>,
	Fangzhi Zuo <Jerry.Zuo@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Daniel Stone <daniels@collabora.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] drm/amd/display: Fix three amdgpu_dm error path bugs
Date: Tue, 22 Dec 2026 23:19:23 +0530
Message-ID: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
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

This series fixes three bugs that the Sashiko review bot reported as
pre-existing in its reviews of other amdgpu_dm patches:

- a leaked EDID when it is too large for DC's buffer (patch 1)
- a use-after-free when a plane's color pipeline cannot be created
  (patch 2)
- an uninitialized read in the MST DSC code, with no visible effect
  today (patch 3)

Patch 4 adds KUnit tests. It is separate so that the fixes can be
backported without it.

I don't have AMD hardware, so none of this was tested on a GPU. Each bug
was reproduced in KUnit and is gone with its fix. Under UML all amdgpu_dm
suites pass after every patch. On x86_64 in QEMU, with KASAN enabled,
7 existing tests fail both with and without the series.

Patch 3 has a small context conflict with Dave Airlie's DC accessor
series, which changes the condition right below the added lines.

Murali Krishna (4):
  drm/amd/display: Fix EDID leak in dm_helpers_read_local_edid()
  drm/amd/display: Clean up the plane when color pipeline init fails
  drm/amd/display: Fix uninitialized read in get_conv_frl_bw()
  drm/amd/display: Test plane, EDID and FRL bandwidth error paths

 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  4 +-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  3 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_plane.c   |  4 +-
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 47 +++++++++++++++++++
 .../tests/amdgpu_dm_mst_types_test.c          | 22 +++++++++
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    | 39 +++++++++++++++
 6 files changed, 117 insertions(+), 2 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.43.0

