Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970846;
	b=U7EsYFBjakgGJ/hrMO687uhBuklNblEzJgvkNt7BHELIXQYJhNyiZLBfxLz+yANOkJks
	 ozdXmRI9ihx+ubH9PVnQ2uSsAGeWHohCT3+6WlrHBf6CmrzAfqw0y9CEza513KtgUWnfP
	 mrMxeEKkNFkPQiaNZrdzgAmcyGVYmhyyZR5/x73/JzJVSc41gYK9mSc3OCaM+CYnqYrJ+
	 8WKMZi9KikqOH5acr744GhUr0OxA9CkLbp+at8Fwlawmm5tLYiWQj1zZv5EBR5dc92yj8
	 Clm7KeRNjzi3bPahMkeUvZk2dbSjkS/ELPYf8g9vGFUJQBLGhz4ntG379lgMy7XnkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
	b=PRAdRLR099jjcCj7mZGZdsq7QP9qFHVzY9QTkhy4/qmPgYmjiATGWcbb/FVq8kU+U8uR
	 rrQujDjBRXdZzrwZ50E/wYoEDw+BnqlEl2L0Y3tiZNgnUOuwqgMpdy+4hjBeB7xr7HPeO
	 v0a/mTvOrSp5oeHFXnpaakapBFSWG+pN4BsclrF/mCgbL1Frk+VOIgJCe3N81/OmURQUY
	 8uBdXJIqL9VUw6WWvr5nkOV6euUi+svuwXpJOHQdIX/gOsuQ3lEXc6OwRKhpzDQHzjQo3
	 ozfYiq/q/I9ImKYYJ7oBYSWNP9F76FfeThA4Ftq+vuBbzc9ubnXy8NWX7eIL2HJY/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmaVfMR8;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D224A606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D224A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmaVfMR8
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681d866374cso1514644d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970845; x=1798575645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
        b=FmaVfMR8YpiXS6MtWW8kyciJDxfVSU6It1+rPAmX98ARFEDlrRwI4VpNmLLatLR5KU
         QB4o0mB9TxcHlaHVNl9NxgIp2ErpdweVcEP9GqN86JjLj/XLwR5KlFcaP4fmMqkiZFXr
         RmD9/494xuHlifi0tZ2xLTU62tqTOj9S32YXExba5kH9pQqBQOHy4ovfr/thlJwFGWKi
         aftVd8QfVCjfL7UfZ6wmGiUH7dbfiNW3fEt8LLibV3kJuXgY4FQheNGe5Ydf/3dyHgLS
         785dsV/znq2j/2mMB7IfRqzJCmwzN/ZGslRvKzKExXpO/pMXNwC3SOqGiRYj59HnznZo
         rspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970845; x=1798575645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
        b=gv5cANBWkbZpxcYEo9sYfIdtpHuK16HX0Svwy+se88NsteTdPsBY6tUWmRbRQNFaHq
         aFObd+WixbQZnnecyP2eKRm+x52C3HkXJIG73bQETPwRCKqL8kOm0LHMX6w232kBebzC
         w7XOT7yQ+WhsNQGIsYZvEXHbY45+EVZfyKZOMeSsnE03vQ5QZe4zwqIpDIwYnSGLd91G
         AGw+Og2JElyVg+Mnnf9GiZkBNLCtdSFAosLBoax9YqZ21ptCnXXCJ9DH5O5O3Fc7eReA
         jsDl0Yd4IM0G+J+jKvrCwpAbFc3BN3onssuT7iNTI4vVopOMMh8yf8LhQbXVCeZPZKAv
         hkUw==
X-Forwarded-Encrypted: i=1; AL+hErGS9jZQyIQjMYqWXGdPeBRzJyHMUMLohvaIHhLW0+RYPIOrZEOfDbYYo6QZrfIEiHeUv5KUSqSl8onBWnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEemtW9RGae2heMGNrG25exPZSlKhPRPPet/phit6I2apXF3H60
	6P3RR+siTYublgKduqSit7E1GnCxNSShGExIzS+eo/PtgUlvIEElsS38
