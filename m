Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355058;
	b=jsMULI+labhr42LaVydvoJ/aiAfJaU/6b+WPzg0cBAo18hXQkJSmvvO4Bs4zcTjgKRiT
	 x/5mhGu3nxTuwFZmZOe+lTyi+MZZeUtihWQsXolBIc9KCXhIApL4mLfBpxY3H+hM4vqhq
	 FX/LhBs+S8vP4CS6xGUeCvOTVzW4ylbeCIUlu5JNlSAhlxGb6vnQ5IHkxBjjnuYY2mnEC
	 q7wCd06mWI3+H0oQv35jVZq1hUW1jdZh5rX4ChIcRGmQgs9JyZxNUq1mmZqEfvZDF+q6v
	 KPgHyvXAv9nMYTp3bHZ9MEUYNZkrN+Rr3qQ9dOX176d26kU232Y2MjCU67fJDVgn9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=900d9xerVmzLf3iUHHMHvaARp8hz8pTWnD5LFYrCD4M=;
	b=L/xsHpc/uXAkBZr1WFvfdsWOhs/WzPtWSeY+GYgVPoipkZ5bLfLXTM5hw1UfEWs5372l
	 mkEW4hht+/v6sJEBTBPnrjc916HFu75JyvdGUNThJOs6Hfh/T2k+GY64lTO4RnAEcygfx
	 Rzss/pSe7wea4lWtjokRWw12eK8EGuonupCRbPZW8HMU8MooN8RPfv0BSMyd0O2Cfc1tC
	 SDNXoi+Hyuakls7W669J7junrHmUEzhlWQHIjrQ0+fiY2h6fqi382f3JDi/FteEPACkfj
	 GOcuvkeOASniCPgEdvtsPMarNxPxdMmfxnsoOpA3fugvDgYwcqc8eiHRl3L458yWEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gRUGCa/X";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB1F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRUGCa/X
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso822885e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355056; x=1797959856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=900d9xerVmzLf3iUHHMHvaARp8hz8pTWnD5LFYrCD4M=;
        b=gRUGCa/XbV/74O42qoKH+BlntAS92ePNxmOaVMjEL9Uvvp5gMfpYu7wbCFjIMeV7Qk
         XvcaWFBZVU2BKnHAL5OBXsVVKfB2RUSv/CJ6hjxZM9uUzkhe4lwCEsx5uqSG+ZpdooiP
         qlh9d+brzMCHabR26RH+UYGkYy/0X3eMRsgCAj70yFiIpXD+1rEj6J3R3NieHdoZ4mmC
         urmDo2TAhxVwvW+whSux2ofNXowRZWJSAqFLEyLerpUEDVILlJ6oCIWfCOoOYTsgo0Zv
         5Lo0aiZCgO+ropYn2c5sA1/WoUMa4oMstehfRgMzKhHTG4aX8u87RZfOWn5UGMxvXqAA
         1++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355057; x=1797959857;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=900d9xerVmzLf3iUHHMHvaARp8hz8pTWnD5LFYrCD4M=;
        b=cL/ysnssAEfdAnl1Efp4kaicqGcTFRjUU4tM/aCJ3N5FXOYXX5kc0xRXeSZ/fE+DlI
         z9xPmTgK/tAxSRXIFUEIz/EGQIYVqSwnAD6um9T9xBViBvnpdE5kJuCbmBh0rNep6KPV
         lFe85BhIEyb3Q6q4ZCSAXLpvU2QrF2Bbd2KaDUO9asJLUsXK8h0+FN7YSQxCQOV3dzvr
         iphcPTF8zgHOzk0XD3RZrnH4U99JansClEnyo5mrgsThftJbsRYpigOv/gEo1WDlUlFE
         AwF5f/hvjxYujZmYzv3am7fP81iEqAA8AnTwybaOuc5Fg9QKpOM9aSakhIoCTyeEv/U6
         oPng==
X-Forwarded-Encrypted: i=1; AL+hErGmEwej0fgD5atkKZrrcElWaULtENbgOwLSsyfVrhmW/y5NV/HbhEMWhKv9BODcoyzHfRZ8c9sF/OMwvkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo7zZ2nEsNvWzhkFriI/0XkxXymgcY5RkhUViW8Lu5d2bqpxJS
	D7eor8uTBWuYDSTPraKfoVaUEOvtDt6dpe2tNOVcvOtwmxn0Xv1yQERh
