Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236202;
	b=HFGaga6kz/CRvYMHDajnk/rCJygwNlOXnFylS8ze712jpIXk54WyOg9TDB2SQ8e4wRKC
	 70up2SRTFeaLhczU2TFciRw25Vl1ip8ZuvSFppLyqti6hj+dv4yON9LsPziyBKvaijm/3
	 uoNLX5f7+b6euxRWsDBcB9Oq91TTRqwE1+F+uan3lyCuuvn7HEsZs8pzQSfOHdo+AMPK0
	 4NPubdchuOBi8TvJ5zAQzaJKBUnm511z2CZ7TMh+hWMoFfgz35Y5G2nYEA8M/YG8uNxOX
	 /sCwJHQiZbPThcf1B0j9PA5kJ+YzOf2WOxCQead39AqqF7d95NyCoKcVPV+NHxqpYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
	b=d8lHrtu9E8WLFccOAz4rL2/lcUqoRcRsKsCX3eYrnwvypwNsrArSR0m5Mh3rb0EgyA44
	 4RoV1TgZ109IivDRp2ZzHGkLX/r98Ok9XLRVFc5wiEjJfjCx14oezTOi4bb3FPUkTjLmG
	 APvVsZPWr/yC3D3lvNtwR5qrK2QPRvI1W2BYNOBtuG45YekPp7jAqDAEoCayQmnEdvsTH
	 +T3BdsSFTkpUM6G0l3ObfwQZG/UtTuPy6xRp+WaccgfSdqctHT5JVhGa4rgsSM9CCDxNb
	 NAiSSHQ94rvxtC1BuClOUpo3dXiasTtpjo4RZ/2XG9yfmxk8wevJVOhnSsNNDYC5kKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="c/b1dWM4";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91A7606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c/b1dWM4
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1579883b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1797236201; x=1797841001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
        b=c/b1dWM4+NA/oyDLr//zFo4iI5qcnt8glPsA9y5I0Z07Ano0UYs1hXh7vh+Wq6/vXa
         9R+H5RgNdIKx0l/WDjKHl/Q3me+23NEXf/tlqhp6HZBG+eXqSjvkNkIQ+7eww/aZizjj
         rX/p7tIMYaVLqenMwl8ulR6BrUsY4SiuDxmL4dJnDIaIrUJsza7FMp1CXfSODTzkkOBJ
         afRhGnlq/VphFmj3P0YQ8Pts6ShEd1LxLYf4o06lcTDv3uN2C1wJnAliuOjpses0ZYL2
         OuCNpVLaof32STIYOgq77zdEUY7hkOzjKCncN6RKtcL8+yKIut8pfimQC92JmTC3E/8I
         9FbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236201; x=1797841001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaVowuzfZBgVvzf4KglZ6nhYO8uPvq3Xo580qYcja2U=;
        b=EcxFrT0N054wzieB2806A7b43gWHrlzkhCrcECzWLS9sfIOSbqnjrKnkHi4hVEly99
         h9yPSJ0USORvqImZvtYopElLnRtILdCxo5U8Fga0vy7ZGMn2nQutWaAHAlY4D2vTVZDo
         6ux5gsDUpq78Qnv0emxVFE5UgGXLyM2KUWNZe/oFcMfUYl4JqTZTi31wnZnpfj5t0xGc
         qAuYsiWg2PGv/FilOiZ83ozvBbMI2AyG3QG1I7BVgWel8J7184DJKahP1KMwFvVbSC/8
         aksr6iZEmay65GiZdrOG8vElBmUTz0xkSRivLplJ13PJaq125L0beGNGVWcvLrJ09BOc
         EIew==
X-Forwarded-Encrypted: i=1; AL+hErEBLM9aZGSqSptXyI+rbHqCrDjf7y5UNt0021bho8lDLwjE16NrHOVIGhoZcTkaAmrAj/B2vCK7yxTnktI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH51tsoGJuhdYbBjgFMCmXfSL0FUiBiXyrp9AGOXZFuqq+iBBuk
	4qne5lRLLsfsiCjrB9YtaLAv6DQ9eokaIpAKyGd+NyMUu/0+/L9i4+7PPm/N2hUVzIg=
