Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990266;
	b=XPqUaaS2vbNRkRLzSnCKEcxz1fkdzE8VKPZZTNPH08Gze5SzGCSnBZU4VR2Bf0jhhqcP
	 yQRqzprsrH7j0wba9oBx7ztHKores+FSqHFJGEtY7wGYaOYM6Iwf6h5E1pVNgZaCvB/ed
	 djcWuvy46rh+Ll/Y1LvY0b1RCOv/Kirw+zrQK3DzHRmqpyrUUTUZDK30lzpplfODW9Zhu
	 LPHxY6XhVNx+At67zCQSndTArstGzie2zY1yyKDSMK2L3aFGrJ2RyVTCyJGJOLJsUvI+p
	 Su4XUC432kJATv+k4YhJiQnnDdnOTLVGlY9Ialv0GYMDBC2LK6aT8rHABl+sIBYLUdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gmawFlnqpTuVdKzP9/T5knmzmgyx7EfyYwNhP+x3n2A=;
	b=Ffo8VPm610Mt5aTUFauewq9DMVsxvFyDkc7bwu/HD+M4J5wcSLxAa39RiJShvjkzKPNQ
	 R9G2rGT61PPoVbN4Y6NRnk8nq6dx3NqpXcgfS+rcKv3LB6/0zHoovRP1YONStyTo21QET
	 SYsL9iGPTapJKqNnyzdIM+D3AHeNmz1w+WCxAorJmFw5ScLHAXVStKBncajZ5P4sp7795
	 xbQK5u2fYrc9JV5oshCPT2rAFZPuwXNnejsIo3WKr4BtaQIq1ZLIzzM+XgDbTfH/j8tas
	 7ba/U3N+cC61OSlCQBb+8gbaEkMzxD9GQ4Fiq11cct2CKC9s3lIjPovJeaMCAh8MsWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+KqMPiH;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650B7606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+KqMPiH
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so2431315ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990266; x=1797595066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmawFlnqpTuVdKzP9/T5knmzmgyx7EfyYwNhP+x3n2A=;
        b=S+KqMPiHwQJR7B7qCGtLpiZZSh4tBpOwPJxG5yC2ZpIE0L4Z/GsouR9hVZaGDt+6zb
         H1MIa/xwRMKCdRqeRBx1L5BPhGzGis+YlmeZSvPL2Nx91bXHB0GDBy4EA1IewUkVfr0J
         J48xL+V15uRLDOcVvUZGcH2yWNdM92ZT0YoTfGYlM7tsUZjd7v5hhB09WOMZn4YEhNGn
         oEzjlRY9FnBsUP1ThbXw3Q2gxe0nkGrSaRv3H82b8817qb7C/nk87IjZlRpGvDOZqVIQ
         YJoGhS7jKg6kGEuQsgrY//PfVmGqQt1f18Ap3WvqSvdk+QiXlh7PYR7uut1/LD4d50S0
         SzCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990266; x=1797595066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gmawFlnqpTuVdKzP9/T5knmzmgyx7EfyYwNhP+x3n2A=;
        b=PIo+6IXMEUtFLXWOQT9DwhPar4ux5ZWbafNOInRjmBG9gDuA24/mFE5AbjHiz1XlMJ
         ywoaJw2c/oysoUqO7Ds7PvMGMgf142XhPxLd4tTt7wwAKl1tsV8kupSOWQGfeh+CF53T
         XpLwB1CjfXdglPN/FORlKTi65CqE/kl4TVYeKoSmgBlSYXWmuAS9wNIv4Q1vJ4B9SvJK
         mrpvwEd9BaxAYFz8RySGZyEdjjdnHUWDkH8NDQe/vTz/jVnRxen+M0gu8MXThefbe1X8
         fRx532AVZXKkrgJNjjZle8g4SXxpuPYLfYaRpQwABE2wYyp8WFVSjEiwlafrgcuIadNH
         f5yg==
