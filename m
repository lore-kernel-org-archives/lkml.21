Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079272;
	b=shjB3MUGrio8ZupqWWPVcMTZGHTsTgLFARf3WB82Iha+1exNM1unjzq7kXWUrKVbhAtS
	 JZ4dMa67UHqvxq7N/ixTelWU6ozLEEolLV9oaGy4Vg0ruzbAx1PydMjr5g3yPmfG5Hq+7
	 B07Jl+Amn4uzIDHO71eVo5cTtyGiasgHBrInIQvw/ayngLpOG37aS4o8GH/TGkrVt9SI2
	 WUCXoJp83oTwY6aEuj+bGgHqxn27OUKQ40LgXkmU2GCdsaTN+PJwScQOJh9LQ5/TBGPmR
	 erGtuezCIA6et7hx37417q3yMJmy0dujk/DF3vAiGKjdu0xYPdVuuU75U9WrLqFB8OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OBKjiltY3hZX/UTWqyWa8ejDqcDDijUjq30fIdA8FAc=;
	b=BMcmbGaLc+54zMWNZXvehtzoPsNnUlO28cxpD7o2vTz3JBcR6fHiDgvz3v2v8zFNOMFu
	 ffOaUkM1BaGZH/glLxic/fx5If5q+lYaoRY50kB8Y3z1fH/Uhq0IgHJR/oluF+u/nuuYB
	 rW4zbkt2IbbciihUA0vnWERsqPslNT2XJiZSoB/W8zJrXuxM/saM6xNLCSbUkek1sV7Rz
	 A53uNpiLbFEOa6OLa9IPAUu9b+0rxgAQrfISYJJpELVKxifgDG8v7P+z5DGNRDVnLSTuX
	 blkdPXyL2VpRESa1vQPoznWgRbajLHypKMvWolrkoOE+y8RRiEENLuyxXwHhzk46DaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KCoDaSkS;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B283606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B283606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KCoDaSkS
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so11965140eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079271; x=1796684071; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBKjiltY3hZX/UTWqyWa8ejDqcDDijUjq30fIdA8FAc=;
        b=KCoDaSkS+WCu+pskdr+H9aBeJPhAEHm28EWXaK1MoXQZfoYEyzGPY6IY+OBZ0fI83m
         0BlVtNJHvmjdCUeAKfjjvErhFSG9t/vSxEq4rgr/4+d7WWsJCrrn8WQXC9aeP2OMPK3m
         Iv2btfGQultU3VoA33dPJprj8goAVZz8dsD1IfNIJvK+i+WuaAIeJ+DpfTLqq7KvHBTV
         wQfXwt580UxihQNNdthIPSCRLPRjpsJBDO6H1AVW4o3D7tJMGJ4SKZHRr3yl2BzrcMSB
         +rRXQV4eoLYNDvm9c17tkzaqw+Ed3afb83qLLCAYALCZub5R06VYxyfcJa0CKwUP2Y51
         hUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079271; x=1796684071;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OBKjiltY3hZX/UTWqyWa8ejDqcDDijUjq30fIdA8FAc=;
        b=vnV2XaWROoqK5Qm4Y/RpJiVC+64aP006k6Wa6kD+LNFVS1DweVu30m5UV65Q37w+Lx
         pTuI6vGiC2P1xQWB6KlwzxFdi29LaIJoWozn2+hPl4dbAenUTUKsrCfV2PDv1LSOwDUO
         16XCSA92lWEINdP91Wf4ontzk5Kkr7MJSwDqpjY2FZsCpNSy0vA6mgEiRvK+090afpIg
         QnRCRY8VWr5aU120S37mpMb4eUAH44BPCM9x22yF6cJT3bavUIMj9HocjsaXQKUGWWSS
         YD0ggxLbnMMX0W7tM91LSw+q2MH7YPu11uY+P3ZjqBDEOcW775WeDTZRU4/O/AMlvQKO
         9MZw==
X-Forwarded-Encrypted: i=1; AL+hErGVvDj+s2ZaqjqzQ1W/kUCEVIfbW3VfQmC/fQBKHcdkQV+ORb2DicfV03HpqYsFETY2PY6FXHcB46rR7ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sKA1rqPiYyBBzennyw2NAy/sCng8+0a1hhLJoQrE5jFMk7MjF
	cHXqUaZgrVH/UiNIqO8Ds4N6Erf71WRh/vGHgFz1WHO/goRMK/qQ7IxDBlHcnEN8h28Biw69E3Z
	dIhwEZwOgAQ==
X-Received: from dlag28.prod.google.com ([2002:a05:701b:251c:b0:1b5:1a6c:af8e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3d14:b0:151:6e80:baa9
 with SMTP id a92af1059eb24-1b55687f17dmr48086561c88.12.1796079270938; Mon, 30
 Nov 2026 14:54:30 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:16 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-1-irogers@google.com>
Subject: [PATCH 00/10] phy: Set missing .owner = THIS_MODULE in phy_ops
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while a PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Ten modular drivers under drivers/phy/ omit
.owner = THIS_MODULE in their const struct phy_ops definitions, leaving
phy->ops->owner NULL.

Split per driver to simplify per-vendor review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All ten drivers were build-tested as
modules (-DMODULE) with LLVM=1.

Ian Rogers (10):
  phy: allwinner: phy-sun6i-mipi-dphy: Set .owner = THIS_MODULE
  phy: cadence: cdns-dphy-rx: Set .owner = THIS_MODULE
  phy: cadence: cdns-dphy: Set .owner = THIS_MODULE
  phy: eyeq5-eth: Set .owner = THIS_MODULE
  phy: google: usb: Set .owner = THIS_MODULE
  phy: qcom: ipq4019-usb: Set .owner = THIS_MODULE
  phy: renesas: r8a779f0-ether-serdes: Set .owner = THIS_MODULE
  phy: starfive: jh7110-dphy-rx: Set .owner = THIS_MODULE
  phy: sunplus: usb2: Set .owner = THIS_MODULE
  phy: tegra: mphy: Set .owner = THIS_MODULE

 drivers/phy/allwinner/phy-sun6i-mipi-dphy.c | 1 +
 drivers/phy/cadence/cdns-dphy-rx.c          | 1 +
 drivers/phy/cadence/cdns-dphy.c             | 1 +
 drivers/phy/phy-eyeq5-eth.c                 | 1 +
 drivers/phy/phy-google-usb.c                | 2 ++
 drivers/phy/qualcomm/phy-qcom-ipq4019-usb.c | 2 ++
 drivers/phy/renesas/r8a779f0-ether-serdes.c | 1 +
 drivers/phy/starfive/phy-jh7110-dphy-rx.c   | 1 +
 drivers/phy/sunplus/phy-sunplus-usb2.c      | 1 +
 drivers/phy/tegra/phy-tegra-mphy.c          | 2 ++
 10 files changed, 13 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

