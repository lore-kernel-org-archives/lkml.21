Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.54.195.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658159;
	b=2cjhygti/4ghyPUTsYKoCe4+qtGTwN+EPvkyJeXDdanXWLKRrhakD2ghju/hea3rNIMa
	 co1veZ1CbGOflZX1Olxz6G5284zds3BIzix7UujLWgnwE9/f7/XotgNMnlcm3HqebyQko
	 Xgck3tXyx43lJzIqY8upFzAB+voWh4F3SbO9YF3xD/eprSZekZI6buaCuqhIBc5rtUum+
	 XnaOmCrF8JtLrHQvxH1DHyEC4h5/kFScQ+GEhOQJ1MYkXc3sCtW6m4qRggROihDcU6oVf
	 bEFKPUZPFU0kyNB0duFt7vQOUsLYYjc/FNPcq0F+N7JopqKcUvkR1uBjAZFgrLFxDcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658159;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=2VuhmBHOo2E6zjQ8Y2oPe0lDcZuPcEZRZMvJJiq4Y9E=;
	b=VeVsWsI4yhX/ynQ6ivl2+rFlfDAdKhdb2gj1evXj23mXxwxi6ZDvcykEt/G+W0aNp44B
	 37sNO6Rd2QNthbunp1O/UJJZ7fFetXJJla5sh5bZeyZ3AQ8JwJhTdLIoU97+e+UwcEJps
	 y0IFdbzOUzNLAnq2QSEtG65iaqG3Jh3begB8el256LA9NQN20+whfvmcV67uIf/b87IL0
	 zQI/DuM28jct8AfhYDTeJuIHRv7FHj0OTOJ4AzcDXe+SqKd2gJqkwTIDA6U3/iWmaipQm
	 M7AMyPHYix+SqSHjP8yCrxjZ1wKiuySaFLs/LU3sJahn8UuWAcLJiuzTFMUhUc7l3eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fintech.ru;
	spf=pass smtp.mailfrom=fintech.ru;
	arc=none smtp.remote-ip=195.54.195.159
Received: from exchange.fintech.ru (exchange.fintech.ru [195.54.195.159])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FEB606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fintech.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fintech.ru
Received: from Ex16-01.fintech.ru (10.0.10.18) by exchange.fintech.ru
 (195.54.195.169) with Microsoft SMTP Server (TLS) id 14.3.498.0; Mon, 7 Dec
 2026 18:42:30 +0300
Received: from localhost (10.0.253.153) by Ex16-01.fintech.ru (10.0.10.18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2242.4; Mon, 7 Dec 2026
 18:42:29 +0300
From: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
To: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
	<neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
CC: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
	<jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
	<luca.ceresoli@bootlin.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Damon Ding <damon.ding@rock-chips.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Sandy Huang
	<hjc@rock-chips.com>, =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>, Alexandre Marquet <tb@a-marquet.fr>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, <linux-rockchip@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <dri-devel@lists.freedesktop.org>,
	<linux-kernel@vger.kernel.org>, <lvc-project@linuxtesting.org>
Subject: [PATCH v3 0/4] drm: analogix_dp: Handle runtime resume failures
Date: Mon, 7 Dec 2026 18:42:20 +0300
Message-ID: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: Ex16-02.fintech.ru (10.0.10.19) To Ex16-01.fintech.ru
 (10.0.10.18)

This series addresses the unchecked return from phy_power_on() in
analogix_dp_resume(). The driver currently continues controller
initialization and reports a successful resume even if PHY power-on
fails. Patch 4 checks platform power-on and PHY setup errors and returns
them after unwinding the resources acquired by the resume attempt.

Propagating these errors safely requires two preparatory fixes. The
bridge setup and AUX paths currently ignore runtime-resume failures and
may still access hardware after a failed resume. Patch 1 checks resume
in those paths and avoids retaining a PM usage reference when it fails.

On Rockchip, the platform power_on() callback leaves pclk enabled if
setting eDP mode fails. Patch 2 fixes this partial rollback, allowing
patch 4 to return a platform power-on error without invoking power_off()
after an unsuccessful power_on().

At Damon Ding's suggestion [11], patch 3 changes the platform power_off()
callback to return void. The core ignores its return value, and the
Rockchip implementation always returns zero. Its existing error logging
and clock cleanup are preserved.

Patch 4 depends on patches 1 through 3. Patches 3 and 4 also depend on
the Exynos pipe-clock conversion posted by Alexandre Marquet [1]
(used in the development of this series, now v2 in [10]), or Marek
Szyprowski's alternative [2]. Both move the pipe clock to encoder
enable/disable and remove the platform power callbacks. Neither Exynos
patch is included in this four-patch series; only one of the two
alternatives is required.

Important note on related work: patch 1 overlaps with the analog-init
cleanups [3][4] and may require include-block adjustments when combined
with [5][6]. The bridge-detect PM fix [7] is complementary to this
series. Also, patch 4 builds on Pengpeng Hou's earlier proposal [8] and
addresses the platform power-on and unbalanced-clock-cleanup concern
raised in its review [9].

AI assistance: Codex was used to analyse the error paths, help draft the
changes and commit messages, and prepare this cover letter.

[1] https://lore.kernel.org/all/20261027-drm-misc-next-manta-auxbus-v1-2-3a45c3cf531d@a-marquet.fr/
[2] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/
[3] https://lore.kernel.org/all/20261120083302.3719465-1-m.szyprowski@samsung.com/
[4] https://lore.kernel.org/all/20261111094845.1673-1-laixiangwu@cmss.chinamobile.com/
[5] https://lore.kernel.org/all/20261113082305.541652-1-damon.ding@rock-chips.com/
[6] https://lore.kernel.org/all/20261111164243.77775-2-blum@kernel.org/
[7] https://lore.kernel.org/all/20261119103742.1161858-1-m.szyprowski@samsung.com/
[8] https://lore.kernel.org/all/20260828091334.5793-1-pengpeng@iscas.ac.cn/
[9] https://lore.kernel.org/all/20260828092624.9054B1F000E9@smtp.kernel.org/
[10] https://lore.kernel.org/all/20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr/
[11] https://lore.kernel.org/all/ef8e2289-4118-4437-9822-d5d141021cc9@rock-chips.com/

v1 -> v2: Use a better Fixes: tag in patch 3. Also, use goto-based error
pathing instead in patch 2 to avoid repeating calls.

v2 -> v3: Add patch 3 to make the platform power_off() callback return
void, as requested by Damon Ding. Renumber the previous patch 3 as
patch 4 and update the dependency descriptions and references to
Marquet's Exynos conversion. No code changes to the existing patches.

Nikita Zhandarovich (4):
  drm/bridge: analogix_dp: Check runtime resume before accessing
    hardware
  drm/rockchip: analogix_dp: Disable pclk if setting eDP mode fails
  drm/bridge: analogix_dp: Make the platform power_off callback return
    void
  drm/bridge: analogix_dp: Propagate errors from runtime resume

 .../drm/bridge/analogix/analogix_dp_core.c    | 36 +++++++++++++++----
 .../gpu/drm/rockchip/analogix_dp-rockchip.c   | 15 ++++----
 include/drm/bridge/analogix_dp.h              |  2 +-
 3 files changed, 39 insertions(+), 14 deletions(-)

-- 
2.43.0

