Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681477;
	b=CBkDv3SL9EWwfq2B0eeeD7g7LVgv8u9OrEgDNCKBmO9EQovw7l7LTHnfOU3ncKSDGplH
	 RPxI7AUV0Vzdts0O9m9U22ByQzJ16np+hchud8FYFvqVfQVd3HdbAOjKWE4UtYOrk3cYA
	 idobWK0TMIDkNGc7D3LvLq3sWgu5AtCsd85Nosb7T0CJdgb08YycZ3DccKv0c3qZP5l2j
	 +Kiy72cjMgflAnbfuxN7dFee0oMEf0Min93PvUU+098qQYXePN/wZE9Y9E61QG7C9uGB2
	 ic/F/TtVlvp4So7Ysim+mbFKeV0qT8gnGVAC1kZvGBeHE+iMHvXJK3134h2LZLPZkHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
	b=OUyqmPrbcsq59+jH+BsUr3bOI8f7OkMEy0W18XZD6xTXLkHlKnLiIv2i6pqsCbdOapzm
	 dvtvYk8F/Co5d2QFWb3fGnj17CtypB0NlRQA6B6WgArzrPASOOw8Qcn9gDgS2yERtGwaJ
	 azhvyVea2zxCEJF12Do25Di2vxxHqljRnj4hGYjxs/BtVI/8+NUUmT7gr+QUOVTdOaBnM
	 /Qd2Vv04PQQD0puR5hjazBtuXdOcxSHufpfa7waK0svFqp3FNcikShmeOouu24SipoMA/
	 nJjRFeAKUC11d1XflPSQgqF5HX6WskXMPeUh8TP0eYqa0nyKwQy1pDUQaladd59LrCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udYMiCX7;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7F5606A6AF
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7F5606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udYMiCX7
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad5f20016so2395215eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681475; x=1797286275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
        b=udYMiCX7fpUa36IfjaZ9tzEiDlLeHns5NMwErtit1FH5PKGYdeFCQySrfbZDbAQ0FS
         vzlRVyKe8QEtd84c96xOMmUCcqVf4PaK3U82G/i93Cg/AJep+tUtzlMrCIcLmd/qwyUV
         Yg37Mi7MEdYBYxupIq/V/VInYvvc8TdC5z2CT2TJ/viYbv13Kmcz+t4vfyoam5u8jHhC
         41yPG53uWSg5W8/mb6gyGW0U0zItN4cC9GgrDyn4m4ElcUsnKIVUHjrVXexrMaKWK97e
         5qPi6OxMVc/+QxersuwT2d/H8c8jZlWCjcCn53p/1bqt1O29XJJRw4k7mljI0IAjvSil
         WD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681475; x=1797286275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tk8fnKhGlk6CwHJzxlr29axS5Jxgu0Mrc1+RKqyS+2k=;
        b=UhbnytjPw83F+++PaTLD691JVd27wLjgtL8gSfCaDGsGjxKi6YbIhR/H8V6G0JpjgB
         HNIDSS8sqHeF3+FFILThHnfjlGsHIS7DyXpQwmtQzx/tm9+sdfmWV8DUFiBcL+oKvLGf
         5WYVBdJsTfp8jqrh0xXEbTtQElrVuUYj/cKW9rg2GPAcEpqgqALlcBXlGFkiMFhpmseK
         36OzuudOkgOCBMywATXDkWdy5ZjK2XMmnNEc1cBPvnrBcZJ4BxrM+wPfC0B4930bZPPb
         nFxhFw1igmMoyxyzBtnoFhAYGOMlbhoiURcjj/XH5eM7h40KUGCaj9tA0Ci1xO0M1fWH
         pqNQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ+G1FF7PTU4txSxl0LAv172njPDH9zfvluI6ZOt2uDNNdFM9LbRyZU74qlfFyTXdw+GnUIn7KZZvKK24=@vger.kernel.org
X-Gm-Message-State: APuU4Z/isgLcfi8mK5MMIMyXA3hi/VFoHko1FUbcBbOg2zHYAwuN7x6U
	POEHFJJh2JZoctyQIMKYOzYCh+Nu3B+NRhKKOkQRaLm+7r9+gzHZAWlX
