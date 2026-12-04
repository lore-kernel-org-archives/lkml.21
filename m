Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417520;
	b=OKm5V4jUKhNiDoPeGjVeUYOGse29X2x3MblZWwfK0+2mOaD5HpGJmhg7CemDmEsgxoqA
	 XLVwYarPk4ceGwby2UqYWQPIi1YZa2DoeXYweIABtPDkBSEiUNvjTN/z/hjdLyRUfDtmq
	 wuTnIgME8xCks5tLFw1Dt5HMDyfZNMroeWaNNXMLC8Tt/xuRtQVDCTWDbqyu75TIRDXFi
	 9jLEtnk/kqgqIMjOKorNxK0rsoY4PgXVG5Pg1uQwh+g7bGHc8qx+EDcuBN/1d8kyE6IwW
	 YLjYNhb2D6MNiREdLTWrImoF9gl7Jrb0Dg67ek00qjIRSm6go4ErQInXmpfGqEbaHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
	b=bJ/YfP4KhFdsWo+LIC5oX3ll2cbeafpZ3hFS4COsJ7lojWSA/YfOCfTkP3WnjxdbCq44
	 iKj9FwPG5B0tBpwK3k7p9JcRrApc99FTEgwyypJ7hoOg8Mjj3FJreWS8H4F+BtNWIWM57
	 B9W1Lkqzfqdr1r5k1TQbX69rXQ58NWpnulfsWjPyg33RYGL/jofGbxelCHy4VsUkfP5CJ
	 vE622vK65j1l159ZcMWQ6c8xXL6birJes6hYbRbs/6Ura+DwwY9KS3mBo36hXzq+J643n
	 FIYyBPkj6jlkZK1RpkxWsoLLc8olseWAsbeEZsRLHqr4BJmm5sXnVSpO4Ef9/DlF4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qIyfdq7K;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC16606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC16606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qIyfdq7K
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5e46459so2465432c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417519; x=1797022319; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=qIyfdq7KtPcn6tcpup1LPcDc9uYl5dppSKDM9CPopW353Ax/sLbxSDknAWcJeZ+Mja
         w361IznW9ZpKvJrsv9aEgQ9NwQoWD+VaulEZf/35RUPI0xBPpSFF/Sl0jyZzUrwdyzO4
         3W0c0PYNL62BDIQFK33Ja7tFCXz8yamy1KhSsGLpr0yBkJ7tt3yi9KhrI0QWvYfRFjDV
         02cP+QlYyMPamL1+PTdg2gAkC/6kUHNGOznb10TN2A4BNzj0qaiDDjPLYdvylG9wDAEO
         Mn029J1BQ6e+WCh78/uaWH9/ekE8A+Iuvh25ib4fJcTiK4ivrFc/Ieu2wgZqs2XxLV0z
         c0KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417519; x=1797022319;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=Nq73hS0pbTrQczRFv5Gp5bOh/K3l4Xks1NhNYBjrIOU7mwL9GHo4SLz7zy0BAql84P
         9vOdqnbed5Jhx43ITCKSD9GZ0ZhByU9PPpij2MtuULyBc7RtYnJ3w4NsDo74gtaFrTel
         E8hu07Kn26G7gny3wVatAtTfoUWTDLzEfbUh3vBCMcaHj9+TaUvKDpESjQO3NE0Zqk2z
         IQ/WgvdxS53V6jtjh/LIs+rXDpENXAlecYWuGxrkpPb2FRzO7ojoyDV6hGFyFZueXZA8
         /nXH+L1fZJmkimW+ekGRtyqLZfsS5WsrbJ2xjj3e2iROd0hWPbYTe5eA56xGJNqbCtQ/
         PROw==
X-Forwarded-Encrypted: i=1; AL+hErHOvF+fWVdgebtEp9moOyPP50U/oH2wIBjJ7tQQHYY4kTlkzqWsDK0Ay72s6HO8oFYe8XmNlxPXjrUwl7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q4Qu1ojKh+ak7cH5n6KpynU4o7vZu8W7jqDXAO5LaLwwiXuGY
	JtzhTt539aQjU7XR0w2gWeFtXRGmH1bX05miErAA9dy8w3io3MrdzOWeVL+tHrBkdbAEC24nQVh
	5cA==
X-Received: from dlboy11.prod.google.com ([2002:a05:7022:128b:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b
 with SMTP id a92af1059eb24-1b5d71035b9mr2631603c88.10.1796417518769; Fri, 04
 Dec 2026 12:51:58 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:37 +0000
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
Message-ID: <20261204205138.874599-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: misc: usbio: stop resubmitting bulk IN URB on
 fatal status
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_bulk_recv() unconditionally resubmits usbio->urb in softirq
completion context regardless of urb->status. When the bulk IN endpoint
encounters a terminal status such as -EPIPE, -ESHUTDOWN, -ENODEV,
-ECONNRESET, or -ENOENT (for example on endpoint stall, disconnect, or
usb_kill_urb()), resubmitting the URB causes either a tight softirq
resubmission loop on persistent errors or a wasted submission against a
terminating URB, and zero-length completions also inspect stale
bpkt->header.flags bytes.

Return without resubmitting on -ENOENT, -ECONNRESET, -ENODEV, -ESHUTDOWN,
and -EPIPE (matching usb-ljca), verify urb->actual_length covers the
packet header before checking USBIO_PKTFLAG_RSP, and log unexpected
usb_submit_urb() errors.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee3..6142a32c18a9 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -239,17 +239,31 @@ static void usbio_bulk_recv(struct urb *urb)
 {
 	struct usbio_bulk_packet *bpkt = urb->transfer_buffer;
 	struct usbio_device *usbio = urb->context;
+	int ret;
 
-	if (!urb->status) {
-		if (bpkt->header.flags & USBIO_PKTFLAG_RSP) {
+	switch (urb->status) {
+	case 0:
+		if (urb->actual_length >= sizeof(bpkt->header) &&
+		    (bpkt->header.flags & USBIO_PKTFLAG_RSP)) {
 			usbio->rxdat_len = urb->actual_length;
 			complete(&usbio->done);
 		}
-	} else if (urb->status != -ENOENT) {
+		break;
+	case -ENOENT:
+	case -ECONNRESET:
+	case -ENODEV:
+	case -ESHUTDOWN:
+	case -EPIPE:
+		dev_dbg(usbio->dev, "Bulk in urb terminated: %d\n", urb->status);
+		return;
+	default:
 		dev_err(usbio->dev, "Bulk in error %d\n", urb->status);
+		break;
 	}
 
-	usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	ret = usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	if (ret && ret != -EPERM)
+		dev_err(usbio->dev, "Submit bulk in urb error %d\n", ret);
 }
 
 int usbio_bulk_msg(struct auxiliary_device *adev, u8 type, u8 cmd, bool last,
-- 
2.56.1.987.g2ec0ab4260-goog

