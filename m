Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466186;
	b=i1csntefHvgiQjjU6xIETFa3fmTDfMzTeUvUWim0ASUZla+9L4Oq1M8UwdVtSnnk0z1X
	 s+dyzEi7qrkeynE3PwMzj19NwMj47+667gB8EyrOHJmXqlnbdU6nMnmcHSqf5PZV6JS27
	 jEf3c5NpUx/BB1QBfvbWSgBiNmUM87AryuueD4lZBEwMTHCTlrr710IqHRS2iazrXqLvz
	 77SOgj/EuuVwBzJf1XJ8L4Zva0WsAwg1hdTfUfPxu62xDXUEZOd7rz64Kfkh4PqAb33W2
	 fAZm1aU38P/bTeJYmTSxgO1LnepQbNe0Cmmbp69lph0erNmX6+KdduvfpEYeBRvNdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
	b=EmlvfeGKWf3HI1JzCvhYigcXkEXjcZJL5guhUwV47rsl0pjYhhkMgn+rAJMSeh0K8UIy
	 oL7sa0LqboZfDRd/VUCOX4W6Q5go0/aPfswkRrAz1sf39zVO8VD53laeCK94dyFx2QaLp
	 qJO3QyywIo0w4K+15KDmYr/nMPN0n45E3NlqL3Nx/J1oiV7GUoAgVgImJUyYEVSiKd7W1
	 rIfdsQTbUtzbBzA7zYFvGNR7K6d2YMCcRGYYAah+BEv/173Mu6Qmz3hTHeSYinA5DdjdA
	 t5NkvrJELrD7hoMa71m9BwcTA1WIBPGMOMhVZBqA+j5Te253mtpS6sGZ8JvVlOxTNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE0360A262D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE0360A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1306245e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466183; x=1798070983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=ebrqinVB+D3pR6bISKFRDzkCVsUBGelvQe/4FmpdDAL0HnsJ50XOpTZu1et0JER4Gy
         sMbMPFSgQ2YWqRtH588roQqRkr8/cMiPprzhFwnOBpUYgfqPAGt2Ne7dbuK7sA1/iETy
         EV11iwvnynDHq/8MPtUcxtNXHf6Ap1X5EEcChCzFV8+d0X65JNTbFBCpZhEHBOYk9ZqH
         XQhkCUFtxCUlymzy9zTY5D4luM47DT3ezwjJqOek8o5vRRWOk4rU/8HtxOKifnv1EK5I
         LfzccuI/7/ZnIqyAvtjJd7ZPrOcvIELZH0LoCd6Lc413oJXYRoH1pOydtesnEtj7/VQ1
         +wBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466183; x=1798070983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=gB5nH4bSPeGh6X0w5qpqycKt/WYqDRu6r28kxsJYT3SotNVVk9KhjC7n/foSpq/iUp
         exUvsE22Jz1TkHvTNaQipmJ/ybdKbovivpDDx0aDJHN/RErMm08t24oznOzERpMcX7I8
         inSA8mRduxf9bbU+c0HY7iVAJiOh2JRwc1hjLE/dP9r7MXityqLbGwiY7HBmnzAit75e
         IMtUqvQaUWHDtmxSBsVzJIAGZUFFNtKhFZfkqAUs/rf2T5bIzTnulnuLrzkFtb5a+epy
         4I4p8pBsn21+wPUBMGLz3VW1/E5POHaVU5g+Qe1FF614DYujF8FRp0QplCzGITCwtJS7
         G/qQ==
X-Forwarded-Encrypted: i=1; AL+hErGaahWz+XtbWxZwJ6gD8hMi62QsDo4wsCSYMVe4/1uuKYJZ02UqPilcmTmCLHGJE33ecEm3LY92zk9TL40=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5O7HTRwmyIabtsjJe3mRXmMw3wCG6HArXSMLt7utW/1jLP4tj
	xpp3friyRwQK4i9KegZtc7ueePfvFSzrj6NYRUVIQ0XExUsUn/Gipcbi
X-Gm-Gg: AZFdTZfEaDnJzKPzGAiEqilUUAxPPfJzbfo2GWcPJtd0l4SMdRzt0R3KDtPR6H0RfOs
	DN5AFCtmzFZg/BBbXGWHCjEyjRcVdSzdgzwPDGvxBwG0SnbiaRZFH7xcbas8MWRIjgPgCzUDPiK
	vE2Ieqtc335ATDc9lqu9lIEcdKsm+H/761e15Vc+GBwrnX1F5OScuBfj0x9opqtdmQL1wbbDxyW
	l69HGyZDvq8YyRK+Pmwb24XJYFv7kcIXNgZUJWP5GCYpvPuxKKI3CWYbBegYWtVeMVUmtwNChds
	RJTrfB8D8iS8yH8oVC2ftao/RUwhztDoQPoeH4jzTJ4IcE6PAxlq0jfaCajwcRiLBkze2YtkVSL
	g9IVM0j1zEfdhAKyQuBjc/v9IV/tUZnDhk62tS2SAPTvEcdaZYMqDW0KNJyZ3rVWTRYZ+d61JfZ
	hqclL7fWdFHiPJkpi513FiQHwWDjge4qjM5/MSTwcXTJLJSdPaQskoKd8zCDZIheVEsipT1GalZ
	33QWprDroYOrn7rYckNg7bk76xghAeA8+TxJ47l6CeIDM0vJmXCEKhIr7ChIvBDHvqXM0d9yLPr
	vxkH5/FrBQNgJadyxhYP8aOofO51j9aHyFYhECZKtG1C1IZYmPSY7QX4BGUx/FBm2B59LSrZPNQ
	SVkWL8wsvvTWdpv0cpGr3AUptjMKe03VXL83a00v27uoSoFTrNmzwIDo=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr2623555e9.3.1797466182747;
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm69272545e9.0.2026.12.16.16.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:09:24 +0100
Message-ID: <20261217000926.2255516-1-virag.david003@gmail.com>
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
Content-Transfer-Encoding: 8bit

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..f62e3ed82257 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -24,6 +24,9 @@ properties:
       - items:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
+      - items:
+          - const: samsung,exynos7885-dwusb3
+          - const: samsung,exynos850-dwusb3
       - items:
           - const: samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
-- 
2.56.1

