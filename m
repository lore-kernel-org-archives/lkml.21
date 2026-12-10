Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899066;
	b=oc74vXkNVLtIEk8SVL0iy5s4jGkegVM6aTBJwIxQ1qU2vRy0cbG0lAYmkroVFkXkvjLB
	 c9NJInhGNTqJynK7k1ncxOljuqc1OKzT0Tl85cFyDTU3NEmZxOLHwaD2VIqdA/EqU0foK
	 U//PAo7xPiJrEZquZzay7SwsQX2aU3KQX63S7aANIjuSJ/lZB3S6tj8x18bxuQl4oa4dF
	 YCs9F8AZAl/OjJ/2qk+TpFzKvRRCErABCOAdbgauc9wG+OHSJUr0fNCiT75BCvshtkNpj
	 AuEl7k8USdRItYpLrXHUOEuzknUNoSkcvzCB+PCEOD5M3seqAb4rwiJM04KuSkVHuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
	b=dQtP7oN1F5qx2IUK5DpuMRr/GomaCteAwBzYo0Y7Y5HjFFtUMkXsB8sYjew6VdDj4jFb
	 4i4Z7l6NgA8uSJWGiOux8crGkqAtlmLIuPMHPUSqQ1IuuqK24Az41e739QLs0ryMpdZ6M
	 iFkzHLTJThfcjn6gjhAMPjO9kbfaLmOQHx55cS+on3f2kAe8WuVwR/W7RaEBePmff8tWz
	 Xn+XTU0TgTOtF1tJSCJ5Wxed4n1WBICO0i0vwLaBwVpjjnYu1JGBpC8iY006PcEb8tJWT
	 TJx6DAesuxvqtOvjKXCmjBrpDR12YWp3sIajHjLKcfFoZu8odGghTbjVxTFZOv4xTVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jviz8OL+;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2CF606A6A4
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2CF606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jviz8OL+
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862df509ccbso1170762a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899064; x=1797503864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=jviz8OL+IuKM579CbkbD+DC35OsrDyDoai2IL7i1TEfS0014v6he3ybpirb5Z1h5Xc
         1AFQcw3D7eCI0GPA25rpE9x4VK6GNZL3pVR1nyUdWUB3YrJBSC9gV4fRMKWomc/gM/cT
         pMFujO3DKndQgHyKFMzH9bQ9n9FSZoDvMBuGv8ihWHm0Q8kdOBWEeSW3oWJmzAqldvgA
         AJmysaeLT3kPX3ZHVeR3Yn1ytwvRNWP/lFFsy1E4VDpVx2ekOJs+Dv2jEcPUc+L94dFU
         bi89nyZvZUTQJwQ7P67FrksivrAkSmF9q46Wg16bNNQGydKmwH1Nh0McEDseGEwhecqJ
         gPfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899064; x=1797503864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4qaFZ/aaOI63ak0SRsMrju3L4yLb77qt7eNX4fBqlk=;
        b=EFWmz7FQMd6fAA1HWkiW1e2zNj0GwJgtowmK4txxgxtvrgVaOi8pajsKAkcCg5Ob1Q
         zpNiIt+/HZ7EnQ7T0/bLc4Mt0dnJb+BPDKgPQZ/AE/1M6UYHQTXxHeDLXdw1xyusmg0y
         CZ7YbwcnNU1UpORgxz6Kv0lZKyioIBaa8T8bMQsBHUlCm8yobzijsSe5dFcJj8zizxZp
         ZdLh/rahkxginQFO7v29E3UYdVdMZ8HKbrjacnMXtovjARBAyNgPlahkX+1ye1tEQFkz
         SXSjd8YjU/2d2bWdJbyUK0Cfc/pJgHbb4X66nNctzRrahkG9z1Ld8bTDTF+GtIdorqvn
         szjw==
X-Forwarded-Encrypted: i=1; AL+hErGF2S9NuRpJSXfhoOLKy9EXoxe4T02+XIGDr+bI24EYzQe4sAq3GWndmBJRHEAl/MaT6+Sggas2Ozt/X5I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MgncAliegzjYzF4vGrTOemWqVAU44jbhSfASBGvTQWCK4QR+q
	fjGMNJT9OeHbj1s13EcMTzvr5osSQY9b0ERzQZlsLfWdV/zSplHzV+4W
X-Gm-Gg: AZFdTZeWTfBWfgOJ/MRnHUNBikIjbAmWFq9CDysifg4BlkZ+ezIlwE5tLiKHekU5157
	A+COnVLt38tBrzTEPmXVamc+SuVk2Ndjk0Rnvs5voxGrpp7PO3Ady0Q3TvDfJYbxwPhwfX+N+Kq
	u9n+I09drTUPsQkt5F0anAgq0tj4npOSRont9E6dUtSfTmrKRpDlfg2ojJXjtrpGeHkZ46GrEwv
	rC9ia+MA9rK/jiLBOc70vl7X1FOiciA1JG9KC8bAGwvKmE4KwyP+KXuzdWTfIiTOTnXw9+MPwoL
	IWf4tFbKzcf8su3bGInyoGo7UrGt3SlIlgBTZVEDeLzpvRNRhXfXTtQ0W5nObITlu77N6+YvnV3
	gCWXyx7rpKoeklxAevInppPGwiGyvZeYdOXBFJPklfhDaXl3jDl7NTeEzT/93cjM4lJRkOZgir2
	juJf4yOmUzEJiKWPGIFeNrkAJsw+1UQ4gwt8yo0e8/0tWLrtwaPYHzMXgR3C4Yv054a97Sv48Yw
	4jueGQlmeByFvL803t16ONmscF/trxUaKwYisWaorN6CiwkQK8GzFg6C6Qvh3Cz7v0ET//5/FeN
	e+O4isqERw6RrDH3uplHvs4OjKxI3t+/bYaxLtzE2OYI9s26Anc7hQJWXqQrqumXqYrGd0L8l5D
	Du4rtvDfANWuse0730EczHAL8WAfVQ6wgWWJzvbtLvCyL91AGMLBWlzLkuKbech67vElV/1hoyq
	UGWo5+1mpqyJq2fyiZLT2KAkMNvi9LKVJit8TLX0JeBbZ747zwJHySmT4HLCFqjYzm+1QLZweoZ
	io=
X-Received: by 2002:a05:6830:2644:b0:863:a0e2:399b with SMTP id 46e09a7af769-8643c1c11d0mr4540358a34.8.1796899064383;
        Thu, 10 Dec 2026 02:37:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:36 -0700
Subject: [PATCH v5 2/7] nvmem: core: bound sysfs reads to the cell contents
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
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-2-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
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

