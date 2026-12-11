Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996289;
	b=FFVCVPAq5b57Yuz1gZ+W3D2IsQUfUy4KcfwMa5F857SYWC84a58fWjbhvNelMRoNgN+9
	 fxUzV7nu9JmCPE2B0tnmzgO5yuuvhm+DtVxFx8EphVOlC8FKlZt0GQGfpYalVsx/eomox
	 a3WGFjB9f5Dc0hu+2PuYW5gDWvnOufLD//+Bn8ApYgNv0fE4koJAFHzO/hitWJA6h8NGq
	 ItSpoBUXWzzGGa62TkwLhzaeqrQFnx3pw+3af70eoS27cQsyIibMv/zX0auWNzsJto/p2
	 1tCeydPWi8aww0HiLm9OXbd/zGx23LIJ24pJLkphE9VHMk9oQJkSLy03MkLnOZBA+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
	b=o3PZ3su31sN0p0ZdHv175dQM/4AdaQgvd9kRunvUdm6RwYXdnI7FhXtaBpezieqZe6Py
	 rDz1RccBSp2iSoStuDZhEukJq7vq7gutdswwwt7+6otfkknvnebmVQls01RSGh0u63JIq
	 tKbAW+ZBDh7pCcEmnUtOZm6Z30xDUPQn1YqPIENc1AqYCb/5GMeH6WbfrCOJh0nlioUFL
	 QnKcWq73FATSlNUIYB03mMAPwLHNCyPMtOtBFIyw+8RWZ8TTWOgNktmBuKHGKHoJwhr6n
	 k3PlNyMbS6aTvEadhVAAaiqOZ+IZJwk/sxJZVN3yN4Iw4sCn1cyxuoM4km+6x2isrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNvoE89W;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81301606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81301606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNvoE89W
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdece95eca4so346472a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996288; x=1797601088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=sNvoE89WzZsunfWWqc2ZrPNS4ucMJpZ+N/bvaT1VIC474qf2poZ3kxANUCBd+y2v0y
         z8x4peDHHhFgcX5U+aT0kadRr0JFpj6ONG40vsFsuCKxjy2ht4YiRA2LUvl60LkLKFpV
         MwFMjm6c8fp3d8vyXvepJZDkOyaHVGo9miMsOME2OHAbMuuku+O7mvqMfqZENl9pws1+
         ez5Naq9vXkz5aGGXzctlm1GGf8NdtoHwQLJks45uoWLigMUq//JB2OX4kQoWAPMHX5Xx
         Ta0GvyuZ4+GKJ+urBsfMKnLOBFw2szPxPhar53lrGDJHPw33dQh+hW6z72mVoTyGD+ct
         Sf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996288; x=1797601088;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjxI2KCbdgrtz4vKUO6DnYTLw/+uxyKTCuE+CFNL9Bc=;
        b=TkuGuKl5GM4FtRLjir2xq4pkbVnubqCdj/zMTxou/e/dgBMhRFquMYOC1BhZ08Hjxk
         IQiQtnLHgHp30BXeiPUaSTVNs+LHBnWASJ0A93/daY3slHY3YSXdoRoReg6N0KrTmhvg
         V6qMvu5TFPAIyZpVFS6l/VmnpzOykUcWBQzJnV7+32VrJvM/0yRQCT3yAAPn9aSmlMwX
         SQ+7gJlV7xgGiDGw7oU4h2F94X0D2RHA1BJDE+rT8N42hsNeEFMbSlxIZpzFH07hRaQa
         Qm2EDrYxLBhv0jafILx+NWhp7MBkzSnee7tIJV6SJmyXDWmt5PsW8NHPcJx/MbE0+IOg
         tlKQ==
X-Forwarded-Encrypted: i=1; AL+hErEZzCTCqOaMTmSVJim8uCRbwMHbMVwYnxTJNYJEwi9gAVoQrylNc2YLDN5Tqf0qJFpuBIpnDW7JZ5ssB5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ohl8F49qazUUt+KEqZZ9mRuZUk+4t4DK7yaBc8aSGRvfbvINm
	k0aLNMeqetaWk3R+TU6q3X8b4WMvIVaX+c2qb5jHixLz6BOTj2/HtFUi
X-Gm-Gg: AZFdTZcxwnXsk3vFoGiuBAKFlwA9ZdNvEvuNp7KIgiZplizqcSh2kq7vCriKz4lJfor
	cwA7s0lOrhnxdHnw/pIateClbggMnMetIsY+iI273n5UU3P3/SoJWjs+vFMyKRuhAwmTaNqe9VN
	bPuVqqoxfthpQvQjNAVGiAZoYVveWqUFxtbEbAc6e/sEqYDkdTxanriZLRZAtx5cRCBrWL9VDAS
	RLGxUFzWl0aO6kzl9hflfUpzh9egVnNA+sxjeH9KQWRzVf/5sqWv0MqhbV7/dkU55G7JG7JpYt5
	jtVGNR90hqf4Ggt1GYgKxEc3AHPl9GtAEFu51IVlq/kctb2+cVzXTJM0mEJOj0GkZI51vgPTqSy
	WDaEwKGl8QOqljAI4KaGKMCVJ+jxAoWDcmcqh7RnEbjUFDCQ08NTBIvqLKdjh8Rrx55tZMFqPxs
	ixD+J+cns3t/gAcXSwVaMJTxH4aEVAqvhmSbBqV4MUwtzT0ktn8utDHmMBE4eSGJSW1kv/+DwrA
	ZMjQN/WVM+8EOSteeG3X3JMteLsejYkp0t0vt7vLNZXFwDkDlIAt6jx+GsNvjPHBVQYZo1GbS5L
	DXjG/sZ7iR5WxG0HSA0S9pRu/Bjlq76RxigtC9FL4G2TXL/968Rk6tKF89kpHepYgHwZ3uwQGlP
	fQ/eAsabysqFS49phvNkPYBNSFVMu
X-Received: by 2002:a05:6a21:328c:b0:3e2:7030:9080 with SMTP id adf61e73a8af0-41f31e89eb7mr2742867637.47.1796996287687;
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:07 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 0/3] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Fri, 11 Dec 2026 19:07:40 +0530
Message-ID: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

This series adds initial support for Google Tarkin Chromebook, which is
 an ASUS Chromebook (CM1405,CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

This series adds Skywalker platform dtsi and tarkin board dts, and ChromeOS hardware prober for its
second source trackpad.

Tested on an ASUS Chromebook CM1405

This series is based on next-20261210 and depends on the Genio
520/720-EVK series v4 [1] and its prerequisites.

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

Aryan Sinha (3):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
  platform/chrome: of_hw_prober: Support trackpad probing on Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 453 ++++++++++++++++++
 .../platform/chrome/chromeos_of_hw_prober.c   |   4 +
 5 files changed, 524 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi

-- 
2.46.0

