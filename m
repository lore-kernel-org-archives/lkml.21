Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544649;
	b=slh9duJ9mYcPOdEv2EwxNxe1cGZdF6xZoRkUUZcfWcqqaQPBNCm5bYSmt0gGu1HtPKR2
	 wd4DfFRGxN2IuyETsHpdIT0fARhzSOKdyg9HfcIspKxm3t/3C6hXW0UpoYYezAtxoyZuy
	 zkDcSN8WrFK8H4RicWzYlygOji3fVV193SGXI1Wegjpf4FENB+IIGdvChVsdL+6DS5RLH
	 Yr/pOGJIcgGNj0fKAwX4VRSVOYRBqt90tYkjtaF7Du7TS2bnm5/k0SETmxFHk6XmhdhI4
	 X6ww4P+dpPsMt5jnVhuWKZF4AuGrFsIjQbgXBR47wZVB7iIc57SXvKXERU0C1D8yY6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
	b=wyIUFZKI/TQLeb63fnq3eMbxw3tQQ5W1l7z5DfNy0J8/7QDO1aAFBz0M/3OCoVb27ino
	 FGGHFp87p0EYoxidaBlEulYPFS3t22N/4t7E85NkUN+gcJ3hAlnC3loV34gDvzFFJ2eR4
	 Qf5ZQIPyLhZDUiKSVOsi3+ByQsXYJwq/7S+JVqa04AIuehvO+kDxYiKUn7nDeG3WKN2IG
	 sSRBCxUtHhvgqy4JSXG9hhOIQ3se8AfXqlMSYMuh288fFhHuM+XAEXN+jA3xUQ5Lcpg19
	 1CEXYsp/T9V/9vpMljB9R2IR2tN8wjgdceZVYORSmVYEY3vWYkZnn640QzmKxL6bnig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eXSEmFKZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969EF606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969EF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eXSEmFKZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so44867175e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544647; x=1799149447; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=eXSEmFKZHtoTa6LsNofOno8V0NKGF1HjeI8hxw31HDYtpUjdreX4D9e55dPEo79001
         zciWlZtHBsypuGXrTyv3dFCE6c5YTyVq2kwHaqZAaZ7FxrHZNzm0xMlCgx8vrktiCmYV
         Wddzno0PviPigtfneZwt4mja+Hj0sW4BO0BhKESqAYv0Bhqj/lLaZVFwg+uCw/jRn2+j
         QMGDQ0t5jXY4v2Xfzf0ON8UoD8nxvaFeky/ZtDqE87Bz9lV5YahjIcHc58JI9T/UmxVQ
         5okPC5hjDrpDep1ck+WOCZmUWh3AgCWfgvFyc239q5006uwlB+Vn1Xq2ldaEU1vg7xsK
         SZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544647; x=1799149447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=NztNJteyAhpf9UCiJnNcRRdc0EOae4AyE+c1ZCcuSaE0P2pV80Cx/NQkjWIwc3Hx0k
         B/aLhV4lXUxJXyITIIqSTnlFKXgebeew4V+uU1LIInqCE28Mm9N/qsmccuYwDTXjFHcu
         FWONhXak2dZOVGhR7TLyleID3eugRENSpdgyuMx1YcPAey40A4FO1ap8Ns2mQqY+gTyF
         rGim2IKH9Z/+F9EHE6lWR4BuDP7gMeYMzGe0uf3gs4Rm0issPp/RlYfQeGhWf947SNJx
         6dZzKTAWKJZz6KuwzHe6QOG8kQgGSzsFJ64y0+rUKuL3+RZART8KpL4VJgMp5izXApy8
         klbg==
X-Forwarded-Encrypted: i=1; AL+hErEBIN/srK0xmHe8B4lr6XR6ERKacrrxI5TIY4RrH8CAke22giKgZORjCU8QH+nE0dIbdqNsIcnAf1z/Qz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+QuKC0Th1sROFob8TCDMjRuzTklwnc2Gcf+8s7d/QE6Q3AfP6
	VdkzDqUl3wjeLzJQ8EcwGHdV8iMMnD3cRdEOkf0nahcxPrBJttFyPZlcb1i9lovUV38=
X-Gm-Gg: AZFdTZcPa5gh99xy2t/YYoVr9dEb558yCIXKisRDIPBWXPvJIiiI77IPjJRvt086Iba
	CK265/NXa3g69j6clB/ZESYUbnOk2dfnLSOrO3YHPCQfJJkQxQcFeeCnI9j+mE286xnOlmY8R3A
	xFqsvQRu9OPzDwDosQhCADxYduEZX249s4VzmfPGB3I9IRuJNjJi8H97L/58rtig9YE21FrB62n
	KY/sItHSUHs8z1antmpGZgZzbBFzSStqLa8l05pw3HZfgEU7tJ71UBS0IR0TlWro2mIr6QsHSbN
	KWqkRdOkPYwreJInruPGuqahsvUChht0bDNsg7tUPDT2gZv8SO86VOk+xWKbolBdZzp210wMUYG
	mca797oZi0e7s8akCo3Uw2jeiwN9sp2ElyXwBX23TvbBNbNLmwpetpLop3eSqCiQgTj3zFDkEfk
	5OZ8F6Odc7sMFixuz3zIrQZBzARcpu1ZcMcKDCCEsLS67qMA0bq9gusML0x1IxBRimLU5Az+E2b
	vwP6tiaUN+5joi2dC0mqSF+eXG34mdMJ6qBmzV+C8t4KtIvb+VNhVemxNIux3mE6TSYyXNOydDO
	highUMMokT6iuai1qco7E/WorVZC7h5hruhWLbsz5uTNJ4rCamKp2d4m/y8SN7BwL4GpgNTqapy
	WaXGDE3NhioEc//51Z9H+QdkDMjnscFmSwGg69K6Df7hwnuFOACsl6seiGhLm58S8pKvDqCIW/m
	DgfyQ=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr267959885e9.22.1798544646899;
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] Add Amlogic S7 audio clock controller
Date: Tue, 29 Dec 2026 12:44:03 +0100
Message-Id: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4avIrB0wEWLxKsWFJn/r1KIloyKId
 zfV5bd4bydFFCjV2U4Rq6hMY4LJM/J9O77BEpLJFtYZaxxrxe0SZGL/Hdh1D4cAW/gSlJJfxEu
 2a/dsbuvSfeDn/4OO4wTvrD6+cAAAAA==
X-Change-ID: 20261216-s7-audio-clk-6b86ede20c3e
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

This series adds the audio clock controller of the Amlogic S7 SoC
family (S905Y5, S805X3).

It derives from the S4 one, without the clocks of the blocks S7 lacks
(PDM, eARC RX and a few others) and without the audio top clock
selection: its gates run from the bus clock, as on AXG and G12A.

---
Carlo Caione (2):
      dt-bindings: clock: meson: Add S7 audio clock controller
      clk: amlogic: axg-audio: Add S7 support

 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |   3 +
 drivers/clk/meson/axg-audio.c                      | 134 +++++++++++++++++++++
 2 files changed, 137 insertions(+)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261216-s7-audio-clk-6b86ede20c3e

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

