Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241498;
	b=mgb/J501znKxEAKIsQorXqxxUdG8GTl9zrQF07TucVVjirsfYTKFREUpzKELwxOiHWmO
	 XpFYXRpsk8Kr2lqE/90aen5QzaKZun9hXaFuY6Ouh4v0pRyf0pKoL9CKH0Wpg+1NOYgQ4
	 5gwNRkGNZp/nfD5nKbmTPZnRYRAArbCv1Udhhw6GG5FhRV3uv7+plFHoPeEdyx/7N9OYM
	 P8XfrSDYhyDrKsOrz7gfzu1gRpj1r/sW7X3iUjwv12r5NPmvEZjnLkooOgr4aSemq1kOY
	 cxJQys/JDr4se9PBVBW3FXDDE/kN6QtHTmMaZ4/xPlncH+tDBD3Djc9fKqN5QuHlr8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
	b=TElh/E/uWxQXdT1ikbA482+V+M9+4FUbKhwiyLe58KXnHHNXtJWpo+ll8wx2t5ZLBogf
	 QIYFfgbEtHWdfwdR9Aak2E2+SDh6DQALXIiGxWVuGlp9yd17JHKIwVayD7luc14aZU9rV
	 v0crazGnTncGIZiWCMCuPXe7kUWs2i0+QubzoCba5LkDvBAxEydWEZsuGLfmDXoyUIOq5
	 Pbaa/hxFGcUMNXuTzWVDvCY4yZVIQ758Usgtv6soZYNZR0zG5P9xdfjFy/g8lvuJqs4O0
	 yAzrBmK4N3EbELFvFeOu+UaxD6VlwB4TwnR/mYYugtOup11soSiBcZCd2hzMQsa7sJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMgGBae4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0BA606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMgGBae4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26267855e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241496; x=1798846296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
        b=OMgGBae4CLzysgaU5vIkEHXh4/uQbsVjXqkPmeqCuhmWsOVoYB+WZvwuPU/AyuiOWk
         CBSL7ndHzWoCiYt6ollInv+iJ4/1Fei0hTE1V143K1x85jc8jY0WUfSSXPDOgvz8O6UE
         0kIuGbexKMSd7SkzJ5HnBir9vNHfu5bWO77lD8MZf6X+qmFzjBD44KCM2rkHDTIehTur
         4kmxkcYbzB+0DAEs+LQzIHDlcMEsX9VJqsrT+ikrdWjEbr+UlvtAxlRCGyKNhLlFq8gs
         PF2oRPiJmM10Wsvfv80YkbHVuVO7HrlWaPD4ue3ka2Cur3/B5U4zO8NlZHkUG1h2Sm6c
         0Rwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241496; x=1798846296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
        b=04e4DTT1K+BcAhMcv+y1kSJ/PDoo2XfYKOJOUj/8J1u9cl3f1P1yWb6arr2yidL3Yn
         SWwUJbr9cIC2tS8/INRddiwDYQfU8abrK7JSnfoL6XpM+FfL7DppSrkW+NQm0TTClYVU
         O2NwOVufeBcXCEhFUer/Y6YhNvCodK4Cf5GGPbf+QiKswe3lj2ztCBYSmfYa2ZqIDvw2
         vMLaAh0UOwHObTCbJzjFdVFAqFKh6IuNu5hsriGzJiULQQy1diPRvRckLHiWk3qkElp+
         hcZR8F/NrHBaN64GHFAtM0bz2bK48aOqdmbtDd4v2k7tm5+hAsafcUkpx9QOAPNJ8DUR
         MKsQ==
X-Forwarded-Encrypted: i=1; AL+hErGBKnchJ+Yzh89veQ2GY3mwl6Sguti0A+1Gn4wtm8jfpRQCnUOH5HLJtpy+fR3j7nbQ4TCeo9xxJoYoDlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKC+oaaVpYcHtQfeK4fLt+E9fAGqmkZMquZZwUqGn57U1QtcAk
	UMmaS3/VDpcjmhO0GzYaMKPmPYSgCkxgdmOXwj2KrPgWYbCZTW9qxY4=
X-Gm-Gg: AZFdTZcV1vCZcwkKNgtJXUgYXii/K5JbIEAElZpAdDMZnKH6SA+4qvJLhTkGk943FSX
	kfS9ZM6Q7Ds4p8P2ZmF2IovmYPJSO2EbqfpmA756XdzVVCiCeDihv/onEbOOI7M429N9TjdS2KE
	pqByx4ustj2gyuAXrjWGDpln+S3uHt70ZB3lDWxYYJqkWIZUto2f5DiJN4lHNbqj02oQ5SKuIf5
	zp+7dsiNLZKqusvLZLtCpDa3w/NmXlMvxj8qqRm5RzQpT+qfqxE5yflYtvHgw7UnyklBX3Yop1C
	DEK9HTRffAIGJwpdHwDat7zhGOuRYLCTHRV2KuFFIdGOSS/hToRcAYQ/PosGK1WCB7so1NIMWyv
	mBIQ53o1IT+fVs0UXI9F8t8MyztflWZy18p+vxF/KgKdm36Hn1UTkAVvDfidQqq8GgNhErUAcdy
	fswxEbVrjGdWU/Of3Q/7R2lypJxuOStresIJPFcjX6MY3E/SVen7rfOHmJAFTGn/9E1v9DTZAXo
	RuNbAXiSiOv2eFQf6Nem1evu+qbgjqo37C4OXdAxgW2E5bsvmoIdZx5xb6Bqy6+KpZGL6jBmdzC
	UTXvHr1vH7tFaxQXFXAN7SuIdAZTqegpHslUhq9QbpnUv+TECzmIBHSUM0RR+6J64FEzm2z1gHb
	bNGFaVtgHhmic4iLXuLVex4n9gJkNbWGTNTdDPgOv
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr202244725e9.11.1798241496117;
        Fri, 25 Dec 2026 15:31:36 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:31:35 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/msm/dp: support non-aux-bus eDP panels and bridges
Date: Sat, 26 Dec 2026 00:31:25 +0100
Message-ID: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

Currently the MSM DP driver only puts a controller into eDP mode when an
aux-bus/panel child node is present in Device Tree, and still performs
an unconditional AUX DDC EDID read in the HPD path even when is_edp is
set.

On boards that connect a non-aux-bus eDP panel or an eDP-to-LVDS bridge
(such as nxp-ptn3460) to port@1, the controller is misconfigured as
external DisplayPort and overwrites the panel/bridge display_info in the
HPD path.

Patch 1 skips the HPD DDC EDID read and EDID-based sink request handling
for eDP outputs.
Patch 2 checks the downstream DT graph from port@1 during probe (walking
past transparent DRM_MODE_CONNECTOR_Unknown bridges such as the QMP
combo PHY drm_aux_bridge) so eDP panels and eDP-to-LVDS bridges without
an aux-bus node are properly detected as eDP.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (2):
  drm/msm/dp: skip DDC EDID read in HPD path for eDP
  drm/msm/dp: support eDP panels and bridges without aux-bus

 drivers/gpu/drm/msm/dp/dp_display.c | 159 +++++++++++++++++++++++-----
 1 file changed, 135 insertions(+), 24 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.50.1
