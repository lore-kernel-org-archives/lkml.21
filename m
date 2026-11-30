Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057124;
	b=b34HzI4FnRlLWiZIxfam5N/U/HXg9lJ9TSd0dWgc+ihCHM/KQuHKXTsgkrMUXBFu8OvE
	 /KuUB6IrmdM/+OYU53tJ3culNXIWXLFTm5UurRzmqn5YoMy0pG1GQMLJhimdeKxDEiB6O
	 UUwQ0td86DMrjBugRdEsdQDYsbmU6vOAJ1CrtnoRigULfXdQXk6I86tXMLTrR3cPcAQIm
	 8QX36Rux40pxTyvRQxPr08rA3CA5AYR4VFQb2lofB3bsa5W5IUgWNgoKD+QOY0gAP2jNo
	 iap6njc2CK4s10+7t3+GuyaJ9MaHkMXBgq2N/sgbsWIaXzU/clV4FW2oxe+GyPxXc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=za7lBsAqag/F4rfW7PrbtH/1ynVPKHE6vVdtSedyLmc=;
	b=Iw8Bwu36OmH+l/fMefeRo3iY+krwWbyk80nD+4ZeDPR83NEBLuLRAGKPaKZg2cKZLSH4
	 s/nliStX5MfIDljPPIVq6spYYYH3fiAUQJWmdGw/kILxA4lMojFbRnjL1vDnjhx1Hef8Y
	 paQQYUub0eKlM84ixIEUm1R/+KT0F7lWIStvK3BQg5Uyw2tdsY8xM3qzJmDmCJmZN8S+y
	 GGt2Ga0Dus8E1qgOfihLfbRjZzi4ANsxY6jKXoZ4AD2cyhC+RwkBg369Do/gDar80LCtn
	 ADSoLpKHssjzpIFJ502Be7IsH/otPU5MOLBiqEDA12I7Swlkgs6ludm7bvyYIaqzeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv9O+AWo;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1656A606A6A6
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1656A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv9O+AWo
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-43bf9548df4so10153734fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057123; x=1796661923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=za7lBsAqag/F4rfW7PrbtH/1ynVPKHE6vVdtSedyLmc=;
        b=dv9O+AWorrpA+PzemcbbXrzZjn2FC3pWk6hpvXW7h2pDYD1IUULmkaJJBNaOFoE6Dt
         py3ftTn3iaNFAYWzuWhpj23XY5pN5mA734UzcjhefyalTUsnYk+NHtvwRVVq0Oc499cr
         hKWnJOH67M3Y67bQvlmtg9EM9xYvAD7LZb58EHM9Qih4nM7TQItrgGwnM7tyRMZi1Qkf
         lNCANBTp/Ga2Zz2xN3pgSGwvRAsRLHXU9mD1QmzjUGaJqg+LJEz+3z7fw9mg2hW7VaWE
         Jk2VlTn8jKtywSddz8KLJMGuE1xlFWvqkBJXd3rfyoC2jA2S9PQ3Xv+eVEHk7O3uPHNL
         0tOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057123; x=1796661923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=za7lBsAqag/F4rfW7PrbtH/1ynVPKHE6vVdtSedyLmc=;
        b=hbhAHh4IKV+Hhq4/k9YuSr6EbvQUPY8sXpIaqslJaH4dX5M5NvNSHRwslxSWiWLd5A
         rh6+W/OqZ0oIxZvz6AKDB+YgzUUtQ/8qD/B1CzjV0pBT/nVgZP1+gH9HHzHVBgP21WeH
         XOXXpXRA+HvpWUW7A9ExwYZeqbXMXDjIOKqRyHE4uW0yDFPsJQ8BUzkXV7qJvxNDBPqI
         oYt5bJkJuriPTXrh+9k5pJQAxSGFMutf4sEroF6RkhtBt52F4GjL6ji3Uy6HWH6EJbIP
         gFGyFBQg5DWf430KTtmJB6jKXIzQTI7crJyZ5khPiiFdVYRDad6W8MN0HbOj75I+se84
         CZcA==
X-Forwarded-Encrypted: i=1; AL+hErE9cPYnQX6C30NMGgcthK9MhXHxhvKlG6J8VGnS/sS8S+l6JffGxrP+ohNKVkL8wjruEs+db+FuJ0wyQX8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zZypfPRkP36HEyqvO9kbKgAh6y0vc5taA91e/pXwil6hHA4v1
	4jS3E1MzKRM+e7eY6KVwAUYRzIz4tfF9CSaTqHvK9AiaJ3ZR0Tra0lccsiaSesC5
X-Gm-Gg: AZFdTZfdmy9x8i4O8VsgDB3io2i7HDG1m24UIZuf01KVJLN37Yf2IR6OZ79o6eViZ1C
	MKcGxjPsohHw73jiz60SwQG6I7uWkGsa0LhmJNVGOYnLfT5dtxCft1bODF4SmNg7mLO1NvVkeA+
	M8FI5ykKUVVj3wTfHozvjZh2rl5XJohawuqHgK33LdRLjVE0k0JP4Ih+1yawNYSTxtEyJymy0CC
	Fpm3Qj3ht7liYNsdvN2lzcp5zZc3QYhHEkPINJWMXT0g1xzzVf8jG2aI2ryILwGnhCH9Bxb32Xl
	zNdda9jU4tEcYy16Ft5EfHKm404npeQnpKSDRiNzGdDWcuSQKaxuJ9VOTCkhSS4KTL90cjQQo4N
	NESvgxHdbSRg8x6VMfJTexbKPH3dDO+hHlEtHCtTMxOWLuzygWf8BHZjfrbpxX+3byYHtNisSDh
	YaEoU/XMWWxA//8coXd2edXSb02dP4rZ1dSN9yXcyQhHcbIxCmqrA+uYK5xQWZn/14hS1dGgNX0
	IR9txfO7+/b5Rwl6rGZ/L5SjgRqW107Vs8g2Yh9DAy6HAyDzQhpN9dIGKdoVjSmgv1hJyypEscU
	MTCBmK5zcdnUEjp0lr9G7a7mPVqwo9/uUGhgPShKkAXzbGI=
X-Received: by 2002:a05:6870:1b89:b0:4af:e128:18dc with SMTP id 586e51a60fabf-4bc84f21344mr33229483fac.42.1796057122950;
        Mon, 30 Nov 2026 08:45:22 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:22 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 18/21] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Mon, 30 Nov 2026 10:44:25 -0600
Message-ID: <20261130164428.2930348-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 9218ca6314ad7..31f8d02534373 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -652,7 +658,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

