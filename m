Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156288;
	b=rCRXSsdms+Kkdwqmtek5J1KFCHsHtdRNZvmmXYSBM4pr36RAm+7ZafTxkCcqzyDHuHmV
	 7/8EuMHJtb7FGVxIgf4E+i1OOO81UFUUJpaxTekmyu1SCCGj0NZVx8rmO81MMt0gEdLV+
	 +dg+vs5OznrsoBriAiNKIGlmQRRNtijBFtmN9Y+eWxT9twVNvM8E+fmFwUsfdzC541TY+
	 vFmo3VrnhIjUUwuRygk4UgLLcgXmFrxBiGoLtGN6xXsY3w3qg4Jv+pkinH1TLUPdoZznS
	 taag+p2Vod60Ti+Zodhj+c50e5dGhKxWGSB1Z6jrnq4g9AZrjuqmS5kjPwF66e3PJcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156288;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
	b=y0LGZcxeGnbQCa+YzfV+UmrmAdlKOtV+BRrGqh+VNtSku94z/iuSvzObBYlnDw0ozWL5
	 lFD4Nn8kcRt1QBFd6FfnK2lm316zEWuR3eB5cRrIra3V5MDx7rZmAY0up8kBLSxyxi6ol
	 xgFFkBTYdbXOH2UewzAXb1OVi8zPXZxK820LmHSoYtP7HfBdrcUf3B2IPSHw7iSSwOw99
	 F32vwnFh8mVJNJy6EEMRwkkk+d2oEYMgE+E37bMBqdVjnsXe6Q+e9lIBPjGss8QDHEPah
	 UddbsUzghf7dgZzUfEHyeUWU/F7sn82B/Scfs12sXjkUCawrmhf08tnn32o56xoUMQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15EB6086929
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15EB6086929
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so1743975f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=KT7lX0gF6GcqPMDJMbjMd4aKYYibWF+G6ZYYoW9M1wAyA0qh0esKPDI8Sy2HHGfWUC
         +rPu2Yf9Ch7tqSwALzSMupPXCcZyUlhFL/lImrLtjXTC0fB4ZlzhcHK9A2tmAtZsIB/4
         x3/yLx+lyRPvDRE8R9LJ2wc8HMlikWUP0DNiIwpTHSqkh8eRux9yXZY6l2/yM0CkRHql
         wj8OKGJZkfmJzneUVWyne/IWekIriTHTq2WJHYwu9SKwKgh3V+VAxMtJ4wPLe73q3j3y
         x1FkBWkWodTAIiS9vNi3/UPFBefUKr51/222rvHb6sylUh++qaA1uzJlzO+OpysdLcF0
         yi/w==
X-Forwarded-Encrypted: i=1; AL+hErH2FMavBsKcFMyJvZM9tPlUyXLBBOKxScq3RmXRI/jFpmFXWAFsUIsbslD79ZGXRjpLp0R8+wPXgT0vtIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r5EMkLKtucqZ5P5pWsvqlvFnHMYOVcTelTce7yyXel/pjGp69
	WzI5ZRQ0xipM1AmjZtP8nLZZbCHOOe31hnFgM9ZrGukM3MltRp6zGjsM6fg7RHD5
X-Gm-Gg: AZFdTZfPE3CRSJO6WcaSlhbzz6OPPg/ykWlwjgkkbqXek+EK0yo3k/ZDmEK8v3klLuu
	n9xdDUVVumHKKV/4FKlgf3CbJOLWi79E0/4XeZcqainielFIqJwuiVME/7Kkr/c/vGPRiDbA+Uz
	/UQftDMwsQ81htmMendW5sWb4U3RRFc1vfIX7x+sGBHAfm8g6460iFVtTi4coujyReRzX8jeXyK
	mJlDGd94YocDCfsVLT7MXNZ/cQDpuMLOZvUJCZ51erV7/dKwu94iq8jM/pd4i21v9zvnVVyheoC
	dKIbzG9aHbFbU37vATc5LmnPgW+6bCOzpbITm8PeDHsqCwSSarvIVXcZKr0wymu5xqVp6Yw7KiG
	GAKe3b3pilKGdiIbvBZAgDfl2j15PE7GTYSS651l6lp3BiUFKLytr70sdmG/8ATxAAhP0mm3xSc
	4Fv/gaUm3MGnRJqjgiTuQVx3AyuJzkazihAdABUK2RedOabgGyKKEqSCmgFkH8aMOi2lCLJ7dzp
	BprYgkkcD/HqMYDHKrKhx5dEdbzN9ok/caxFAy+CLT72zqqDHhporHDAB33rpxI51mC4Hrm5wtW
	qRlNydH7cebkw6xYmYUzsLuQwl0GNfQDF6J5YQD5FvU/QirDUHFldYg/wIv8NVZOOk5oe1tSeqv
	wzOb7D5RRb7uGMEYn/0hOQHSj
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

