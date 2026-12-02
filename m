Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245960;
	b=GtijkgApztEReBVIhw8hpE3ANgb10AD4mj2o0iltSY7l9PsyvXVDjh3V9vAZGoS0ZVFv
	 w6dITgMV6CuXxcFJkTac17U61YhQ8zIfqOuhB6j4AUuTBzxrccAOtqtlubmvaWmqzRg3W
	 C6dus1SRfIQ1BTYfpKM0/fRVj4C8HzmaCmxvHgRbdzX6r5apMA6+2M0AvyuUUSdqlJZ0Z
	 VbzAc0fbbqo78lbmlSaeX8oC4+A1GOlb+2MaFS7lrENl7jK0UGLCb8r01M7ZfT9ibd92r
	 sXi6EjBD2fkR9+yfSHohkuVgbZceUxqvTlpEzSxkGZ1yVlCCApOIqxtlt/YYiNdJVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
	b=AlUaHf9B+JJlRwReZhO56m+nYYgc89CNTIN45eJlaiA3pP31rRKiRYpuAhtzrsEQZLsb
	 4jRMq8NAXmysBbP11YXp9HJkQZSUYutifuCNiHkDijLuW+aKm6AaU0MPFe90mdB5+OXpr
	 Ac1YZNv5jmVTsc/eJOieZg7sxlnnoAmJZp4Xu+WFZCWOOm4NK+WJApr5U76Ss0eQ1RiW0
	 ts8Mdbvrd/X16wSHqLOOmhLlMTZ8m3UWvb4Un1wMDuJ4Zn2frzXVqkSCYhshZbDPJKDJX
	 ZHnrX7uigAuQQ7rWe4fXhIxR5tI6by4twNkeXRm64k6AlC+cLynRqXZCna1r3XdFENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BL7qZdF7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF330606A69D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF330606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BL7qZdF7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so125179265e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245958; x=1796850758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
        b=BL7qZdF732fj7/LfB06sJMZ+hof4tkCbhxEffdIJRV2BSVAJiiiu/PtUoLbomOK8hU
         /9P+mlit7jFTcPI6+l4qWCG6wSMA393JygI5P5vBspZEouZSRpNSvCoMHCG1jTO+3JDb
         wFI9kH3EVTXpJI6eL37DGyYrCqroILT/+fs8qRy954XALCxefVdZ1GkEGQM22xsODRWE
         CzVS0RWu0bnjyFF2+/HIOAhstQu7g1Z2HSK52CWms1414kv+uVwoo9uvvY1fdQ2C3LmG
         NL7zUCio+xMSgztTNwMIXzdamK4Go6/WJ2Noni1OhbmOF7wQ+GfvZ7I3ig8CO1qJkLWq
         Fm5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245958; x=1796850758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKxfIyhAu0+IMHDRpXmpy88n1U79FIJeVxGpD1+ucO0=;
        b=20g+Hw5ab5uN2Y1y//zUsGW5byQmwu+NUgVbYEunuCktqeMrAxz6jNZmO8h2e2k3hi
         053nmQKxXacfVf3zSGPLw9/zjnZU6RgopBzHTJjmUehOiWrAfIPy+xLzvuil9ndOcZXl
         N0ApYlMSAErrkuT/MxNSSnhasDRH0RmHA+PjYWTXzhj3nYIW0Ja6tZU37m3+XKS2UGdR
         Yy1k+BJpgWEDZ6p3ITweG5WBd2DaFAsrQldmeFo2uoWi065g35QeyH6iZpxqngZAmj2O
         iF/dUkZT4rrbElENVJqZk1yVJMKJQnSkxwKbmqytxnZ0hzHhXF92EjEFzk3EWpILNYJB
         sYQg==
X-Forwarded-Encrypted: i=1; AL+hErG9Red7yWmUUohm4XOohp4fajq3T7+nE8CqzkFHQLSDEdIn+yzUNl7t/cBZ6y3ifRzA0Y53f8HPGl1RUDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x2J1lkkS/7ppmefFl04nGCT0yfAEFfoWqf4VSOojic/z/9xe1
	OCWUDNlhATjgIMHinVYONW2e46rB9i/4V3RlpNRjganq4Awt7JKUMGxh
