Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681481;
	b=b0LV7YMTGnFJfrTgEPX8ZTgfTgk1Uv243JqJWGPJNQx7CmdVhU9WYMM9VCMoSb1mWZJ4
	 I32id0eF4Ysxg+a94V/utQnyXZDFJSE1dxHHw7cbcN8JiU5OK92FV/1tExripVe2DBBP1
	 9KwhX9BR2oQvwoy2nEHe7t+uZKW/Caa3gmtjVsEkcPlO7c4SepYAJJK/BcF/DXsm9tWZv
	 xI/1Y4p7xbiEkEVzl7GWodV68GEiNl3nvDcN7md9kDzY2o8MFvxYRcWQkrtrXbbCNqp1g
	 Z0bXqPfhPpd6MNsJA+QPxVrmv0q/GV3EwedpZIu/3qm5SoOcuhfdeO25K26p6IyuK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
	b=Ed1euOdvd+lscO+n0lkIQuLMW0QJ/V7SXuXPMaeB+plk5uiz8H556a7oINzgtOQVrMJG
	 Wq11+Vcb0zYB+MYbZAPBIno4FzVAdqJYKianH8i3UeFOnV5U9M49PW6qBjQMr5QhLkpjh
	 biGtJLWfxd4V0ZDHfdcVLaPGlJJIBCHT5BjGTbXqfNMI2pFjJijqQAJtAPTXHHUOjFEd0
	 vPYEvoi/TX5Bv1jZGgXzjwJsNt0idWBU4CtyvPt/tT3yNGDPqNKnkcXcPLvYjlNR9JL7Z
	 vG/WIHZidomQv1LLZ6o60cFtTltIhIvcBW/KRFF5V/W007pNI5/49DyLht9FypvNi5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2zrF43f;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ED460A2633
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ED460A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2zrF43f
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862a5b64755so2050902a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681480; x=1797286280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=B2zrF43fJz/jPeJrhICrNCLAfS+qJ6q60wYK6F9ZOcJWEAzw2snqTLc8HQQg93Aq/8
         z4UBKjzczlbtb/UEmScz4gxtbMyII+akXAR58ebrvjrz84FomIlDJQvepWxAcMChrw9U
         XyxiSqYfG9l8GyingQ5OTo3Spi9dczM+sB8wUH+S3WScF+oGoD4pbo6IyGkZuII1eaHx
         U4d+O45vS+juwIgOQiXN2FWui1di/ry7LIulRxtPRZi5tk1Dk5Zgf0Sa9EJ/TBsL4URw
         V/Fr7V1ZpuZf5dQGPTaEXD9PuhiLa9wF7OsEGKF7VxloICkIFSFSqYvshQRkeRKTfNVZ
         6otQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681480; x=1797286280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=DdSoyfRLybuKhd8DDppd6Xa7Rbkn18ghDh26+xyeicYpxYaDSCkgABWXLNffDqJx3u
         lqZnolouVs5U3ju5n6iA6fTZ4OanZUGSG0Ew4xihs67rfNiE6nWgapcCcAlbXPfFxIw2
         BxHXW79khtzCLAVib+3DBFHiBIpfxk89J+WtyMDVOwYIYlXYrX2x+6m8Fadf0XjWsudi
         rpZ5wwEicKCpaFcUUR/z31/cVglM5ASpOPW6FZG+MBZ1HBqBP0AZMdQ393JLh/Xb0jw8
         WogKSNVIg3Uvfo2CS9SPgeFvspklzB5/mIjgzX1V5iNo3kxBKi9zv0LIig9jjVKv4J2P
         ZZIg==
X-Forwarded-Encrypted: i=1; AL+hErGg464Vd8NhdwPrF9SqNoc74WnPXZzNEhtYkJqTMBQ00aPHf+111w/Rrlg7rqG7P36IBMnWXYQs5GTHICo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aJ9JFv8zk2ZS6wCxETNP27L/HIoXWtOxXzrWn+1BTUWu4dMaw
	3QStB6w5dxWP1FHjG4cg/wMEemgqmDEHte0NkbAtLO9AL9Bidlh/3H2f
X-Gm-Gg: AZFdTZfzZDhs266kBPFsHnHoOlWY+3YqiYjqHyOsqQ4D62kIKN9Ix85I4z9H8JohaKJ
	lXdqn9ghbKB/QpSkz9xeYexbtgQRGLwpdh4mK1PkJpVj6XIsrKNMjIJCHPxrzNgxh9DmIfonZW6
	7ZlK3WT9TEOsXKwRRMI3T8NVBk76gqlCdQbFmxaNfLoUPa9C1oL+JXSO9zGN08t4LeQPIqbmWj7
	Z0yRoSPa8ZURNEIB1TRnY2YKWnLmZj1QYKt8YfFJselnYD7hWDOmag4aAUBdvBisQ/9ZRiFfC5C
	xF45FLEXBJ0rm7eazNFIzX51UuthMa6FRj74rb8UX4v9/Zgm8ONAos0FWt5kWW6o+zewzUu4c4y
	oL/8VNELhpGOVQVcc5+LJ9tJDEgF2LZRguOEccLccjX/ZAZ0HDLS+rLnvjwLfO1S1v5WKEQ4zcG
	aWOJdT1/4T74McvtFHkVVOP6ODLI6vNP4OhaFfSFEq6IiiimipNosBk/TyYdyC/U3P/4M5oGt8+
	2UkhgoNeV6psIH7wNvWj716w4s6FrtvExU8s6nqn5ZvkF+NTS6nlkPsr0qTeixnKEvv5VNYswj0
	EEROxh10pGzt3rVASoXdclssod8MoRtcYIQUeFFDPE+r/h+51TLDmfacUZc3rQTjvzIhDd2THW6
	9OYfFPRRwhCmvHOqjLCQ2CabNggi6zqwI5vNsp+lXtutJ8yS1DkSeUZ9r8bHrk6+FU/lPh03uaU
	2rFjEb8BM/mqhXHC3VNv14i37CscpNNxrZ+vzTJxvlvzFh0tac2rLbrhc=
X-Received: by 2002:a05:6830:922:b0:862:c4ae:7fe2 with SMTP id 46e09a7af769-863f895d694mr11087819a34.4.1796681480043;
        Mon, 07 Dec 2026 14:11:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:07 -0700
Subject: [PATCH v4 7/7] nvmem: u-boot-env: propagate cell registration
 errors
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
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-7-97f75ffaee6d@gmail.com>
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
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

When registration of an environment variable fails, the parser reports
success with an incomplete set of cells. It also leaves the OF node
reference for the rejected cell unclaimed.

Return the error and release that node. The layout core now removes
cells added earlier in a failed probe; the legacy provider already
unregisters its managed NVMEM device when its probe fails.

Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/layouts/u-boot-env.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index f1fb206846ff..96be020f0fbf 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -55,6 +55,7 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 {
 	char *data = buf + data_offset;
 	char *var, *value, *eq;
+	int ret;
 
 	for (var = data;
 	     var < data + data_len && *var;
@@ -80,9 +81,13 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 		}
 
 		if (layout)
-			nvmem_layout_add_cell(layout, &info);
+			ret = nvmem_layout_add_cell(layout, &info);
 		else
-			nvmem_add_one_cell(nvmem, &info);
+			ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0