X-Gm-Gg: AZFdTZfnEInXMMe3zLqnuzruM9K9baNKkFQizKyw0mqbLe1GNPGdceuOzvbRCZw1Yvm
	mLFamXm7rnoGA+IB1I92w1xevD8RzzMyx/NzehQl2zoRwtxaow1zhEcjsr9j2OyHRxNQGOSHMMH
	gz+iqjC9x9BOpJBXc7l4F7nirdUEnFciSLNYYKTm2Oc8NBk4hk0rEScWwvNtL4Em51IXu6JQADg
	S7Rfio6kdwBx+kLce0W3yuXQX8c5p8bjJU902f+qLBajUwAEkfoDwoBd0nmwWLe/BGXfwIy2v8O
	Qh36U30prx13L7VogSvlKlMHfoOaBzrAC3GMfabpJUYOczFxhkIE0Qccd23ny2iZl/wMEaRjVAd
	mPGl0F2RF1VoQBgTLuncbpzQud/21V/u337tObtIVuCUwertwtsFuuQG8UjSmBs4lDOAuWwZDMD
	HhWsM1QvjfdH2wB2wjFmbkOgJqRCCrIjIf4BTrV3IdyZJYSYMmAr6jwNsa4nctql5w3yf96TxdY
	z2x1/5tAdctKsiHRgXD56rRazb6xK2oPTTCYwSZkf3Rm+5U3Fs9U9oBSTjQudsizaF/eq7mug1H
	vKDKH4CwRQ4os/OfTU6+DnqS4PKnUwgDlsGZJIBvX8IEopI5u3/9kBO9ZtcTQBfOGQe0uyXBAmM
	CdgPlcCJVjuR1qxqoDyErb3xgF53UeD74gzCgVUdnK2P+6NwBaZH/JCovGiroTCpUnY/BtuvlWV
	onG4NmEeFZ8mqPlpWUEWLtZbQIw4+OnW9Y7W0oOxKnWYTCWaBN3js/dDw=
X-Received: by 2002:a05:6820:f003:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71bf1acf6bdmr9714598eaf.5.1796681475157;
        Mon, 07 Dec 2026 14:11:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:02 -0700
Subject: [PATCH v4 2/7] nvmem: core: bound sysfs reads to the cell contents
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-2-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A U-Boot environment variable with an empty value can expose a
zero-length NVMEM cell. For a binary attribute with size zero, sysfs
leaves the read bounds to the driver. At a nonzero offset the cell
reader subtracts the offset from zero and can copy beyond the buffer
instead of returning EOF.

Use memory_read_from_buffer() to check the offset before subtracting it
and limit each read to the remaining bytes. Return EOF for an empty
cell without reading the provider.

Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 6f51805deced..fa00a03f6534 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -20,6 +20,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 #include "internals.h"
 
@@ -369,8 +370,12 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 {
 	struct nvmem_cell_entry *entry;
 	struct nvmem_cell *cell = NULL;
-	size_t cell_sz, read_len;
+	size_t cell_sz;
 	void *content;
+	ssize_t ret;
+
+	if (!attr->size)
+		return 0;
 
 	entry = attr->private;
 	cell = nvmem_create_cell(entry, entry->name, 0);
@@ -382,19 +387,18 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 
 	content = nvmem_cell_read(cell, &cell_sz);
 	if (IS_ERR(content)) {
-		read_len = PTR_ERR(content);
+		ret = PTR_ERR(content);
 		goto destroy_cell;
 	}
 
-	read_len = min_t(unsigned int, cell_sz - pos, count);
-	memcpy(buf, content + pos, read_len);
+	ret = memory_read_from_buffer(buf, count, &pos, content, cell_sz);
 	kfree(content);
 
 destroy_cell:
 	kfree_const(cell->id);
 	kfree(cell);
 
-	return read_len;
+	return ret;
 }
 
 /* default read/write permissions */

-- 
2.53.0

