Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762881;
	b=Fn2xCLI5ArPEG2zp5CBMuq/tdt5R7w7G0kjM8wk4Z3gY+wh/o0OAkeSQoOqO/Kh3+GPA
	 N3qOYP7FRvt4RoGJZyFNUJH3qF33shga0LEPJvuPF6BDM7Jl5AtYidin+PKTDNs/PAgmc
	 odIoXuCjhLXq545BYWEh9xjItgFk+Q178qgLQNc6WOphnQIJiO1/3vCyFpPlvlhRdgoQU
	 EF1OIUrs5hp0uENOdCU3c8B5h4WleyhLbm1G9eSUoOTg98zmPcuTpdRYC0EDwOe/XYhiY
	 ZErTrJ3Mjv0/CqGGDnPj9rduuHuqFrQcs70wzMjSFZ0xGr7+NxOmYbRKG/Cfq2+I+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
	b=DX86ZxD1h/XGshZ4rIKLOp+lozfItV+2ckFMIlqs4f9t8sk7xC6Kd5MbMmYJp3IdAnZz
	 i8DQR/vLvBkbBBQy3l9R+jvPHKyautp/H7ReeQmlRfYo9KwkOjdmWY7EcFwaBhRyFn1wO
	 HjvpIPHdcEZfyHOMOUShg0q6yRamnMqwEiPJL6swiENpq+xGclgz3H7q65MrdZiZ2mzbO
	 HuGKvgTXj5zGCY0CmDtiEYc+nNtTmzEKu/G41jl29Z9LjEkAvmIHfM/kqQPt3Cvvbzqpo
	 3qUfWnKy0yxF2JReqUbKV87mV9N9iNUM7+YwoqzevihQMWKCkL4/OgkQuBXzxIkcgsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydCn+Tkl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A54606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydCn+Tkl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4685597f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762879; x=1799367679; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
        b=ydCn+TklMiaqqtwinVgZ/xjl7/NE80Glt+I0in737MSNEO1kcLPgkYDK18WIwyLNkH
         aA6QHAvjuV0DSMiAY3i+rLnNd4p6rgNwoS8Lhif44zZ3aWCjDJKpLEnsVP5ouIYZzG5+
         jQbx12p4PhbOWr6Svs8tzLHm9aEsMzoIvyRmsMk+ZYPdxaqsvgoE/64/jeHpyjZywsE2
         wqGSiARQ2sJxR87+UicnJvpgpxrLf5AnOzKsKKZMPVoBBQYnpWxQpCSHh3AYw/g7mKKI
         uxPKIjaxGUFkE7j6C1LOab7kzkojaxSU/4CCLUTkIYtwk/HiHB4WjrtG2ugWRXwWJ6kf
         2bdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762879; x=1799367679;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
        b=uoknxL2h4no51KoM7q2PlVzQW+fyS2ODP7TFGGuyMlCsONDb9fhtR4dkpKVhnIY2Kz
         To9zkXQB2pIV/Krig7Na5IjdQsNICEbq6CW3YBCZEnx5kiglICQA+Dzw0JuXkSDu1Uad
         GiqYPIBVJc0pGAYoTDoVVXP/gUrYaTaFqmSj8vfxWz5ltQYJ1RSNYpWSa7s3Hi8SAG72
         l1g8Nc850qWAtkKWZuhU2P/FiP2jYNF1Y0ay8a8deZf93qyPn+YpL1n5MCSIJkol868V
         Mn9AEAnKCHXmUcMHnagfhXXB7aS96158H/4psY8j0+ff7xROhsQ9ER8IMCof8gDFQ6Rk
         wl7g==
X-Forwarded-Encrypted: i=1; AL+hErFNZc02xq6q+v//RzPcbRk3gZOsQ+RpkDpJ7jhWoHHproO+Y0sZyXQI86KWnNVMcZhRVij/Fkvl0PSI9Ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeXIznkB2JOb8ygbG2CzPVZHQ2YTokxT6ksQ0k9cYuFXYLJlCk
	Z6TXABTY/gS4T9fn7dnq4E3krcOAkxI/CLG+x88u77+R3InsjoU7nNQT
