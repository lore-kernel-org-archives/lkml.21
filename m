Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702947;
	b=CUpL9MYnGn9skACyHK+IM/cmqvs4V/0JRg1XseXAuSePB5X3U7ANB9tceSqXg5Td04bX
	 h767JFsH97tduDYz8+o3DEzFrKnd6XxqVX1b1xEp9tdIPrwlH7PXxcRec7hbcohJlfh2I
	 jFieja5w1HydIC0FsNjgb4Kxy9hOy1XK3Ssc7hsJeYmdhxEcjnEv/HcvyfCbw4Il3JYQz
	 95IJIdqs24Sp4pS4q0PbgZJX3PT9S4aw4GBQWlXZp0YDF9oEmsswCwBcBGx3mZr5Nl2Wp
	 0fnl8ZYZ/pL0mXjVfs325jEQKc8GNt2DtemlD+ahP4pWdOvTeyPr5bpWXgYu/0KTWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wIKuRr0jawPWWPCYjrd1zG6hTb8LXA13qOpsSjeIbaY=;
	b=yVZaUGCjQkTdeYBZzx11utc8g39HXg7NwyHUDciypwESkohKdoalSCesCE+1S8HZDZLD
	 WIgeGOaCcX4ApfcNSmg4PzuMQJugGTwkkqH6bL4+KxF1slHSUFkBQKMtNm+xTKTkV1se+
	 2lb9eHVbs0X+r8Bg4X0YCU1nKVOc3F6POjeprg/kswBXO7zAKMzaLDVVK3S0lfI5ljvjD
	 CGYNCOb/tU8JibLpri9zYrMy2j8AUuKlmJH+CqZIMIsXCgMk75QnL5PZ16FYgD8iShXiJ
	 1fcvEi6ZKSTdIF3CiUnUuFcQd9299+DlRDcAqc/QvAbYNEEvZHrV6ngI0MgYFsPmEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAkmGt9j;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB9F606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB9F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAkmGt9j
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so690495b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702946; x=1798307746; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIKuRr0jawPWWPCYjrd1zG6hTb8LXA13qOpsSjeIbaY=;
        b=GAkmGt9jJ/OCKoomxIUxTS0xuj4jPseAtUjDRUHBOuURopFNzm8+6Gy2s3RwXKMd7J
         my6LaE/70pDeahEkN1iWwQW9SHS8Aze433myVOlehQK7M6FjZnFHFXLUDC474fk/9HLt
         OL7P1alYpCdwuoMhgW3vLkF/3zRu521eUvDVeqSpQJMiZXmeT80nBRjhOJlSWtSqBHeB
         V/Erb1W7r9xUg7grDZHu5+IORT332XH/rzJScTIcV/tQIWKE4QJekkaJMFlVPQe+bprE
         K6/p+e39GQqs9Gkd8rGKqmtUGOUJhAIAf8gPUm3AQerImWQ3KUrfiK/dYzZtQCFoGhPC
         g+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702946; x=1798307746;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIKuRr0jawPWWPCYjrd1zG6hTb8LXA13qOpsSjeIbaY=;
        b=dSQoNbK4dvR1qmjnffMFDs6Ks+TF3YnZMOMg33pzr/dGbWRRYKP15b/LnlOIiBVbmh
         Y21RjhwSbj9WWgrwYxLeYOcPUigMxrebHLAzgTXJvu4n4VggM4O6Uv/YVTZI7t0U8v8h
         FUOROWIMQa4Wrg2D0K9dODh/WTQgWcVV80Fmk/KLFdnGh0vWabyR6iYr+svRicyCwy/S
         sK8D6EfenjV/W4c1B2DyWN5rZPJ+rvDMEwCdI380rqGVDXwkS07HIwQtxYuZCbgX3boy
         yAHDdc/w9O7tPWeiPrqENVx+1cxcQ75dXpXg+qmo1iqtKzM8KZi+6/9FfeyNsxPi0KRX
         fyMg==
X-Forwarded-Encrypted: i=1; AL+hErG8P+JPlQe8aY6qYrF4/LYZ4/4IVlzyKTSVDCJFnMJRGuA3z9ugrkjJW6W7dlRy2qD3N2VI72SmKirPAu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIRUOaY73NXFXW0AdRfPj7DxqNg2abhurOJmCgGaDh5pE9E4+V
	A5QRE4i6ZdRXoK/Ueg8IPRDmOXKQtnCsN22weBaPc36M9hS0zf86VL1d
