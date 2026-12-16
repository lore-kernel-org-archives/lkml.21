Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391755;
	b=WFWmDiAS+bXjtXB4ieXgVLJhBr4m7cDTpqiEDbBdmpFWf0rTfjjlVGGQu7MANuCa4Odn
	 ouh7K/JA4OqRUyIo0aaaEQ974MufX+haDkntYViW17yAaEr+qJDxSwoFF0MtfZ3p3Zm4Q
	 Gr842U63r7cKgqwo/mwBbqaOdk5sh0Eva1quZt9yJncBHcbtCnpL3OKd6w8zRAsDHY0qH
	 ghjw5pklnMg0z44xwbENZ2Eo7+8qLUJnHLq8N7iJbhaPdXpQfwOMaprCeBgrphNl2BlRx
	 5tKKhZfNK+L1WOdvOfanIaLpxVd4dPF+N5oS7It7t4PO1E9XQ65RN5EU0I4ERQCVLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
	b=I4IKpm9NuFDZYC5b1l7AObRLKGLbLzVornOG8hNsiqpilynkK5bfdFbM6YL4alTChVXm
	 m0sjDnwGmvaMYK4TwIvJBYdEoqj3QcZ0zwJfSc8zW/fjtsTagSkDPY0aE78QKrZAX+zI+
	 i+DsCDpnpkDLgd81HQ0r7UXEjT6yAXBnCm/rZRACtXt3AAh/Oh2fKVe7TQWh/wY7pcVEi
	 Kz1CA/IGB40Itg9xfD3pB+qgJKTvOdMzFAr1I+Ce/W8wMSe8SDcLMdHJxPfrGltlQax/d
	 krFCLkXhm2Xebwg+PZbTJ/DT1BybpcqxMgksPIZ9eLsT/rmHG+pYrebeCI0sDzEFINA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TW1F5kE3;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02016606A6A7
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02016606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TW1F5kE3
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86621a2b50bso17056a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391753; x=1797996553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=TW1F5kE37/QnMcAzYNT4AlC8ZoJIH6djJw4eGy31W8uvcCZuMQL4ojPVqI/froLdwF
         1Bdjh42QsSNnbaivC2809HYfIHzp+MPm0+zyd/uXQmbtNgqi5fOjiX6WnVbBib0htLtB
         /8QsqVvVkVgICkKbnBh+7OfNUOEmGJmp1RsgZ4BxR7QcLuRhBPjvLdpPcJYOet4Pl6cq
         jACj6Dv9k8cWKWBYQlqAHFO04IBWrKOxKtLnfpa3xWkPwoj3erqWsV/pibnUVpv/iJ/s
         ga3Q0yiMUiS7JEztX3AbhkkjhvLHCXhbYUivGJ9BlDWv/DJ2nQv2lEo0koGIwkDtrIw9
         WzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391753; x=1797996553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=JxcQ9TXLVAeEgcBeZ/kvco8rQmq+8vLzIHIsx2LMLoMnMVDhqU8ldJmO3UbeMR1zTD
         WaGem1oUQ9Tgq+GHH4/jPazQHKUaUSpfyfFni0Fq+1lCDA1kMQQt0MeLHEJJCtkBhJ1d
         MCX/qXEqGKUuFiM/IOMvtIC8VkZzQj8PYygrVF5T0VH1QzdpRQ1OxrAfsZsrheeqxomY
         Aohtj2gDJROecOq0hPsUMMYy6kLKe4xHkYt2o5ag9MA+b7Lj0JhnBKlrJmv2NbluOG/O
         7+5LX3HrLwrcGvGHDICL90fqbsl3502Rd6tHiJtk0g9uBherbaa6sVAMucD33uJAXXLl
         m7uA==
X-Forwarded-Encrypted: i=1; AL+hErEAVQGv4CF7SfAVNzwJ01K0pU33u9E2yQ8Fvk78aJFUyVwFc3QhqfLSaZC8J3ajTlki+tc5IBmmm6aUY3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8jmVgOxuRqOVpKtoNrxV6qcS/lI1C+9ObvSAweTNBFmbP3Aqm
	Q3gLfay2Jfa/kzIIz8uRwCgMlOnHvR1l7YGpJVqUjQ5PExkg92KX9Nxp
X-Gm-Gg: AZFdTZeS3Y3DFDMQjGKXPhRNlweTgRsrwFGs2dJ3j40nQcIuWzjDR4ApfJnJtRHWLHW
	Hak+ZTUVPKIQOXcPMSPW2l0libN7dIWxBTgYVUzirM25qcwa+UYCvHGsRYq8dnmWtGfQYiL0G1u
	sk+kLoU0HMtb+sv/meLYe+Aw8GVfUC7eaqegfDaVELUIlHXFROIMb2zhUjU2NzT2WfQB3chXxvu
	3jTMxwzli38BXXw4dhsKV17avl8kAvmRDO47cG0nuUp/e7wRsB6969fJ1i6cfC/xCPFsURUO7BL
	8NtyAS8/jGZtereLNqXK1wINx214Ss73cb1teKeK/W0vr+aYXiOwTY2lP/AtVq9QVK5dOGHAX5A
	jtVT5l4jNR3t0yZ5cHolnk09zgNbtoeMwO4lIf9TyL0sE4rfmqyAzbTwYcJmsGe2KU6EhAXMw9+
	/AEq9XrnQcAZ5XvRukyzfWVT3tWzSDCrW+f0MRkWU2Az+cE/yPlqo2mCYvy+6tADNQ16bSPpmgp
	POs9af5Pvoxu6QE/aJbSqcW5FiPHVjW+B4G5vb0sGx7y9V7BLrO/HVWsLURAWPVkaf+cdCzqc+c
	/D5wnAvLA9QPP5zUH0HjrluC6lrwfwC1WPH/PTcIBc+3clmrrJVsCaGTDxwJw3DY+dO9zomuZAF
	2J1sIxS9cq6t9b5Vnhc5egaXAuePlsHZgPrmTd0cw+kuj7tP5aHSXXFfyS/8YoMxdbkU9EWhY1v
	FYQlyM6r1+CF/+QVdUExtFXFk/GFNJ8ZQrFvM+5dxb1EL1RqFhy559o2YIpXFODZV75uxv+2TTF
	tE=
X-Received: by 2002:a05:6830:438c:b0:862:c6cb:2e1d with SMTP id 46e09a7af769-8661cf25445mr701455a34.18.1797391752921;
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:02 -0700
Subject: [PATCH v14 05/13] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-5-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 7c337a03ef4b..1da89dece800 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -70,7 +70,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3be75d2da1e0..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -258,7 +258,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0d7ffdedf339..39e86b3d6eb2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3043,7 +3043,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3064,7 +3064,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3081,13 +3081,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 59e008a4406b..f2bce9591125 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

