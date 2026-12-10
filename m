Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870947;
	b=zIn+5cyJhQPW9a+upN/vxZS0KKl2fgRGLU9ql3JjzRIE0ZTNSlTTaAX0A1XC0rQWHJvs
	 jZztJXao45BPfBlrnHjIwVSAW7bw5Opz9p/Zke7PC8aZpSX9707aW8zdnZd6W4bfqmawK
	 N1r3jAI96tAj3uO85aLsFNj5HNaFgMreqj4hNaJmdXTOyyuds1FuBf+cm7xMdNn2x7+Q5
	 32msWZywry3V0wlq3dHLvS6igK35KXW/glDKyoO2op095IgRMu2UZ7yDLs1Ae/OMcSz2M
	 Nzixy92IG/dumY7Xz8qUmRdEdPqNS/JchzBd8EQetmSaFg/wWs8E3KPx8kMT61ZOINw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8w47RptYb8e9KAtDlsHw9TLxZNh117X+FifR3jY2BYc=;
	b=flemNXBJAtHJIF1fDoe9nn1cr7DDgurF4YXBHWWQNy4zTM0YxSevVC8Ay13gi8RfzMas
	 U5cgsvVtUGS/m0fq/nihd/u1C8sbeuZyt/ZDgki5tmxDdp/lxj5X8F0d2nXEmoRJs4RY/
	 DcMi/XRMlEUUk3NUDRIaEEjPc/XO50+h6b0wwXRZGPd1d7Bp+bqyneCIOK+jDCSk17U/+
	 FVWG37V/JUFoqvtVKdtQiGPhXSl3VbF8Xuoi3sfQ5Y+hg/mGVG60IAPxLGpVfqkU92EDT
	 U0YtA862fe5pNEiS6hOf1e5p2gxq5/fehfOGAevHblqmyA5RLyA5T5/4vBxY3+gRLuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YxkXEc0j;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF69606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YxkXEc0j
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so2812416eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796870945; x=1797475745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8w47RptYb8e9KAtDlsHw9TLxZNh117X+FifR3jY2BYc=;
        b=YxkXEc0j0y+sTAy/GEihMPZDajOWHA5SPBzwBHL7+dryoGbc3YUpeOyjsSpZGGN67b
         8RmGYS3uYETnTcWHcnk8YndsRShFApXZ/YMBXpRQjtApalMHqvEJF3BKzng3OkHpWXSv
         c6jBfks5k0ONIWDX6GEk+1Lrk+3HjYBh5tWAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870945; x=1797475745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8w47RptYb8e9KAtDlsHw9TLxZNh117X+FifR3jY2BYc=;
        b=pk4yVUOdZbTej043IDdASPia/BT2UFLzLdLjDEtYON/c/QWfBijbnVK2hzToSMwnie
         SqVAfMCUx/MD1SZYV22nDDJ53Bb/3Ur/1ySkfgo7x/8bMQoy/Dm8JShoiMX2uM06Gjgi
         UsjDmQ6IhPnlxFrcnm4QQn6oCYjGIbMAr3k9kV/AsGL2KZNO6CfWUNQqfuFS049AtA2G
         feAJQi1JC0vDLZ69tRVYi/iVYMVpOd0jHVgvXUXp//9Kumctb8C/VkC/CEa7Ex2lJaCC
         04t83gHPEkJS4bQrxeyztk+IDJqZe+y4VvdH+PGRTmU2iTMLqYb8uNFnuJLVtQ71zDYx
         OcWw==
X-Gm-Message-State: AB4q+uH1A1E+8Vbd5tjRABDcYgsjWj9YLhYYqz5h8JP12dbIfn2aCz7X
	d7mwkSlroZ7GQnr813qi0HLMAEp4h/HYw+5Sbcdu6H93SldBLR1cNv9zggk/S48bGG/hLHhcfK9
	EgD2WuqQ=