X-Gm-Gg: AZFdTZeCcGvvEZ1zXau4MAF0K3qS9s6K2L9sL4Q792yYKNADeQNFpXxdOTilb0i5xcB
	ZA7Zno5RrFa2cY3vRjglhy5NPWZZT+3agMpfF+aly7PqgmSPBX9JpnB9tsJhktokUm11cn+Ifs3
	VOPjkqcHt4mA9hFZ733/NvXG6mRlPMHw9fNozmNMxe+LaG+PdZ+dOYw4lxDCLXJhfw/BXhGJisC
	G1TYuvoLTBAFof0lYbG5/cbeTSPgXc2Ua8xdkfBlV3/eqtVMI8BDQT43R7zhFZR0igxZ+lNXJD1
	ONWUl4WxMmS6LXdswwUDdqfm6spOSxK4iu3KTMW9cFmX6RuIxWoVAfvm47Zzv3oPjmlqTq+ENS2
	T3s5GSm9BtQE9ApIQqlMZJm0kMWe2fAJCRv8bLw3s/51rwhmv9h/Mc+FnEEHzl6RrfE0LdTUiHq
	I8lIENa18htClK7x/oY89/7/2afsbxW8eRfipyN6ylCPhyyefvIKeAwlpIKaNoM1yL3im6UvxDM
	1IBgGUJqDVOVmhV/YNYBnnsBurc1HqJancAwEOWv99nyx//WUpqaHsTKSxQWu+8vEhHlWi3115Q
	wPvmYpCBuHuZLMYbxbiEQljSWiBWbEmHJEgsUl9Grjfl/pJQRZHf
X-Received: by 2002:a05:6a00:400a:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f2460dc489mr1711363b3a.32.1797702946191;
        Sat, 19 Dec 2026 09:55:46 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm1658134b3a.10.2026.12.19.09.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:55:45 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] USB: serial: ftdi_sio: fix memory corruption with zero max
 packet size
Date: Sun, 20 Dec 2026 01:55:43 +0800
Message-ID: <179770294335.4150581.8754083128200359473@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

ftdi_set_max_packet_size() replaces a wMaxPacketSize of zero with 64,
then sets priv->max_packet_size to usb_endpoint_maxp() of the last
endpoint. For a high-speed interrupt or isochronous endpoint,
wMaxPacketSize may have only the additional-transaction bits set, for
example 0x0800. Because the raw value is non-zero, it is not replaced,
even though usb_endpoint_maxp() returns 0.

The driver then uses a max_packet_size of 0 as a loop step:

 - For SIO devices, ftdi_prepare_write_buffer() computes a length of
   min(size - i, 0) - 1 = -1, and kfifo_out() copies the whole write
   fifo into the bulk-out buffer, writing tty data past its end.
 - ftdi_process_read_urb() does not advance and loops indefinitely in
   URB completion on the first non-empty bulk-in transfer.

A device can present both such an endpoint descriptor and a bcdDevice
below 0x200 to select SIO.

Check usb_endpoint_maxp() instead of the raw wMaxPacketSize field so
that such endpoints also get the default of 64.

Found by a static analysis tool; the patch was written with an AI
coding assistant. Both the slab out-of-bounds write and the hang were
reproduced with KASAN by emulating an SIO device with raw-gadget and
dummy_hcd, and neither occurs with this change applied.

Fixes: abb621844f6a ("usb: ch9: make usb_endpoint_maxp() return only packet size")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. I do not have an SIO device,
so I emulated one with raw-gadget on dummy_hcd at high speed
(0403:6001, bcdDevice 0x0100, last endpoint interrupt-in with
wMaxPacketSize 0x0800) on v7.3.9 x86_64 with KASAN, built with clang
21:

With the stock driver, writing 2048 bytes to ttyUSB0 as a user in the
dialout group triggers a KASAN slab-out-of-bounds write of size 2048
in __kfifo_out() into a 256-byte buffer, and 64 bytes sent by the
device on bulk-in with the port open leave the CPU stuck in
ftdi_process_read_urb(), called from dummy_timer(), until RCU stall
reports appear and the VM has to be killed. With the patch, the driver
logs "Overriding wMaxPacketSize on endpoint 3" and neither problem
occurs.

ftdi_sio.c and drivers/usb/core/config.c in v7.3.9 are identical to
current mainline. I did not check whether xHCI accepts such an
endpoint, but dummy_hcd does.

I can send the reproducer if it is useful.
---
 drivers/usb/serial/ftdi_sio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/serial/ftdi_sio.c b/drivers/usb/serial/ftdi_sio.c
index c6ffa23..179c0db 100644
--- a/drivers/usb/serial/ftdi_sio.c
+++ b/drivers/usb/serial/ftdi_sio.c
@@ -1608,7 +1608,7 @@ static void ftdi_set_max_packet_size(struct usb_serial_port *port)
 	 */
 	for (i = 0; i < num_endpoints; i++) {
 		ep_desc = &interface->cur_altsetting->endpoint[i].desc;
-		if (!ep_desc->wMaxPacketSize) {
+		if (!usb_endpoint_maxp(ep_desc)) {
 			ep_desc->wMaxPacketSize = cpu_to_le16(0x40);
 			dev_warn(&port->dev, "Overriding wMaxPacketSize on endpoint %d\n",
 					usb_endpoint_num(ep_desc));
