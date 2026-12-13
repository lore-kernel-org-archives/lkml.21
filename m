Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198039;
	b=JUzm3mJ8QM52ch9jcKlKIqcfUqYgi2yYWFQrhCoxSyB4O/79Av/NbnS1KRCLyjPd135V
	 /snxLe28n4yXnG8jz2MrWi1vXFCp+R6JqWAIFsiBu3hxZI/QBcysjOmGVN5ynCroDJ8ch
	 KjSxboNbVdiyE+XptMTSJK6SSMs7c/43Vw+EhWPtFGuNuhssiGrOGFShOqEMtWlojP5YU
	 +D8oczYI8dSrj1O1msnvB724gdtFb42VWXGyeo190V/6S4m2tQv2ANe6Liu5g4H5LseI0
	 QxjqTjq6U9aiKJs9CtMNcbqIDJeJXdwkJ/vGsyyJHPHMtiOSyJQOtdwc24FmZo+59Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2B8RRAEa6eI25U1pR6wsy4G7nrWKgimDw8V83Rbkt54=;
	b=p78aX2I8Ixq7xBtWAGJgZ4uUTvZn3+coPBIW6Vgg3onMAXADYNL7uYIC2mbgpTsdqFiY
	 HmlNQjmvFqg8DOyC9m78zR4SdD0Ryf1vyakEvQtMOiGVD5Fs+l2Rs3ZS7tRE1DD8Z/wUy
	 5gGENfKNB6q8QL42oiuWfCMvJLg7DKsVN4VytuZ2utSkbqBlNHKvhduHao3ok8MmTyWcW
	 E3MU2nWj1P2PxMiiUgV1iroRik2N1hMVHxkGOhdAdXkfYjFNqhbk41aTFP8GYIV/aXX98
	 C9NYCCNlPOu8Lg2QTdSIy8RkrvW1HiApdKU5/82X8vqK+Wx9TTI+Tn2w+cC0ocfIqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFLTBu9o;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA0B606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA0B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFLTBu9o
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04e3bf46dso22208395ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198038; x=1797802838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2B8RRAEa6eI25U1pR6wsy4G7nrWKgimDw8V83Rbkt54=;
        b=MFLTBu9owWROqNMF9Gy+4n2n2ikBvKXCZYzez82WyTnJwqoV92yML3JXCEy5abkbCt
         cddF7pNQD2u8SiSi3/V4zmQK8qkriJVVmKGQ7X6vNpKhefV4ho7JWBpRnDSogbHaQ+xf
         Cvilh6fizRUkK536EcYwcnAExAgX4fihIWPYvtMkudbg54T2ZNGjc6SsAhHuw9rJi2JO
         pFKH52bVs5qsqJXF9TanrtVfNs8KH7CYvMQ7FuWE1Wrc3YUFzJWSFYzOYqVqK32S1CPn
         +iHSKWKoIKyLj9xlHzCJnq3bV4e7Hh6Tq2yHZaWtIemcpYl+eF9WTNxAOclczJLKOmnV
         iYNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198038; x=1797802838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2B8RRAEa6eI25U1pR6wsy4G7nrWKgimDw8V83Rbkt54=;
        b=DkK+UR3zKIm+NsNHqyjh5RqIK8HUo5Q5koeZnd5mxkw4BdBeGf5kfKXQyYscjdXAav
         ta+w90xHumRxyzhvJ/G8b0giBI7pwrqBGNG6+KnHrLBxDUw5th1TZ6ybfTO3BmEv6Imo
         n+z5Mp4BpCyQn+lqmFl+gURDZSVKwxPWyOAgFkFC7aEuOfdJkfeSwtcm76GIcxEFLLmb
         +lf+5xLXwJ1ytYHYmlcV7iqRF9b/MaRCdTY3nSjzSVn1NpbLpyPYh75EHaJSdfhTih9A
         teTEZW03iAiK+VbINXpjg142M2YX9B0xY0KDSsnPCkp5TmaQfVFFych017OdYafxgbKr
         O76Q==
X-Forwarded-Encrypted: i=1; AL+hErEvkCgUo2vy7kM5VoJiXktaZbFgFt8JJKv0SjiQ5JbkREBaF0Qjr5COecs3p7LsopJzoMU0E8wpbmglv2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdRbN8zUrDVqExIS5pFvQp8F/wRi6Mn3kVSbrdz0DtcPumJLFy
	JtlxXqlsCQivvPY2ICfxJLO0XbW6tnXZF4sNmRcmxUG3ySfXsgAF+hc=