X-Forwarded-Encrypted: i=1; AL+hErFel14IEZZpQs/eB9u3HJevr4cjP8t1V8mJ66XxNVdFX224tHFMapVyXd2cDrXkPpXWDDhqdLs9DxhZFmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xx/dbhDoyMuqGtut6AhhWDmRf4YfvVKlTkyfWUxzQnTiHi+G7
	YgaF95K1cQXx9klYphnoJDkMOzrflFR3hk1rZNRj+N97edfE26gqe9djz3ioOmFdu/DAxA==
X-Gm-Gg: AZFdTZcqEsEHEPEU2b6ER6xcfdbRLyT/N4qHFtDFnNQXFRZkWEcHfLu//Hc9X5q6Iqt
	ImAL5CTBWVOQe7IQ8rFSsBLy+RQonhBQEklSjky7HPl5XQx4TmUJST4Vexk738Wcf7LA7qHoCGe
	0DTYhRV3YStsnWl72SMDNj50z3Jf58y6jyf3R8pIS1MGGn04Nfslvrdc5GxYO0Fk6UkQ/woywAz
	8aCFpoFK17Z1Sz7VvEugEAWbrwySxVvB0SwrPiOvlhIuuZ5GLnQjfrLnG5yp2XqKuNuQDabE1m3
	RnilO5oQBhiIw+W7lPDI8xBwyDBSxp22p+tOjW8K9+1MB1EUbLnkhkH6gub1uyDdL+VQnjMWYQ/
	ULMRV+kjyy52uFst9MrJgd1QGqMJ0GcOxwd/nxpOyEBGmikQ992qWdec7nUCZqpf9shjyQiBiSL
	3Kl7M7i1rhbgFkV3Cg9ZyXxcx+hyO9NWLOT8t9ZC9YSB5jIDlQZ3dzxDYTmx3ZdIZ6Evoi/DCtU
	m9Rl+IrtoshjfjWzOb3Q/4/5HI3Zv6YJWfrC7V7rkCh99+jM7NQapHp3WSyIg4xjb72hDINwUXy
	ZvzcFYkpqyq3ym9rOsRFMGNOkJFXyUMbiJqaLCPpSwNhQBsO3sY3tcf/DQbooErXOCdzk3uB1dk
	utM1zMgPDssgk0GwXNuhyARkyIH8y4doNv+QzbbKW
X-Received: by 2002:a05:6a21:9197:b0:3dd:a196:309d with SMTP id adf61e73a8af0-41f32c8e2damr2286404637.77.1796990265653;
        Fri, 11 Dec 2026 03:57:45 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72732sm1425027a12.15.2026.12.11.03.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:57:45 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Piyus Kedia <piyus@iiitd.ac.in>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	stable@kernel.org
Subject: [PATCH] usb: gadget: configfs: fix length of ext_prop data written before the type
Date: Fri, 11 Dec 2026 11:56:36 +0000
Message-ID: <20261211115636.3076-1-dennylin0707@gmail.com>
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

A new extended property starts with type 0.  If its data is written
before its type, ext_prop_data_store() stores the length of the string
in data_len, and ext_prop_type_store() then sets a Unicode type without
converting it.  ext_prop_data_show() and fill_ext_prop() take data_len
as the UTF-16 length, so a 64-byte value reads back as 32 bytes and the
host gets only 31 characters of it.

Convert data_len when a property with data leaves type 0 for a Unicode
type, the same way ext_prop_data_store() does for data written after
the type.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
This applies on top of:
https://lore.kernel.org/linux-usb/20261208072352.3800545-1-piyus@iiitd.ac.in/

 drivers/usb/gadget/configfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 97192de3daf8..68c49a72e57f 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1318,6 +1318,9 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
 	    ext_prop_type_is_unicode(type))
 		ext_prop->data_len <<= 1;
+	else if (ext_prop->type == USB_EXT_PROP_RESERVED && ext_prop->data &&
+		 ext_prop_type_is_unicode(type))
+		ext_prop->data_len = (ext_prop->data_len << 1) + 2;
 	else if (ext_prop_type_is_unicode(ext_prop->type) &&
 		 (type == USB_EXT_PROP_BINARY ||
 		  type == USB_EXT_PROP_LE32 ||

base-commit: 52ed49975815071fae9252f84c7263256e6e692e
prerequisite-patch-id: 62f8c8a6bc938f3d8bf5392a063304c8509228d8
-- 
2.43.0

