Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791927;
	b=GCChMBjxPuMlLNVZpWNeF/ZaiGrHNJmwyx3xWbpn14/NHttHaSGvdUjo4M7g8alleiyX
	 T1xryeRDeXtppw760ZAe3OgUpWmNIqFU2GTzczkg22fuiCPoVHPa55kIvQt9dPkxKd7pP
	 Rk0/lfTa0IMNAwyHvSOITr6hADj6Ey0MCBoLGPD5Oy3za8mGLs6TmrR/x1pZgwi3YYyus
	 qmzZg9KvSLkKmbw6j/fTZj3ChbRd5i3sevH92NSYivxwqHqnkv8IPYvynuq0eXpoLR4N8
	 nqypI/X4Dpx3tyn/D/trYwyG1MXlYwpYNGCu1ytYLhf/9fw1VDesTkKTLru2lNwERUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
	b=Hk17+Cap7j9i5bt009SRcEg9ApTNyq69ihvNHxxANy2GhpmrRS/887qNvHP/iEWbDRuM
	 fA5YBd40FKrGGuPHVctKPnAVWGheYI/EzWRrzg/JaBOdWG9Zk4BD33DN/kltsAvL3AHhj
	 EVYSNE1L43qHX9bjZDQjnwOO4VG6NrOJ5ExEaiBS4kbOQl1z43Qi/inR+xMK4wDXEkqvf
	 /u1FT/ep6YGTlPjbCocXzAAhvD8VDIMhCE+fIn3pg18s5zrSmq1o5vCttEua6yxw6aKPm
	 sNcWCArFsJugu/k+kVPLTwsVZkBBIvS66ey4PSsY2c/TJTcTrt59tgDwuyWnS8CfI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DL/UVDiA";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFF5606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL/UVDiA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56c646b924so280171966b.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791925; x=1798396725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
        b=DL/UVDiAk5ik+GtxWLlhHFol0EfEbNVKqhwumxmxmpwbPYKgzRgfZYbH6OI1XHJbJ+
         WW1TYBG1JqZJPmEaHKNjvXZVyNSPIynhKxYfmlcce5G+o62/rnUoM9P4EPDF23KFo/eh
         hAIB6uC5IJOSFJ7Jt2VpnyM+GFyC/jY2h7TigQ7fgA0AS749vdB1/OQ+FKLBjWfLhKLB
         YaC+nspAQ2+izedY+zxr5k4X8y09+Lw39RIuKOikfw1XpDA184tJ717kSh8maxxq8YDC
         QPA5/R4QTTVKE2BlKBIQdFNSYNPL98Fp7jOkNykt+5QOiVzmgEk3DYdbpPKwSxxUWpmF
         tEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791925; x=1798396725;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
        b=pjCUVTYFVVUy3qXI6yV2et0iy1zusIx9k7uYm96W3svmM0wf2cUWLACnnyi8m8wM/K
         OjPpd/Md3r17FryCFXHA8aRGQCVXfzdyIX9pYPIN/h5YLmR0d2zXBBJGtjc+XMYipcQ5
         RsUshHfUojXhLTi0XzSv1SFulMp/y50PTMftZwHHMrHLFXB5/++jdElazDuveqEQbfC4
         eTwNqLU25xT8hXUA8Hcy1IRG6l5H+ltc80f92QU4AVyDlprYTWW13nHF/qU3B+jmo1mq
         OW4y3DSRCethdZ+p2cZpNZaBaMd/KFpLaWzeLLvDF2ayzir5WuGKehhkshSHzqhLhMuM
         oJEQ==
X-Forwarded-Encrypted: i=1; AL+hErHdcLWRyWO7qB/M8PXQ5bBoD2OaxZ9alAXoUpdXG9rscplxoZWcb26KtaJBeKtBqIXASY40hILwL0L5VDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwHIhOyhQJNnxGdhLfNLr8N6ygxDBOLEv4+g42GosdZ6eygW9C
	UbHpZQEUnYJ5LOZlchJH3YaJS/dFZHySeV8c9/5kqIag2DDj0KaYCPLW
