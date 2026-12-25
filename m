Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241116;
	b=4Z9O763CCMB8QN2Msvvl7XVaiqaKLgz6pV4taGj0LlnohY/kdr+mZdQlXDvRDBGy2rmp
	 k/R4eg60PWh0VoqW2d2zyEL+qsLYuZXkGbVNf10ad0XA2pUXD0ILLLYprDXAvmxfbIl4J
	 olL33jlXuYd8TJY6YTjreZfQ9dWw8LdSxbMOqUoUbQ64cySxbpnWnHuHWcgrTODDY3Nem
	 ZIZg+Cv+QkeQS0HLuVEqbnLCTmI1198urklvJ7096MGuizttUw2hsZIZC6rCCA8nEpdGE
	 luVRdn7hEUMyF3NvnvRVMUgbCMF2uOo0aywVwuhAufwrKLxLLb16cFX5/CIpeM24HxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
	b=MaMyjVu28HCZAtLeSqn2j5rWdXK8Ohj09EEkEkj7/r+9FaobGh3viYcUeh5r/mPMxHvG
	 bfEC8G2u4ToW4LH237CQsn2iraXwZm/BkBduMVBtGx7SEbXl6GiDKefWXfEMBwL119DhI
	 aD7ZuoiV0uhqPWB8AB66wfvjwmX8dBnkmSdzE/X8lc5iBt4C7fjsvthkTErn25O++cBtv
	 2OJP4VpgH0MiN0OB2ts0SW97YMTCe6aC/kc67NXiQ3qcosZum8EIcibi5ARW2h+LOvl/y
	 7W8N+2MuEXYjv8PSi5xWjJmJIlxhF93VVeHH3x3fQRkEEg5O43EpofdYVXuzp8cnOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaIqS4gH;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175EA606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175EA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaIqS4gH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1507310a7so864940f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241114; x=1798845914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
        b=kaIqS4gHq+Wiu2ET1wFRBTOuYLUbZxn2Bdq5s7tYjTrJ8JbtgKZiEa2gTF4ZeBLJRI
         bTrRpNqaIDTwuvVEftJiKw2EYQpaZpKfue/ULlVoA/YBsNbwazSNqopdfIJCX/VXkDMm
         fDkx4GeYt9f2PFmi2DuevZ6y1aPeMfTL6z7pWg4x4ow2t+ekKEzPjEGb0Q/T9oLLwkKC
         0A4SGWQAcpujmwc3p2d996AqVGi2o1iFbwZZO1qcvD63e5/Hir8aj5oZWkp+YHfQVKIT
         uAS5cziBjMdeB+W4pvDtpjxxwgu6XHdNk9sVB5Gkk8X8eEHgBC8RWEdR+3osvuh2i36S
         7diA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241114; x=1798845914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqFivbN1jEJbw9mJINMWlncQAgLpb76sEcwT0PW3t3Y=;
        b=yKRqfepIq+w5EKRqcPPDKxJ53eQejliOpP3vE7dm211rSpB3/CNFF6h7RBmD4tji8M
         xr1/3qr8cEXMHN/keTj2F2pZZJZmzAXOiS89vdeHEt8a7jLpUfJ3gtwZao9py5B1Wsbc
         WRTLQ/SutwrkFFQE4nLthjk/0FOaWqw1K/ZMbEzdjVdL1VE3KYlBOJtmZR9NDSjETNR2
         J1YDkjx4kXAxF5FMdW3BXdYDO9uhMwwFcUdodMKRmbPr1qW/QsSprlrS1O0r4yZWZ6gh
         /AJRTS2yaGP3IOFQIkL3lyIzlh4m/dBDmsBQEVpqWMbF9fPoMMW7HCFxEVHEruGKyfjw
         UWPg==
X-Forwarded-Encrypted: i=1; AL+hErF1x9i55pmnheEvNWwaO2wIuLkCnWhUOCWRNh1Jb18nwqT229P5HaKWUnAS+7C3HVjkWV/85EdFH8saWPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeu+mJqDwhZo57x+cQrZ6rH8VaHudA9wyWPgbTXY+IAFqp+SZj
	fToqIZZtDDiP7Rep9S4SeROUlDQ7e/MLFG+zO+YGqY89M3R0Bt5bM/J98VlN
X-Gm-Gg: AZFdTZfOLIJb/niRhuom33WlI+oMH/y3LWbJUV7TUcyZKbIEg28ZHKE/VcADjlt63OE
	Pw0qDs7ToUJYbk+PuKSAuN02K7ycMdz6yhtAOOG5cPw0a/qXm9551svUbuNXv0vIC3AitT8+DMb
	zIhW+YyUroUXNfbjOqW81fvWFAGb7sIEabvf3/9myoKKnA38UT9HSUjAzpe0MutUsF4ARWCTw71
	XN9lNOvWXg4HlwW6kuJuKsZVAXaHEiNNXreEsTg+yGekZnKHbl8ntridJEBSowAKbQKNsC9+/JD
	nI/e7s5t7ESck9AFC1oWdJFwkODYjy3zJPdzEGa8YrJNMB3rCB2/EM8H1ja71PQfQwFXaDwnZkv
	WKHKqKi1kVRNj/PoCDEGcoDyf57ReO+JrDPmmASkC+P3QYpMv6bsfkG5gZbJ8Fmyu80U2Tg3Amx
	HEzj546mmmbtpp1/QJ5a3dXjn72RyYP11b3IQFS5gVvBaKIfkhv/vnu83RoW03FPzXethKI48eV
	I5XLvKqqChAkasPdcJE6WuB83z+T9zLyUqgLa73AqWiH0GbLaw5mSQ1jiNiXwxM6sp5stibv/gx
	L8t9qyVjLVTNFHMgzgB9pz20X5BIeG4lMbD/i5wgg3rqd1Fg6F7aC177HCZuweDj4Lgf4rjMfjW
	MvnXWD5f6f+4D79UoNw==
X-Received: by 2002:a05:6000:98b:b0:4f1:4496:b25d with SMTP id ffacd0b85a97d-4f14496b334mr15075242f8f.2.1798241114449;
        Fri, 25 Dec 2026 15:25:14 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:14 -0800 (PST)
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
Subject: [PATCH v4 2/5] drm/msm/dp: reset cached link_info before reading DPCD capabilities
Date: Sat, 26 Dec 2026 00:24:42 +0100
Message-ID: <20261225232445.23102-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
rates table") guarded the drm_dp_max_link_rate() fallback in
msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
SUPPORTED_LINK_RATES entries take precedence when present.

However, link_info is not cleared across hotplug cycles. Once a monitor
has been connected and link_info->rate is non-zero, unplugging it and
connecting a different DisplayPort sink skips the fallback and reuses
stale rate, use_rate_set, and capability flags from the previous sink.

Zero out link_info before parsing DPCD capabilities.

Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index bc7bad5ca3b1..fb494efa7c7f 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
 	link_info = &msm_dp_panel->link_info;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
-- 
2.50.1

