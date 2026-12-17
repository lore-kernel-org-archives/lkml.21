Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536326;
	b=kpWMdIK68SIiW1PpVU2mx2z8e9mGVTibUPix9TVLKMRI6zsF26UR2Tmz9+NP7jkQXUj+
	 CIe6+J6FfA4qDVA4TVzMpU+xtPgKY2N+pzoCrhGbSYNCbWm2W5fSo1vS8eP2QnMerEPGE
	 zDDc4lMjOcjuTI5QNLStezRhtXmnP+C3sECeQCpy5YYpnfx56hPcaHaF/ucyNcUD3k/qb
	 bjEt+aZwwkvMUEzOebNnjBbctOVPIQOeDU38+cjYTFEsUDYf/xgfV+b743qCZiRCSjB8q
	 dl/PuNHeGWKKn+SpxWic8jCXZDcq3dXxT81ZXR6Pkrsh8Y9zggraI3WmsW6SOOWlY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o5a41ToQdg8duM79pTZnSjhZzsK5wc2nu9jR4vSESng=;
	b=16Y3euefIGv0vYIV+/mCcs5WDIAWGGGGQqnQ2n1nZGVEQOABoTiNcOUzpRLXKXdgT1Hl
	 L6P87wz/Mbz25KFsW9bzA82GItaeGnib2pBNwRasZ18ez6TnT0PL2xTe+uUssoXuz6Pxj
	 oDcYf/Esd/5N8h/FRSiBq+7b7KbfBvDbWsNcAFoz5GAq8MqnpZN20PiKvN5eECqKi3joO
	 TfPhFux5izM70szG5mHGzvaVTEe40MOwno1cToNVzy4fpVmi72J4lgNqiDJx9T38CqARZ
	 qIJUka4gOJvMtOPO30WFR0k4wGOFJHdRC5oVc1yBMgVxKgr4o5tZ3Gg1vSBnRBHzStA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0F5r4BP;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53023606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53023606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0F5r4BP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1258292a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536324; x=1798141124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5a41ToQdg8duM79pTZnSjhZzsK5wc2nu9jR4vSESng=;
        b=z0F5r4BPrUzn/2ZYLXtyI0T3PYpaorUdIQhaPCdfD7c/14gSGi8YNM8ylGnvuW9DtI
         hixRRDpMHkWDRMN47SNXw6StdFQUAwJAwprPKGnWBla7i0wD4b7z6xonZ+7ovt9UVA0L
         nOqS7z0RCe6ejZW9BnA3f2jgaW36JsHOhO3wGkkRVe4EGxcL4SCStaKifh1IpaXMf1vf
         B4fEMKQOoB112Lv1892ze3U8uiq7cyVL1EGNy4GUhtCb3t/1OvwbElsiXyz/BeeIkgPu
         DxGdZ6RzDGWz5XtJupl2/X4J3A9u0Y1Gy0hMU1pLyhjSvdq0KVZ7uN2UEx0K9vTB62k4
         IC8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536324; x=1798141124;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o5a41ToQdg8duM79pTZnSjhZzsK5wc2nu9jR4vSESng=;
        b=CyY8nfWUu2COBu1by0s2B5Iq12BGCKdeDlHBHPYhdHcA1AlVwjPslvGqkSppb33j5T
         HWlMIGGECGZ635NYqyAsqmOM7czC7e2AvNyX2Gto/jdwng3SxBLu5MuhZhs5Teq9chAg
         OXyr/uC5C6Xb8lzvvWW2YAr7FD52aAeiLHW63iSf6NNNX9xdCUsqpIDeHJs6wbA61cL7
         +NhTmLw9Z9wkButMeKcvZ5m1VuK3deSRgcmP04YyhAUQImF9Ap0JKq3aLqzzRiEs1a1g
         md0gK6hhqPFYndbHm0Db8S/d9rJ6wHWBEZ4j8hA5qPsNVfkjSvYXo2Ud+KLX09BKoEhd
         rO8A==
X-Forwarded-Encrypted: i=1; AL+hErEkUm29/4rqYdQFiOojzcfanPdvYYCSMKftub7N5IIw0hR2vzlUBs7gE4g2TTg+/8QaWRR/OQ8M7rReSIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUCe0CiWfPoPzWh6NS6D0VYfGfNRo/801laquKL8FS0CFE5QYl
	xzPXOPeGya0aAq8xH6zfzWX7z3W6ldBS3vx/GSjniFcLcCKPr2UTIsIA
