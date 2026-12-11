Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964997;
	b=oWKnwz8wdJJfn9iSxR8lz02H3o5nbTlWMk9bI2hySqLZSdnVX0Bt+PwLZhpmgMa0kJh7
	 kPYGaHroiN5C6KBaQ8X5+ihMabxxbnfnIX1cyi1lXF6EPq1ZoUDEQ6Bttg69kC0QzIOFK
	 VdwMiJEW480S2PyudsNIZikmoJBZ2O9y7KneKJIU2qi8VoXBgN6/z6SlqlW7xMdBN+Pj3
	 c7dYZ4xLm4tRrNrbA0V8+G3D8B9yO/ErwQPjLM30r987/MX423LjRfKjbNTuO3V/s5TN7
	 H6x1vSCbNyZ8FGSW9f2Dxxromlh9GSXzKD2rwvmLTUU0/KxHb0mT8m3LsBygvoBC8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
	b=mDg5wghfoyawMvjxZKDWnfXDL8LgzqsLrJDSprWmpGrQ/aJn7t229dDUU4mL+cSNuUC/
	 wgzVWDrbYkVnqBZb24JkB9BJyb1RIW3NK9OqI6GWMgM3+ciEwezHzJ/CTCGX+HWyFlH8t
	 rHWxvDLSYVrhmoF/s5jPEZNdE/3jmN0vdET7EhF+9TZDsKTYhCDl1P0FLggI98pSJrg6S
	 t/SbYcAsqAUdqfftDz0lDK3F3oRQ6U50/Fj6O0Y9UpZKrW8FAaWP+dglSzMNdsVDuYOBS
	 NCz2ubMj9854OXhZSViznWTnSaC/qUm4mWesdyA3re3SFCi/Uef+P5RQH3HF1m9jbjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDJRmxHh;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7426606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7426606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDJRmxHh
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so3555305ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964996; x=1797569796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
        b=XDJRmxHh0lvlNXiLuntA76kNiU+eVtDc/kJ7vIMYI3lhLkcUDLtRHJs51IFFZKmsgv
         AoViLK09qC0lxsc6qss2z2lQ5DNiW6l1QqzWp9Su5sTuH8DnNxPnprs60KnTBtcH6fv0
         wEjo/Vxr2Ev7G7Eg/M3r5Dyz081ZLB1scEcektJ3g5hy4cwCHfpJQAjrU2Lk53kmPiJH
         aLUhWDQHITQsTIyXSPvYfFqd6c8vE5l/ZZBiFi287CFytZ/Dl6Szo2tHb5P9fbrOQ07D
         DBmybxI+AwvO+acOdfojbmy7007LrPFmgCn+B+YJHNN+sm4jPQXUHQPB+Yxmt1b6ElIm
         KJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964996; x=1797569796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06lAF7J31PLPhN9RmjSxkWJ01TKzSmiwg5KXC7hw5Ck=;
        b=sJ5NSu4A03MyLn8Vs2WfXXlvVxgc7TRaDroUJVWhiWEv9/65fhYtV7xM8zParL1K+G
         gXGQeqw8DfAu9PcMK0lCZklDz3ohpw4WILQexrrRGwm0LA6rN1vfjyh64Bh8DviasbKU
         nx00g/7EzMMPRNVeRxPlM18TnEvVY7Qxvji4/nzJ25qPihzb9Tzxcb8VbGvdkO0w08ic
         Dk/3kwIkDqX76JtQXiGRF5oeWJkK5u6zbX0v8eMkM3rcj5CeWo8bmABEn2buYY8qQL5o
         LBRJ1es7eZrhnVd8og4Fis4YapuiXMOoIB6bNg2uFGbM+WMsyMP0jHMMpzKtlh1jiCMT
         Ye1A==