X-Gm-Gg: AZFdTZf33ibp7FWQi6WwJ1WVowSSPWSn+ygsRU+3UaIw30cWtKMF9qscG9WqAuBHajF
	K0MF+t12BKfW6vgMYtVLPCJqyG079MBeszjIe2N4qGCwV3w8xCjxjqT0HNGzpKqWVw4SCjT6EtB
	HhJzynv28cfDwXHcTTu+qaJqM/xfv1kP9wYInE7qhxL+yNf5hA4ZfPDef9j22wl9QVT/ACJSdZ6
	XsWC6TPlHuolAJijL28+lpYJ/7JpZAOkgvpVECwi+4g3gpns8OeiNPneRUo1yPp7ssjjOQTXxbw
	/wYS0xqTw4JSgM1vMBOFt//y4hm0PlaJGmHVDRA6leV0sEZ+ur76qR4J9jIQ3zKud0pb8wXkkQc
	E7VDaPPqyoP8PgRim9w8KoQhU4CY/yMSUzhHRfLKRV33AHsGno4cNaCIjfZRAnIKojw/0ucuQiu
	wcZUvNMqXeMnSXk3CRiN4+TDikx6PdfMLlx9Jh0r48v6tiKBGh3pztVx56oy/QtBiMXb+B9PQXd
	q6bGx20pgKghfS8+Br5nEOCxV3myfXL7rIDMgq3KLsX+T98Kp0tE5NbiZ1PhZ/6IZb34GyVA8oh
	8KO55nVel9nkeEfbebNLhG6rY4EFkJIoiXmcr9HNj2Utmalo3QvkOrom9+22+9KahMe8uiWTYZQ
	GAYTPJZwr8+Dk8wskIAv2jJ6X+0X3f14OorJV3Qjhda9qPihkoH48blwFq7IpUmGq
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr6792157eec.7.1796870945173;
        Wed, 09 Dec 2026 18:49:05 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm14590632eec.5.2026.12.09.18.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:49:04 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
Subject: [PATCH] usb: gadget: u_os_desc: fix heap overflow in usb_ext_prop_put_name()
Date: Thu, 10 Dec 2026 08:19:00 +0530
Message-Id: <20261210024900.1945799-1-piyus@iiitd.ac.in>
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

When the USB host asks a gadget for the MS OS extended properties of an
interface, fill_ext_prop() writes them into a 4096-byte buffer.  For
each property it calls usb_ext_prop_put_name().  That function converts
the name to UTF-16 into a slot of pnl bytes, NUL included.

The conversion is not limited to the slot.  utf8s_to_utf16s() gets
strlen(name) as the input length and pnl - 2 as the output limit.  That
limit counts 16-bit characters, not bytes, so it allows about twice the
slot.  Names made in configfs end in a NUL and always fit.  FunctionFS
copies the names from its descriptors back to back and does not require
a NUL, so strlen() can run on into the following names.  fill_ext_prop()
only checks the declared sizes.  With long names, the last property
then writes its name past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in utf8s_to_utf16s+0xd0/0x350
  Write of size 2 at addr ffff88804a7c7000 by task swapper/1/0
   put_utf16 (fs/nls/nls_base.c:124)
   utf8s_to_utf16s (fs/nls/nls_base.c:168)
   usb_ext_prop_put_name (drivers/usb/gadget/u_os_desc.h:86)
   fill_ext_prop (drivers/usb/gadget/composite.c:1714)
   composite_setup (drivers/usb/gadget/composite.c:2134)

The names come from whoever writes the FunctionFS descriptors: root, or
a user that root mounted the instance for with uid= and gid=.  By the
code, each time the host asks for the properties, the kernel then writes
up to 473 bytes past the buffer, with contents taken from those names.

Limit the input to pnl / 2 bytes and the output to pnl / 2 - 1
characters, so the name and its NUL stay in the slot.  configfs names
come out as before.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: f0175ab51993 ("usb: gadget: f_fs: OS descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and dummy_hcd.  The test gives a
FunctionFS gadget ten properties with 241-byte names and no NUL, then
reads them through usbfs.  KASAN reported in 3 of 3 boots before the
fix and in none of 3 after; the request returns 255 bytes both times.
The same with uid 65534 writing the descriptors on an instance mounted
for it: a report before, none after.  For configfs properties and short
FunctionFS names, with and without a NUL, the host reads the same bytes
before and after.  Reproducer available on request.

 drivers/usb/gadget/u_os_desc.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/u_os_desc.h b/drivers/usb/gadget/u_os_desc.h
index f8b9f0faa9b1..b3d2aee9ea01 100644
--- a/drivers/usb/gadget/u_os_desc.h
+++ b/drivers/usb/gadget/u_os_desc.h
@@ -83,8 +83,11 @@ static inline int usb_ext_prop_put_name(u8 *buf, const char *name, int pnl)
 	int result;
 
 	put_unaligned_le16(pnl, usb_ext_prop_name_len_ptr(buf));
-	result = utf8s_to_utf16s(name, strlen(name), UTF16_LITTLE_ENDIAN,
-		(wchar_t *) usb_ext_prop_name_ptr(buf), pnl - 2);
+	/* pnl is the size of the UTF-16 name in bytes, NUL included */
+	result = utf8s_to_utf16s(name, strnlen(name, pnl / 2),
+				 UTF16_LITTLE_ENDIAN,
+				 (wchar_t *)usb_ext_prop_name_ptr(buf),
+				 pnl / 2 - 1);
 	if (result < 0)
 		return result;
 
-- 
2.34.1

