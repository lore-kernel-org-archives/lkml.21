Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702967;
	b=ftz3umHVzR76PpBqfazXX8zPe9zOKlL2mMaRlq3qn4Yq9P83UX0HvqEJuGfUXOnHEQCi
	 ijzSyqCPg+vMgy8iLwMZHe+/xdFj5QMftTJ7AC2owZb/sjA4RFqrZoz41exM4u/GyW4pu
	 ED+XHXa8GVmlkQ9Nd21tZnJNu7imDuoFXSmufax7cXBbhQbqG7OW6qE34hU7IIaKOkXcU
	 xP0RwzDmxgOdiymzSYrkIS/QS/LgbA4+qUJRy+pjzdYZW3MjfVbSzPsSr9SZQH2E5hC6u
	 NA4/fvQCOZ0hPs3IauRLhAgPorFUFFJE+CevI3TvjbthEmeP6uwtO076wffNM/GTkaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M+aeIh3HnJzciwevou+FcUsaHcSJX729lht6S8SVzyQ=;
	b=4w+i3B7nQht3hkv+ovnVJ0rO7DHYO3cEEoxis673TW5BfkYQhDiG7AcVeAeaxvmccIrG
	 JbNFn7+3ngw08jY0d9G4IMtpci7BlnO/jtguEUY0nABtlhQAyGmkwLQbt2THsE3e6qILc
	 vW7Pohw0Fp7QkEOImLUVKvIEyDC+9Q9fXDmKaZCV3fsUL0DhPwMqvNnaUsms8mzU/Bkam
	 JlaUd3Vu/d0I8dzrb1+4DP9NG2VsMsfzrwipw6yrg/YOrzg9eH/WGOi+R6MS8zmRE64eg
	 q+I6+lN/PLZ2H7cLw0joxUQM5+pcqi74n5TJKHNqlDZrB1+BO+IEo55LaDiEH6K/e5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjJQl00X;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85793606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85793606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjJQl00X
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566eb60272so501566766b.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702966; x=1798307766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M+aeIh3HnJzciwevou+FcUsaHcSJX729lht6S8SVzyQ=;
        b=zjJQl00XVlP3PienOywbOezaqd7Ee7Cx42LsyhF26zeTwyKW/WgdDpmtFyZDhQ+OAp
         k5I4WNcFaKw8B0c3IoXwsO36J6GKidGRzJ1CjLjunI3HMsr84mES1ehl5U7XIdV5ClzH
         5bIhQE2MOVKtT5ayKeTazaQkFQJO8+o1Qwj91yYtrPHBeANSBhFTd4TV8Nwz+jXR/0Gf
         jytLG1j42WMngPa0b4R8b1vSdeMxkiaqMXduDkPZGj6VVyen34w503JdHzebT6I3/BSZ
         7p9AlEIiNwx77hvZp7lPl54WSZ7FTDEmA71RTcxV7c+dLoSKk6OYvfVRCb5kelG7blB0
         BtQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702966; x=1798307766;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M+aeIh3HnJzciwevou+FcUsaHcSJX729lht6S8SVzyQ=;
        b=fYwFY/pmBTHtlVT1MrG2erxxMZccU1mWjBKPc+JO360wiksuwhObh7b4TeW6O9c9hW
         Uir+GyQtHXTRIa+jIU+DcNMm7DWKUoVY+3Cy2x5793FEXUVC3PcXWSEKNkyUHzV7XGw3
         C7CRy8uSPiMU336mvoc0jH9TCJbDX5/OxAGbJgiLAQ9WymRolVJocVHizp/JW8L2JOvY
         x2G/XylbosaN7jzJqnQiuGmnR4bgMbSgcAo/cGKdj5gQWFiSw05U0vd2B41ROvMxEEFC
         K50hNFlRKsIdxJq8VJL1s/N+4W6lUTJbx3WsNwsdu1Wm6oQHp2+cS6EfrY0Mvt3SImqT
         q1WQ==
X-Forwarded-Encrypted: i=1; AL+hErGx6Ia8GXw0FZB1NpdvQZwaevqX1e4lqmocIVibwu91d1Iib5SP7kOaPXhOKJqSEGLj0M6Z6it/Y6Wjbug=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfySzKE3s2OJM17RD778aA4VGs4XlKYllKH64B5nESzGI/EvMh
	5W4GfqlkLq0MwLQyPsYQb45fOxZeIP5x72JLBHxAJeMcxV2Z8FscHSid
