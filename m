Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957977;
	b=5LkelUez1ih2LG8pfPKGO4WJ62lC4ta5kPGoXl4ZNIS/tIEzQRHx63ejapi5m7XcjAvb
	 kb61I3Vi37hjCewzrFPMnyuMsaJklocCRCwvhHjWaJNsdU0w3FTI6m9MmCZY9dpSyZ+2p
	 ygFW7kxXzyRLsloz1a205qaCKXaRFf6FdZtuwmAHPOqD2JizTUDMhUgEUpt0LlMd3eE2H
	 3hL2K3I46t/op9LsOzSomfjVdysBIqnJ+9cvelJMwcyWsO7/hNV8t3tmXekYMShVT8GY9
	 JYF3E+BpWZBLQaD1thkw6VtqbAEtfT4M5hHCM/Wv+ST2xKpC+KicWH3ZcqZMKD6QVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B3zdVejHbSJVfyLKayBwP/YeQZ5AbRnD9G1hrZkx+oA=;
	b=y1S/ZTXZSzP5FpVl2vgV51Ae0Hx14RgH/DYc1FWVaOT8fEoRo20zH76drHIm3TwYGYFY
	 kRnltyEuKPksr+HnOv5kgajvHx8sYeu7BF5XNhu3NwL1XGH2in/pdY9gV9hv6tfMDpZz8
	 a3BkxX8aUcj018KsraAKBA76s0GjOKNdr8F3y6BjgdKudLVcIWa38cG2+CDGb5hLLaFS+
	 8QCV6QgCv4JB6o93JyC19yFiX/4wDxf0snSvT/GTzH0+uzx4fscBVzkYJlJ6jgq4GlFGP
	 m/SWHatEwVNYnO4z/ptcAeOZA+WpxPShqdM7mVOACAmnfS0S7L3/d2fM5DbhJqZ4NPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YATFdytU;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182FA606A6A7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182FA606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YATFdytU
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so51814a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957975; x=1797562775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3zdVejHbSJVfyLKayBwP/YeQZ5AbRnD9G1hrZkx+oA=;
        b=YATFdytUz13MgMtEIhX9xByQb1vB4+x1Gk1sK3S+LljqRiR/i9GvyLVVgh/8sEo+df
         e7nUntuwz9k5sddwGyCYFVCuXHEuUnZACzRmSCHBLWX8+aBcxdpDzwl4IXPetGj+2kbW
         HH4Vw+uzja1Tr64DVg2Fr7v9WeLPRQkQrPfSl+V3mhDPg+D8uQfwpgkWcyGQI+L0WZg9
         Ie39bdgHwlYuaOjLFF7GplQhthhaWwRF0J9VpaRLscgVDDPUf7UkUJoNuv1CMbU8nZ/7
         97OqaEhoryS1O6LMN0r4EcIij8YnseAM9NIuHXkFZ4gtquPJZWnRH69c9whNj6unF3k+
         fe8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957975; x=1797562775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3zdVejHbSJVfyLKayBwP/YeQZ5AbRnD9G1hrZkx+oA=;
        b=EXTpNIfj4f0eNReTIQpDeJ3zqyi5OsTgLh5SX5IkQlP+DmVqqmhs5f7ijqdJbPbQbP
         ygnn0HSf+GtcI+oKy8tX6CFWbLQ7MHfzL119ogtcl22QwI2qCI2HLP9bGVSB1uP4KE1O
         9tUSy02xgXv2ZF9Qtl6UVIm/nXaO7jo2QGxzhHDW3F02qH6kS2CJ34+43uLCTLgAhm8/
         Qy2RPj7OWQeqhEyVE1LxcZHr47b9UFgrtPhc1ixPoZGr/YV+GzL2wzqtrzzt4nGiC6/A
         4tkANFDdfQSDk/P7rfyIi8iScwM8eeh6Q/o+A/mfeTrdyiYEPhhdxAqlNquJ2gZzDCpA
         +/mw==
X-Forwarded-Encrypted: i=1; AL+hErHs4It+BH+/f1rW+cgOq2yfUGODQv/g/HZlEgGtK4Uf6K3OBkV1sRUu0v0rFPg2uiNSrk59FcBzVpm1sio=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V3BtnKuZ2+oMSnMksoV0nC5ebWViYIPIQLaENgqBezoUakKeW
	g+PlBZqCuPQFyy5hpKzVPhnlL66BNisaey81dyIETU2fVrJumgOhGDmk