X-Forwarded-Encrypted: i=1; AL+hErGOK2qFMHmS3ZDGjJcf0GlLdcEHmpcALlPHPtKq3ixUaeNKVaa+0X5Vw/2VOICRJa8FQmjSKKA2BjX92Po=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j1/U/wAP0TIl3XVuXhWfgE0U8EVvip7WWT7I8GBHF9KQApqR2
	TGVFOUvSgEUnLzgeFi2mvMf9jd1bJRzvaf43ayAlE9AuTR5pvkbFBTT7
X-Gm-Gg: AZFdTZesJ0FPG5nGkFiqVb1X/5YVySG7W+xWJCRzbGf/QIF73ZKOkQ/XtKnt8HK8hNy
	7GTd1w7irttj76wEYSmueML1V84+9FRB2slgCywJHZNiOq+COBgDF0pjo/Bu4dwd7uDHng6Ee1B
	8iMs3ROlBiOjZGtJw5OG3NRZqgFaq3czUeCsc09TytvuNTyTr813vBT6tgtbSblIPLcM8LAMB+L
	8navcSeNnCCyUDmRpAZGSA0zHaaKiQE1mWVGytBjxsQtDVarxSTdK+EjRXFV588p0sM60GTeijD
	F6Lm72zU3kNwaFswajG55D39PGenIvktcEQ4IyqthL/7l56oIxQeet5Eudbl7UGzSFDAjMoWuTE
	yi7W6zlj8aQjxlJmo5mdegNHANOYwaaT4VBt60fPCHIMqrCAvjxHiiU6veuNJMetfMc/pjynWqG
	IcOR4wkoCkphfewjy8oBRQ0ZSHlZGKUTmHLhvta0bOePj0R/gyu2l9+3IHOLHNoIv3gYZUeey2I
	Nd5o3KvFeklHGrcivXBY3fr0ZAkhtRTKgT25AKBfbvOu4ymA3YLsG37wftD6zOmK+ZD4kspAMWX
	73yotS6fdaFKKrELyuBc6FQhRIDToYDLrE863z2+5WQKG5kgmtuyXDNUyEbwOqli26WCYrwQLNQ
	ApW+HvH5IAAc+U/LRjNEN1MO+OYTTFbB+cJ9Xpl4Z
X-Received: by 2002:a05:6a20:244a:b0:416:8d42:357b with SMTP id adf61e73a8af0-41f2ba4a7cbmr1662099637.0.1796964996019;
        Thu, 10 Dec 2026 20:56:36 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5b8casm619627a12.8.2026.12.10.20.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:56:35 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Yingjie Wang <x-professor@outlook.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: configfs: update ext_prop_len on property type change
Date: Fri, 11 Dec 2026 04:55:58 +0000
Message-ID: <20261211045558.71072-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ext_prop_type_store() doubles or halves ext_prop->data_len when a
property changes between a binary and a Unicode type, but leaves the
interface total in desc->ext_prop_len as it was.  ext_prop_data_store()
and ext_prop_drop() later subtract the new data_len, so the total no
longer matches the properties and can go negative.  len_ext_prop()
returns it as the dwLength of the extended properties descriptor.

For example, writing type 3, 100 bytes of data, type 1 and then "hello"
to a new property first leaves dwLength 100 bytes short and then makes
the host read dwLength 4294967259 for a 63-byte descriptor.

Update desc->ext_prop_len around the data_len change, as
ext_prop_data_store() already does.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/usb/gadget/configfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index f3c03586cf1b..8ed43d8bc7f6 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1304,6 +1304,7 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	if (desc->opts_mutex)
 		mutex_lock(desc->opts_mutex);
 
+	desc->ext_prop_len -= ext_prop->data_len;
 	if ((ext_prop->type == USB_EXT_PROP_BINARY ||
 	    ext_prop->type == USB_EXT_PROP_LE32 ||
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
@@ -1318,6 +1319,7 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 		   type == USB_EXT_PROP_LE32 ||
 		   type == USB_EXT_PROP_BE32))
 		ext_prop->data_len >>= 1;
+	desc->ext_prop_len += ext_prop->data_len;
 	ext_prop->type = type;
 
 	if (desc->opts_mutex)

base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
-- 
2.43.0