X-Gm-Gg: AZFdTZftaZ03V+ezzvFCIBFCAcKoPCtV5xvsdSbBcjjIH7uUiwYJDkXm6xuAOIZrrLw
	/sEGdGjvPyZsX6L2EpGN8BmeiQX0j8agdEOMN7Cmrw+JQNhMdBaCmTNyi5aHCF1FFoxN/IfbOK+
	uwqa13Y04vwQg14zq3JpUOB7WmdkAW5nMUouOB26LVcrH2KOopRADFW/TzSXhgK00s4KKEIKfNf
	8wpKcfWB4Avm74epEATD/SoGnnS5NaYKfwq1/myZg+fBInzBgmp6/RhDKOb3JLLtWNTFGdNyvtU
	+sxQmEYXBn/w7vjafH230gLUtXS6pSmaScrqgw4VcRYuuz1GMGbvr/RcrI2hnSxbfDuHbRlZav2
	jhApdVC3ACk1qMqTJTBjSsgJ/Ho2+ysHaNsdKh2yFpNGY5hBjrGLq3bdOnopZbSspyTzRKG6+2E
	ZAMtz/Hv2KM0cw0SSvgPeUqVM+lzM8ZS2EGUCRZIOrB73pJvA0lz6c5PTZHD3AKE/AnoBfSPv7R
	uKTyS8EyYWV4HtbqrX1eZ8wClObqW33pYUH9JqxBZOZZ+ZbxBwMPiVOxR1y03UgVlL/YgNOyjrm
	oH6we0+/joOOdTo4Net2s4/iEhT9tE4DMHkD+28Hlvl+IXrUWLHHj+YRB8rjYDKr9L9o
X-Received: by 2002:a17:902:d48e:b0:2ef:e28e:8f15 with SMTP id d9443c01a7336-2f4a9780defmr35943605ad.53.1797198038162;
        Sun, 13 Dec 2026 13:40:38 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm23245255ad.25.2026.12.13.13.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:36 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/msm/dpu: don't reuse an SSPP that another CRTC still scans out
Date: Sun, 13 Dec 2026 13:40:31 -0800
Message-ID: <20261213214033.1491655-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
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

With virtual planes, an SSPP that one CRTC gives up can be programmed
for another CRTC while the first one still scans it out. On an ASUS
Zenbook A16 (Glymur, 120 Hz eDP panel, 60 Hz DP monitor) that causes
underruns and visible corruption when the mouse pointer moves from one
display to the other.

Patch 1 fixes this for separate commits, one per CRTC. That is the
pointer case. Patch 2 fixes it for a handover within one commit.

Nabige Aala posted a patch for this problem first [1], and the
atomic_commit_setup hook in patch 1 comes from it. This series covers
the two points that Sashiko raised there: a commit waits only if it
takes an SSPP that another CRTC gave up, so the displays keep their own
frame rates, and a handover within one commit is handled. My test
results for [1] are in that thread. If a v2 of [1] is the preferred way
forward, anything here is free to use in it, and I'm happy to test it.

Underruns on eDP / DP, from the encoder status in debugfs:

                                    no patch   patch 1   both
  pointer, Hyprland                  13 / 14    0 / 0    0 / 0
  pointer, niri                      13 / 0     0 / 0      -
  300 moves in one commit              -       26 / 0    0 / 0
  same, no other DMA SSPP free         -       34 / 11   0 / 0

For the pointer rows, I moved the mouse pointer back and forth between
the displays: about 50 to 60 times each way per run, 190 each way with
Hyprland and patch 1, and at least 40 each way with both patches.

vkmark (fifo) on both displays at once runs at 119 and 60 FPS without a
patch, with patch 1 and with both. In the last row's run with both
patches, one of 3358 DP frames was late (33 ms). That may come from
patch 2, which delays the new CRTC's flush there.

The compositors send one commit per output, so for the one-commit rows I
used a small KMS test program [2]. It drives both displays directly, and
each keeps flipping at its own refresh rate. I ran three of its modes:

  static         No plane moves. This is the control.
  combined       One nonblocking commit turns off a cursor plane on eDP
                 and turns on another one on DP. Other SSPPs are free,
                 so DP doesn't need the one that eDP gives up.
  combined-full  Like combined, but seven planes are on, which takes all
                 six DMA SSPPs and one VIG SSPP. Each commit turns off
                 three planes on eDP and turns on three on DP, so DP has
                 to take DMA SSPPs that eDP gives up.

The table shows runs of 300 moves from eDP (CRTC 0) to DP (CRTC 1), made
at varying points in the refresh cycles. After each move, separate
commits put the planes back. From reading the code, only a move from a
lower to a higher CRTC index can hand over an SSPP within one commit,
because the CRTCs are checked in index order. 50 moves the other way
gave no underruns, and neither did the control. I polled the counters in
debugfs during all runs. The counts vary a lot: an earlier run of 50
combined-full moves with patch 1 gave 2 underruns.

Limits: one laptop and one kernel version, v7.4-rc5 with out-of-tree
Glymur patches, including patches 1-3 of Dmitry's "drm/msm: fix SMMU
fault dumps" v5. One boot per kernel for the test program, and I haven't
run it without any patch. On msm-next, which this series is based on, it
is only compile-tested.

An AI coding assistant (Claude Code, Claude Opus 5.5) wrote both patches
and the test program, and helped run the tests and draft this text. The
results are from the hardware runs.

[1] https://lore.kernel.org/all/20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com/
[2] https://github.com/burk3/kms-plane-handover

Burke Cates (2):
  drm/msm/dpu: wait for an SSPP released by another CRTC
  drm/msm/dpu: handle SSPPs handed over within one commit

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c  | 133 ++++++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h  |   4 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c   |  30 ++++-
 drivers/gpu/drm/msm/msm_atomic.c         |  11 ++
 drivers/gpu/drm/msm/msm_drv.h            |   1 +
 drivers/gpu/drm/msm/msm_kms.c            |   1 +
 drivers/gpu/drm/msm/msm_kms.h            |   9 ++
 9 files changed, 185 insertions(+), 9 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.56.1