X-Gm-Gg: AZFdTZciPTV1eL+yUiZWQImOrYQ8cGWhXYR4TlJkWkZzCpr3ejvOd2MXnVjakvhrccj
	6Txjb6leg/nnaBAn9FdwgkPi4mO3+zvY2X49Y61KiowafFnehXjRX2sPNqVh4ENKSL3M+xNlodO
	/hOxAMCxQeBBR4Aartl9Pvnxh7kf/cTc1WZx9YCBACZ0xFy2XG2hhQIf1OIovgF1xW8G26QJpyL
	XbVETB+x7vp7XFdmduYqX8un+giaaN4VFsFPI7OYkXR6UpeQ4n/NYwJWBQlbiqKRioDxyPgLvd4
	aR3/0sbR497tCMBZFj6iZzA+a+lYz76W4POPn6sJNg+whZHYkmLkMS5G7vMZ7w+GLeALQpJIJke
	H7rwt2oApnG4/uvkqM3ur/FA29vhfSXDcAV4nsJyPx8expSq0aEbbS4H6FeZxOAe9tTC8h9MuOf
	KSFBZX+uhe1qFVMAh4f5RknXPW+QDkpJSKCrb4rvXBoB+2GMzy4O8QjBiXiTVa9VaS+bbosHDqf
	yrN5SzHtaHA41xjKb5EQWOzWgfygc3uIs9EODNQI5zGk8g0B6RHftw2Ld3ZLt6A9Q2zo6AI+dGG
	XVJ5e3qWbpVEidjycUIoPds/b0Bw08tGLlY9VtGWq3sbdsFbr0wqyIPNFNvtlDD5bZ9QhrtdbcW
	EWxvjGrQ1ToBqOfq2G/tGbAQpOjbQtbVKoTb6F2mpYsv31KbmwtcoVuN1/KHeUI+TIYhyT3pukG
	6uxR1R09QpCe7M
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bb8892692dmr760030235e9.22.1796245958211;
        Wed, 02 Dec 2026 13:12:38 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:37 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 3/3] drm/panel: ilitek-ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:33 +0100
Message-ID: <20261202211233.3024959-4-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

Add the 5.0" 720x1280 panel of the GPD XD (RK3288 handheld), an ILI9881C
on 4 DSI lanes.

