Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197667;
	b=H9jURetQZbv9idx/g219mMUaGgyHjZPKAY5J8gqv1qkO8+c0+r+69x74vjd5N9m/Ru7q
	 CzQncwq1iiWddxTITnLT6MqreoZhqMBzuW5WDxe/pTI1hTFKH20QYLJLZaORPaK6qLJ59
	 uwz7v1pW2M850LspcBsWdgTeSjTGR7kbKYPwyBwHAGii2G1tdYAqdxlJINEyVpF8Z/dS5
	 dABcN0Cyb6CiOsCJj8rDpIJ1dLIhQh4Lh1gMxVxuMyHACIPr14Q6PwjIcfgSxRE/YulUb
	 mg8KZXAHKFIahXkw2jMwylxfPJgmpVK2QP3h8oem6/maXipJtRau26C0mb4oUnbNngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
	b=nxSScUk8tjLPrl7Jd53AV2vbCbgnWb8Zf1YhyDzsO07DTqs4pq3zM74VfCRj3nIzimJ4
	 ZGIEW5YwtdDBiePPYgNqOkNz16Ya1ssnhz5Uy6yydTihcRmmsVfvfQPWLEgO2bUZlXGws
	 xgcRVUfJi4a/7XIBWWTMKHyZLSJNjyGItraCOzC+sNRiWSRskQXq2kxBOeUh9WdikW6PP
	 7NeCD6p5ugLYzxtjzZSD7WPVvfyE211bHaNBWNF5vJP7KRhZh778egXLkuYducLA8xRKL
	 2CgbS+tVN494Y6WKnx1M3uf68wRP8q0eOmb/BIPA0KDQ/RzkJhamCy4BNSK/OOfRQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSwq4WF7;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94584606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94584606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSwq4WF7
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so386885466b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197665; x=1797802465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
        b=OSwq4WF7T8KbD4cAraf0IZTw7yYD8BOcAICsbflPdQjZQbb0ZeSdEep/G4fbvIv3C/
         /7fYvxLgKb68vqBNmSuQs514AFrEWK/dwynbpbaGlwLKdQArhi1Fl0XmAIcl6fqvctI2
         GyCJN6LD73cvdOeu5vWXG54+VjsQgj71rEwf5uPsfc9JeG88xbGDwtHd2SiumOfmnils
         hS2OV2q7Yt1mWVquaIJAuMhHHz4q/J62QJvTZf7FtwrW+BI3/LwZNmrwTzxszl2Vwtwm
         SIGkd0l1ZvK/3Cr8BiqnzaGciBPzNQlqFZ5mNkfQYa4xfCK8+TcPnGrtYV3u6pe1Epg3
         0Zww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197665; x=1797802465;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
        b=Kvr3CtkpkIDauPv6S+F3mp+qeuiY3CEGPZM3MLaJ9oWvO6v0gAl/QGwDqWA7wU1wZS
         Q9jnOIzPu/TyvMAZ37EuzyEBDnIPayCxcm3TeN4kce36mc89cvFw7WBvWsvNXLW2Rqeg
         twZ/lNYp5mmeZNU6ItbEMlzH6SE6AZDv6ZbvVIyolz2TznKh4aGucqctVtNCRV9LCJ0w
         fGTfbsPsUu0xmSsmn7VBKI0Po5sUNG56ONFk3F4k2OjmkbvcORri14bRaw4o8MRntsQ+
         5v4fBMpep2IvvWu1TNAYW1ABs8ZIYWu7w3HyViHFsyZwf4eaVaokRaPhudsWJKZ2dTCb
         WVTw==
X-Forwarded-Encrypted: i=1; AL+hErH4XXq6flJvLYNZTLFZGPkaAf9EdLzT/hf0V7lxws0nbk4FD0VsCGpwBLbMo6PjE6VD0+yntfQhy2g3xdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbr75FZvUyoy/nHrlt6COKlxU6n9NLydu8c333Z52iQXd9Q0aG
	+XYTYzO3CnnxwmrhrDAC77ENHcR9yVLmLDEIW/zDi4SaCWIR9jc/KOpM/tv6X3/g9w==
