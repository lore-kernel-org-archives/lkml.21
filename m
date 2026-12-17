Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517602;
	b=Rgt0Fldql81eh7InfiSNtWmspo75x4ZxBm5DZxmmCoVu1a81GS9EYBBHp8fXXeui1vDz
	 NPWu+6fk6TJVJG6j+TqIgo+HYrW/PwTMpPX53Ck8bfiAUWGOmTt3lhUi2+K4+0AoMB/r6
	 mE/TQBfCh9MAVOqoAsqml+2QhJDmlDf6cXD5UHVoexPgm8xP0LdeyrUvh9VWBdeL/DqJZ
	 HQZI2vfdlEXEaTLH+SeoPBU3C4D0GOdJt9GGx2yMX9rOu/53yGRx0DCxtXf8gMYJ507fB
	 1hyo4LHnr2ud9C0zXJ2SV5ifnnPMMsHk3XgKFg8MN6LWKNu/NUskmmUfdXDQjDAGlfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iuXv09a3rAkQu4C3MXyDgnZdRb94GAx2JM+hFlO/I6Y=;
	b=0rExnf75fQGCGLAqARUmA28sU5fxMV5vT+pC3D9YRtF3Gh5F0ScFs1jrrKOJQ3XFqumM
	 QOjTddqUBfBLWwtTXhrdMCZHGTPwvPqM+epgfuW8yIPytOvjIf2WqgqxQ2h0JQ5eWp4rj
	 H4bUDotfUw1baN91ROH7cPOSEbaS7hj8MCL6J/oIewf4h7wKe/WBNtRIVL9Q6LGjB5Wrz
	 vn3ALhaLZCv34y1X00b+2Yot5pa6gkGRAU0qcE/j9KKCgELoqOP0Cfp7Ln9TMbLBGwCUQ
	 0lPuDzM7QEBT+qOzfNh6taMLPy+ip/g6NzHPxTWCTc21334JLsaZb+2z+JFLxc6Obcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPpXjADY;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741BC606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPpXjADY
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so783572a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517602; x=1798122402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iuXv09a3rAkQu4C3MXyDgnZdRb94GAx2JM+hFlO/I6Y=;
        b=KPpXjADYbU+VgvGOqT3C570Rl+5XvFjRvJLgUgO+XDODQQtzwjIEYo1e6fdsIL74jX
         WTs3mxpz9CYDhmWrUP/aq6FirJIEBklm5HR2UJs9iat6tZ/GOmcf05Cg6CZ7HkNI+LSi
         +NAkrUw5nOQPwbs2xfbnqgM/GdB/NeeYdlajRe28TI99UKavI4kiJ/09iuAIAVikCzf0
         uq6QwS6+Ml2P6Tkdzk9eh1tJrkARGxsOVSc/65AxYEPk7lVTIELSDiiitqVQyEoO8eGn
         xS+OXWvl9pnW2a9cRK6Iz/nlsWCxmGNNQDZlZRs5wSlnVrXG0IHd/iEpeh/Z59vBurB9
         JCwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517602; x=1798122402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuXv09a3rAkQu4C3MXyDgnZdRb94GAx2JM+hFlO/I6Y=;
        b=Jb3WCMjSJ/lQ2fsfVivf4y0NiCQzYvHZXBID83cN6koUBYQwsnw5UCqdu1gj5X3d8M
         JuRiX/pgJTpG6QOnafXWUO6qqHeOvHW34Fc7/fBZTecE1GQ+j5qba9b52ptNfSi6VVBg
         PONPqZqgtrU70iIRu+IM61xgQlhc68AQZdygp+XZD5lMU4Wxj6kKz7b2cPI3Ci8Wt0Tq
         /tCpTBPCj9XCf3gN8v00GxBRp6iMHqj064OyK56U+487nc4w7INkQ9MYr9dbuX1pbb0B
         hk4mle6rYqHH7B47oRl0DYzUsbYc1KnQYSvr03yfbohNw7JTWot1sK8t4HmA61buKSkh
         tyHw==
X-Forwarded-Encrypted: i=1; AL+hErETW8zWwHi8kI9IFtCO1ObO89H0fP1+mbwnU2Xn0bFS5sJXYi5kkglLvr/0+iifWKEBvA7+dWtaU7LOMB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7q5GdI2dUG4THy12ZSeqAkdhZgsxwgI94D8kLm40Xqbz4hEd
	Bs5AethYLwNX21c2W46f1nBU3vRD3rVbhnTsYiNkrHZJSxUVSiyP9kOO
X-Gm-Gg: AZFdTZda63jV9CRxAeLGa8l5DckULEfwxnQ7GM4501hwg9mZPSxjangsi5JGwGZxQPv
	RolB33QpKDsv0inQesMW6eG9PWRReniHlW/ecauB1RE8K3eDKrXScqzqn1YgrzGJCSRm65/uFSa
	Z8FHcCAmFnr9tWv/KCI3nPH57aKt1FEWqhAQqVwkGC+eLGiq5KyqnBXSmcwNGbuoHbpyoOh4qGv
	h3OdRS0LrgShEldScpHCllVW+F8sFXRGLrlFzKQyfoOaAO/4XGNFoVjaf0brEjqmrNQ6KDMGHSD
	hVeQC/lJS5Cca07w1k1T9Ijdh0VZ9gkK0AisO3YK1miG2D1n5aBqZ63KP7RqZgqBGd0cwJhsAD6
	9Kcq1Tih4cf83L4AlRbYrwHpwPP5Ajeb76hagHQ70VUpAznaWJYw6gVa+nnFthCbv/9HqP9XI+y
	y6CKUVigx91af2BimEKRH1pYkQjrtlieuKEWrFZMpHaMx3AFhMKdQM/Hskp28ODhstQddg0str+
	eV3sqa/WmzyZ9Pr8eZrCFaxLnAUH1FSkWTt1DGp/bY7T1T2y+cKJ87YWY68cD6XEL/i4hDLj8Mt
	ztE7GcKsH+dxMhmzxE4h123GdHr5MnCMSxqKHNVsm7giomTDqQyvJTQrv4gX0ryRXJa6G1/ehi2
	HUdwz+s4OZM7GKwHk84nklIDmh1dx9BhAOJ0OPMBigISPKEYjITSqfiUYvtYb8UuikdD2