X-Gm-Gg: AZFdTZeHbetrw6BXyrWrDBM0AvNLlv5PJfpv5MUGm5UIVdzeanrTEiAmFpwsHjuJoBR
	HW69OtGS1g3+cvW2rylrcNcMxQMXBmXTy4AoC4Uois+GTJ/l1kNrjMf5TbmTRV8HsQ3c0SO9Vv5
	pbaPJv0cEY/5+R86BWGtdn6dZzuhUxdnJU0mNmKdPHT2y+HS3izatIy6G9IqvGSw4OBrYHf3cRH
	i/WZZac8dz0fmkfRxUUToeNp/0pr28FVtHFo0JjSefe18wJxw4+dryfeAaCHL+ykREclcSKuuVn
	BqRTEd1hOuaxt6ZjBx9STRyItpMXjowR1AusE2G/ERg+hyz4CcKHEadHYvUVxmpCRFzAlLdH5jP
	SEudVL9WAmLJkhKS9RgU/rGcBXt3S/sffUoKhGIhJffRwQNEw/pB1qEm/s/b7Oz+Vc9ORQib2tb
	JdNoq38i7nj8KoK7nNu+zs74eNMKMsOeEXyP4BoDN5Cww0XPDjDnj4cR0q2qbfKbz3Bvr7TYMhG
	Y2e2vAAQUOZfcd1F/Ti6gR4yA5gxAwxdpOkBHbBqamDiKDchoKFcOCv3UMbPoQtLKuAv6dx4N8D
	cw9XwHkFNyY66DmQiqjgPUl6oiy+cOJF5/vzWh2TQgu7JZRM9oQar59FLLP+ghidwich4/B7nJT
	/UmpSH4zgXM6mSSBM4fB5x+fwWOmKWQKOFYiJeeiN5xULJracsvWYjlTuhciDSIg=
X-Received: by 2002:a05:690e:e01:b0:679:a5fc:2f35 with SMTP id 956f58d0204a3-68208ae106emr1332940d50.19.1797970844868;
        Tue, 22 Dec 2026 12:20:44 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d941910esm4546447d50.2.2026.12.22.12.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:44 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:43 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/6] drm/radeon: make GPU reset recover on r6xx/r7xx
Date: Tue, 22 Dec 2026 15:20:41 -0500
Message-Id: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqFMAxF0a1IxgbaIApuRRzU31fNpEoqIoh7t
 /zhGdz7UIEpCo3NQ4ZLi+65wrcN/baQV7DGahInvRdxvHRsIWLPbCg4OUrvhgQJKXmq1WFIev+
 P0/y+H77PuJphAAAA
X-Change-ID: 20261220-b4-radeon-reset-d2607fe2aff1
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2428; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=/0PiZEXusWV1IYgPeQwM1jr9T7YPP929VLdvud5iFUI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs96O8+TcWebqE/U0i/H1YM599jurPtSw1mlZbjy/
 bNNwtaPOyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU20ozMiw+/YR1vfbGq9Kcc+W9H2zXERddquPns5vc65Z00J1GkrXMTLcPla9bHv
 VmmerihXXlZ+6JaM81XXyPueKkkMbfs5/eTWMHQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

When piglit hung the RV730 in my HP C8000 (PA-RISC), radeon did not
recover. Some hangs blocked every CS ioctl forever, and some took the
machine down with an HPMC. When the reset did run, it could leave
command submission failing, textures corrupted or the UVD ring dead.

With this series, a piglit run in which 11 tests locked up the GPU
recovered each time and ran to the end. I also hung the CP on purpose,
including with the IB pool full. The GFX, DMA and UVD IB tests passed
after the resets.

Patch 2 needs the drm_suballoc function that patch 1 adds. Could one of
the drm-misc maintainers ack patch 1, so that the series can go through
the AMD tree? Both are tagged for stable 7.1+. Older kernels don't have
drm_suballoc_insert() and would need a separate backport.

I only have the RV730 to test on, an AGP card running with
radeon.agpmode=-1. Patch 3 changes the reset path for every radeon and
patch 4 for all of r600-r700, so tests on other cards are welcome.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (6):
      drm/suballoc: add drm_suballoc_insert_timeout()
      drm/radeon: reset the GPU when a lockup blocks suballocation
      drm/radeon: retry a GPU reset whose IB test fails after replaying the rings
      drm/radeon: always soft reset GFX when resetting an r600-r700 GPU
      drm/radeon: keep the rv770 GART enabled during a GPU reset
      drm/radeon: don't soft reset the r7xx RLC when stopping it for a GPU reset

 drivers/gpu/drm/drm_suballoc.c            | 57 ++++++++++++++++++++++++-------
 drivers/gpu/drm/radeon/r600.c             | 14 ++++++--
 drivers/gpu/drm/radeon/radeon.h           |  3 ++
 drivers/gpu/drm/radeon/radeon_device.c    | 43 +++++++++++++++++------
 drivers/gpu/drm/radeon/radeon_gart.c      | 34 ++++++++++++------
 drivers/gpu/drm/radeon/radeon_ib.c        |  2 +-
 drivers/gpu/drm/radeon/radeon_object.h    |  3 +-
 drivers/gpu/drm/radeon/radeon_sa.c        | 31 ++++++++++++++---
 drivers/gpu/drm/radeon/radeon_semaphore.c |  2 +-
 drivers/gpu/drm/radeon/rv770.c            | 26 +++++++++++---
 include/drm/drm_suballoc.h                |  4 +++
 11 files changed, 171 insertions(+), 48 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-reset-d2607fe2aff1

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