X-Gm-Gg: AZFdTZcc3Gglfc4h76WPtltcebT6ShHigqceEM8ukWQgDvzSVeMtl4RP4krzpsWOjlO
	SXfw2kDBEti/yDCpVrUX8A15GB1bb40jggLV6rJOaGqP7nT01fyhKRs2/d5DgSqsKhP1XRHCE7J
	PJy4zbf2efkWOyEdNiM/hNke+POLL6dnwNAfaBLzHNvNOUAb2qvTWrdESQkJlW2h8PTQ3dv6VzU
	omCBqwkhMk/HYeyDONKZ/PKxJwek4v4Dyoe55TPEuaYl+CUqSoxY7dGTTUg5oZ6L2NiFUPs1spA
	A5/NAATGTxpyMmmhnQgXgluxatpK7snH7/9q3hKa9b9BfXQkPaSYzZY1ZyezPQhZPiXIM93hthe
	jZvRs5v6M0s9c20RSXrEG1plK8SIyl+fnMO+CVGQUB/ggvcagL7POpc7W7J0sqp1RWb/D1uH7t9
	lX8QCNbRQrUHFt+Kidsvj0oDHk2nEHe8UEvi39dNJX3Vi2a/uP2wrJc8PpTJHy/SHrtDwbog+38
	7Tr/P02RjpLvrfKx9I3WNuq0lpMI+wgg5vkbXAydB9aFisQ2egTg7oolJ1j+d9/Hw4xBFxsrWF3
	pQfqNqljkqD1unFNf2KVcTGMMo+360XkKPXSNpg9U1Br0E4utl/jTZx7vS9GmOQcQqlBCRU7g01
	2HxRUhE68APFZR+PduD/JP+/GZufT
X-Received: by 2002:a05:6938:a008:20b0:c55:7408:53db with SMTP id a640c23a62f3a-c55d0983d04mr69488766b.0.1796957975504;
        Thu, 10 Dec 2026 18:59:35 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:35 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 09/44] HID: pidff: Simplify error detection in pidff_find_effects
Date: Fri, 11 Dec 2026 03:58:42 +0100
Message-ID: <20261211025917.2662277-10-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

For faster visual parsing and using less variables. In preparation for
detecting effects in the same loop.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 79d20ee0b32a..108f4f7db885 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1358,27 +1358,23 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 /*
  * Find the implemented effect types
  */
-static int pidff_find_effects(struct pidff_device *pidff,
-			      struct input_dev *dev)
+static int pidff_find_effects(struct pidff_device *pidff, struct input_dev *dev)
 {
-	int i;
+	struct hid_field *ste = pidff->set_effect_type;
+	struct hid_field *cte = pidff->create_new_effect_type;
 
-	for (i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
-		int pidff_type = pidff->type_id[i];
-		int usage_index;
+	for (int i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
+		/* HID uses 1-based indexing */
+		int index = pidff->type_id[i] - 1;
 
-		if (!pidff_type)
+		if (index < 0)
 			continue;
 
-		usage_index = pidff_type - 1;
-		if (usage_index >= pidff->set_effect_type->maxusage ||
-		    usage_index >= pidff->create_new_effect_type->maxusage ||
-		    pidff->set_effect_type->usage[usage_index].hid !=
-		    pidff->create_new_effect_type->usage[usage_index].hid) {
-			hid_err(pidff->hid,
-				"effect type number %d is invalid\n", i);
-			return -1;
-		}
+		if (index >= ste->maxusage || index >= cte->maxusage)
+			goto find_effects_err;
+
+		if (ste->usage[index].hid != cte->usage[index].hid)
+			goto find_effects_err;
 	}
 
 	if (pidff->type_id[PID_CONSTANT])
@@ -1415,6 +1411,10 @@ static int pidff_find_effects(struct pidff_device *pidff,
 		set_bit(FF_FRICTION, dev->ffbit);
 
 	return 0;
+
+find_effects_err:
+	hid_err(pidff->hid, "malformed effect types in device descriptor\n");
+	return -1;
 }
 
 #define PIDFF_FIND_FIELDS(name, report, strict) \
-- 
2.56.1

