Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207681;
	b=IzBemreQVr0K809acIRwTx7K2TSFB8ioUGHZPB7lASK9SAIN0JhnYavgnuGwGd3LpYVu
	 7jYl1nAdADb2/rEMe+ngz7XKDgJKZ3bM8Estjbys/QCyhbDbhqutOr9L85CLmJ3IGZCCQ
	 Njpo5IyjLDHe0kJ48KYFNRo9NBBggDlqlGmpqiBZox9BDetFD60F1pChsYknCm6A8dZs1
	 ubuH0D2Rztj7IHxZw9IgnjhpmIvVVO8AcpTqf1xPNCi745Ya99VHUlKfrgCoi5JZhYGbt
	 Wfsj+8XtG/yc3z0PxIv4l/JGTiGZk14qwaGUnTNsH5yRuAxvk1Y0+bnI2FYZHiVhysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
	b=pkuYtF7lBtcjzrzk4WsrSLlz3AXBPH1U9D2MQvtHjNGjP4bamsXkYJpQ7IsJfC9NRV+p
	 lyvFvsd1gt0WyIwlzW+I7mPDNY3NdV81OsBVkwMUc3uHbB7eBLwXXacnYVyUgoknmYrm5
	 /uUzxF1MZm5T0R0zs7+efYBdrqJdKJ9lsK31FXu+lXnF5NGaxjyS8E7ADk6ulTmNWm8J4
	 4pQrD5mxpcCWY5GyCEkgVxwGnyk096WkxGceHRdctUnf3lY2ghXSGxFcgS80D3QOLGbvd
	 D5SR5Do99oD7ns6O9+uKDqU1ww/KZUg2itqqgFBZcHJdRnUeumBJ4WqB0P1F0NxiLYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C18C60A382D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C18C60A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1474750f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207679; x=1796812479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=pfuep8F96WAlvCZTt1Mkn3GqD1nkFpS7Ia4bY9f0pr+WdiSWolJKQcAXR+c1z7CnEE
         ToWtse+RZBoKIfqN2qV9Al1dMMzJWJ9w/bfunB4CPmr6Go3vZCytXeWIg3RxEhhr1ZKz
         j0Hh0V9F8CCgkcUNTDEWvV07dwYqxMDDjwjbFpuRHOnmF9cCxer2VQGyemiq0Wvam52d
         WZOHcCPFx3Y5RZB95ActQfxyDqE4MFJc4Liom3giYNEBYcbQKoLo/M0I2xHd3GovqOBL
         YNUBueWzoL9slDQ8drQw28Pv0+58mdWZga3+EY2yWI8zJLL9njObhcv3L5sSBv7V/XfK
         cpwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207679; x=1796812479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=0/1pVyD8mLxakYrD77p7vLVENVT22i+cg5+RJYOAVRxPbb0aEDCRX4PulyWczrZnvk
         EU2PKQsnAhRGj8pQWZHfHxa4njMlJZAHrtA+iGUIwJ7nNvGqD0/kGwRznVIQlCYM+x/c
         RijsK+8dyGXzCdyQtfSQhd++K7thgOF7zfJzy9z5dp1p7P0+JQlMaeNdshOXz1phG12b
         Mt96FD1eSd4uEFBqEsD6N7zg2J1ZMvPWmewIQb8+TvZLU3ypJ2QWFJdDPU9QJ4r1yZKO
         u+znZ3l7lfIxRwcL5tUKbwGJ3rl9F95B6FAfnsdHACJkMF1sICn0b7MzGxwOREAHnYEY
         YilQ==
X-Forwarded-Encrypted: i=1; AL+hErGSgKhGqXDkG6A+V5k9iUaqWeU+4ukJU8a/8NgOOzvlxpXn9NjZvwM0RoOWpmpI/k5mgFP8bABbDVOlBvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4weo3CSYXJPycUYNtUn6viawxDhmyLr4NYLbbt7qc3HR0mO2m
	I6H5g3qp+UQb4VUE4y0IBRTwr0ba/omwzTenhLZH1cMRvcDRPxgSNVLip3/Y1Aa+NWk=
X-Gm-Gg: AZFdTZfd95amczfG+9hqVlAUMYA20ID0ON+7IXjLPOfe20kLWUfWDFaXQ4C3705DnA1
	ygFqloWcbtwPjgexJXshzi3dmrAtxX4C+aY3pzgbWy8F7GN0JkPByO0XkfixkUA68MYaZWy5EZY
	555xn/kDAJIrRHgMazN12gJbgw98yY4L3gBl2CeZdWopJzC8O0ZJKQ0ebFWUkFe+tXncFNtHcYF
	gWn4+GN4N02rOEPqFRjlSNE0giee5UlbbXlvtxyDxf07GZvlav6r+JnETg6mym/jHK6bpiRf7xe
	zL31ptC6ST7yhJ0Sodv73gDW3CjbBY6gPK6dtgh/3rAIOCwxM65e70z6+yS9GHuuvyrJ7a7Lg/e
	A3yaSKVIRlyrcqHlaOA5qnA38XpxZ5W0fisJIyGrni9wBmItybRAKZu/0rCf9DLn+LR8GOt9PKU
	brD9IDH8IXE01WpkSLb0oc2Rbv65uzRNgU9sgYyNlkXMNgKrKLT4UpyryRCkluvTPs2+YMxustz
	BX4PbPMYc+l3xm2ailPisvDNbbj0NP04Ueky5XXulsT+jfoprO1BMcWDfz9n8mV4Pg69hvvZGgF
	CplYZbCfvPubN8iD8XLaWC+XuKi/TBw/hdWObO+tIheUlvf/mJwi2CrzhDcpoOxeElSxQhxKwgk
	0uO6ikAhC+w7Rw1EqtR6r9/DCs1n0AsgOzZZ7tak3sKlhmtR9FLajeb/7sN8KwPDWF6Kt5zCSZy
	24hhUnipuBD1hrym3s4ToW2i/frs175d78WPB4ui6gVCbJXFQ+A+3jLA1KEh15z8w/Rw==
X-Received: by 2002:a05:6000:4617:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4abb19c153bmr75770395f8f.21.1796207678886;
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm64538348f8f.15.2026.12.02.02.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Wed,  2 Dec 2026 11:34:28 +0100
Message-ID: <20261202103431.3727508-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Instead of pointing self->pdata directly at global_plat_data, copy it
into per-device storage in struct hwbus_priv so probe can override
device-specific parameters without mutating global state.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 4f4bd668ebd2..2f25cf0028eb 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -50,6 +50,7 @@ struct hwbus_priv {
 	struct sdio_func	*func;
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
+	struct cw1200_platform_data_sdio pdata_storage;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
@@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
 
-	self->pdata = global_plat_data; /* FIXME */
+	self->pdata_storage = *global_plat_data;
+	self->pdata = &self->pdata_storage;
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-- 
2.56.1