X-Gm-Gg: AZFdTZcxR91XtYiERPdGUj4VUc0KLJ5hivtGxgjL5vPD6HCAxkkfaZGcHfwscs1c/r+
	ehns2Jye+Spv6OlR9hXgEskXPjWBKmD1C+Umd+pWwXXepfRRo+L8txIsS8TMEkDEodyR/SsBpRS
	YjAz8RKonAKxB0Rmce5ALTWq223fJPvbgvn0tGCC7XWsYowBpWORahszClpB/TUiCH37GBIsMC2
	5WFiKUoX4SJEydGiGld0LbPJ5gCQfq7hAw1btQ8ddZ4GVEnU1jndX1N1Zw6GjB+1lJK/TellINP
	Bw2gX2oOo6DmbpYG2z1Qb4cx0bwhWhBgx2ezUc1fgG2Pn4parBWSSZ1wX5D9WkOvZL5LWYkZXgb
	rfXQooW7BrXcKZXQRXO05OdpIixcUogjD8XYTKIDkhoNHxfNbqtWygFd4w9Q7/Sk/FuNBJ8rUOS
	vmp/uv2cBw5Z116ToDIhkI0X9hHpA4tr5MZAH/+ZgoOGcnN3v0HBXlHtlJpul1DUdV4oihhkUYr
	oI6W7BT/EYuWo3UBIBN4sua29G1wZrWRUFF5RNuFZlsFCT3oJ+3NyMlS9e2/wunveLE1VJxgAwp
	xmE26prQ+4oYib53s/UfAxdiVcc5uzkNVHAD4J9LxTs51zd3J5f/asKKZyBpI8mPrJdRK0KAbHB
	JG63ZQ541rdxLmVzKEWAa4tXsOW+M+Q==
X-Received: by 2002:a17:907:608a:b0:c55:6530:eff0 with SMTP id a640c23a62f3a-c599c736661mr131560266b.47.1797702965945;
        Sat, 19 Dec 2026 09:56:05 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a773964sm53490266b.85.2026.12.19.09.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:05 -0800 (PST)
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
Subject: [PATCH v3 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung TV
Date: Sat, 19 Dec 2026 18:56:02 +0100
Message-ID: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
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
the first wake-up waits the full 15 s before it falls back, and later
ones don't wait until the link reaches that rate again. I based the
wait on the existing quirk for the Gigabyte GBT 0x3215, where the same
handler sleeps 10 s each time it finds that monitor.

Tested on 7.3 with a backport of the same code, from 18 to 19 December:
all 17 link-ups, after 2 boots and 15 TV wake-ups, reached 10 Gbps x 4.
Eight wake-ups needed the wait, for 1.3 to 6.5 s, and the GPU stayed
awake through each of them. The series builds with W=1 on
amd-staging-drm-next, and the amdgpu_dm KUnit tests pass.

Changes in v3:
- Patch 2: the hotplug handler decides about the wait while it still
  holds dc_lock, and the wait takes dc_lock only with mutex_trylock(),
  so a GPU reset can't deadlock with it. The wait also stops at a
  shutdown, looks for FRL streams on other links instead of their sinks,
  doesn't start when the FRL rate is forced, and doesn't start a check
  after its timeout.
- Patch 2: after a hotplug wait runs out, the next hotplugs don't wait
  until the link reaches the advertised rate.
- Patch 2: the wait holds a runtime PM reference. In testing, the GPU
  runtime suspended during a 6 s wait, because userspace still saw the
  TV as disconnected, and DDC stayed silent until a reboot.
- Patch 2: the KUnit tests no longer register their fake DDC adapter.
- Patch 1: unchanged.

Changes in v2:
- Dropped v1 patch 2, which raised the LTS:3 timeout past the spec
  limit.
- Replaced v1 patch 3, which retried the same rate for every sink
  inside link verification, with dc_lock held.
- Patch 1: same code, reworded comment and commit message.

v2: https://lore.kernel.org/r/20261217193842.1626986-1-andrzej.piatyszek@gmail.com
v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 186 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  12 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   4 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 459 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 704 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

