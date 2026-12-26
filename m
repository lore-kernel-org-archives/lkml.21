Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326393;
	b=3bQQbgsamlPypFtWX88gs0fJ8sSQ6etd0ZzOwF8vC/kkhMYYLaafBv0SOimaDhvrnxM8
	 ujz1ld78yQf2o4iy3vV6D7Dck9fBU4XZ/ahJlKT9QG4bLgfSGhovIFpPKLqWauGWtc4Gt
	 5qv/cubgPzAPalwgkUurmn9UetCSl6a9nwvVdg50F+C1TSD7w47u1mKuaKozByDEM0LLt
	 qmb9HPT+aicKOV/mWiZ8K6pF9YXB+qwN0DtXwmp+6aonb4MkKXxui3VuBBox9pCR84lPx
	 of1Nlv4NjPYyp7dwHFobsnoeJTeq05/sPNGDQvvFBjAaw84RbswLwuj+aYTH/uH/tWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
	b=bsWwp6EuPmDM1/c9OZdOHliDvj6CGdWjh7Q7mIYuGEtAz+HXCmfPjGdNfrq+qvB2bycF
	 aIM8iyncRBfLdgcGse8z8S4fCDRC+M+QxzmpadcNP0+LRH6wylPcdOe76HtaEVhG+7jM5
	 XsgEz61oYDNip7DzAMcp88oux2dyYIXtNI2YrU5PPqajLmplhRBWccOUTpZztfBUeaEG/
	 g1g5mMu2Is8uakZWflWuHb9I3LI7DnQw8DIsesf263dQbFhPks6GMHXoS8AwdNMYa5TtK
	 dYSzIYJ4t0p3vxdSBRWolivvW1oQ+qmOFbveat1r+CtBJbARcrQvjov5CPEyHXk+xNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgIPl5fh;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDDD606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgIPl5fh
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so6712964eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326392; x=1798931192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
        b=JgIPl5fhIgEPqV33eduvbZGeDY0EJiJ7v1nBUoHO5K96d4D7vTmGHjTbBYgsQaflZB
         EpP8qLaFCN0LKVCcfkCz6TnqXFWKokHDNVHOeVcDfqlA46wVAXxUek5DQZz2WVwvYF+S
         s9bTuRkFa7s7b+BD5apGEXv8b0bpBphsjQ0EIbVk0u1e9jHug3yYZk0l1Gq/5uFvdSYS
         yEZTjxmzxWb8LHNKYnXBi8NTlPz4jZ2/F1FJU0V3cbfowKBlppHnUskr/1l91hBGzwLq
         mY4FLxKgNoeq7rUVUmluMEY8NFDTDore5RXPJB8psqpdz5WHAmY6qG3G6WFXaz0/z21V
         JtCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326392; x=1798931192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
        b=Kr3B6Dd4J4RUCd5d2mbbxrYFj93g3IxPEdmUMGu3dWALxpTVE0SGrjbAJkVxN5XEr5
         Hfv56sS2K4j/4ZQOI3kjL9iTx8GWFjyGqIQUdJ2kbobZ+MNXOgMKiawuuyBHD/AKOqa5
         NHUu3H1AYYJS87uNdQeoNRwgFr1XlYbdfMWcv4fSAlOVo0rJmwaHB9cWCV4lQQEu/z5Z
         o2T6Cr5GUqpGLbZNDhQEtJZfLYtIebPmOGcf+y0INU6xmau2zVBRv/poky6Bq/tPq3he
         Rlz+rEkuFFcm4xvJsksjipkyWo6NQJv2/aAvEMR/Rv0XAGfHnUSqhqqKafGkemBhH2Vx
         XGwA==
X-Forwarded-Encrypted: i=1; AL+hErFxph0/xY7wgFm/FKeNF0SGF/daPQETuzYKCCBDAzrvVFnRiolbRkuQDVfzPpHO/V/du4MXCFl17wlFIBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzr2hxPTm0VIx2PTWZSSyLrsJQJqA/sELTfumqrCpc5SF/dmjh
	18G1mQFFx4o9lxkjBDjIV+7fttQru2Qtfo7OGN74S4oG+c/MffSN24G6