X-Gm-Gg: AZFdTZdZ0/SlrDyvXoDEbiicQOdchq/quRiQjIAzFP11IjhDEoKCl5lJv+V/ThhI06L
	ArxkvA6/o+NJWG1vzfpQAOI9v+gRZLb5ETmoHTcKJq4izqsnJkUQX9eaVtVl8+hABH7DOhL2jfm
	m8BeL3UPQcRGWnbGOQSjNliefRx82+hJVocKBg10HgLYwKo9Zca/RvXmG4wc7qnFOgoRG5HOenx
	6shfH97hFyuot7IJif4OiRCWazC/Ym+RskeFe/hwojx2hevjMLQx+vlzMCWC9+o+7bwn+07rwYB
	drWqyBPEqf3qcxyUegxjFNw/Wz0a26dNZl0wkm/R8R3eZIAbzWcVKUAHwmWxVRHzErR0e80FutZ
	TdWaNCDiS9sMjhICSOsTeGqesIfAdJwynpMNXVANi/7/4TPhaFDEjH890KJVKl1AT6xtwV+8PGn
	onEN6AarGgAW6frdOegkm+RW8VVmYF5YiNdVtZQojBmD3/JBXOIYO4wfKyJaHdwSbwOIVkkYAHh
	ASPZyVcqgfDYLKzgCuj/Y53WaABCo1oIHvSOnytooEWLCnKzMVCp9XO7mPqrftrsKCUkv5bev7Q
	9VT4z/bAd15u+/JUr+of3W0m1dg9qZtTG9X4GbLjg+jgJlMm9dmva9rExB08dCIqmLNscqOWXpR
	Dcx6Wb1t5hOz8u4xjt5zu+CplslLtK9ihn41HSy15oZ6PwldZzaj/Kwt7lw==
X-Received: by 2002:a17:906:f51e:b0:c55:e655:2b4 with SMTP id a640c23a62f3a-c55edb11f90mr275720466b.21.1797197664736;
        Sun, 13 Dec 2026 13:34:24 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:23 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] arm64: dts: qcom: sm6125: Enable Bluetooth on Xiaomi Mi A3
Date: Sun, 13 Dec 2026 22:34:20 +0100
Message-ID: <20261213213422.81366-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the QUPv3 UART9 node (0x4c90000) to sm6125.dtsi and enable the
WCN3950 Bluetooth controller on the Xiaomi Mi A3 (laurel_sprout).

Checked with CHECK_DTBS=y W=1 on all four SM6125 boards (no new warnings)
and tested on a Mi A3 running a 7.3.3-based kernel: hci0 probes, loads
qca/cmbtfw12.tlv + cmnv12.bin, powers on, and scans nearby devices.

Testing notes (outside DT):
- WCN3950 firmware download intermittently fails with "QCA TLV response
  size mismatch" (5/33 setups unpatched; 0/100 with Timo Könnecke's fix
  [1]).
- No Bluetooth address is provided by the board, so hci0 starts
  unconfigured until userspace sets one.
- Wakeup from suspend via GPIO 13 was not verified.

Supplies are placed directly on the bluetooth node since WiFi is not
enabled yet; happy to switch to qcom,wcn3950-pmu in v2 if preferred.

Prepared with AI assistance (Claude, Gemini) from the downstream DT and
QRB4210 RB2 / QRB2210 RB1 references, and verified on hardware.

[1] https://lore.kernel.org/all/20261212220803.571116-1-mo@mowerk.net/

Majid Hajiheidari (2):
  arm64: dts: qcom: sm6125: Add UART9 node
  arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth

 .../dts/qcom/sm6125-xiaomi-laurel-sprout.dts  | 23 ++++++
 arch/arm64/boot/dts/qcom/sm6125.dtsi          | 72 +++++++++++++++++++
 2 files changed, 95 insertions(+)


base-commit: 1f50819aee742e41d88a5fe7e4e3f87108e0eb40
-- 
2.56.1

