Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714639;
	b=FrKVliKZh/2qJgQJugW+qg+KXWSnC6PJUph0SXKVe+5LU4027PqpQxEpzoNWgrLR45Wk
	 Qu9NJPbikCRqaPhGAD3TW5rWzuTurGZssYxZ9YUgBIIit8xfr7txzw5hFZ8h0oLDXZ4d9
	 vUSitMSnaejDEEiLVFHRu91F2Q/La9pAXtcCu9EQPBQWeRD4YED23r+XyBC+eG3cirBwE
	 i5FJdC7MwOk6fF80wvwlq6uUpv38nk4Yhva/vgJS4RU19lWVmjQKynT+BzatSDr505zZ3
	 uL59zqxu4fpMdpmifuoFXwV5N9kkQyiPp7U+vW/lE0jFOwIBycHDa237QBmhJG1s5mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mLzWwjDjkyvG02dvnirndU/26h8bH2ySoF5FlYwvUrU=;
	b=xPr7SInNfkjUpQTkQSAsLfRGl7rbPyYFGP4H2o873S5Wsu7sLXYlEBKerkd3gntO9kMm
	 6n+qoeX04XDTkHcv/+qB7hrkQUlyUyOch9wjWzKN4xQeeFDsnwBFeHuy/F6j95e9B7th8
	 VH+74T5C11PvouvlBfRxdTK6unAlzgXARDWFbfO3cTci+te8ZG41vX6oK2PCMIe8ISjMR
	 Xn1xfqkc//DvFxq+YWnq8Aqv4te6znrr2AMFcwlBrXnNblXaO2nKsybQM4wqhg62vGIj+
	 MdSiaTHBkk1nHFuR3+dY8dzkQCNkVMLbuoqj6af7s0aKH1Q2as/XDsQAI2Oqwcm80Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="Pos/f9vw";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0A2606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Pos/f9vw
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1304755b3so1842323a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796714638; x=1797319438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mLzWwjDjkyvG02dvnirndU/26h8bH2ySoF5FlYwvUrU=;
        b=Pos/f9vwgZdnCpes6T0ITwBnIdoSi4gDayH8VZ4uq1Of8DJSEyUEvko4MX7oGavbL9
         mlDBBqGtNAfBgmCTbbNDOz6ndYfjEIcddmtp2ApK144uBzPOcN4i3oF4p3jwkK8PnTOv
         20VXwkIXl6mKdSU0Hh/sDFPvkB2hFUSwkiggo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714638; x=1797319438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mLzWwjDjkyvG02dvnirndU/26h8bH2ySoF5FlYwvUrU=;
        b=R4/zWWBqID2jRJyqdjL8jjP6IKigJHcyMkcuM+KyyogA4urgorGYYbDjf3uo3XApQq
         UBe52eogkvUAlnSDLbmL8NIvV0+koiEGtbkiX/LXREYS2UH4Q2D9YmyZJOpuglpKAmIA
         ny9UYbJFicgULBBVgrBIiD4c0X6/tO9uD+m6BC9/pDs0nSvWMtm7HykUHWe1g0LltuGh
         jqSaGmGLAza+eoW8O11o4Y3X7fbaJTPtWhDuPXvTJMi+rz9STe2vCsQlXvM208DWN8Ma
         t1XlmPevyaWwOJq/o630A5tiiI6rfvUIPhfLhQGGTjkXaYiaPj84WXCxFnUtAG8+goDS
         TPIA==
X-Gm-Message-State: APuU4Z9f7nXXnHR9UlZEQIYplf2SVTksaOdEyFpgzabPyEwG213wmO9h
	y8G4fVwnnzDcXR86i1rGwxctOocdq4+uFrg5ck5Ppy3rSuoEq9k7OAW5wZtYba9XEFA=
X-Gm-Gg: AZFdTZdCPwmxOyhydBmbny7f3aPhToubkxsHa3/8BNXEA2/tEakIXpvhBotoMHvMsq5
	82dhcEXD04a/LNEqw5QMHqo7i93iAQJApmPthzNn/cuIGiMQ3ZfnbsEo5kS4b9P92saPR3JKvgx
	H6NMnVnZh1xTuBresdZOAkH5KdHlPLqZ4lLkTcYHhuXXt40ql/GN0dKibQaI3aXFk/2t6KVTEDd
	DbPJe0Q0qasxvfSwhWxRRu6+/xIo1hZOFJRFDW5kknFtzaDwlyRsgNNglviD9IpV7z9ZlQ0SUV1
	9bdatXTlUOabz7XBCU2otFPlQDpfCkzMHeehusZAw8eZYZOX6FERYcAIyeMJt7j5jP03QS5BTES
	OBRWayqwQXjB+zF+8c7OpSoHCiRTOGCKpdRvg3QI/dV8yrKPXiX6jp9s8t3mNM3N1c4w60uVbBt
	5+Zdjl0lJj0T6aFsMLaJlAfV8OMMmBZX1M5bZN2pdiqnlU5HKgUA4FfSLXlr+XEzcc7mAXlyd9b
	R6UN+gfGTsCQ3VI+yBX1WlyFktx+Q0tV5XKdE6oTh2xB19dVNz3OzydCuy8DUAClTEaqmd1+vsP
	mRmsXjSKfkegw9o9pV71AybrEHtgeWzjEk4JktqH40fLF3WlXw5RqJWx5ns/6s+0KN5qFVsvWJ+
	DdMGFCHwjiHI1LRMeEwtOAe9w+IkOcd9mbHj6CL+dKhcXLsildCDvc0BGqqV9khmXewPRAWt5T8
	/BpJCjMa7a9A==