X-Gm-Gg: AZFdTZe17DwjlR1Ms7EHuL2Np5Rzys0bdBnnjVtzTAXCKBIKAkPFSDIYr7GAxVVaL5E
	HdaBleZOE3O+Z2koig1QgBx4xzD2qFwCTGzxRDdGvjeRU4FzKie1M0h/xoHRzRB7A7fSOXZFT+q
	Ybf5gBYSeNmD2CrGiiqvk4AwDSCT9Vr9/yB9LRtm3UpmSdAJhXmkoxb8O46bgHj0aJ9XAj6q8sH
	FGEQYjd9D4Ez2P1166iKGosCoaii/7LbHVBbPLp56jSGMmMot1AHhiETyDv0xgnkieL/YJGFhnF
	8DJe7iISM8XcQiXchdkse3Fmg4Nc4e1EkNGjxgD2Ou2m1sZWt4VWZKswyCJfZ9dBxKExA0HmjA9
	0WCSBu3L4p4vk0h52pcB/Bl+LYJPNEsw2sonULPYeFxLImPaLbuwgVTKaE/9IFaWnxKHEkGz9g9
	+tgg9wW+KjZnGVqzR0P/QgcqlKq/bs133SzYQhZuYgSq0haQTYXKmBSzPPTCK45P2nJV2hH+fqP
	gqQE3A805EoveFXhBVYxgjDmigD9glqCobf60YZgbyzocA23zqrprA+hGECVDLiXL3Fjau4k8q0
	WIJtCxzaBpAO9K2nuusfRrPi3vLOdjvrgIGNV16J9S/UAAsSNvuRFtLtQY4iswu+
X-Received: by 2002:a05:6a00:ba02:b0:8e0:bb65:66fc with SMTP id d2e1a72fcca58-8e981d21482mr4122933b3a.4.1797236201148;
        Mon, 14 Dec 2026 00:16:41 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d6dbsm2956478b3a.55.2026.12.14.00.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:16:40 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	jani.nikula@linux.intel.com,
	joonas.lahtinen@linux.intel.com,
	rodrigo.vivi@intel.com,
	tursulin@ursulin.net,
	airlied@gmail.com,
	simona@ffwll.ch,
	cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Subject: [PATCH v4 0/2] drm: prefer the highest vrefresh native mode for adaptive sync panels
Date: Mon, 14 Dec 2026 16:16:29 +0800
Message-Id: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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

Some eDP panels expose several fixed modes of the same resolution with
different refresh rates while the EDID preferred timing is not the
highest refresh rate one. Anchoring the pipe on the low refresh rate
clock family turns every refresh rate switch into a full modeset with a
visible flicker, also after resume.

Patch 1 adds an EDID quirk that promotes the highest refresh rate mode
of the preferred mode's resolution to be the preferred mode. Patch 2
anchors the VRR pipe of quirked panels on the highest refresh rate
fixed mode, so seamless switches stay on the same pixel clock family.

Changes in v4:
- Update the quirk panel IDs to the production panels (CSOT
  MNE007DX1-3, CSOT MNE007QB5-2, TMA TM140ADXY03), and adjust the
  MNE007QB5-2 entry comment: its EDID preferred timing is already the
  highest refresh rate one, the entry only drives the i915 anchor.
- Fix an unused variable warning in intel_panel_fixed_mode_vrr_highest().

cengjianeng (2):
  drm/edid: prefer the highest vrefresh native mode for adaptive sync
    panels
  drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

 drivers/gpu/drm/drm_edid.c                 | 166 +++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_panel.c | 151 ++++++++++++++++++-
 include/drm/drm_edid.h                     |   8 +
 3 files changed, 322 insertions(+), 3 deletions(-)

-- 
2.34.1