X-Gm-Gg: AZFdTZfD4+hsT6VToBSrErlcbaOXDpvbk/JG2zvQh6RCT/hhMzeYMxbCBZChDWj2bLi
	vQJw9jiEluLoWpH09JYxwNmOki25lxCQJ4eEyfQIBgsbJ33JRHb4f2KQTI43KMFEVx0uK+cqQrN
	0lwkBUlT2ntSsJBy6hvQUQka50K7vZXxWCQHrg5/qWIuvIp+64lDMz60BYHEj834O/fUF6E0Yxt
	mHh0D6pvOZQOQ/4H/khRqVc8YKsxI/hMuDZQGCtsJTq1iZJg7W/4L7vgNRR/m6/InG8718rDTmS
	PTYzJttTBLS8rD6IlAm52uDUQDxJU92UNbDDjnBvQJkPJ7YamivrgCgKNSfDF4a85X9MHV65LFG
	EzAr0DBRGRp04mAxVVcNwhiZnNRxNPrq/yosMGD2df+KERjOjG4VdbKtQGuTTBN5Ylc32YpCEhf
	3zTmC4HydJA/meLoq6zk2Dlpg59RuEZwK2cu/0Xh3JChfbwMqJpG+yc032PuzqkGkrpW6BicpWC
	gCqQaOkRJ5yZ8Aj87vF/kxZvtAXM8HFN42DmWX5phABBsqUUKlcKBDqyvks91do236RXy4h0+GE
	YzXOfZskXZ1BAcM9wysNmijoE2fXWVi24wR8TH8JfFKgisB3tEx0wJB0uc8F32FdAuK+0KJUlbR
	2VYap
X-Received: by 2002:a05:6000:288b:b0:4ef:905a:668a with SMTP id ffacd0b85a97d-4effe7c3c2bmr46155123f8f.49.1798762879407;
        Thu, 31 Dec 2026 16:21:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:21:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/radeon: CS parser bounds fixes
Date: Fri, 01 Jan 2027 03:21:11 +0300
Message-Id: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRubayiZZXkQvbDo606QwpeXfD5
 a+v739BRCaM0GQXMB4UKfgEmWdgp96PKMglgypULVUpBfcOgxeMS7BpO4V1RpdaV1oZA+m2Mg5
 0fsm2+x13M6Pd3g7c9wOqPXtPdAAAAA==
X-Change-ID: 20261231-radeon-reloc-idx-cdb8388582bb
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=1555;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=jGb7yQXdUpCqAy0HWaEkmzP5C6fZpRlYc4yEWrrxivs=;
 b=yNawawxW7s/fPKGHEVthWScn9tmjqcwzVd2zSTVgYz72Q1wL3sh+KK4tEzt72js3GUltawghd
 gd0J/xEn+ZnCqMp0eY11ueahzlfDGvMHZvngKGK5J3WYgQ4gxKRxxTH
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Two missing bounds checks in the non-VM command stream checking, both
reachable through the render node:

1. Relocation indices are checked against the RELOCS chunk length in
   dwords rather than the number of relocations set up from it, so a
   chunk length that isn't a multiple of 4 gives an index one past the
   relocation array (with length 1, a dereference of ZERO_SIZE_PTR).
2. The r6xx-cayman async DMA parsers patch dwords after the packet
   header without checking that the packet is complete.

Neither overlaps with Zijie Zhao's pending "drm/radeon: Bound the IB
size of non-VM command submissions", which is about the IB size
computation itself.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware, no reproducer was run.

---
Orkun Emin Sarı (2):
      drm/radeon: Bound relocation indices by the number of relocations
      drm/radeon: Check that async DMA packets fit in the IB

 drivers/gpu/drm/radeon/evergreen_cs.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/r600.h         |  1 +
 drivers/gpu/drm/radeon/r600_cs.c      | 31 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c    |  4 ++--
 drivers/gpu/drm/radeon/radeon_uvd.c   |  6 ++----
 drivers/gpu/drm/radeon/radeon_vce.c   |  6 ++----
 6 files changed, 66 insertions(+), 10 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-radeon-reloc-idx-cdb8388582bb

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