X-Received: by 2002:a17:90a:e7cd:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b96f55b4f5mr1586982a91.3.1797517601726;
        Thu, 17 Dec 2026 06:26:41 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm17076916a91.1.2026.12.17.06.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:41 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: hci_serdev: initialize HCI state before publishing protocol readiness
Date: Thu, 17 Dec 2026 22:26:29 +0800
Message-Id: <20261217142629.2183686-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217142629.2183686-1-shunsheng1218@gmail.com>
References: <20261217142629.2183686-1-shunsheng1218@gmail.com>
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

hci_uart_register_device_priv() opens the serdev port and protocol and
sets HCI_UART_PROTO_READY before allocating hu->hdev or initializing
hu->init_ready and hu->write_work. Protocol ->open() callbacks that log
via hu->hdev (such as bcm_open() and aml_open()) therefore see
hu->hdev == NULL, and early serdev callbacks can run before hdev and
write_work are initialized.

On top of that, if hci_register_dev() fails, err_register frees hdev
before clearing HCI_UART_PROTO_READY under proto_lock, cancelling
pending work, and closing the protocol and serdev port.

Allocate and set up hdev and the work items before opening the serdev
port and protocol, set HCI_UART_PROTO_READY only after protocol open and
quirk setup succeed, and mirror hci_uart_unregister_device()'s teardown
sequence under err_register.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support library")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU with KASAN, lockdep, and DEBUG_OBJECTS across serdev and
protocol open failures, HCI_UART_INIT_PENDING registration, and
hci_register_dev() failure unwind (no physical BT UART hardware).

 drivers/bluetooth/hci_serdev.c | 41 +++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index e1fdcc4f26db0..3802dc609fab4 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -344,8 +344,8 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 			     const struct hci_uart_proto *p,
 			     int sizeof_priv)
 {
-	int err;
 	struct hci_dev *hdev;
+	int err;
 
 	BT_DBG("");
 
@@ -354,26 +354,16 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 	if (percpu_init_rwsem(&hu->proto_lock))
 		return -ENOMEM;
 
-	err = serdev_device_open(hu->serdev);
-	if (err)
-		goto err_rwsem;
-
-	err = p->open(hu);
-	if (err)
-		goto err_open;
-
-	hu->proto = p;
-	set_bit(HCI_UART_PROTO_READY, &hu->flags);
-
-	/* Initialize and register HCI device */
+	/* Initialize HCI device and work items before opening serdev/protocol */
 	hdev = hci_alloc_dev_priv(sizeof_priv);
 	if (!hdev) {
 		BT_ERR("Can't allocate HCI device");
 		err = -ENOMEM;
-		goto err_alloc;
+		goto err_rwsem;
 	}
 
 	hu->hdev = hdev;
+	hu->proto = p;
 
 	hdev->bus = HCI_UART;
 	hci_set_drvdata(hdev, hu);
@@ -397,6 +387,14 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 		hdev->wakeup = hci_uart_wakeup;
 	SET_HCIDEV_DEV(hdev, &hu->serdev->dev);
 
+	err = serdev_device_open(hu->serdev);
+	if (err)
+		goto err_serdev;
+
+	err = p->open(hu);
+	if (err)
+		goto err_open;
+
 	if (test_bit(HCI_UART_NO_SUSPEND_NOTIFIER, &hu->flags))
 		hci_set_quirk(hdev, HCI_QUIRK_NO_SUSPEND_NOTIFIER);
 
@@ -406,6 +404,8 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 	if (test_bit(HCI_UART_EXT_CONFIG, &hu->hdev_flags))
 		hci_set_quirk(hdev, HCI_QUIRK_EXTERNAL_CONFIG);
 
+	set_bit(HCI_UART_PROTO_READY, &hu->flags);
+
 	if (test_bit(HCI_UART_INIT_PENDING, &hu->hdev_flags))
 		return 0;
 
@@ -420,12 +420,21 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 	return 0;
 
 err_register:
-	hci_free_dev(hdev);
-err_alloc:
+	cancel_work_sync(&hu->init_ready);
+	percpu_down_write(&hu->proto_lock);
 	clear_bit(HCI_UART_PROTO_READY, &hu->flags);
+	percpu_up_write(&hu->proto_lock);
+	cancel_work_sync(&hu->write_work);
+	kfree_skb(hu->tx_skb);
+	hu->tx_skb = NULL;
+	serdev_device_write_flush(hu->serdev);
 	p->close(hu);
 err_open:
 	serdev_device_close(hu->serdev);
+err_serdev:
+	hu->hdev = NULL;
+	hu->proto = NULL;
+	hci_free_dev(hdev);
 err_rwsem:
 	percpu_free_rwsem(&hu->proto_lock);
 	return err;
-- 
2.34.1

