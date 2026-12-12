Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071465;
	b=KMahO4OV5bkg1Y2qzTAtVt+5WwA/mL6OeH5zRIfc7eWziJX1pK81UdbTxVomhBXQfv9k
	 08qsglZwwz/wxHnj2nbBXMSfFgXRBt86jGpEPN6zYQRATQNtpXl070D4g44KmFmq5rgpo
	 nw69+SAUv7HX/8S+t1JOS5m8J6eYpyJDyXqBlyCx2BYZl/ea6FcDP3KrH+XjonJjTMAbI
	 M1dCyCfvZaHCG8bfSPRwKmcYGX9iuNAAdCgQ7JIGn/NEBXdf2gdP/uYdPr8uW2H34XkAl
	 3x9APkSpBU8ilYvfPc/fiYFiPM6T9a+zd5iVpAHfUIbuE1ktBwCZ74AqKraVOn5dKmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
	b=Bh48HMemCEX/QuHnBDQFYw9huycpuszJjLM+pEpPWxn3EoHnyTqRDZTWXtbl3IN+S+Ku
	 eFnMUd0U6oy2S31l5Rb3t+GqFAkiT1MbUH0X2ri/ssiQVgTKc/2oniVQaaM9mdmRK2ovd
	 yZfEku3PYRLxF8MZ8J/abWoWB0Uz7iAahKj9fUDWxI/gn0Pjq/bq0ItNGtPciDzxmif2Z
	 6uNCckgdeyV0HxFh/xVk3qMAxiGnd1l/iDh+R5N6dsEXVb+/YwmhG5yX67dwSrv+t/iAK
	 OK2T2N3o/+/KOQyohMKZDkJ7gGo86WdhVY90G2CrAU58dYbBuS366ZmQ+m/LC1K123Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB78D606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB78D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17670235e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071463; x=1797676263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
        b=yCV6ErS3cXQRwcRaMADpK1MUJQP5rPO/BPZ0zsMLbg3FcTSeJgS7MPgJv2txprNs7s
         zCF6ol+MDtbn3siWGy6UUhaoLLHOG4YLtIq5/f9RfXkq5gKttIZvYQ5xG7n+xXrtTM2K
         kuIpVe8eM/ibRC2Zor3g0Iv6fqxag8+toiOiI+VZ0QW17UKnYo2neePk15TUYlM1AGXR
         /P5HKHz5jC0iKY+thRgT2KTT1NjbZIctvp4JqTq9Sco66rCdU1c0+XBh1Oe6UpynB/hO
         HxVBORJi76s5oJMdvsjNPB/8diETfHXFkCmnPP4b0I8Ya6JhMg3I0dVJmZPztFADYEg/
         DWLQ==
X-Forwarded-Encrypted: i=1; AL+hErGP6SFQ5v4VGF25WJR7QvPJoPup0emkdc3+ogQR152AtYMQmo+1Zk1WFF2V2Srt/69YHunDSgas3fN4j1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qiew+W0TVD9wblDHvPSUk/1998jEptJI46l32+R7gmASlJUPQ
	hGjABTwYYREqb0GeJmFSO+1IQxxDc7M/mnKc9NWg8irJ+VnFmH4rA57N
X-Gm-Gg: AZFdTZfB29nvH5iJhwCSmsCI0aK4a0Vf1vQp2MDUNjoxRjNIzROAgzO6GRmbGuxbvp3
	1w4ZVa358IrM6Xlk2KjigVj2GSsMFFgVeiOH/DRQVZ1V/WbLA3vEguCFeAqupq6uXb5Y9LST9kH
	8sf98CHmL9IOYfjdF97sDLhNiZ7XqGAM871bYHT6LYLGBudqWFZ5VTkwCNQz2wm9U0UU0kG1u6W
	AJfDr2pIgCVuwC2e+vdxGdPTRxqa+Oz++p9Gn8bw5DHs64p/izYfWkkaIeFhEXSMFj1daMcYAlR
	XJ3rX9rR74NRbFtOVxN5AucB4dgpilRGbnRJEhZq/zHMALMY5Y1QKCjTmyDFWVzAO9Zf4LHFxb/
	CAMpR2ErxAQTvbG3hTX+stM/9aynRt//UXwsxezyZIFd+F3fjLvnxzXlluaqKHn7gl2oD/cjc9g
	Zk+6KMa326wwOJeT9gI0zOmfTt4bJsvcvqqCw7bGxdD3J0HPDPbJKy6rJcoimVMSluA/wX91pXm
	dD9fSjQIxwiRlU0DluW6S2itwdPOPtIgbWSa43iXrJvYva6Qo+RWMfznoMT9wPkHDnKW5wg8K2R
	Xd2lvRXywmBve/oIHhg3ysuzX2x8Nz4ZbkLoaPXqRInzKCfl7J4gtILXKLAiA+5edJebzeNI3Tq
	BtC6vPHvguGQ+tn8coda2wMyh
X-Received: by 2002:a05:600c:678a:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc368c9085mr12681795e9.32.1797071463079;
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:02 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sat, 12 Dec 2026 10:30:50 +0000
Message-ID: <20261212103055.170862-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..4a5065193e39 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1

