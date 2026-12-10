Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894635;
	b=Vn0amoSwkqzQ6MRUle1drkyvaGcahXTwFFCvDYKPLSuT/tBhhyL6dsh1ZsrhrIfX/PCT
	 37P160MFHABz7ZkZGniixQ9VzlRQFynsGr7oTw8qwuqnq6x9YdeY0eKO0HOZeBJOFoyDU
	 w8OmROMiEIMYtNkjNQdiX6BF/dNFt7/yL2V6O2nYfnxhiSzDgc02ISszDZenHdGJqwBJx
	 TElJg8vBUolOJmsPlQIkuZsZQS8gTk70wgh6YgTvPUtzXoHNU2LYG71K5e7jLV5YHBapl
	 Q3zfTnDrKdjEvgYoLYNE5LFJt8qC7ibXJW1LUq6X2Zrf73GDS88/FBiiZGqhzbO7hsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=Ect5EU7FyDsy35dfAJ74Y+aSralZJVT28eDdt6EuTjibeu8pW8jALoIVn3RV1q1pEd7+
	 IqvDbApuCP/tXUwnaZimuW5CU7aIkV6l/7jednANBD3MCs/scoBv9WTjVJPUtjukQtxvk
	 cwIceMuaD6mLAmr382Vyzo3ED+Yq5eF5F+mY+mDekKruwCJEADaVhzrE63kS5BXtoP9U+
	 pJ2xGN3US9Q9wiYUrL/0xxW/b/XQ9AQA6dwEGje2k7qtkrbpQgGhpFT/T1U+FQrZuvQ7j
	 bY6hf+8vTx1gFysgAN5k89/07xs68INuPdKHmmVExUoKs97du5hc/Bk8RVSsMvs3mZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX2imDYg;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70921606A699
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70921606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX2imDYg
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b090e41eso1037579a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894634; x=1797499434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=hX2imDYg5Cl11I8w17Z6xTE0fOTA3D4ETKTA4Pxnn0CNYhmSBsL4bI+Qa1RrNIu42K
         1MfjLg5N7v02eZTgaEbirOxuWsSMeHAIZXkC8WGwIpQWcj7phAV7lJeRYdgXEP/PDd/z
         qaV+KK/6pTtcCyFyVbHp55CGf3r+G2aC3fys6yeePYGE3dO8GgE1FNPlGXU9pfVhsx7g
         qopibqEYfbS+bHqVHwaXUUP47R4uyHVAKq2w6IJU1WKaWZoem8qviy1o5zpwetQjVRGR
         hhKdEM97TgKmFkS9NtLUM/9W3N83WQWwNBfoYS12p8eRPigSPgMnKtn/oUULaGBfd6kW
         XHWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894634; x=1797499434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=XzhhqzGw7RAGbLE3xyOH13NWN0TpI4f21IlbQsv10BTM9TibJeY1gCiX2FQ/pIY/nk
         H6zixdCziWTTDBMOr1og8A75wgOgwWG1yCncK5hCSedLi+NREfIR9L4SyOrvGUgNUu5k
         WTrZAPADT/Cpk9nwbELlp3CpMN6ayvi7XSSJJYt/c3YrrgYZPVx9m+bAi9WzvTm/5roi
         X3/K9uL+KrA14++8Q9dgV8FcUeJ7mbSPb2nwkB4/9reX6q08oIz6fkbieGMW5q6Yg84i
         6gbfPoIsr4C8PJbACDX7Q8fGwOFcAtuQd/QTY1/XvfsiVPuGVRS0zVSS2x1MEg4L8c5Z
         EzTg==
X-Gm-Message-State: APuU4Z+u3RbVv92JvrpXq+rVyxUaf1IVi4CrrtFUM6mAlfAg5ioRzTDE
	YvuIX3ADulKNOx4yKwMYccrNB1D2Y2Txew4DKXFK+83azzlTAP1zudTo
X-Gm-Gg: AZFdTZc5c8CCmGJYDg7MiSBNRDAZQ7gpUlEvzBO6MAFUbeaLfEwoJlJInrEGFuPOJt+
	UHqyu1lFHH7QGweahGKQTLAERaM5+S+I21j1TdWvOCkJuFEUGcyNFhEr4IuUe9G3kedAodblBYr
	GPu4Uk750CtSrnfTZ1SFfsQo6ALgFdKCrwZN7AwgFxgYmu75YRhNVxsjFT8aSAVCApjOyBnjXMG
	2XKdIZJ6bcVXqlA6lI/cfZk2ybb7xsR6KM4Tg3h3/0ztuior7QTTdwQKb5HF99HO484QugfUcnH
	Yq6kfjoplawUXBVxRKTcBVfL6a+Hie2Eg4sqUtTBg+6R3qMKaRSRNJTQryHGY/Lc/rzNE/2FPKp
	jsVZei76I4I8KqgxhPuaOqAyc7qUCMybPenMCfMry15X/Bo//eAOrs0s1H63NybFlYIlQiqN0MQ
	ZmaLlWXYx6EUSHkVTXnQcR+1lmxMm5BFntrAzYzu+9RHDNPWvWlJSyA5FUedP/V7/YJTY0BYWac
	mLCy/rHHoxuu4oqQ+ZRoslurhUx1Hq5xheFH5JZwjWjyZUcBTSzuvDh/pLMymgUuXkVwNGkc2CI
	C9x9/27Lkdz9Br4f0x9VSObRWD3/a5V8+ytfvwCQCtJCpSBAZuJBubJ+5eFE7lM3bC64Wuoxx9g
	HlHH5eeh7wheVZJejn+Wqa7RFxpUJR1HpgS7oKFOdx3FW7lr1RyrZhYNeNnexW/NZ1azF9n8I2v
	FkCufnE05tFpXbGqWh++ycAZVqC+zLNlJ+BMrYcfl2hNV0hNKF463rn9lD820RE3gktrqsjWMQ1
	y0=
X-Received: by 2002:a05:6830:6815:b0:864:5046:a40c with SMTP id 46e09a7af769-8645046a4c0mr1336632a34.30.1796894634363;
        Thu, 10 Dec 2026 01:23:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:03 -0700
Subject: [PATCH v11 04/11] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-4-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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

