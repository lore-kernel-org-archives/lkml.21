Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241111;
	b=3mzskzjawvoLYftnQUBTcv+dNLLIcVLZYzJa1DMTNkoUD8jbFgJyoYFCKeEfv+AznJnu
	 4UeSQmV7+F4z9ofMEzazWfhwuTnwtLn7IVu1sErjrH7P6u2nyCVQIVD9tESru8mN/Nd0X
	 o59o59Ig35cOxRfsUQvBP8sGAJA1BzqO9b1i8Sz+XxDhdsJE3dYn1lT34AIZVR3A6kVoZ
	 IZFXeX/qK/sgGlMjIeiXeINBvn1Lr9M86c6EiLKR+8hriq+EX65aqDVdxGb30mfXGE2Ep
	 4ST2nQ/uFPBVkxT5XT70S9wXB8M4Vt7vzl3/UEv/1MKlEsNGHsVULsE9gleREjCENyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xfvNsIBAlAZ9AYmr9BR1A0RVLszgz1tpY1a6L0QlOX4=;
	b=k/ShiH9O7J1yZQq+WKeqprMHYhM8gQK/xxeJH/coTDnL9mZpG9Ua6XnRe6Tcc1fMyqer
	 etyhg7G7sxN3/HRcisUbVSd7EAa2JPNvl++dyGG1RtNXiqYtO8qMWplm0HG3NdcLqg114
	 tpYgSlozWBoP6c8Fu7hFdi5wXOboS8JOO5gywaX5XHPBLPzwOI+GTpBXEhFmnbW/InRLt
	 GeVAdi4GHzJ1eiIYeDsbKh9f0BcveFv7sG8XjdeHUFVgQu7m4tspFpqUpCFBPc1ogEFmx
	 AH6LoPaQ5ZDv3Gb0+Ot9whfXX2G1BNxKLmdVOaTXQ0qShe8HEtGLCPtkKVV3+bXlw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsDYqIxE;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDB1606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsDYqIxE
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2352226f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241109; x=1798845909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfvNsIBAlAZ9AYmr9BR1A0RVLszgz1tpY1a6L0QlOX4=;
        b=LsDYqIxEvN0XnlKBcRdlcuZzpoLneQRgjN9rxngfR+nAGryHgHdcXf8q5zxOmBnFpX
         D1TOTPJxIA404jdldhpyre5Zm/k/Xx46QM2bwGdyLA30n5lcKzVpHKwF425MvUpBe3HB
         odaUsxTh/lRzlLq/3cdNd58OQ9IwhkM6I7hGl6heuOYuOuGWKkCfAj7tnxqrTgWJPkzH
         YrvioQjZfMSAQNUY3smxsnauV45htBMACS/rFlp7veFHHN2HW5fwePEdVSFTFdFetVrU
         1jxN4X3bsgsL+uMjbgiEX45zI/t7HLRvY41PM5Ig/Xho9OcueSf7Yzb9kd4lHIT04nuH
         kzMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241109; x=1798845909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfvNsIBAlAZ9AYmr9BR1A0RVLszgz1tpY1a6L0QlOX4=;
        b=AAy/HhPrlagFRI+NaFDu/DfXJ0qwHXscQo9bXnC/E3k2h79aTzKCINezk1rQ1Xh7P7
         kCRJzDTBV7Ju2iSxQggvvmSBZLjmMBt9+vu2Jum+8nrFrELgoTql2DEJw6wMwMx+qfEr
         BfyoNqm6o9tPaRsGjIWW0TH8G2gRwEwoMn3N4wokjiWO3hv0BANs6MxeMkKaB/7GD7Om
         BsM3NTWuh8x9+ED9GCdTRBfbRfs0YLnuhcoMi7ldsSwPFDLr58PbvFpZpMNojJygKMCG
         4bDS7I0LpquDWfcUVrZTW3Pw/nae8Vdh0C9tLDIb7oSDd/Crl+OFqd3qa5RzsYtWimzh
         kq2w==
X-Forwarded-Encrypted: i=1; AL+hErGPuAMxr/ko7Y2ilwPia0JxeGPaprFyOo8CUcZvY6UaqFsLPHEvV/Fv892rPPoY03IwZM+e6U6mR0AWBWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMPPAI62F7DzyGPw8YvXOwNySJ0pORBIZyrPZCIhED5jsq6jbE
	ixRSQBJ/XbZ/HehsRPztvk/aAKJd4RUo30OLtK7wGgHtwJuLrD/cF3w=
