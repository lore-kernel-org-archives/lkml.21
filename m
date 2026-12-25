Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241385;
	b=BEFvdJ6MLR2DEXrdcLUYIp/T7ZrbTa8sP5qFK6EiCOejpxsVur6cxDOoJAq4AHuv+yqd
	 TH+RlNw/EAtkPT/+GP69SzEN7U1lS5570Sp/lTzvznz0x3+x9EIsfBEqouUXxndSw9TFn
	 HRlcO+2zTIlOR6Cl5NqMfyDFMhhYo7QXfXClNgywh21pvukUVtMc6dGWgVDtggzl4ORe7
	 7+25/ND2LZY+yvJu4MlCDYOzkVScqaii3XcRDGKOYsr14WHb8BbWYhqBmdDBgdQ4tqKKK
	 dGS/BiiSYhfWBKHgPpeBbd9DZ8nz11TQhjdVRArKzEaM4DB7zO4GgvDsly43hiMiUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
	b=AsXkdCc7nBDhHojew+tMRY3BOldW94HQkftgyEDkKzD3e6GCc1614nvhMtEYsk5HjrcZ
	 zH2KlHzDWsm8A66KTRQRgWzQZZcxbwCCkW9wnyxXkK9mKvIuCRhGmm1qcgIqhd9ENkwil
	 aZNYZEPie051gQF7+ui2nGsYKmPR++PlkeyYvwDmDU0fY7l+2DIBKm2lpHrpJM2iVXXqL
	 9qxt+tP0Y64pCXTbK49bXoyul6vdxx0CU0f9G5YrSrX33axj3U6aRsy0GpsEQjrUGvFR5
	 OjYCqdoJIFjt0a+1R0vjzHibIMNpkIP1gyvaIkswBXYdF58OL2fxECxKJ+SvR1MEYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x89aDBo4;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02357606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02357606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x89aDBo4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26723475e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241383; x=1798846183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
        b=x89aDBo4y8jotgwqC0e6jTEQW2XEZqnQjEupZebvqOeWv4iWhtLm/+5hc9a5J+Sf2O
         BgDEm4kSBCZAOyWMSqXL36n3HRe8qhNdhNLhrafuMnVRhbkpnFKFdRu37bOIFFhVXdJ7
         OoUrLs01uDtCIEdUElNxjgFK/GtI6LQ1x1S+PCmu5JRbkZ2+nVIvWpOT4D8dNDpkclvO
         ZupH3hW4uUPGqFddBHrW8foB4a/sVFsrVXNiqzYaYmsS//Sr/jmmDSqz6QJ6crFUzTPO
         04Ms3l/WcClWfsh/WzZNbI5Qt4Ag1KvvqCymSFylBMTIBYad7lqotLwO2dQppUusR04I
         JOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241383; x=1798846183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
        b=YSDbBSnxkD5sVy757g89GRiBl91R3O2KPIbWg3BUa4q5N41YLvWiane0mcN7lD1Ipd
         zUAI5E2X3Ak1Y9jDcR44ktmhBb3OtNU+ODblQLdLuTdpHDiM8EElDgjBeKiYcqX3wBpj
         QfSNKj6bgIf3ycyv7pnrLM1NP9LYvzI4FbxZHKlJ1jWrycBXEGmB0jtTRCoBlPqflhQb
         l2mTTGM90L9VuKSAbslMLNSmUG1R3TK9a9XnL+UIbVuKYIk3lygBbgTjqJ0GQWuFyKGx
         ME48mpovrf75KOeh/kq2qHIqA4V6Nx/5cjUR2/8QW53JaNtWbWyDz/SfibZgrW54gKS/
         z11w==
X-Forwarded-Encrypted: i=1; AL+hErHeyb6j2KONEbN40dwm/fq46DijER6RpCvfPtu24Dl7CF+fbh2WoQ0YEazGTK4njr3fPdlRo0UUh/mq/dQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWXdCPUbgDVUmwdXiXfdnCiTOg7ljGy7BZH1wjQrDRgmOHv2w4
	tda+ST95sVxkgFNtBRD9yxMKisswFYFaYLc+7FKIA0ooVgMUdPybIjc=
X-Gm-Gg: AZFdTZdWsNKqAP1Xppc28ZVnrML743IlnmZ9IlvwZx5AYWrRzKuVwv9LiObkeWnkTHp
	nCRDMtHhMi3nPtN/Tj2UOtVU8fMKrlLsNbK5sw2QJadYl2BVUEw74vAdTMrkClQ+ktN9AEGW6bb
	OkQzw3czczRtEfbAEun58Zlmg6UzhN0o6QwGWdilhPD4MuTH3pD2Ul6MAfsLLmvFiv1y6zJYUyE
	vytrvhrPLN4zUgGKTNXWJrETTRtZnvzsNl07jYkoQvTm3f3AhNVueWYt01bGzdPvZawejOhe2+3
	GN5m/aWA0dWVd1/NzQCDsMFJWWUrGSaTeJL3RAS4IRJuHtJOnjb5KnMc+E3XrX6mzXKI7J3zmQW
	+zSmhiaD9WDcuNNb2XF42EAnnENxJrKeuTfNpL5CChkeDw9ro4L1Yxt1fhcJRBg0M6QZHDy3xA7
	JD9aeyMh7FFE4iR06/vnGmsx89SJhU+4/n/r/RrIgTf4CDaDrrLxHd4NDViPJUojLQmyyNppX5k
	nVYV412QylGXjLu3I68E1RxK+tFTIg5O1McADkv8zqOruugdDjC6OqlpSXle0xFRdhu5Vj7F6xV
	m9b/bgOPf3gyBZFncQXs1t0eK1aFsEboU4BmUaxmjRq5xMjPKkyidbpCa6uBxT37pQcXkhcjI3R
	oSlxJeORqJa8GyC1tjA==
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id 5b1f17b1804b1-4bdd38b448cmr212117005e9.30.1798241383279;
        Fri, 25 Dec 2026 15:29:43 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:42 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 0/6] drm/msm/dp: fix HPD state tracking, PHY lifecycle, and external/IRQ HPD