X-Gm-Gg: AZFdTZdpsy2QOW7KVWoCssEO97MD+paTgVme4XLdbg1UkaAGbyLNnmS9ir60cnujqG7
	U0KsqShUkBCnX99XdBN1yrzUqfJNP/oRW9IAK8IePR6vQ1b3Q0AoLoi8oypUB65tcj0FsWg95QP
	aan2/LDZT7Vb+l6t5xKiv8bpHYEzMO7tFuO20znhW0L5a0gsvkAY6M6R/hh8gER6kQ69WP+SwiC
	G1r5jC+J95B/srK4PqaSCqkCS3q5q2bfJzxtjKiIfLvFRLOhovG9GgthX+Q/Y8mx+I1PdGK7NFB
	ocu5/BAvmIRj2a8VVqhdtDsLY4b3RAKqTbbfGKQyo7I+QXHh/L1QGhMGul1eW7ibpSrast+1hFT
	ZKErRbb1P05Q98ft3YVC8NJGluiN3Irg4hBzwHNeLufxfzE5ERcfhQPWwPY6EHpI+owLxu3lV23
	n/zBjQsx+89G53uU0b+dRJFkG+Uc1GKDhHwwBxRNllfKMERnjNlwdYy/PO2MDmr7oyRnhv9R8uX
	JDCoJzGDY7AVwtxO1d/8sDFd2ri0zdaVO8w5NjeerFmo7yofIgRW9Ls8g9FeAHNRukFY/CoqfB7
	pF/rMtOUJI59YWODqK/o2qad9rCgjt41am8Wrcg5r828iBwhRBSuNC4USlAxzf48J+m+IVJYttq
	GuSo12hC9ivpvwO+IQoWw7HE1gPDxSg==
X-Received: by 2002:a17:907:7ba0:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c599c70c180mr277567466b.38.1797791925035;
        Sun, 20 Dec 2026 10:38:45 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:38:44 -0800 (PST)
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
Subject: [PATCH v4 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung TV
Date: Sun, 20 Dec 2026 19:38:41 +0100
Message-ID: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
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

Patch 2 handles the TV's slow wake-up. The TV raises HPD seconds before
it answers link training, and since c953b39f9487 every hotplug runs the
destructive link verification, which lowers the rate after each timeout.
For this TV, the hotplug handler checks the link again every second, for
up to 15 s (3 s at boot), until it trains at the advertised rate. I
based the wait on the existing quirk for the Gigabyte GBT 0x3215, which
sleeps 10 s in the same handler. hdmi_hpd_debounce_delay_ms can't
replace it: the TV answered up to 8.2 s after dropping HPD.

Other sinks may have the same problem (#5709, #5749, #5780 and #6161 on
gitlab.freedesktop.org/drm/amd), but patch 2 limits the wait to the TV
it was tested on.

Tested on 7.3 with a backport on 20 December: all 12 link-ups reached
10 Gbps x 4, and 4 TV wake-ups needed the wait, for up to 8.8 s. The
series builds with W=1 on amd-staging-drm-next, and the amdgpu_dm KUnit
tests pass.

Changes in v4 (patch 2):
- A suspend, a GPU reset or a shutdown ends the wait without a connector
  update, which could commit while a reset holds dc_lock.
- A failed check doesn't end the wait while the sink stays connected.
- pm_runtime_get_if_active(), a shutdown check before the SCDC read, and
  KUnit fixes for CONFIG_PM=n and slow machines.

Changes in v3 (patch 2): the wait decides under the caller's dc_lock,
takes dc_lock only with mutex_trylock(), holds a runtime PM reference,
and waits only once on a cable that can't carry the advertised rate.

Changes in v2: dropped v1 patch 2, and replaced v1 patch 3 with patch 2.

v3: https://lore.kernel.org/r/20261219175604.404346-1-andrzej.piatyszek@gmail.com
v2: https://lore.kernel.org/r/20261217193842.1626986-1-andrzej.piatyszek@gmail.com
v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 208 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  12 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   4 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 511 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 778 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

