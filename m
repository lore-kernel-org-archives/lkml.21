Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628317;
	b=qBQhIfSsX7aupv8tZBHaJp8BKMsg24uCZne98aNh50Q54vDtidyXRN1Xi6/bIxE9HlrD
	 9vJlIVNwb6lbhIXG8aQH660iz6HK76qkeD3JzZPSPSf5qqO9k+/hPQQy4LIv4no05qz07
	 YN13JjxLmTUJUgwCFw+7nS8EZlT5PMQsUmHWR+G7HFmv5P/YXL9mZ9AQ2erwznyWfi2po
	 oLKgKZqpfDp9rv0eLYGlJoGosnQLOb9wUEY2sU6yoRKMvEiGPAD2Ac/qOMrjzcGxZK3hG
	 P7pdagYVMDEM3gVB/KPBzY7YAqLW698ucZbH4ze1g5VCOtKy31Zy9uzh3oP14u7tqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
	b=U6xbXZBz5AqMUJ8DR6nmmaogeAVZpZvrWp5DUczOPWzVJv0iaKoMHtTXa6c+ZD+TWI02
	 tAIVH4wq0oLh/TYlgumjHCIvAjdScp9hudjevuTkVT5u5tWJjCxQ5z4AFSSv/UVHvtRdL
	 sy3J1tVQc+6B+cZcr2T4aMMO1iwSFG8IOnJfg0YbzLAO3++SZJDRxlTszKus6B+bQtEOx
	 eXWIymJbACZG+F0LBw999veyqxmBWsstNiTu+DFsYWoH7hJq8vz/1DmSexMQ5F7Zhad6E
	 xh+pcsjrUX1x2FKJX0/FixqBgb6jDZwQbDXnE5WiQDx805ILE7QxXOxp3esMtreWOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BEW9/yTu";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C81B606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C81B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEW9/yTu
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso46691855e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628315; x=1799233115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=BEW9/yTu9944Hom/a8YyoRnme2yEOReIAGAGzTKzUYPps04xHRsUtgg/OyeMKBy/q8
         7Ay/nU2B55872FACxK3EDJqi4J+yNPrckpqMWOUo7WF7TyxHDVya1n+J0TESGxXPV1vT
         /E+7z2++WoANdkl1nZgb/RmJzs1Zq/7vU4uL0OMTYsnG/XE/9/PJlRkwPjlBrk0bPsGy
         ngpxzGU+UGffs8g/I35yY58hci/6LuYtTCAn80HlGJ/cpdn63rlyMVlRgDUlRjkqfaSQ
         s11vm7i/k9LS6OeGJCs1BvMdaYJb5m/IRRRt4XSTIlyT5wLGtPHD/MIuwYUWtW0o+dXM
         5oGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628315; x=1799233115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=FDiBLaykyVktcIQXozTcpH3K8KLdtyYpJddf4HFgLwIxJYMjxsgnulDCueAyenK8R4
         q6QDKiRf9Gc3p6ol524GxuyHtZGmpVStZdixX9DbsMCrGcxRypHz5m4ZZ04Epz1PYpRi
         jEwQEeeHinRVC4a4f7pU591N0BA18YfQETQDVsR2ZzEWX81pIglLyWKhj25B9VrB9Ha3
         f7Yt6s+XPHriCackHQrVNMQPtoGNsE3UdfQPN9/VElwQ/cT6vrjz7tclcWvxoTxW7TBA
         JFzcJxUfyTFqevz9rW1v62/+79VsoMwmSoYy385TUmfNc6WiKKsKgr6xqLguH6pvp5rU
         pZbg==
X-Forwarded-Encrypted: i=1; AL+hErGdAWK5fThWxJYdBOXv4w1HagWY0qtpjMR+l2WCaAwzo/i+KU53D2gHg/+OnmamwPOFqrKvbJFTdYdGw+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgMWUnUa+uPKVXZdy/7QbRXQuEEPlPLTk9wyyjlA39okPLb5WF
	xkvkhO+msPrJphPxYypoCInnWstVsqmpzWEXLGWKz1pVnptt1/uJeQ53
X-Gm-Gg: AZFdTZfY9yl+n/z2/9rL1t6vz7wInv2GqIbiGExj7kJt5tRVJ0NzhITEDWPMmr9gHPn
	cV9HofAhNb+gxelpsT2Ns1nrfC1ION7py0cdT3YKnxDmrVUF3AIU9Xkc7if52LJPH5EZDESmn8M
	yX+Yqge6mCVke/aJ9y44IOrbCidolJ/KDUuzalJ7XPdTVOeeDkkY4hfk8ySYLPNU1NLgVX4lnGd
	38LpJpFlUq9e1/nnwuD7mcj+9i9tY9ODeX4eyfUTgjlqxLsHzXtvPWnFq0i1PZu5lQBmF5lmu5S
	3pNLwDg44M2iLUp+LzNQ7UzRS8ptLxJAmWdeyNK9DVVAE9jt2CdzTcWMT5P1YBg6SSRrSt9bSxD
	u2FYzfgF+PssR3G9FxrhI5IrvLvYsHq7Tk0nvBU5Bkn9xS3PKXqlq7fsYOlj27u/0PCd7RL04b3
	Vrv6Z+x/UcnasEwYr8aebYri+K6JDUGsrKljKGOI/f/AIAf3ihn3p/ue/y70dhs3kEaUE0UETNE
	cFVOEa42ugGTAPKufDDeZDK0OdL2VkBusvpt8bkfFXY9Phv3/jGOOikd8QRBz8iRjrblRLX7OoN
	1zZRfLjQQnQFRXRfFob2HgK+6gPgScqgYH6B2onWau+cqYdu0yKsz2y6VqjsJ0ItzYs=
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr388917185e9.21.1798628314533;
        Wed, 30 Dec 2026 02:58:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm853258175e9.12.2026.12.30.02.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:58:33 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v2] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Wed, 30 Dec 2026 11:58:29 +0100
Message-ID: <20261230105829.318644-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229194249.270488-1-jnieto.alaber@gmail.com>
References: <20261229194249.270488-1-jnieto.alaber@gmail.com>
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

The Khadas VIM3 wires the Realtek RTL8211F Ethernet PHY interrupt to
GPIOZ_14.  Mark the PHY as a wakeup source so the PHY driver registers
that interrupt as a wake IRQ and the board can wake from suspend-to-idle
on a Wake-on-LAN magic packet.

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
Changes in v2:
- Drop the inaccurate comparison with other Amlogic boards: they set
  wakeup-source on their RTC, not on the Ethernet PHY.

 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3

