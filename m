Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914729;
	b=mf2FTw/B23M9Br0L4N5XaLwBYC1kAHNBnvBbJyMlkMV92W0mH10kRndipQriIBb6mLO1
	 J/4ctUmPhO1V9liSYQft0ANY2kZl3dA7RkEquZK752EwwWndN/DMUMehh+qhl4fu60FL+
	 +J7C9UfHGV5b7pZjRUIXTFa+doo5/sFnflITtDIAyuGKwUHMLpSpHvAZo7toJ7mrQPqAf
	 aWDEC+D0VNDzrZJxS10poxd3LiHG8AcFcCighs4ycwPjCQG4tYxo/F3bybvoSXmU+dOuT
	 6+K8NOKXUUrU1MnoAi9G3PPzSUF4ZQXnk31w3Wypnvx/fLe0AQBzSf106jODGP/AdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
	b=l57ik7gahm6CMTaF6PiH7nsHbOorOKENS3jPllsT4guAv2N+Hax0+IBjNcgF1t6LsXSB
	 uH8V0MticBwbhsHXQG8ZWTWar4NX8baRXyVpNOEkZU9/ttLOm3Ekkss2K59R8P/g4uML9
	 HLU/yIU9PRwHPrQLV18+mzu4VKuGCeaEsrqDtRV3gioN7PMztlnM34vC2/yMnA/WURWUO
	 oYFugbMf+gW06HubUsRbrbAZncVigXloWabJ6ogQ6YwQMRPHomYKmu3jVInWREQxtbB9C
	 BHO8+9/r6bPOL9mBisT5j68BCwVjzNlcssa7i5DNzTPoSoDCjx63WFbzHWJVPTFKIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W08ZLFOg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9799C606A689
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9799C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W08ZLFOg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so1574324f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914727; x=1797519527; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=W08ZLFOg1vqU7aHq/41utTB6O97GRFeXwpJ/nKcM5+BZ9D3pp+L1yJLZ4EwNTr7Xtz
         TzNMI+orU7EdnFYDc5Q9hY6Q7zYyZL1HAHQbOnQpv9JoNqsFPkdF05kExQexhXPy3/Yw
         HDBmRt0+LUCOxOdydNPelLn0g3f3F0hYIYY39pQpEqV6XXnjZi1ygQQd1IcT8KDPjm3O
         sBrUDHY+lRzCFw/BAemc4dRbqPXl+JyOVHsZaPUT4slrZ5eVuft3NCKBzRIGaDQRj74y
         3a7xDt35+FEIjoCzfsvsKnvvGL+5PAm0vV2jT6eCM1/F+Pc9R9uLf/x/qBFW6GkpWpjN
         Lfww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914727; x=1797519527;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=wIaDGJEmYIA7kCV5lcpkMKWK4xNyRa+oYx8DnZThyzASs6dejoCo7iqd/y6wbIIdHJ
         Q06Wkbni4odfgPG9WB/X0hCJyRdeK8WN+YeT+aDxawHd9+VTMcgt/tHVUKURIQbykPh7
         +LJu/4v/fBdgq6C4zs419gkC8RC3P6pU19DTHzT1RU4xUX/mjnceL8ImwVQR7Ho2ayAN
         BwVKRCt+Zm692F+UQgGuQa6xQeoOk8uazACy4lztRVln9N/IfqPU88XD12mx333HuXRm
         ym8w+srd7dvYuRiO4iBu7VjiNrb/Cz5ZqLic+pfbaaofMox06BQwESf7kkVp5l3+vWK2
         j06A==
X-Forwarded-Encrypted: i=1; AL+hErFqrivqWbn4uWpH/inveDpsLoRmv67eaELr7k4gatAscauOZZKUkTzBVF9v9sFsdQXwftNbuUpHRv9sDUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG67tWYFdeozasDzkEQ7gAa1C/IzqHURGbaANK9OW46kE8mbXCd
	J52NiV3JLckoKo+nMLNAUmvGJZcQzOnktQPadxdPdQ7u+F+mYUAa3QCdJuOfaV+tqt76OBaJS73
	EX8DwdUA=
X-Gm-Gg: AZFdTZcCDH40Ok2dqFeOYBdmMixlYU6nW+geNM3awnxd0hxWgzpSW/5Ba6ycX9rZgM/
	eggXToROCN9OVQumV0HJg78Oskg79TgymZSfi2oDy9tB2AtFx2frOMOB5zQZ/n17s2Jcrslr1Q8
	5XPNfT526yDvEjRh9Lf9FdEqt+mr9MfZU1LN1qk5cF9NBAaF40rQ6anbQuWU3QOsM4cr9djnRYY
	g5hbTgVZMnLTzr8Rva9EdYHQevMHMY/8qkHEUBsVxP2p6e8OaBPeCdJ3uW8VoYX2+4hixNoJTtv
	uWLCaTclQ0hWOqa1TPBA37JeNGjE5mGZ5prChXC1QhHSYQZzXkvzNg69qKlSyBNcpM2tWFOcsos
	C1opv97gBz4hLP194e5mEkKMGW+LRuDIsiweWLyIuVi40QVecW7VERZwz43h8UUbjQg8UYV6uJ8
	y5sHk7uciDMbbAQ7MKXgQmiiHE7xFm/K4zBNoQketCLwUgBOtA1xP7Q6IdL07yC0WuEV33B42NS
	6watmV8kMfWtbmoKktz3WQbAx3/yO0KCQYpr7qYtSlYdfk+EFHr6c7Niwh1XykYwc0QqqvOIC03
	brUfREf0Wfv1nMx0iwcqN9gWD4VaNaeisW3pO33GY5MUFeTxzkXdmR5XfcSo6c40mRfb3xn5bR1
	zaOTQ0P6GCTMI64zDVupkFFq3BYWmjM5nlVM9
X-Received: by 2002:a5d:5f51:0:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4e04bf2c0b1mr11477011f8f.27.1796914726921;
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v2 0/3] Describe the Amlogic S7 clock controllers
Date: Thu, 10 Dec 2026 15:58:36 +0100
Message-Id: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBREfyXyGiO/81jxH6gLX/uaGpqm2E5EV
 eXfcRIkFrAcaWbOzINkTBEzGZoHSbjEHKdrFeKpIe5sr29Io6+aCCYMZ6Kj8y2XhHakuaXu8kF
 9oUGD0Mpo7NGRGrwlDPFrL309HTrP8I6ubE0/joSfc6WVw/YLq+wDZf6gZAA0QUqjhR8WsRWBz
 UjdNI6xDI3qPXTWi461lvXOaqmdMGit46B8QC6h89AHso06x1ymdN+PL3zfsIO5kP99XDhltNd
 BGW9a34F6AXu/REj4XPHktK7rN+f3eCNMAQAA
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (3):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 80 +++++++++++++++++++++++
 2 files changed, 107 insertions(+)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

