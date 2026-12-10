Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908106;
	b=DgRbqxBNqDL8NcEYXoMVqvUHCnDRDzwRuBeF9UIGj116az/c5muWbqp6BxUP9JZxlUXP
	 ZfIsZkaVYQFY5pQU576bz/Hx0IRvD5lbCo0hG4lcW5VRbMzghMJlbPdfGI88p4zgEbn0C
	 g9a+UTeZZ0v35EpET9HvCgCJHvHYlHlFr5QceOiXFRpRNXYVlKJQ87TPKexU/b2ki0VTl
	 Z7+v5ssVRgghredbbZDlX20ynwINpS/Kvl+v72/8adD24/5R7e21zjgmXePCf0vU0QLCx
	 zXI7qBSeltm9Y+BUafWAhQKrcJFUBiqjgLObWpkK7nl9BZK6DH33b0uyJ23mbG9MP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
	b=ZoUOy01x40cqrb/qUG2exhKPN49RQtQ5Ro2BueLPc/ChOcAj102nyM2oeoquJgp8K5tw
	 w9jKL27zx2nzWoeC6LGtcDq16jk+xRy6FNQ6h1dpYs7wc1EAk7t/H5Z2HUidHfIMCNKBp
	 PwUiMd/RyzmH41aKi9d2nRLUzbAsXW+kTgOQkhesEVveBu3d1AxumGoE0Tl0kGLv00l0k
	 30ZT2y9SW9dkLdN46hq52MlrOrMxhqWbLDsp9MW9QlthyVi3HFYa3quHvIwHD3gTB4nYJ
	 irykQmhkFhnHymukRRo+E1kIT5lgjIueCVhaI+vAlJmBoM719OTJALSuzkdUUnyLFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqvfpY7h;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F26606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqvfpY7h
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so18326255e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908104; x=1797512904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=WqvfpY7hXjXUGcPuWzPMdUd1zZYRIpdMJwsHO9ArENpkBzUCoRrob0wG4ghUoDQOOn
         a/G2oTi2Tsqs/vutslPkcLnzSiFzSV141QV6R4W6mJwS5RqBDVyGYPHB0HcFqhqfU/f0
         L74lgGGLqQztgOvk8CQHaCPSXiZ8Tw7Ffk8yZKPHX6deqEVt10wAhBk36XNB8eV8F34r
         RRGT9A+SQVHWB89O+631WmEzyVR3HWyc1tDNOl8TSiRX/cF6kAkvQ5vaF18R46qqoAZf
         nyr8Lvp3FxMUui1iAf3twO0tDDj3M8W7zuB2WngrmqO/V1Xk5gc8ZlAgaTQ+bwIUtzcN
         ZCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908104; x=1797512904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=sqzD5eAuQ7Ci5DERfajTmDw5uV32ZDkA7NOXH8VN+KyqF8onbkstXEaFW6VrH81GNJ
         l1l1J9HwOcE3trVC90oxVd/91wN66lVegChxzvveq4BhVRkpx/cVTtKVf0L1n6jYThf3
         x0ob9aimY9BfAsj/Kqeceuee1rD9sZC/VhZ80lgPrz9lNOirpkEIdwl0rDLDzYotyK5H
         byHS5YOtJa/Prlm8Nb1gGWUsM7M0eKuoufX6RoT+o3R7ObOQk/nl/9/tecm8JsuMBWDY
         OAkMFuS5qG1Gu7Vs3m2TE08lm62BUx4mJ+Nrp0jbbm0FOQZSleWRr2P/MIeSj4aL1DyZ
         kVyg==
X-Forwarded-Encrypted: i=1; AL+hErG/OZkWpLEF8boLUIq6UR41LhyxWTzM4hwe75pXuJ6PjDgqzwHJ96X7KqsdB8xhV2HpZfmT3+Q/EEgAOf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5ay0cvc7Nw7j4jspwMc98TjkVyaejuLBX+orS5EHtv4X8QQO6
	cq8oF8+eZNOGpVT5up1ohgYQQsdrVQqOzKL6F14m9qNoScYmoLImMPJR
X-Gm-Gg: AZFdTZd2e4mGgLnV7PvNnD1nx723SH1YTO4ZQcyLLpuFjX6rosTtQ3wRV5zTfzqY+Ox
	zIVMGTd5rN6ehf0oRFTkFNTUYeBgGGF6wBDK1LVnJSFXAlwwYlTEo4NTKHFkdFt0wfwOSplvlgr
	5CHzj67e9wtRHq/aX7zsj5bxPgBEfezULt4KMAGe8jcFGgt5WHqxbIyySkdsR+WtfomXjXb+1GE
	sq0OmfB17DrpFifkxZ2xi5CiNKWltpDTwOGdXFx9xQBE5ugMMhoFHGUoq6o81qCnHyL2WvDU0XY
	xiMBDAMhFEnCAFQiCSZvl9Qsa8JnxlKrmsgHEd2j2CHTgPx73KOHDKF6gel0EM5RSxl8CLaifyn
	7s78OhXSgiKp9qMMjIUoaIJwJgUycTEvj0CROO6Wzek3u1r4JvWuLg8KQd0O6gg0ek+rpMWC65o
	QpqYMqEukhBgZQnyaT5VkzeN/bv6fmAu2KrIyBhhQHbEVOdtpXef49m59tjvgNcviJa6b7od49x
	RrhstIzS+a9x/iKqmuNTNTDXDLuTm1/tKevaeaWpDR3QaCC74LYQ6caxZwSVUWspT/xVju4zBhe
	ndrp2/X81jR2KSQEQP4/JAOhoqpYdAyaI6OchqeEXd2Y5eegMb4=
X-Received: by 2002:a05:600c:800e:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc0ed31000mr116421155e9.28.1796908104294;
        Thu, 10 Dec 2026 05:08:24 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:19 +0100
Message-ID: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds the Luckfox Pico Mini A, the Pico Mini B without the
SPI NAND. It boots from the microSD card.

It applies on top of v4 of the RV1106/RV1103 series from Weihong Guan
[1], which adds the SoC devicetree and the Pico Mini B. The binding
patch turns the Pico Mini B entry of that series into an enum of the
two boards.

Tested on v7.4-rc6 with that series, on a Pico Mini B with an erased SPI
NAND: the board boots from the microSD card with the root filesystem on
ext4, read and write. dt_binding_check and dtbs_check with W=1 are
clean.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

Angelo Compagnucci (2):
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
  ARM: dts: rockchip: Add Luckfox Pico Mini A

 .../devicetree/bindings/arm/rockchip.yaml     |  6 ++-
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

-- 
2.53.0

