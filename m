Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533934;
	b=2xD/WOsAo11VIdpPfFytHwKNswdtpS79YsY9E1kV5ZZ2qfJnx/ZOXQmwu449EnuM8sCs
	 F9rQ6mJfH2MC9GTzwVqKldWd3O3d6MEFSgY2BC03+f8N6tTQ5FFD4nte5DJJCp4Fzo1lv
	 Qsa9ITibLUH++k7Q9KOaf2Ut9GXkRgiTDtYJeLp7JspWsKHcXTwvCqF4E8RO+gvj8dxKl
	 2+K884AfYXzSvd89Qop1ih0esWfu/GXN+TBU3P2z64Krpm5XchekeSpFv2xV8MJSROXQa
	 k7d7aF1ZCO8Qq1jns1HfaQZ04DLxFYjUtXzdZLqYIUdxbATJZ5Qq83kOdDn0fLM1yqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
	b=L/Jt41pY2i+5i0Dr5pf4SY29+IvRVW5wA/cG2jcd5XOk1aV0AZAZNLy+I1pO2hat2kT+
	 Wg3yVhG9qw+lvGQwo9vdj0NG2cg/P2nhdo2DxRxQscTXfPX6q8qD3QoQ4dIB9jGe3ejX8
	 v5Uifzf2JoryNU9y+qNCEhuoiSUt3P8D79lNs//5EU/hUSaUFty05qs93APwHFniuq6St
	 A4Cv7LQz6TsbZtBT+0qwjIjXaw2ezUcd70hvRc8UihveQ4BzUfUjuwCbzVG3Z+WOgONF2
	 jk0m4KWSBSuH2TCJqM4+0y0Ufrc7d55rbp0UqO+Qfq9UQIkuVbK1e0ZHwH+cP9KaFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfS90OeU;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F6A60A3833
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F6A60A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfS90OeU
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-844a8bf7e25so626931a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533933; x=1798138733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=lfS90OeUrIwMqtxN/yUhOvGg6oTeLBRyz19ByME2w2MEWVbkR6SMwRzFV8Kv0we3nI
         DM8GfWcAOb4lQT9knaopIjMlRp7NqtBx6MnQ5sUpKex+sYq/Zip2csgEjw6xKiOO7kq3
         CwW60g7ImvFDXv1HTJ5ng5tUPOunYS6/+Vx1j5DxDsYYaXR2RuAMepVsciZbAOGHabor
         nx/hI1MzinjWd2NhkZMC/4mmPmLJhv+lVu+2CvWiYsM3bMP5c2B3r65iIw38sllDOYUs
         uRMBXYE/0yUfgAiBjtzWd4qj9Bkf5vwwkBil0p89bGvvjW9RypGlC8UZDlAO834cSPIa
         q8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533933; x=1798138733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=KGVwku4PtHnvTjErFB/xn9Fb7EKl2IN9Mr02bk8iQ/elEDqRPbESiqDrnBiHLpTOXN
         a9W/i93xlYhEQs8nYJP97gAUQ/1elmflvukZHeCtsEtW+0C/YPwvYNfCCcg+eEYh/OXP
         9844qGIK1wWRKK/ShR4ttkG/vpDYXbwD4YTYdMopII9UK15PmUtqu3otRkcyEK7Ro/5G
         AiMy9nPKslAA9dxjWbRi4EY+fEkBlJHX6QRGWYdBq4yJK37SgYHCfo/Vkcm4skcvCcPt
         kVBXJ5w24ftqG8rmmI8/IEa6eV5DS5+wQ63XiUs/of5ZUpK2bd30ndSaNrgxpm3+D5in
         mYzw==
X-Forwarded-Encrypted: i=1; AL+hErFkPpOyt26RdOSdU7Qfpkvod544yq82+HThu+cG/p6Xwa7sXjjhV1aYtcburXmltI56qd5sxjkdqEmvJ4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs+ghuJXGQnB2CaCmBDmq0+3P3ofV8OUn3PcoDxD37D5p/wUly
	p9GLPc7qBMIRcRjJ26DrJ7xbvSkaCOJQh4xJVHJbzPhZiPYwxatqRztT
X-Gm-Gg: AZFdTZeAX7FF+8ZUAYtmCmMjEYrM3QNXZ5YZDpYtq5qWk8lXloDAi9SKfBWeuAVVvld
	dIMRSzZL87jXFFTj0fL4ZnAhyBvkn+uaZy4vbhDxyMuLjB4185+D3BMdvcaJ8OyzamoyouhpXrd
	3QB7zYC+9s12lm+TIorpfAgxaBFAdYrrHmX5aziRHF/f1guS8vRuY0z7bwCsHsjOQVbmAA0Kyi1
	Zlb4grPfmyY0jq35STO0I+OVOgu4Hquvhb7qU1Q31s+y9nfmZ4NxI9foOVe4kg6nDMzClI0R9Kf
	ADyZKvL4yxip0Fs7zO+3B1riLsi6XlcWRt3GsYOR/uBAXs8QlGf0dc05zmvQfsXI5GfdRPdfw5q
	KT39fh6yxZaEg7UvvWZiO3aSfiz4vTrth7S3lmSfz+P8Kh0QqdYSRnGiTAS9KsyHljNtnqJMjFU
	8XuqITg1qDzHohhyfQ7HpdTywGBreaCKfuOYtyyUYH2U7si93Ge/0KjPsaRgevi9u1ix+RDuvNv
	WS+nfuXnAdp9uR4ImZ05AAkWjGasCxUv8NPLPcNbmUF7e54uDz6bt+zQa7IkfAnDOSMau6/Jcmc
	6wlpbkc1qJ2N7+sBsLwP2fdQU9mD5p5eh8Dc2chHLKMevwx2wiOFP5Q3tY7ooVwNabYPBGPzaRc
	nL4g7G4YnIvmRcEvtt6/OF/4C3MCdyiuCOmXPKRdcARlaXXQ9+EBFIhaIIu/Ny/Ane+NPTglpTB
	3vs0H+Du/NI0zz0VCxOc5W9gFF/frpDGaAiZiHhHGLj1x2eGO0LYV6fnBBu4N1Rn6JsrZENUqWp
	gLq
X-Received: by 2002:a05:6830:91b:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86630421af4mr2196251a34.18.1797533933256;
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:43 -0700
Subject: [PATCH v15 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-12-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index ac93e47f152c..0723f224aae6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -702,6 +702,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -982,8 +1004,9 @@ static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