X-Gm-Gg: AZFdTZc2/tU9xHBIsI2eV6qXndlpc6o1mCUST7DsAFd49EZw2KLSa4d+dSHKjijNR3j
	oJt81H0oi/0C0nwCAGxPYjvjDw5ptI0nLTw6r4JApq+m5eEh7KV0zdEnwhlb92447W8jyNt+SsS
	//Uk5WC79lUHLXA2oriPXhEc1zeI034wsgHUARlm4tIb83Xv1MUs53f8THdxwvbcqTktRsuAuzL
	RbPlCycG7DhXN2Ilniz41G1wx3xbcCDWc4Vt+6tYQ1Tu6BNS/1uMcpTPVDRDoiEyjpQ403492BZ
	5230ARj7RL5uzGeetE0rrLY5qsSQjusyTMXOhU3SYhYkCOMB66J6ARfaJnMBinkYfPC2U+VET+3
	5R1Wqj59lY9o3llVBjZ1754Ia1D+11fruJpxPFkfh169xPViiMjUgyB6S6g28XMf/NT94tqMGer
	rM+EBQyf4uexUSw4z+HU2thqQpz7oomuYsyfWwmEic6PoeReR0BpjBOIEw8ew8m4KStLHMmRUYE
	Y2gB35K/L0DdpZxFg4b8czZgBhIzF/UHb1aW4dKWnUFAX4AsaduXC6cEjF5mQ3HwTaiY8yRDnDw
	Sed6X7gvkpkIsTWFq4zFTczcji0fe301tYN0AwU50bw5somEG1oYjIetRbsboQrRwIsruotIriF
	qhJ2A
X-Received: by 2002:a05:6000:22c1:b0:492:3672:eea5 with SMTP id ffacd0b85a97d-4e3e101f005mr24272894f8f.2.1797355055547;
        Tue, 15 Dec 2026 09:17:35 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295577sm4528564f8f.51.2026.12.15.09.17.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 09:17:35 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-usb-v2: fix double free of URBs on allocation failure
Date: Tue, 15 Dec 2026 20:17:31 +0300
Message-ID: <20261215171731.87694-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If usb_alloc_urb() fails in usb_urb_alloc_bulk_urbs() or
usb_urb_alloc_isoc_urbs(), the previously allocated URBs are freed
without updating urb_list[] or urbs_initialized. The probe error
path then calls usb_urb_free_urbs() through usb_urb_exitv2(),
freeing the same URBs again.

Remove the cleanup loops and let usb_urb_free_urbs() handle the
cleanup, since urbs_initialized already tracks the number of
successfully allocated URBs.

I found this issue using failslab and KASAN, with help from
Claude Code in scripting the tests. I reproduced the issue and
tested the fix on an RTL2832U stick.

With the second usb_alloc_urb() call failing, KASAN reports a
slab-use-after-free in usb_free_urb() before the fix and no errors
afterwards. Streaming and rebinding work as before. The isoc path
was only compile-tested.

Fixes: c79b339f9292 ("[media] dvb_usb_v2: copy current dvb_usb as a starting point")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/usb/dvb-usb-v2/usb_urb.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/usb_urb.c b/drivers/media/usb/dvb-usb-v2/usb_urb.c
index 2ad2ddeaff51..469d3682da2c 100644
--- a/drivers/media/usb/dvb-usb-v2/usb_urb.c
+++ b/drivers/media/usb/dvb-usb-v2/usb_urb.c
@@ -135,7 +135,7 @@ static int usb_urb_free_urbs(struct usb_data_stream *stream)
 
 static int usb_urb_alloc_bulk_urbs(struct usb_data_stream *stream)
 {
-	int i, j;
+	int i;
 
 	/* allocate the URBs */
 	for (i = 0; i < stream->props.count; i++) {
@@ -143,8 +143,6 @@ static int usb_urb_alloc_bulk_urbs(struct usb_data_stream *stream)
 		stream->urb_list[i] = usb_alloc_urb(0, GFP_ATOMIC);
 		if (!stream->urb_list[i]) {
 			dev_dbg(&stream->udev->dev, "%s: failed\n", __func__);
-			for (j = 0; j < i; j++)
-				usb_free_urb(stream->urb_list[j]);
 			return -ENOMEM;
 		}
 		usb_fill_bulk_urb(stream->urb_list[i],
@@ -173,8 +171,6 @@ static int usb_urb_alloc_isoc_urbs(struct usb_data_stream *stream)
 				stream->props.u.isoc.framesperurb, GFP_ATOMIC);
 		if (!stream->urb_list[i]) {
 			dev_dbg(&stream->udev->dev, "%s: failed\n", __func__);
-			for (j = 0; j < i; j++)
-				usb_free_urb(stream->urb_list[j]);
 			return -ENOMEM;
 		}
 
-- 
2.56.0