X-Gm-Gg: AZFdTZdHxIpStA5D4Mh/CGHdOr4x6d0W062HoWd6ZsuKMu6RfssYiAy1tqRW/STzBCo
	OUe9jUjj+Mk0cyycNBKm4zG9NZLpxvQuxFkskoWcYxhcP1y6AuSOi2S7QlIuofHe7EbztUG7+wy
	kXeIGX3btA4977rpCguGf8/8/NBZY85Bb7M02CMyeN5R+6tmoco2NiyKeco/PIi0VBWLyaM463N
	SY0CXx4uuu6bPkIYkI/wGdRcXJ4uSkCouXxEYgPzeID0e+p0qNvGnilF44hJOOQsLxY+gHm56ed
	McaGmXSh0Fnuu7afnAdfgpW0EEqj5g3zzpDHsaQcZb3nnZtYjSj/lWli0hUKIfa2LQrDkF4UNsJ
	YE71IQvHRl9D+aYTq26J1v/CEO3coGyQRvn5SnqneBjoUVSyYgvl1v/xAXvFMq99qkTwBiXPq+A
	zzXOTljLH+SG0bki9rtIfVO7D7Z8k2/YQ+A9qdEkk424pjOyyWs088omAP0Ug8zNOMimvSAvQTT
	WWmXm1eZNAtzLoxr8KRTtsUvDNqreV8syPreiJGWQKjsIkZ61LcZoiMabqc9ptZfUm4/fvGAnZK
	5rGNlCEwtyUBiDMv0KKObO2HQzno1ah2UeR4oxS8BKwPCND2FCRsDoQ3FUoSKWKPxcmmss65fuw
	YyUPXd7QAdh1dagvwgck=
X-Received: by 2002:a05:6000:2085:b0:4f1:5b83:6e34 with SMTP id ffacd0b85a97d-4f15b83710emr3540568f8f.4.1798241109014;
        Fri, 25 Dec 2026 15:25:09 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:07 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 0/5] drm/msm/dp: fix link training, stream state, and HPD IRQ deadlock
Date: Sat, 26 Dec 2026 00:24:40 +0100
Message-ID: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

This series fixes five DisplayPort link-training, stream-state, and
runtime-PM bugs hit during hotplug, monitor swap, and link maintenance
testing.

To make review easier, the 11-patch v3 series has been split in two as
suggested by Jens Glathe: this first part covers the core link, stream,
and HPD IRQ teardown fixes, while the remaining HPD state, PHY
lifecycle, and external/IRQ HPD patches follow in a separate series.

Changes in v4:
- Rebase onto msm-next (b1aa8624ea18) as requested by Konrad Dybcio.
- Collect Konrad's Reviewed-by on patches 1 and 2.
- Split patches 6-11 into a companion series.
- Patch 3: check drm_dp_dpcd_read_link_status() errors in
  msm_dp_ctrl_channel_eq_ok(), drop the unused force_link_train
  argument, unwind the link if msm_dp_ctrl_prepare_stream_on() fails,
  and track active DPRX training-pattern state across MST streams and
  early link teardown.
- Patch 4: track SST stream state via ctrl->stream_state (OFF, IDLE, ON)
  so link maintenance and test-training requests are ignored when MST is
  active, the stream is off, or link_params are cleared on unplug, while
  still allowing retry IRQ_HPD recovery from IDLE. Also reinit
  video_comp on PSR exit and guard stream enable, post-enable, disable,
  and PSR transitions under dp->plugged_lock.
- Patch 5: replace the async pm_runtime_put() workaround with masking
  HPD interrupts and calling synchronize_irq(dp->irq) in
  msm_dp_bridge_hpd_disable() before pm_runtime_put_sync(), as
  suggested by Konrad Dybcio.
- Link to v3: https://lore.kernel.org/r/20261202234640.9379-1-gianfranco.mariotti94@gmail.com

Changes in v3:
- Patch 4: serialize stream enable/disable under dp->plugged_lock and
  disable the stream pixel clock if wait4video_ready() fails.
- Link to v2: https://lore.kernel.org/r/20261127101417.24303-1-gianfranco.mariotti94@gmail.com

Changes in v2:
- Add Jens Glathe's Tested-by on patches 1, 3, and 5 (kept on patch 1).
- Patch 1: clarify commit message and update Fixes tag.
- Patch 2: zero out the full link_info struct before parsing DPCD.
- Patch 4: drop redundant source params configuration and guard idle /
  training-pattern clear when stream clocks are off.
- Link to v1: https://lore.kernel.org/r/20261121214105.32596-1-gianfranco.mariotti94@gmail.com

Tested on:
- QCS8275 (SECO F86 SMARC): 4-lane native DP with internal HPD.
- QCS6490 (SECO E81 SMARC): 2-lane and 4-lane DP over QMP combo PHY
  (internal HPD and GPIO HPD), and USB Type-C DP AltMode via
  pmic_glink_altmode.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (5):
  drm/msm/dp: configure voltage swing and pre-emphasis for all active
    lanes
  drm/msm/dp: reset cached link_info before reading DPCD capabilities
  drm/msm/dp: keep training pattern active until stream video is ready
  drm/msm/dp: reinit video_comp and guard stream state on link
    maintenance
  drm/msm/dp: synchronize HPD IRQ before runtime PM put in hpd_disable

 drivers/gpu/drm/msm/dp/dp_aux.c     |   2 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 117 +++++++++++++++++++++++-----
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   3 +-
 drivers/gpu/drm/msm/dp/dp_display.c |  33 ++++++--
 drivers/gpu/drm/msm/dp/dp_link.c    |  24 ++++--
 drivers/gpu/drm/msm/dp/dp_link.h    |   1 +
 drivers/gpu/drm/msm/dp/dp_panel.c   |   1 +
 7 files changed, 149 insertions(+), 32 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.50.1
