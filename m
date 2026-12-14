Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243299;
	b=QM2CZ05LvfFc0Y6qBNJZlAM5mChHhFb2K5pLC1yyoYxB6Wrs8MTUsB7wAY/ZYJjrk3+E
	 2OkOLEXJ5seGl++9kQXJUCUuTopk0mrD9ycs3XrRjSB0V3M5bpVFv/Pf9e/ZfXOjNnYld
	 w0UnggPObD7MNtGEb1r0CDpyOFaiAlzM13Tmj1BJGSoWKwMJiP1/73WjR14AjzIIY3ycZ
	 3YauyvKdIO49jYldPwLyCwu7BEToGBdOigM7yH1LByHG9DUrr5/+6xjtO1EGP9VUO0+b/
	 0KOX2uw6I7z6xfsdtcEvWty8+qvny/kCzkN0XbnzeDPV1rL7g5I36/RNgHFdJ7sPtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
	b=unOMRxrutkc/X59qsHcKcp1L4wM1PCR056msATaV6cBAJ1jR9hcjLwWYlkGAHSTW+5zr
	 wrp8EHgvgJfKYfIdGeWz8BHyjJ3///Cc32AWHViahSrqhLSRYP7tGw5OdWUOgxbYQsUWQ
	 DadIztuCpvAIWEYCjcdYJT8pys05+lRagfC7qk5XEp3VdgxYSfNc8VoM9zAKr9tXPSiYM
	 rVerkFe6BK4zXVLLwMhH63N5cVtLVbZYlw9rFPq058fdHx6fjmqPOTi5NR4WvsGcbCEdy
	 LyYO/uK9KPQCfkvZwMLN9zQujQ5jgfz6rMr7RKbQIHKL6E8vfpLmR183ZSv+M2Cvr1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erS5TNnu;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64438606A687
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64438606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erS5TNnu
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8633b750a19so1587573a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243298; x=1797848098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=erS5TNnu3JRz3MYqB8/ZxomMZoVzvhzK9dxo1ZA375SiPIK8DyMj1oyvkKjZTXAO0z
         RSA/X3k1MYW47Eu8rfsiXCYv0f1sqjCa7Hra8dPLaAIc5fILc1oqSjjamgDgu3qHTBPP
         5Tl2W0XsXzquRk2Z5G+9W7FaZizaHGRWWinP28gQGtZy4Sw9QQcLHggaFHQx5PszjICj
         G4hYSNTM3ncTGUnXSZ6i52J5rZRhrrztunI4S7jMkYip2Pi5dXugQG7/AsfKkkmlkPfv
         y3Lg91lm15cuDHSbLbtRDtz1vBBLLKCXjYeUBdWSLiJLMuzFgYgAriZsruwuZl6v9Z/E
         6elw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243298; x=1797848098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=tz+09C1qccnxRroNk/Tsbeunfq1iMhzso90Seiemf5pvZEKB++SWfFRqhcdL8Rn1lL
         6BxXklDmtjESQaC99RqzXgUcXD2RCBRrk33cZywAc6AG4BuymLalx5hvhSp/irH2v8GQ
         lbeB/Qcqv0HB4oBXBzR9hstPjmJzJ/OkKYTh3NCHXcz1a3PoVkLhU1JBQzUm2HuUUK54
         V7dioVWnrI3tudjOCCJ+yuto1GbU5WWkxq8bZozRbX1hgp/sR3SDh0VnR6zTufkt28jf
         IJNrniPpmHx0K/Qu5zw0HQN8GSGn3qzS3ZOqhg66Dv4+wqJbJlfPZFvkJV94wlcAdCnC
         VH+g==
X-Forwarded-Encrypted: i=1; AL+hErFi22SZKQ6xe7wqGrYL1GJLt16NpGGp5siQygVBYNr+XGRpVYXjwXpCJvoSPjk7uxLIQiScGn80dTGnVgg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f7PlDVJ2FFEesFFxFTrUBAxWa1ywyrZ+xEp6NCUamUxVPUAeI
	FWCUB3V0Yj3OyMfoYJx2VZnegEkwZH1W0rhm5/OsjTnVjmz2FfmyNT53
X-Gm-Gg: AZFdTZcKF0u9Y3gW+8OcSeGwl0n5otIJHl0FJN2zPJIuBvSmcpcQAvp1KZQVlSuWVAZ
	w9qbDKAOjGlhi6pAzCXdMst5fbmK1n6GqadBXnbHMeyhyhCvJ7P/zGuAXIudOIn1VlaPpzylDvx
	W1J+E+UHURLRIvWebEgjIl5P2m/wkQA49neHgRXYJqhdaLsxBYk5xgNbpq2UjDG7DvOAyKIN8L5
	9e0K3TNMysDK9GRQyzqKBSl9I8Fxjgi4IxRtrxcyZHoANiSS1h7iqQQG4eUf1kq01gYvFslY5Mq
	7kYezKClvv6ZW8LTUVewveiBYSSzoBlHzFx1RVUVgPtMHivzlq0sC7TEmSL4L13C3J/0CXkX56g
	9WCmqZ5OkPkAfkhwtmi5ajbsgpXl4PBdXyLPRBGTXnPzoRPGG23abehbul3oGANyqiDdZZE9ris
	IZMUR8U8qPkJpfz/zeaIXmm1+zOPitXeVBDUlXN3neGdWKWp7cfFEPvHgcqtM2BwOVGm76pEDre
	Fut8Blo8JX0k3RmH9lOnB3Rzdkwe9gGZpxzDidYcX3qy913AoyWtV/v2QdVv3RPUSrbaxlJJ72K
	9POHy6kFyXQaLUZTS1v4RrIoQZDG33SZ+D3CQZgQ1+WJKly26ld5CnSzb85R8dbjQX8j7VN6H8w
	/mmVfV+H82U6nxKr07XNGqo6F6DIJ3IzvGKLpufzoJYPSkPzjPUpuQTcR+QyhmTM9vjh135/vc6
	8tqOAZQ9d58dP0+JgLr3z/U4OC+GgphzChxbr2X+qAhWVqsG/DpSe5QwOxy1OR6cp5rtND2AeNR
	FXw
X-Received: by 2002:a05:6830:4ac5:b0:864:4f17:868b with SMTP id 46e09a7af769-86474e5d2c5mr6633585a34.1.1797243298325;
        Mon, 14 Dec 2026 02:14:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:49 -0700
Subject: [PATCH v6 2/7] nvmem: core: bound sysfs reads to the cell contents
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
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-2-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
index 0ac27a13b43e..df1dbfc6d08c 100644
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