X-Gm-Gg: AZFdTZdyIXld/EE66uECJUySOlKSFmj/eqLM13N5RygXfA0W/QHPZ1TnVsX90a+7zdb
	FCmuTeK7+jXzllUhiia8ZqImOMDmV6iksgaDrwc09jpfF/g3KXXOIFefmr0u284QRB+nHijQLAW
	ZTL1CdgMS6BD7lxtpLJZ22+Wn+8Nges5aM4EihipZ1mYVZUGpxEw6xlJfy6c/lH4cbyP9rYOLjn
	NEqEQ9yqJiT/2njCo6zZRGHen/1Qubfz+Jy5vKCiLHqdPGDEGL6LVkhSBH1elrrsA+utq9/x0r0
	cSiSN/It28LPrijxAoYks0MGdmbQGRm+aMMlcAkmyKJKvbxra2qBsciUfY3VLmWsrYuhQ8mc+Lf
	Zt4tg4GaB7fAjeeCeR9CxO5e+xtwCqOe3Igl+9mvrZg5oea/ZQ2EnpAz2W4kYprllfCNvRApX5A
	syXxH6vAwYX8Dt7cGWfH7RW0e8LWusXFYI8J/64rTnJSaVpoMDv319RGx0GU3GYp1aeS94V4GgA
	I/z57YNKS9W58Dsge/oS0uHzX0LdAMnFQQdz3KlLu3ahCres+o5CkASfVazGmzZRx8UItPUkZ0O
	TTPK3JUBPDdvfsnKCDLlKfJc/hUqv6IoqdXA9/f5waLw6DmHZfTzXsK4pt7EbVPuufe1azaLNHJ
	Voffy5G6XI1COk4SFhzt21Q7loY1knw==
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr206776566b.49.1797536323604;
        Thu, 17 Dec 2026 11:38:43 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm205512066b.9.2026.12.17.11.38.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:43 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v2 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung TV
Date: Thu, 17 Dec 2026 20:38:40 +0100
Message-ID: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An RX 9070 XT mostly trains a Samsung QE65Q80T (2020) at 6 Gbps x 3,
where 4K 120 Hz needs DSC. Windows on the same machine trains it at
10 Gbps x 4.

Patch 1 makes LTS:3 program the TxFFE level that the sink requests, as
hdmi_frl_poll_status_flag() already does.

Patch 2 handles the TV's slow wake-up. The TV raises HPD, but it can
stay silent in link training for several more seconds. Since
c953b39f9487 every hotplug runs the destructive link verification,
which lowers the rate after each timeout. For this TV, the hotplug
handler now runs dc_link_detect() again after 1 s pauses with dc_lock
released, until the link trains at the advertised rate or 15 s have
passed (3 s at boot). Userspace hears about the TV only after the last
check. Patch 2 doesn't wait while the TV leaves SCDC silent, as it does
in standby. hdmi_hpd_debounce_delay_ms can't replace the wait: the TV
answered up to 8.2 s after dropping HPD, past the option's 5000 ms
maximum.

Other sinks may have the same problem (#5709, #5749, #5780 and #6161 on
gitlab.freedesktop.org/drm/amd), but patch 2 limits the wait to the TV
it was tested on. With a cable that can't carry the advertised rate,
the driver waits the full 15 s after each wake-up before it falls back.
I based the wait on the existing quirk for the Gigabyte GBT 0x3215,
where the same handler sleeps 10 s each time it finds that monitor.

Tested on 7.3 with a backport of the same code, from 15 to 17 December:
all 17 link-ups, after 5 boots and 12 TV wake-ups, reached 10 Gbps x 4.
Seven wake-ups needed one or two extra checks, at most 3.5 s after the
first. The series builds with W=1 on amd-staging-drm-next, and the
amdgpu_dm KUnit tests pass.

Changes in v2:
- Dropped v1 patch 2, which raised the LTS:3 timeout past the spec
  limit.
- Replaced v1 patch 3, which retried the same rate for every sink
  inside link verification, with dc_lock held.
- Patch 1: same code, reworded comment and commit message.

v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 135 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   5 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   1 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 328 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 512 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