X-Received: by 2002:a05:6a21:2212:b0:414:254c:866a with SMTP id adf61e73a8af0-41563014d6emr13346682637.73.1796714637636;
        Mon, 07 Dec 2026 23:23:57 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm6506198a12.8.2026.12.07.23.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:23:57 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
Subject: [PATCH] usb: gadget: configfs: treat UNICODE_MULTI properties as Unicode
Date: Tue,  8 Dec 2026 12:53:52 +0530
Message-Id: <20261208072352.3800545-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ext_prop_data_store() keeps the data_len of a Unicode extended property
(types 1, 2 and 6) in UTF-16 bytes, twice the stored string plus a NUL,
and ext_prop_type_store() doubles or halves data_len when the type
changes between those and the binary types 3, 4 and 5.  Type 7,
USB_EXT_PROP_UNICODE_MULTI, is accepted but is in neither group: after
type 1 -> 7 the doubled length stays, and ext_prop_data_show() copies
that many bytes from a buffer about half that size.  Writing type 3,
64 bytes of data, type 1 and type 7, then reading data:

  BUG: KASAN: slab-out-of-bounds in ext_prop_data_show+0x81/0xa0
  Read of size 128 at addr ffff888045abfa00 by task x/9429
   ext_prop_data_show (drivers/usb/gadget/configfs.c:1339)
   fill_read_buffer (fs/configfs/file.c:68)
   configfs_read_iter (fs/configfs/file.c:88)
   vfs_read (fs/read_write.c:554)

Type 7 -> 3 keeps it too, so each 3 -> 1 -> 7 -> 3 cycle doubles
data_len again: seven cycles on 64 bytes make show() copy 8192 bytes,
more than the PAGE_SIZE buffer configfs passes to it.  For such a
binary property fill_ext_prop() copies data_len bytes into the extended
properties descriptor when the host asks for it (KASAN: read of size
130 from the 65-byte buffer, in composite_setup()).  Only root can
write these attributes; any user can read data.

Treat USB_EXT_PROP_UNICODE_MULTI as Unicode in all three functions, as
FunctionFS already does for its OS descriptors.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (the ext_prop code is the same in
origin/master and next-20261204): before, 13 of 13 over-long copies
(1 -> 7, 3 -> 1 -> 7, seven cycles, a 4095-byte value, the descriptor
via dummy_hcd); after, none of 19: show() returns 64 or 65 bytes and the
host gets 65.  Unchanged here: a type change still leaves the dwLength
total (desc->ext_prop_len) as it was.  Reproducer available on request.

 drivers/usb/gadget/configfs.c | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 568b2a0a6df8..7acadd9c2b8c 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1283,6 +1283,15 @@ static inline struct usb_os_desc_ext_prop
 	return container_of(item, struct usb_os_desc_ext_prop, item);
 }
 
+/* For these types data_len is the UTF-16 length of data, in bytes */
+static bool ext_prop_type_is_unicode(u8 type)
+{
+	return type == USB_EXT_PROP_UNICODE ||
+	       type == USB_EXT_PROP_UNICODE_ENV ||
+	       type == USB_EXT_PROP_UNICODE_LINK ||
+	       type == USB_EXT_PROP_UNICODE_MULTI;
+}
+
 static ssize_t ext_prop_type_show(struct config_item *item, char *page)
 {
 	return sprintf(page, "%d\n", to_usb_os_desc_ext_prop(item)->type);
@@ -1309,16 +1318,12 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	if ((ext_prop->type == USB_EXT_PROP_BINARY ||
 	    ext_prop->type == USB_EXT_PROP_LE32 ||
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
-	    (type == USB_EXT_PROP_UNICODE ||
-	    type == USB_EXT_PROP_UNICODE_ENV ||
-	    type == USB_EXT_PROP_UNICODE_LINK))
+	    ext_prop_type_is_unicode(type))
 		ext_prop->data_len <<= 1;
-	else if ((ext_prop->type == USB_EXT_PROP_UNICODE ||
-		   ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
-		   ext_prop->type == USB_EXT_PROP_UNICODE_LINK) &&
-		   (type == USB_EXT_PROP_BINARY ||
-		   type == USB_EXT_PROP_LE32 ||
-		   type == USB_EXT_PROP_BE32))
+	else if (ext_prop_type_is_unicode(ext_prop->type) &&
+		 (type == USB_EXT_PROP_BINARY ||
+		  type == USB_EXT_PROP_LE32 ||
+		  type == USB_EXT_PROP_BE32))
 		ext_prop->data_len >>= 1;
 	ext_prop->type = type;
 
@@ -1332,9 +1337,7 @@ static ssize_t ext_prop_data_show(struct config_item *item, char *page)
 	struct usb_os_desc_ext_prop *ext_prop = to_usb_os_desc_ext_prop(item);
 	int len = ext_prop->data_len;
 
-	if (ext_prop->type == USB_EXT_PROP_UNICODE ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_LINK)
+	if (ext_prop_type_is_unicode(ext_prop->type))
 		len >>= 1;
 	memcpy(page, ext_prop->data, len);
 
@@ -1363,9 +1366,7 @@ static ssize_t ext_prop_data_store(struct config_item *item,
 	desc->ext_prop_len -= ext_prop->data_len;
 	ext_prop->data_len = len;
 	desc->ext_prop_len += ext_prop->data_len;
-	if (ext_prop->type == USB_EXT_PROP_UNICODE ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
-	    ext_prop->type == USB_EXT_PROP_UNICODE_LINK) {
+	if (ext_prop_type_is_unicode(ext_prop->type)) {
 		desc->ext_prop_len -= ext_prop->data_len;
 		ext_prop->data_len <<= 1;
 		ext_prop->data_len += 2;
-- 
2.34.1

