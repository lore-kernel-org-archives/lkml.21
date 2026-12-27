Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346792;
	b=TtuhCF8iMeidtJEcoZ0eZTcM2OxpGeyQC+4SQCajqIhwiBvkKzKAyH0t6oFlydoyPc9g
	 jR7WZ5ar2uswpl62awbtxZw1QNO8CQxO8TfjkcNkL/MpU43Tz/2+DPX/hvCl5DQPlfNAT
	 ImYR0Qni/qbCrJZM3JwaLLYIPrNlSJGr9/8xpb4ig0+oO9CUiSlflOyWVrtlqANZPL3P0
	 65BREZuT4NzlbNJ0snM7OaZrPUorrwJfpVC4iGQbFwdmoEu1NQzaObGxDkPOdFtAwFTIG
	 mQemYsAtKmoD/bzEOHnd2aI8YcpjQ4HWFsOXHBZn4I/Fa15kv88D7R0YfJe5Lvb3Jzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=iVhSD7GuV+6JKAE9U5s6xDoDtGiDNUUALKjXAKcp3W0DE9qewCv2kg4wuHNSByQ4GZlE
	 oZbC2BT5Vl9vnObN3ufTrQqTZQcj1/yBCwt0FKxY7kZJzkbhYQRrVxK5tmoZobHdfYJq8
	 qmpI+labZ4gr4sY3/O/Cm1jsByG24aJrLnlmcXH4Zu7XZal248JcdpIt885nYmbwCSUBU
	 rjeffor9+8PCk7uGEubIMMZ11bskL+cw1dVzVNcpHI7+0bgaX75+J4nBl00DD0VGfCIuU
	 EYAJag39yuLak/cyspYYnq4VNV5fUil4xnNo1erCeBjsh2cNRI9HrorThyzb080TGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F268E606A696
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F268E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16819c856so136276f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346790; x=1798951590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=t7fBGRv8sUjdJMXCxe3R7KYbQauVpviY+EUjPDF2saZa7CzmS/TFCYV7icacyUh+La
         FAz/n4szMm4Wy5+m/MnCSoI5glUYkXFXLqOeEkbLe6LtUdDN2/+EyxO6Lem05KOE/SYD
         LQhxKkDWe7lBf6rO/Mwndfz32v608PW3fxHfMUBaTfMrE1kIuUxt6V2SHRWx6j7joPYm
         6+UCdDp2B7vy7Yo9STP2vz0qV9fNeWKeYg2j8+TV8DO7tGlMt69TzkxYhfNMJlzGXMtt
         XbvAChyZ/Xh6Tg77y1VpBKK8YfEzL4hKcXsXzjNSisL+pXwhU7v284ZhgWAzqmHniIkO
         3YsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346790; x=1798951590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=zXQkeUVGIk3HaxLQFu5HBql2VGldLph2AqSYp6D1KeP1YjvWK1Kv36Eg0qBIpauMgg
         crmogfGxAPgXT+SlMyg3WCxcKzzqEPHkOwkeN77PWbNU7V/yS66yG2C93HJ9sMj04VRA
         h9dn0lIralT5O3DjS+oQHOvy0mvI+2PGB2544bIzux8ie4UkCqEVGcFBbDAhcuuA7iS8
         HiUanGmvJr1DBvzLczSAwUXJk+FmfbSNghyV40GpWjmK9uvyZbgCtGR95WIFOTpT22jm
         DdFn0DRZdB8b5hM7siSoUTyP0vAoRPAM43LFyzhnnLCH+YLyVLhIKeYJ283zrRf/grN/
         68gg==
X-Forwarded-Encrypted: i=1; AL+hErGpbEQqCmv4oMSRpfvRmW55j4cHCSKG8QEOfMmCsRAK7fwpQpeGl6p6d64sWFie8Yd9hlbg5o6H8ZxS8Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFljp8hZWCgsJq/LBQ24dCCXIjVbVLU1RicTVDVTHJHZt8U8Xj2
	EW0mq/xqG+FVYHrpj558jNLhAVU/OaRzIdlaLwQfn4fRpgMfmEP4rTYZ
X-Gm-Gg: AZFdTZfcI7kIPKPf8DsMf4LZWWZk8CvU1yyYIN3WdaJ0l9gDJLsTWkFouqZXKN1r8g7
	ozog8yMzZHpOQybb0iidLF3IF8pbZsqYmoXYoqhejOGOi6+fIkKPWsXr8Fvb5K8pukTEVZjfkFX
	kBjm9hovLMeqFWccKFizsaqOiXTKUg63Fxk3nUe9B5lwxZqL3UMMSYh5GADhIhpFYoRyNVFXHFu
	EvxI9IiyOAYuQMeLZs89n/+xRN2V1AQGCOp2VnkCMr5yNzmHq6uEGDRyArmBocT4MTVcU8kJY+d
	RrCJwk5DsCKMoTL5n9IbnBzsQkbKttZ1MdVvtZ44IxtseFTVuKXkutMjrM0mlswVuOn3KGT12uZ
	lgi6EdLp0HJhP8Vv5PXKViZJUNUKaBbr904m1ZasoMLhFj4oSm2PLbb5QiXCnZxfxGpXA4BsRai
	vvoewyb4Q5+M1wiFxKoVydbihcIzv7G6AT2qgbXcWxcc2BFAMIRJ7sL5Hc3Stgvzb8PTDWV8Zxx
	LXWfLapN40r9RYq4eRTlw6g2xh4lJqJMG2blqrtgh2atpMoeo4jAfkMTiLicA8REhKWIvhPMy4k
	ihQX+8cIqQ9VLgMr4i8L9xeu3kiP+Zhud0GvHwsj7HJl3/tQ9it9rNqAYDqeU05NJGhHn12QaP9
	XZDPnzi/35Hlh6diMoi64bhnr7W1Sh55Shz4pTRbezYSP8thvr/ER0aXOuo6wFh1F2w==
X-Received: by 2002:a05:6000:220c:b0:4f1:5fa2:f8f6 with SMTP id ffacd0b85a97d-4f15fa2f9cdmr7636942f8f.19.1798346790367;
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 05:46:20 +0100
Message-Id: <20261227044623.20952-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