Date: Sat, 26 Dec 2026 00:29:30 +0100
Message-ID: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This is the second half of the DisplayPort hotplug and external-HPD fix
series (split from the 11-patch v3 submission as suggested by Jens
Glathe), based on "[PATCH v4 0/5] drm/msm/dp: fix link training, stream
state, and HPD IRQ deadlock".

It covers DP_SINK_COUNT tracking on non-branch monitors, HPD / AUX /
runtime-PM balance across plug/unplug/detect and branch dongles, keeping
the DP PHY initialized across link unprepare while a sink stays plugged
in, on-demand EDID re-reads after DRM_FORCE_OFF, guarding internal HPD
register checks on external-HPD platforms, and dispatching native
IRQ_HPD short pulses directly.

Changes in v4:
- Split out from v3 patches 6-11 and rebase onto msm-next (b1aa8624ea18)
  on top of part 1.
- Drop hunks already addressed in msm-next by commits c354a5ff0cef,
  316f1496d730, and 1356a1657bf6.
- Patch 2 (was 7): clear trained link_params on downstream sink
  teardown, re-check dp->plugged and sink_count before stream enable,
  hold dp->plugged_lock across the branch dongle disconnect check in
  msm_dp_bridge_hpd_notify(), and use async pm_runtime_put() on error
  paths holding dp->plugged_lock.
- Patch 3 (was 8): use upstream msm_dp_display->link_ready instead of
  adding dp->prepared, keep the eDP PHY initialized across unprepare,
  pulse phy_exit()/init() in msm_dp_ctrl_deinitialize_mainlink(), and
  unwind phy_power_on() if enabling mainlink clocks fails.
- Patch 5 (was 10): read internal HPD enablement and live status under
  aux->mutex via msm_dp_aux_get_hpd_status(), and also gate the
  internal-HPD fast path in msm_dp_display_is_dongle_plugged().
- Patch 6 (was 11): remove the dead ISR_IRQ_HPD_PULSE_COUNT branch from
  msm_dp_bridge_hpd_notify(), clean up downstream sink state on
  process_hpd_high() errors, and update connector->status and
  epoch_counter before sending hotplug events on DS_PORT_STATUS_CHANGED
  and DP_TEST_LINK_VIDEO_PATTERN.
- Link to v3: https://lore.kernel.org/r/20261202234640.9379-1-gianfranco.mariotti94@gmail.com

Changes in v3:
- Patch 1 (was 6): reset sink_count if process_hpd_high() fails.
- Patch 2 (was 7): re-run process_hpd_high() when plugged with
  sink_count == 0, check live sink_count on dongle unplug, and require
  dp->plugged in msm_dp_display_enable().
- Patch 3 (was 8): coordinate unprepare and unplug under
  dp->plugged_lock so phy_exit() is not called while powered on.
- Patch 5 (was 10): new patch guarding internal HPD status checks when
  external HPD is used.
- Link to v2: https://lore.kernel.org/r/20261127101417.24303-1-gianfranco.mariotti94@gmail.com

Changes in v2:
- Split v1 patch 7 into four focused patches (patches 1-4 here) and move
  the native IRQ_HPD patch to the end of the series.
- Link to v1: https://lore.kernel.org/r/20261121214105.32596-1-gianfranco.mariotti94@gmail.com

Tested on:
- QCS8275 (SECO F86 SMARC): 4-lane native DP with internal HPD.
- QCS6490 (SECO E81 SMARC): 2-lane and 4-lane DP over QMP combo PHY
  (internal HPD and GPIO HPD), and USB Type-C DP AltMode via
  pmic_glink_altmode.

Depends-on: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (6):
  drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count
  drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
  drm/msm/dp: keep PHY initialized while plugged across link unprepare
  drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
  drm/msm/dp: guard internal HPD state checks when external HPD is used
  drm/msm/dp: dispatch native IRQ_HPD directly to
    msm_dp_irq_hpd_handle()

 drivers/gpu/drm/msm/dp/dp_aux.c     |  25 ++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |   1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  69 +++---
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 333 +++++++++++++++++++---------
 drivers/gpu/drm/msm/dp/dp_link.c    |  26 ++-
 drivers/gpu/drm/msm/dp/dp_link.h    |   2 +
 drivers/gpu/drm/msm/dp/dp_panel.c   |  19 +-
 8 files changed, 329 insertions(+), 147 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
prerequisite-patch-id: ff8f1facf50d942a4c877ea37f7eb3b3f42bb3ac
prerequisite-patch-id: 963107f3af14be379c7b8f369a94162d3a6fb419
prerequisite-patch-id: 3e763e31e8a6df9144c8833fa96b816f944ae49b
prerequisite-patch-id: a851ce24ce32eb023556c6d4783e1e469c515952
prerequisite-patch-id: b449a4d39b68aa5b75c2b711f843660155dc1824
-- 
2.50.1
