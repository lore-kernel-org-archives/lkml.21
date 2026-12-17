Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517599;
	b=d6LJfXklAiI6tx8Y3wnk4EZRANCWmZmJyxZTCjRIxsuqrp4pN3B3qNyplu9r+G4ac0aH
	 MmLQ1BCCWFYY50KP2wkPTUAFK2Gr2tWaunSVrYBvRw8LWq43mch/YwV9Cu8rg42byQMxq
	 OPxFb/nGhlkJzSUot6mFS+oBxtlq5CfsPOrPlSDPo+N6pbmjemjPiN6yYD5PqGVAdDceL
	 LUG9EDbudbcpv34PHicLj6NAwFVCM+vwYhuWKcRjwiiIWdqAEI9Ej2zaQvNILu4GsbYJw
	 jOgpk+ZT3pqzUyv5f40KOw+TLIOhYEn0UnCVoY0FTLwA8xSZZ2l6iY5V5/cBOzC6r8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=enV2FcckTbxwMyeuEmVJjuwYCLXn6+D+mXNBp5cash8=;
	b=y8+p0wQosKwywAAAOW3pccNkdIliKKCc82a9Ht1Vta+T3C3+0xSg5ZrbA/OMuK0qTuT2
	 ij2cxSSvcvETkW6LJ3eBBjWqBwjQ6/JBjcNS3gCyi2ByVvJE85LqVKWIFQ/6Nq+zrwVQP
	 /8BXnFU2ke/URQ1SU7eSGUCw8eQml4ROm2G9zsk5tP5ti0ZwW7HPRNaOwahMeqsmpMxnP
	 agJK+G5DMMHbK38u4avT2cYcJWRE6oRrGmercqiyI7Lg9fhq4nkC4YNUCrPqrdgaFoTxF
	 imq1eC5LznTEsjyOx1wEgL8Z5/7JE+PkiSSFMaBrC5CWRPtWVzWMJClLI4cpCnW8+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ttb1gs73;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C15606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C15606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ttb1gs73
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so783458a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517598; x=1798122398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enV2FcckTbxwMyeuEmVJjuwYCLXn6+D+mXNBp5cash8=;
        b=Ttb1gs733DJ+dmAU3U9SiJAwmwa75bk78Qi46ash4u/UDJxKb2bg3x19PgFgDeftpH
         ztOQvd8QY8A7xAW96KGMl2XCI1EpWgPBa2R0SXL7nycx/cepYxRvB6F2zFhKbB2mzHjI
         bdTbLZeZigIHDA8bMFTMIObjGc9qzAVF8H4CbQ71P9NuU79zC9triacQySA4PUG1Cs66
         hxS68T8fZEfYS48JsN+npU8pkyJC8p0yuxIftiiK8aMXiK9+vmbbZSFYceJiA0g9W/OS
         l5TdMqRZ6OkVlRHTvJd3ebOx4hat3szvuLP0379ENdcGL67rKrK5BQEZgpDZ7vo7hF+u
         5b/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517598; x=1798122398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=enV2FcckTbxwMyeuEmVJjuwYCLXn6+D+mXNBp5cash8=;
        b=gCLLc4spZRjLaMkL2M+F14orvLh0AknEL0Kxrmt9fWkm+0JPN4Cl1KFZb+QGX/JPRq
         ontszOKqiCcmi/gAfqjvdBu0QHTqzdFsOc4oLF/Pjchv9krgyl9R7YP1EKINITVC6J+X
         gi5i4hcIAqeec9OEBBYCQEg7+5keiRoffR/mP+xefzs/ZVvWYQfRRxcjILJWRdXClNqr
         SafzebAJOoKknKTaB8sVVSVge7YfNnCiiN8hVbkx+AaJEH7KrVwfZcVEHdgorWhsehRE
         AG1KE7ri1T5Q1ddOcwdL/nTX0zt8NlyM68/mhiA0hWRMq/Ryev86MdrcBQ4fDc2zJ7Ha
         lScw==