The initialization sequence and the timings are the ones of the stock
Android firmware (screen-on-cmds and display-timings in its device tree:
60 MHz, horizontal front porch/sync/back porch 10/13/4, vertical 48/4/8).
The final page 0, TE-on, sleep-out and display-on commands of the stock
sequence are left out: the driver sends them. Pierre-Hugues Husson first
used this sequence in "panel ili9881: Add panel for GPD XD", in the
rk3288-2023-09 branch of https://github.com/phhusson/linux
(https://github.com/phhusson/linux/commit/c918f1d0fd1f).

The panel does not display correctly in burst mode; it works in
non-burst mode with sync pulses, with commands sent in low-power mode.
On RK3288, non-burst mode also needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (under review) for a stable picture.
The physical size is from the 5.0" 16:9 diagonal.

Co-developed-by: Pierre-Hugues Husson <phh@phh.me>
Signed-off-by: Pierre-Hugues Husson <phh@phh.me>
Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 1 file changed, 216 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index acc560dc5ea5..d962df390815 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@ -2387,6 +2387,195 @@ static const struct ili9881c_instr dt300249_init[] = {
 	ILI9881C_COMMAND_INSTR(0xd3, 0x3f),
 };
 
+static const struct ili9881c_instr gpd_xd_init[] = {
+	ILI9881C_SWITCH_PAGE_INSTR(3),
+	ILI9881C_COMMAND_INSTR(0x01, 0x00),
+	ILI9881C_COMMAND_INSTR(0x02, 0x00),
+	ILI9881C_COMMAND_INSTR(0x03, 0x53),
+	ILI9881C_COMMAND_INSTR(0x04, 0x13),
+	ILI9881C_COMMAND_INSTR(0x05, 0x13),
+	ILI9881C_COMMAND_INSTR(0x06, 0x06),
+	ILI9881C_COMMAND_INSTR(0x07, 0x00),
+	ILI9881C_COMMAND_INSTR(0x08, 0x04),
+	ILI9881C_COMMAND_INSTR(0x09, 0x04),
+	ILI9881C_COMMAND_INSTR(0x0a, 0x03),
+	ILI9881C_COMMAND_INSTR(0x0b, 0x03),
+	ILI9881C_COMMAND_INSTR(0x0c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0f, 0x04),
+	ILI9881C_COMMAND_INSTR(0x10, 0x04),
+	ILI9881C_COMMAND_INSTR(0x11, 0x00),
+	ILI9881C_COMMAND_INSTR(0x12, 0x00),
+	ILI9881C_COMMAND_INSTR(0x13, 0x00),
+	ILI9881C_COMMAND_INSTR(0x14, 0x00),
+	ILI9881C_COMMAND_INSTR(0x15, 0x00),
+	ILI9881C_COMMAND_INSTR(0x16, 0x00),
+	ILI9881C_COMMAND_INSTR(0x17, 0x00),
+	ILI9881C_COMMAND_INSTR(0x18, 0x00),
+	ILI9881C_COMMAND_INSTR(0x19, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1b, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1e, 0xc0),
+	ILI9881C_COMMAND_INSTR(0x1f, 0x80),
+	ILI9881C_COMMAND_INSTR(0x20, 0x04),
+	ILI9881C_COMMAND_INSTR(0x21, 0x0b),
+	ILI9881C_COMMAND_INSTR(0x22, 0x00),
+	ILI9881C_COMMAND_INSTR(0x23, 0x00),
+	ILI9881C_COMMAND_INSTR(0x24, 0x00),
+	ILI9881C_COMMAND_INSTR(0x25, 0x00),
+	ILI9881C_COMMAND_INSTR(0x26, 0x00),
+	ILI9881C_COMMAND_INSTR(0x27, 0x00),
+	ILI9881C_COMMAND_INSTR(0x28, 0x55),
+	ILI9881C_COMMAND_INSTR(0x29, 0x03),
+	ILI9881C_COMMAND_INSTR(0x2a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2b, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2c, 0x06),
+	ILI9881C_COMMAND_INSTR(0x2d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2f, 0x00),
+	ILI9881C_COMMAND_INSTR(0x30, 0x00),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x32, 0x00),
+	ILI9881C_COMMAND_INSTR(0x33, 0x30),
+	ILI9881C_COMMAND_INSTR(0x34, 0x04),
+	ILI9881C_COMMAND_INSTR(0x35, 0x05),
+	ILI9881C_COMMAND_INSTR(0x36, 0x05),
+	ILI9881C_COMMAND_INSTR(0x37, 0x00),
+	ILI9881C_COMMAND_INSTR(0x38, 0x00),
+	ILI9881C_COMMAND_INSTR(0x39, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3a, 0x40),
+	ILI9881C_COMMAND_INSTR(0x3b, 0x40),
+	ILI9881C_COMMAND_INSTR(0x3c, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3d, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3e, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3f, 0x00),
+	ILI9881C_COMMAND_INSTR(0x40, 0x00),
+	ILI9881C_COMMAND_INSTR(0x41, 0x00),
+	ILI9881C_COMMAND_INSTR(0x42, 0x00),
+	ILI9881C_COMMAND_INSTR(0x43, 0x00),
+	ILI9881C_COMMAND_INSTR(0x44, 0x00),
+	ILI9881C_COMMAND_INSTR(0x50, 0x01),
+	ILI9881C_COMMAND_INSTR(0x51, 0x23),
+	ILI9881C_COMMAND_INSTR(0x52, 0x45),
+	ILI9881C_COMMAND_INSTR(0x53, 0x67),
+	ILI9881C_COMMAND_INSTR(0x54, 0x89),
+	ILI9881C_COMMAND_INSTR(0x55, 0xab),
+	ILI9881C_COMMAND_INSTR(0x56, 0x01),
+	ILI9881C_COMMAND_INSTR(0x57, 0x23),
+	ILI9881C_COMMAND_INSTR(0x58, 0x45),
+	ILI9881C_COMMAND_INSTR(0x59, 0x67),
+	ILI9881C_COMMAND_INSTR(0x5a, 0x89),
+	ILI9881C_COMMAND_INSTR(0x5b, 0xab),
+	ILI9881C_COMMAND_INSTR(0x5c, 0xcd),
+	ILI9881C_COMMAND_INSTR(0x5d, 0xef),
+	ILI9881C_COMMAND_INSTR(0x5e, 0x01),
+	ILI9881C_COMMAND_INSTR(0x5f, 0x14),
+	ILI9881C_COMMAND_INSTR(0x60, 0x15),
+	ILI9881C_COMMAND_INSTR(0x61, 0x0c),
+	ILI9881C_COMMAND_INSTR(0x62, 0x0d),
+	ILI9881C_COMMAND_INSTR(0x63, 0x0e),
+	ILI9881C_COMMAND_INSTR(0x64, 0x0f),
+	ILI9881C_COMMAND_INSTR(0x65, 0x10),
+	ILI9881C_COMMAND_INSTR(0x66, 0x11),
+	ILI9881C_COMMAND_INSTR(0x67, 0x08),
+	ILI9881C_COMMAND_INSTR(0x68, 0x02),
+	ILI9881C_COMMAND_INSTR(0x69, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x6a, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6b, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6c, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6d, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6e, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6f, 0x02),
+	ILI9881C_COMMAND_INSTR(0x70, 0x02),
+	ILI9881C_COMMAND_INSTR(0x71, 0x02),
+	ILI9881C_COMMAND_INSTR(0x72, 0x06),
+	ILI9881C_COMMAND_INSTR(0x73, 0x02),
+	ILI9881C_COMMAND_INSTR(0x74, 0x02),
+	ILI9881C_COMMAND_INSTR(0x75, 0x14),
+	ILI9881C_COMMAND_INSTR(0x76, 0x15),
+	ILI9881C_COMMAND_INSTR(0x77, 0x11),
+	ILI9881C_COMMAND_INSTR(0x78, 0x10),
+	ILI9881C_COMMAND_INSTR(0x79, 0x0f),
+	ILI9881C_COMMAND_INSTR(0x7a, 0x0e),
+	ILI9881C_COMMAND_INSTR(0x7b, 0x0d),
+	ILI9881C_COMMAND_INSTR(0x7c, 0x0c),
+	ILI9881C_COMMAND_INSTR(0x7d, 0x06),
+	ILI9881C_COMMAND_INSTR(0x7e, 0x02),
+	ILI9881C_COMMAND_INSTR(0x7f, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x80, 0x02),
+	ILI9881C_COMMAND_INSTR(0x81, 0x02),
+	ILI9881C_COMMAND_INSTR(0x82, 0x02),
+	ILI9881C_COMMAND_INSTR(0x83, 0x02),
+	ILI9881C_COMMAND_INSTR(0x84, 0x02),
+	ILI9881C_COMMAND_INSTR(0x85, 0x02),
+	ILI9881C_COMMAND_INSTR(0x86, 0x02),
+	ILI9881C_COMMAND_INSTR(0x87, 0x02),
+	ILI9881C_COMMAND_INSTR(0x88, 0x08),
+	ILI9881C_COMMAND_INSTR(0x89, 0x02),
+	ILI9881C_COMMAND_INSTR(0x8a, 0x02),
+	ILI9881C_SWITCH_PAGE_INSTR(4),
+	ILI9881C_COMMAND_INSTR(0x6c, 0x15),
+	ILI9881C_COMMAND_INSTR(0x6e, 0x3b),
+	ILI9881C_COMMAND_INSTR(0x6f, 0x53),
+	ILI9881C_COMMAND_INSTR(0x3a, 0xa4),
+	ILI9881C_COMMAND_INSTR(0x8d, 0x15),
+	ILI9881C_COMMAND_INSTR(0x87, 0xba),
+	ILI9881C_COMMAND_INSTR(0xb2, 0xd1),
+	ILI9881C_COMMAND_INSTR(0x26, 0x76),
+	ILI9881C_COMMAND_INSTR(0x88, 0x0b),
+	ILI9881C_SWITCH_PAGE_INSTR(1),
+	ILI9881C_COMMAND_INSTR(0x22, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x53, 0x8a),
+	ILI9881C_COMMAND_INSTR(0x55, 0x88),
+	ILI9881C_COMMAND_INSTR(0x50, 0xa6),
+	ILI9881C_COMMAND_INSTR(0x51, 0xa6),
+	ILI9881C_COMMAND_INSTR(0x60, 0x14),
+	ILI9881C_COMMAND_INSTR(0xa0, 0x08),
+	ILI9881C_COMMAND_INSTR(0xa1, 0x27),
+	ILI9881C_COMMAND_INSTR(0xa2, 0x36),
+	ILI9881C_COMMAND_INSTR(0xa3, 0x15),
+	ILI9881C_COMMAND_INSTR(0xa4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xa5, 0x2b),
+	ILI9881C_COMMAND_INSTR(0xa6, 0x1e),
+	ILI9881C_COMMAND_INSTR(0xa7, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xa8, 0x96),
+	ILI9881C_COMMAND_INSTR(0xa9, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xaa, 0x28),
+	ILI9881C_COMMAND_INSTR(0xab, 0x7c),
+	ILI9881C_COMMAND_INSTR(0xac, 0x1b),
+	ILI9881C_COMMAND_INSTR(0xad, 0x1a),
+	ILI9881C_COMMAND_INSTR(0xae, 0x4d),
+	ILI9881C_COMMAND_INSTR(0xaf, 0x23),
+	ILI9881C_COMMAND_INSTR(0xb0, 0x29),
+	ILI9881C_COMMAND_INSTR(0xb1, 0x4b),
+	ILI9881C_COMMAND_INSTR(0xb2, 0x5a),
+	ILI9881C_COMMAND_INSTR(0xb3, 0x2c),
+	ILI9881C_COMMAND_INSTR(0xc0, 0x08),
+	ILI9881C_COMMAND_INSTR(0xc1, 0x26),
+	ILI9881C_COMMAND_INSTR(0xc2, 0x36),
+	ILI9881C_COMMAND_INSTR(0xc3, 0x15),
+	ILI9881C_COMMAND_INSTR(0xc4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xc5, 0x2b),
+	ILI9881C_COMMAND_INSTR(0xc6, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xc7, 0x1f),
+	ILI9881C_COMMAND_INSTR(0xc8, 0x96),
+	ILI9881C_COMMAND_INSTR(0xc9, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xca, 0x29),
+	ILI9881C_COMMAND_INSTR(0xcb, 0x7c),
+	ILI9881C_COMMAND_INSTR(0xcc, 0x1a),
+	ILI9881C_COMMAND_INSTR(0xcd, 0x19),
+	ILI9881C_COMMAND_INSTR(0xce, 0x4d),
+	ILI9881C_COMMAND_INSTR(0xcf, 0x22),
+	ILI9881C_COMMAND_INSTR(0xd0, 0x29),
+	ILI9881C_COMMAND_INSTR(0xd1, 0x4b),
+	ILI9881C_COMMAND_INSTR(0xd2, 0x59),
+	ILI9881C_COMMAND_INSTR(0xd3, 0x2c),
+};
+
 static inline struct ili9881c *panel_to_ili9881c(struct drm_panel *panel)
 {
 	return container_of(panel, struct ili9881c, panel);
@@ -2699,6 +2888,23 @@ static const struct drm_display_mode dt300249_default_mode = {
 	.height_mm	= 121,
 };
 
+static const struct drm_display_mode gpd_xd_default_mode = {
+	.clock		= 60000,
+
+	.hdisplay	= 720,
+	.hsync_start	= 720 + 10,
+	.hsync_end	= 720 + 10 + 13,
+	.htotal		= 720 + 10 + 13 + 4,
+
+	.vdisplay	= 1280,
+	.vsync_start	= 1280 + 48,
+	.vsync_end	= 1280 + 48 + 4,
+	.vtotal		= 1280 + 48 + 4 + 8,
+
+	.width_mm	= 62,
+	.height_mm	= 111,
+};
+
 static int ili9881c_get_modes(struct drm_panel *panel,
 			      struct drm_connector *connector)
 {
@@ -2913,11 +3119,21 @@ static const struct ili9881c_desc dt300249_desc = {
 	.lanes = 4,
 };
 
+static const struct ili9881c_desc gpd_xd_desc = {
+	.init = gpd_xd_init,
+	.init_length = ARRAY_SIZE(gpd_xd_init),
+	.mode = &gpd_xd_default_mode,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
+		      MIPI_DSI_MODE_LPM,
+	.lanes = 4,
+};
+
 static const struct of_device_id ili9881c_of_match[] = {
 	{ .compatible = "bananapi,lhr050h41", .data = &lhr050h41_desc },
 	{ .compatible = "bestar,bsd1218-a101kl68", .data = &bsd1218_a101kl68_desc },
 	{ .compatible = "dcltek,dt300249", .data = &dt300249_desc },
 	{ .compatible = "feixin,k101-im2byl02", .data = &k101_im2byl02_desc },
+	{ .compatible = "gpd,xd-panel", .data = &gpd_xd_desc },
 	{ .compatible = "startek,kd050hdfia020", .data = &kd050hdfia020_desc },
 	{ .compatible = "tdo,tl050hdv35", .data = &tl050hdv35_desc },
 	{ .compatible = "wanchanglong,w552946aaa", .data = &w552946aaa_desc },
-- 
2.43.0

