Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417523;
	b=pjDefLMfUiCYa6JpRL+MI4O0Hopji31+JqTlIWE/GZ2QYJbhFxrJZbU+Tx/4G5NY7nSw
	 N5Urkzd7kN6blahOLKUTsk6/owW7zPvOYYDR6qJVPgxhYc7Mil2iZGGPc7an5lkItnzIZ
	 Cwf3oY+9679RtMOf5SKe6PAwWYJsmzSpdTMQ44Pr5A7VYnTMGVlxbFzKMyd4WWFJCnmYM
	 HFEOVHRFccM6xJR9haZt06ZlanTBZBqS53eJWFBE2NaB3gUv0XTItJfVQjpqVB89kt2BR
	 Co+F3JVR9BFhVmhFdyHaYlmq0En1M+uX05QNJ6GbofWR9wG9zDyq5rVk7obXwhwgAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
	b=gBIaYaytktWSadJ+ZIOOBPjxWA56YqQy9iZAeQ6InJpseLqnXUqOTwHyWMewzP6r/DlM
	 1VXVdqzqD5uH/62irRXrytSDW9c4rQ4/pl03aQTD7FvBPYAf7iBibPiy396leJ9gscCam
	 Onsgmz+rYmoiUxb9yYigT5UJdEbrxgPQp8gcBYrvynTW3wmx25kuPTXZMWgvppkEcj/lk
	 QrSuvSRqQpQK7hnISDDRcNhBaxJCa/U1xyVh8qs1LDKQ6rsvbc1Azhqq27yQIEJv0G4MO
	 NcJFUsjZ8K5IxNRSSdzEbR5DIH30iCAPcJSDG/FVRWHYm37ic1pVvtQtOhqZSqXP6vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3rZbbby;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0216F606A686
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0216F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3rZbbby
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so2353335eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417521; x=1797022321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=G3rZbbbyoEc29JHbNSLsmPdrgGFzGRExRbLKNopTIFL7KT7UEB0kzN0mDdCGzltayN
         /v5hGOzwbcrIXOKGgqVqVE5n1tvE9UvTrDB0WWM7NIHL7s00YbbkxsynWmRpGFglTbDc
         eG2xW/6A/krBxlYkKq1Yb3JS7ojRiTlTm9LWroyL+dqSqFM7dpTXW+YFNQSnz8CFZMUQ
         faZewudtyD3yoHKG/A7imAkVou7oiatCfRwJQlFvcvxFm4BaQvFtjbOcrVj2eUJJRthu
         IG4Q3vLq80fAqytgN5ZRn8e1dYIDWL2rBEEAD++/Ij4YcOrOG5bwwvEfTDPIQO93N0ek
         cBmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417521; x=1797022321;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=Qp971n4KHwZyofdllPntHMj68yw0OvZQLEKS9D9aKN9GN0IevxS3wV7hOYVmg4+quh
         7Vi2RtH3TLYssfZK/wswaouN/g1xy8dw+XE6dXfAiX3LPvaHQXWTG1Yicpart9J3Hn4k
         cbDPUK7hA4Ae81ygpiMm5HUXGkVlp0eJOkWrldlXQ2Lflc+KZHZ5jCCUpnz9uyCLCDTV
         JDvdk/qHc+QVTRM3htBiOEoGbEbdyUkTlAkh0fDf0a0wTpomU9/JahaggzgSQpIk7ywV
         gCzTdiobUBK8lzA2svY71D/59hEkjSARFejUtAD9xwr4We2/1ppwBYEBv0Y+j7u2gisg
         Jabg==
X-Forwarded-Encrypted: i=1; AL+hErHQATTmCxvEErhoXt5RwyFgyKt9b3NH6OeNwNBXP8pnXqs0TX1BozHiWuE1cHdAHiB0DjGOPvJtVzcYyZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFImig/RsyswG3Yw1x3rkir39E7s0q9DCfttWnMAJyM15BS/TCZ
	5Czl0lBVplsxuow+V3OPWwBS2jKFE7n+brvRk1g9ALiihgauquTdmiDQhUDqmZElRkVevtHeQ4v
	Bdw==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f797:b0:386:636f:c25e
 with SMTP id 5a478bee46e88-3875215507bmr2909874eec.12.1796417520791; Fri, 04
 Dec 2026 12:52:00 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:38 +0000
In-Reply-To: <20261204205138.874599-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204205138.874599-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204205138.874599-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_probe() allocates ctrlbuf, txbuf, and rxbuf directly from the
USB descriptor maxpacket sizes without verifying that each buffer can
hold its packet header. A malformed USB descriptor with a smaller
maxpacket size causes unsigned underflow in length checks and buffer
overflows in usbio_ctrl_msg() and usbio_bulk_msg().

Reject devices with -EIO when control or bulk endpoint maxpacket sizes
are smaller than sizeof(struct usbio_ctrl_packet) or
sizeof(struct usbio_bulk_packet), respectively.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 6142a32c18a9..0d08d75139de 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -591,6 +591,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 
 	usbio->ctrl_pipe = usb_endpoint_num(&udev->ep0.desc);
 	usbio->ctrlbuf_len = usb_maxpacket(udev, usbio->ctrl_pipe);
+	if (usbio->ctrlbuf_len < sizeof(struct usbio_ctrl_packet))
+		return -EIO;
 	usbio->ctrlbuf = devm_kzalloc(dev, usbio->ctrlbuf_len, GFP_KERNEL);
 	if (!usbio->ctrlbuf)
 		return -ENOMEM;
@@ -609,6 +611,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->txbuf_len = 63;
 	else
 		usbio->txbuf_len = usb_endpoint_maxp(ep_out);
+	if (usbio->txbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->txbuf = devm_kzalloc(dev, usbio->txbuf_len, GFP_KERNEL);
 	if (!usbio->txbuf)
@@ -620,6 +624,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->rxbuf_len = 63;
 	else
 		usbio->rxbuf_len = usb_endpoint_maxp(ep_in);
+	if (usbio->rxbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->rxbuf = devm_kzalloc(dev, usbio->rxbuf_len, GFP_KERNEL);
 	if (!usbio->rxbuf)
-- 
2.56.1.987.g2ec0ab4260-goog

