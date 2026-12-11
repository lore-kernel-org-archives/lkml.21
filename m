Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001973;
	b=KbbloiOZJ79UcEcJhl8oEeqX99MhyGnX8/dN7j8UcvscU8+odALqlyRuDKo4/eDuL+9Y
	 POEp0pQO+GG/M48Ps4uDnCL/zZz8LZQIR/sTU+14gpudsZWHcmgPwC1j3qIBZTjiq5o1x
	 R/xVzcknqR8CVLaS4oQh156twefRn7Y/WnDBt3Q/wocTGoo+/6Y4NFGVnDwNqbq1YMCXx
	 Zro+ZfTiJN6vmjrNNf+4oGimD0gi4umR3KTL3buwU0AaZpnaW6C2C1sX8I/AP74MSxGDI
	 xW/mAEthcL8FqU+MSMSIEGxhhaK+/RApmkiBVUwXN8JJNfeuyC52/W70tIVzRFhrxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
	b=VAbOL+Ct0Gbq9bCb3vO+zAlKnct8wUXVxyCvpB2osAkg5YYtjGLqL+Yh9iFfPPpsvcx+
	 B6xxh/UulN62ZSVkh8jZ8pAY5EvCQ036f0JvBPk8vG2/+pPqto3k5UTCgEl1YMUBA9Qej
	 2O2ZdkzQtzB0Hy4WD3QYT82g6yz08ejs2FVcTTVrQTyhHyDGeW4LOFMKMMeEZr3Kq8qOt
	 y++ywwLxPnV1hjVw3opsCjO43N3YLEN+0PzQRFkaMn8R9P2SKkU2Fp6HOrBFq2Ald3wh9
	 IRzWx+zRbAmD4ItaPOEIvQ1BM+Q6IDH4sOTY8uh+lSp4fknlEPx7+YPay5CHzXIBx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs2p6HoI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86513606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86513606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs2p6HoI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso8728475e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001972; x=1797606772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=bs2p6HoIWPDTPsficb3auqJehN9TdSDzbv/i9TKykmnaCdNJtomlwWji11kXOMHU/M
         o1+/xJGAWAC11dQT1LkAJpnSE23BLKnkQr6q44VSKbjpJh7i9qgmNx5MXuEFmgWSI4CV
         6ESTqxNErvQkmWEd4azPJHF0pztCNnJ+yPgpTRkmviF9SvIBLVlA9t+H4lzY9exIgbI8
         +TCLrKidh9/0paJsqacGbuISH6O3M35z9KM0HqPqA7rcPakQzhWsSBfqvFt0n4omgRLH
         czMgA6cvlxkIeAKHIm6RbwsKGZsmgzMiRyga5RqPMwxXDLpTua+4lVo65ktk9sf4QWui
         Axxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001972; x=1797606772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=NKceZtSxyWpy+Qh86Xzd8+EGWS+MlGwTxfUjOa/Ej22VjsZB004tn0D/NIkWyfaLv9
         3Gt/TcpdwnMIa+ILBuFiXEXWY09muaoVFnV79pd6KQ8lfy7LEvtO335gTwRsFis3iahJ
         AexHdAUilSod577KD4EIs5fSDYCxNuV/4XX30JDoFWQI4sT2MJb525Ud3qNh5L6ojkfF
         L3JpR52l8/FIMU8MUx08XViIjFzT3qyDP/UjBbe650r+0G7txmp6Y2xP4tLsCbfoAtiM
         ZrevZygw/77jNejAxGkEcf+ySWWhtCfnH7eqGAHNk+Ozz5l5x/l5boat2BMm37sE2reO
         S22w==
X-Forwarded-Encrypted: i=1; AL+hErFxXCA+a3SO3U25+BH//8HcpgAjJ/HnvkJfMAuhR8bHnLZjNOY8o3DAauY9fh+GG+TKV0ifP86/htROuEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o8/wU2q7DIKb9f6V7T/oydkZRffIeoZAxL1vhGBPPWFDdkL1z
	JhRavN2wnBQlbpD35wQJmF9ucBsZ5d18o8dWSKKVvED6Kv/JmhspsLDt
X-Gm-Gg: AZFdTZf8sHF+O0jE3bdHFRKw8nts5OLKn4L26gvhPdXLf0suz9Bs1q/5ddYep4JDwlX
	T2CQhMh1Vqdrj5hOHwWBDDJHT80TQjysqAz2RgeYGoaNQ5b1XXT1KDdxl4qrlvVskF0L+JUQFvi
	07jtSVu/oNTde9tpwTVJ8xuppyVNd2x5p2UtUR++vN+vxy3slUBgriXz977Ri8tcWC2X+zucZzL
	4l1Y5tJYVrWZlF7MjIfV0Lb+iguxnOopjg46cFGl2Wgt8DNQX+GVY8Y4QrQC1RJYCOBlw34jmqy
	4QGGjgTgiHZUAzBkO+u99J3xk5hHHsy1ziy5bWAAVQiAnnDU006kyDz6BCIx4V/QMaRc/O2GYxy
	JnTy3GZclIxV5zdM+ubPACtmyeFM6uW+n2NaQqeg0y1DvI1bdth+ErgO0+y1S/roTUpPWJOPMAd
	703Eant+DrFlsD1aS7OHuMI+JkRJZ+LqDAFABEp4dIaYU+8/fLDpOwlmrLfE6imoPub4P8zbuo5
	mQrttZbqege2y5jc3ItTb6Lw2mxfVQobLahcYRM3ZEXfJTSLJSd73vjpaA1R7sUYp98JsRD6Uc/
	IL1iFNdbvvufj9WH9iN8WZm0uNHT5i4wVeQLUEQBx0rUFUKNoxI=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr56898765e9.29.1797001971760;
        Fri, 11 Dec 2026 07:12:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: serial: snps-dw-apb-uart: Add MStar MSC313
Date: Fri, 11 Dec 2026 16:12:46 +0100
Message-ID: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Daniel Palmer <daniel@0x0f.com>

Add compatible for the MStar MSC313 uarts.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Acked-by: Rob Herring <robh@kernel.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Add the compatible to the existing enum of SoC UARTs that fall back
      to snps,dw-apb-uart, instead of its own items list. Same schema, so
      I kept Rob's Acked-by.
    - The dts patches of v1 (3/4, 4/4) are left out. They go to the soc
      tree once the binding is applied.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba8..c24225a02d08f 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -64,6 +64,7 @@ properties:
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
               - google,lga-uart
+              - mstar,msc313-uart
               - rockchip,px30-uart
               - rockchip,rk1808-uart
               - rockchip,rk3036-uart

base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
-- 
2.53.0