X-Gm-Gg: AZFdTZfTpbMZjKm+42o3zSRfJJs4C6FluowZMr6oSXRsOMhTxt5tYp6KzRfdxRZdkSZ
	ACSDz56zOvX+jdzPPC7BXOy9S7nW3+xJiMoPnMweqS6JebKCh7w/e5J+Q0J/0qsPVvaKCoZHGeg
	uSqyZ9sK03vDxSBiw59QQpHr8/mWjxZnmmyhFCyz9w0FrYa4Mc0NHl+cFBIWl/AZjiD5RY2LzEx
	wC7MD98y/Rjdzc/XEmbm9aUaDdCjyzy4FG6VJvQZMRJz7bTO7OKnYGwc0cevP7+vGYQWfULRXmS
	/fdT/TbwIhvHvRv6zOXoeaJf5iHnUBF498JQcclk78JUhM3jZqWvg5pR8WrgcK3BV5/8X7AZHz9
	imUsDWCbDJkmj+7wzy11KumKEoTjerTigRDGWNX8tzGdpI1uLZnJVKYmVZK0QMmtgIym7LkHjQ1
	1uEyH1utwmhqfLL/7OrJqa1SOJGW+A3RR9kbp9LUEhX0JmpcO52B8uqJI5tCywpOR6wCox/S865
	3Efb1LtrnfbAxQXztYiu+7HjPOM3XWyayvgApA3jTqfu8jD0douyyxoW86u2pCLx1Q4AsCwzotn
	RmErTC/Iyp5rjzVTJaHMLd9Zvmw42Xm7KIAlWVJ/mLqD1BBcHmw1TOFcDc2m6WIuPuCXwRTn7Zr
	pWMzhckIBg+cGwl+aWL5xOLVnnK8M9MBGWf2Ncl0=
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38b181e9f53mr22689220eec.1.1798326391305;
        Sat, 26 Dec 2026 15:06:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
Date: Sat, 26 Dec 2026 15:06:20 -0800
Message-ID: <20261226230621.1562985-4-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_of_probe() multiplies syna,doze-holdoff-ms by 100 instead of
dividing by 100 even though the F01 doze_holdoff register is in 100 ms
units, causing overflow and truncation when storing into a u8. It also
stores syna,wakeup-threshold and syna,doze-interval-ms into u8 fields
without clamping and unsafely casts the nosleep enum field pointer to
u32 *.

Fix the scaling and enum pointer cast, clamp the register values to u8
range, and round up non-zero millisecond timeouts so small values do not
truncate to 0.

Fixes: d8a8b3edfd92 ("Input: synaptics-rmi4 - add device tree support for RMI4 I2C devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d8d3a91b6ae..dd8bf4574810 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -5,6 +5,9 @@
  */
 
 #include <linux/kernel.h>
+#include <linux/limits.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/rmi.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -342,32 +345,34 @@ static int rmi_f01_of_probe(struct device *dev,
 	int retval;
 	u32 val;
 
-	retval = rmi_of_property_read_u32(dev,
-			(u32 *)&pdata->power_management.nosleep,
-			"syna,nosleep-mode", 1);
+	retval = rmi_of_property_read_u32(dev, &val, "syna,nosleep-mode", 1);
 	if (retval)
 		return retval;
 
+	pdata->power_management.nosleep = val;
+
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,wakeup-threshold", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.wakeup_threshold = val;
+	pdata->power_management.wakeup_threshold = min(val, U8_MAX);
 
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,doze-holdoff-ms", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.doze_holdoff = val * 100;
+	val = min(val, U8_MAX * 100U);
+	pdata->power_management.doze_holdoff = DIV_ROUND_UP(val, 100);
 
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,doze-interval-ms", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.doze_interval = val / 10;
+	val = min(val, U8_MAX * 10U);
+	pdata->power_management.doze_interval = DIV_ROUND_UP(val, 10);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

