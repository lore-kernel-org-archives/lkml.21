Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012845;
	b=W+tYRosOyOJllSD4RssaQh/H8T5jQcyT8bkTPWxWIzdKmtaiP//n0ySFD67WEZe4zWsF
	 acGQfxT/kyNPqTbg3QH8YDdFqVRCYfujFUbqM8JR2pEh37eAPxTI5hYy2QmNobWZGZAo0
	 MeGvq2gJtG6KyzTnuYbRu2DL4R7Wh4g5LNvLBxlwQNDumyteZ/EZFyrI+1L6I71X1bK+m
	 S787a+MKvosa0S3N7Dz8PSSy0NzeXzBxnqYMffQTiw/kyvEK1tsIt+6E+7Z7gIyDjzQTL
	 M4FmBi3FGnIbnyFQDcBKYSlv0AfVfasG9bC8DtkzlR8/SpKc7UizzFxJ79RgNsY0muQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=FOk4uC5Ig0PIhC+EdPiF84WQ8PS4KV7ekkKkaxIu6MZiGcjETRgq9wdPzOhXhsHOtb/M
	 kmxufqPF6BlfgwPSnU5VgSiapbkdpBpaWMi6U3f3ghZdRntkhy4dfxqLbkM+1NEtw2B8Y
	 gRCiL/TejCBJS1whFtWGj5CRGbYMv79xp2mDEuOcvk7aUyIOdbEl5XF/tpmU9XbcQhuxu
	 ps6jTSLBt1+f1O7ryl1L3tW5Je7LbQWj75VncSkZ92m3wS3XJa2imDmyNGEMrQX5YXEA1
	 vkxIFr0bQfDQDKEIvpbiF6sCj8HPsYNZm+1wJH4L9Z9Q2JQP+rSIXApJcWrap7wz+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYBRE+CP;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1449A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1449A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYBRE+CP
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b76e3c8cso674347a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012844; x=1797617644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=uYBRE+CP7YWZ29J54Bwv4vvr202G32zq7ktSTm4wJKxek5kkIrf14D4kWTzcGBm+ME
         +zJ3qp/MIayUZOd+jvVg/O5IY+YYpWZo5lQTKD4rWfoWwc4jQmPsAStD6GGdqFGzxaNc
         2GTicmlpxt5R32RyWju51nzcaq9/vUoyTyJmUTMQdaFpuW7zWPt7XNHfElP1769AjmET
         l2siyCfwlIuGnouAbH4+OccqzC53JmYKTLMt/zwrRwzfBSnZV5vOpiI6nCtx9WNgj12f
         FQYbTeI9jyzKQeqdyZAV4NYEKvaH/FP5gLOpuRxeA04mL7pXujg5/lZpgfIxX4OBZSqP
         VCQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012844; x=1797617644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=m/bTuoqCr2v/xTxJETN95mKcE6lV9W+/nPnUeYbkgNmmSDDDpNejTA6aTtNE9TEJlL
         dhVqJbe+K/4yL7W13V6rxqmlx5AQ0k0W654RB9U+3co3fDUA3EMzjhaKO9RiS4zPLppO
         Fr/Ycj4f+AF4Y93liNJK1qBOB6qiuHQUE8cs1mU/pprGPQzxtUh1m+MXSD5zDIGlHHqE
         Yt5jWkem7UZU7uCVC22ve2rWZ8CPIIdWfo0faXSOCm/1yKfbLPXmP8Hb7RLCYegQ3cuH
         oTAlVqyo88ucrs6mFKW4YBo8V/GUsVtbdDJKUzh/n5CjKAaCZK64/afwBDMVRMNjDxdr
         4mZA==
X-Gm-Message-State: APuU4Z/P5Coo8pwLLw6vpxDlYdXXIs47L5B4WRJ84jvEEXfddwyzDCyN
	i4ZxMiLFBhkNxMNB7ZnGeGwpzlkGuJhI0tFEY4Wj9Ky85iXMC+fqyDRj8eB/u3el8Cw=
X-Gm-Gg: AZFdTZdLQvwGAds9mdku+oRt5OiRuCSrbGsMaqR+If091yzw4sGbg+ozsRTvLhKYe2e
	v+JArCtEiIwy86zNtVMIUXPcneH+V/4V1M+dcgpR9yRCv+d/S4LPHFGAgFUCO4+CBx/Q2pRufoZ
	OQMGmecyPJ2hLcIpJAucX3IoJGqqYL/BSJ83ZoUtKUrTfmG/K6hEK8DMUeOTu6JMn7U+O5qdLfZ
	hM0OG3/qpINLHyoukgbIYszxlJzqNfDoli4CHSvVoIDAvBQCRtSIl1gdLzDxSaRwibR+GCWmO/i
	CGgafzZ4CwykDLLpwTVihkeoGLWf55BmaufuO8Bd9G1PsNWSjEF2FqT/bWu3b+kvKQKYiYk4AtO
	xvZzMd5MdVm5+q1oVtHkaZzfpuSTtbKHRaycwO+z8zaBtRisJbVlv4YVeBnytUGKR/ouM89Nx1Q
	o3VzJwGa/t4M4Od9JZhg+sGmSzd9FqdbfGvqEDXp1C08tajJ8/kVhyYe/KZefhwau4K8e1UDDIh
	V7FU5i661RdOqXO3Ia65qBBdi+swvrlgrZUDe8DmyXpvfgVNf8xk4mog1BfiHDxe/jbaz8hD+k0
	SBs7abk/c/W3I6d4uorFuGaDLOJXgQkbSWxyR2TGczC6zNQph4wdAiCrIue54eI5GuaEIPDw+mD
	B0OlfCWBFNi4ecyVffmF8QWq/rr78lh8S5uSEYXMJp/L/z7SNrEs+kPjmjTgHyuh5gMRatAqayI
	KoNm8A453LEVYcugAXoO0IyAfrIx3Z3WfZ5/PcKqQgluSIKmnDH+UhBVDKxxXow7lpnPNLDfqxY
	1o=
X-Received: by 2002:a05:6830:4421:b0:862:bb95:4137 with SMTP id 46e09a7af769-8645bfb3c20mr3682669a34.12.1797012843720;
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:55 -0700
Subject: [PATCH v12 04/11] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-4-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

