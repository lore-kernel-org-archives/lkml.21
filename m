Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911223;
	b=YG2sloVnm+kdZUEIW6BKHujSsOufTevFdnGnGsYTlCIF3HAqbFWkXCoMqghvGPjRRrWB
	 xbLCeVGShgnHafVIlN/0nobMPMtyMEjqodOeOlmiSBAKQWss5J5LAH7qo2lDsg3mW1SyN
	 3gtyjr7q6g49QjNAUxzsY+EUYzDtkEGsTF9Y1WXodVR0y4rEwOodBFGiJRDeEBETsVtlO
	 RAogM+MisEpVcdrlZvc1qIdrE15NAj+OPgMk/7KadVUVhmFu9z4UBGpj4OVibW/biZB18
	 5WFiRoBB+W4xK3yFjVWQcyy0RxrNfIJrQ2qvIj5fsPVfOI03jShky/xo8Qa6ce/G6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
	b=vTjzESxpgzR8n5HDOS/lDT5EWetAz1cRsIjyp3Y9Gy0gw+0Qh2KUcnOqAeUQj4TY96pF
	 aRl5+Zbr2Mt19PYqQcKezX+HvnjvnpTWP2+ULDJ9xFCMeqzmvQ3HXrNZ0UD3i7EpQeErh
	 YA+AbGvFzcA5MTvBIQezDvgLeS5ol2NLtv3iSH0jwVP4QRVxzeiM7niqN5NaWKfnmjpqk
	 IKjx125w6I2krioPkomX2iPmxcz7ekO0CoP0+el7FiEw0e/sp6ko804xMcWMbw/WJVs2H
	 n4ASysctTAXhTKRQKfqJzvVjiNfYaGtX6r+IEvKIyt1frtNRHsh54y1Ua6B/qc9iWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkTefZ9t;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5E2606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5E2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkTefZ9t
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so117971395e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911220; x=1796516020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
        b=vkTefZ9tQkiOyUDTAj034MJdYzn6y2PhlQADWrOBXcBFVY7s+1J/oBAHU4EKFR5a3C
         nB1vYIyNNO7uIcPEU0i3U33D2y2rOmIESXk5gHRik8AED9hwMKmfPxAUv1RSMA/wd99x
         DAXL3EpeXdlEAIKLmStWC/EMH1DicPQxb1cTYsjKH5BNNWKBfnR0rNuHZwwJnkezVOib
         sPUfJzeDa8EGEq6jAEuD4uFGrzmZSsllpffpx1G41WZvNMH+aJCNGZfLxZ11Ksoexw+A
         ypYwQAiA5OYI2tEDh2AZb+SWcwQw0di9McOyu6DeBo0saMJQUWCNJ5PnJYTm4tA/PkbL
         0IEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911220; x=1796516020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
        b=x7w8qS7LInsStm613tnSbMd91qBMl/kr3jhhrmh+xV+FOIT4NYvMFER16td0N5h6Iv
         D94h+VHf077mXbDuUw6Q9NPxHWNh26RehehzpAfGx7JWxlRb5CQ257JcYvnf8ZNp8uAN
         GV1J6WspAwerWDLrpJP4v4wKYJPCwX3iP/8ahYMxvtsqNaLqppxQ6M6qUReB+OfElUKr
         1+9hoYLtBRZJxRygy0CFNiBtplSU2QPPxT6QuZd5EgZz3oyRMthoccmJI5EhmjC36xr1
         qRc9nA6M/kaxVTbKJOlEGCxf5LMXnSfpl3jNzibdzJZvrIHCwqh1g1b8uJslHPYAU+Dt
         q4+Q==
X-Forwarded-Encrypted: i=1; AL+hErFvjvTGy8HfV/ojG6QOJax2baQNBqiPrFfrDnrY4jCAQpKhFvfx3HjExAoBcp8lR5tFUUYXW0QRca/hlSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0SATk6ik67YikO1QpvQftEWroo97zL2NfS0y2CE5yN63wZQFM
	sUFqc6jL5zbsOxAsB2ih51w7qMwrfGmrb1vx4QRk9PKaAPjrEqghg1Zt
X-Gm-Gg: AZFdTZfVnx204p2oEHc2NujWu8wH85NRKLvYz1vdei/aohRjK6wyBdT82dovZhhcoPq
	gxpZKQrcOqluBBhVT6sHPNHqv9+6Mb1ZE9JYX9lB1ZMDeCE9qGUKwVlBcTuU1ItbvC0yTVVDUfS
	67VAqn1iwuVKEvd4TLO4XaFHDgf0pBbu6cu9STTqYcpvXOfBI1Cc7mDTfLnxfg+qlYuX7uis5gh
	6bTbxc545OzU13cTlo0e2C4M0e9oEL8zmC05P/ZGSipjPvwO6vylejTggZ0IoBxbMUd2oltb8mf
	1NXgi6BzrDW48vLanEGlecX6TXr2J8+0uZkNceS3LouxlciLnVHuaca5F3JhUXuUZ2CnhnfPhg9
	Qlo64ou6tbP0OYbEegtC4+Nj7OnmYNyvH2FouqkzC5eTkrDVTfHVx3/Qirfr+BSCzp0/t5SBZCx
	Otf6uVVpIBwl87g5qqhR7YOXQOOgqH0B3x+XxlazmXl6yDpAr2GktS4QecNaoCWsIHg/AmP1wY3
	aDBxqEXqKRdD4ICkbXEmVJs2+iDC+BRvqHAJN6ndfc8DKNVqG3LH85qJomTIfsBrynxClqDwhmq
	nhAjPNlsjMQJzPyXk82JggB6/ZOCqVGaX4QiIB2hsbM8lAO/VFjUHli5+TRjfsUD5yLTpKFRQL7
	MrEY/mZsu2BiCnJjuzh3T
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr571920585e9.10.1795911220554;
        Sat, 28 Nov 2026 16:13:40 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:39 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/3] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Sun, 29 Nov 2026 03:13:32 +0300
Message-ID: <20261129001334.988276-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
MICBIAS1 (matching the downstream vendor devicetree). Without
qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
(noise floor ~1850 vs ~55 with the property enabled, tested on
SM-A300F).

Enable qcom,micbias1-ext-cap on &pm8916_codec.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
index 906d31f1e..7c889ab7b 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
@@ -109,6 +109,10 @@
 	remote-endpoint = <&panel_in>;
 };
 
+&pm8916_codec {
+	qcom,micbias1-ext-cap;
+};
+
 &touchkey {
 	vcc-supply = <&reg_touch_key>;
 	vdd-supply = <&reg_key_led>;
-- 
2.43.0