X-Forwarded-Encrypted: i=1; AL+hErHrKqpwlb/BTluKmS5p6PhwuHoD7Lt5FvmQ4orYvLCl+/Ep7WcypQJxg+0h4s6kC2sTypZKCAPeEzvEy9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCTqhR2h+6eUTo6YeGr9iF35DoqijVrij63KHiSxKFTB0rorG7
	dgOAOvo0x/g22ggtUqFVnBspRqt1+zHbW4Psp5Mrs+H2N/PkJgfSdI9oeSGdJsF5yIM=
X-Gm-Gg: AZFdTZfaMu71Vyg1C3MFLH6WfOF92Q5n69xnGOSJQvc38rzo4vWKExXc+AODEwKhwzL
	WFhZx77is3B6OOzxNuk3bz7pciaFOJbn2ThiulSUlgWVf75YJOnj396wiSMpXTlvzM12HmY16Cg
	qSwUHcZgTDeaEC3963j/l+/KnWvihAWEnebohQXwIvFhrLxyotdgXsIk+e53t+/PoVOdQelJsoN
	d4WVUeILaHvBPZ/P8vq1gel9ut8ICkVQJAbEZgICua1+obc+sUVRO8GSPaK64QjI4y/ToyMYZ5j
	dvgO7jRYsDvcpJLEZqs+UZJRPIoEno7CMrNnAfo1aMr6H8dbX4XovApijjI23Ugt11V84RzCraw
	T8cv6vq08ESj9xq5nb9IFSOnKZHsiMycqY0/Nvtq3CLs8jmg85TC9bu77obuizVlcbi8v71CSMP
	PkqajqObegyEsTTEn2KiN+isVy+DhD7LKpubdJQi+a/ezcLH8VPsc6UVns5+tRtQuY2Hv5K4lrq
	yoz7nNs4tHZctRtfiubrk3Lxe2nkhGJaWEO2VUh3DcVPUQ2BUwAH7iJ6DleHMsOUofl3dAQlJVY
	cCPinLMg4zR9QqvtNpTYaajkrEzKO/cK1uVzEVELDkvt2ERD2SOcExQC9vrdLgZ3uBG+PJof5nu
	0W0zLNrjjNYOAEwGvE/Qy/iVNPVSPaFgm6n0B95qWYBZyJGSK5RXlSq5iwbAf0Hb3SaRH
X-Received: by 2002:a17:90b:3841:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b96fff280cmr1772830a91.50.1797517597938;
        Thu, 17 Dec 2026 06:26:37 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm17076916a91.1.2026.12.17.06.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:37 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: hci_serdev: serialize receive callbacks with protocol teardown
Date: Thu, 17 Dec 2026 22:26:28 +0800
Message-Id: <20261217142629.2183686-2-shunsheng1218@gmail.com>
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

Unlike hci_uart_tty_receive() in hci_ldisc.c, hci_uart_receive_buf()
checks HCI_UART_PROTO_READY, calls hu->proto->recv(), and updates
hu->hdev->stat.byte_rx without holding hu->proto_lock.

Teardown paths (hci_uart_unregister_device(), hci_uart_close(), and
hci_uart_init_work()) clear HCI_UART_PROTO_READY under
percpu_down_write(&hu->proto_lock) and then close the protocol or free
hdev before the serdev port itself is closed. Without the read lock, a
concurrent receive callback can slip past the flag check and race with
p->close() and hci_free_dev().

Hold hu->proto_lock for read across hci_uart_receive_buf() and drop the
outdated comment claiming no lock is needed.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support library")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU with KASAN and lockdep using a virtual serdev controller
(no physical BT UART hardware).

 drivers/bluetooth/hci_serdev.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index dfa921afce784..e1fdcc4f26db0 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -318,17 +318,20 @@ static size_t hci_uart_receive_buf(struct serdev_device *serdev,
 		return 0;
 	}
 
-	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
+	percpu_down_read(&hu->proto_lock);
+
+	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+		percpu_up_read(&hu->proto_lock);
 		return 0;
+	}
 
-	/* It does not need a lock here as it is already protected by a mutex in
-	 * tty caller
-	 */
 	hu->proto->recv(hu, data, count);
 
 	if (hu->hdev)
 		hu->hdev->stat.byte_rx += count;
 
+	percpu_up_read(&hu->proto_lock);
+
 	return count;
 }
 
-- 
2.34.1

