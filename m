Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957967;
	b=fDoSSexSMipZck5v/5/GS0ix/Mwg/lWPrU7lHNub02T7ed1JjXW0q1DZNjbUbpzTY7F8
	 TSuhIYFkdIwFnvdgiR+1oaa8Oovfnz6lo9olqwImivxQWNYMCFUoE4wpj29HYo3k5fUU/
	 V71Zh8RihG9vbfuSgSzmjMzAI4fZ721v+4cs1sSr+7dlg4Z/0JHn4CdfBChuI1iO6QcBP
	 1rtQ6Y5c/27I3y1Gac6H2RCSBoXqFQn7jWkHJ7KAn4yMQHuBskcAaRf73JHgFGZEcEqZQ
	 WyZAZgDh2B9lDbgII3Emvo2k46rZBmY0/4rpVBc/GQRHTJoLAgy1hDjfXCjyA2pP46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tizK1/eAPM/RURu9Gr4HW/H9/qMXOl2owkFf1Jb+15g=;
	b=Zqpc7RZ5IXvtZthuDP5HIM4horH0pPUZfuKrWMyQ60ZZaNgyz5w16h73EzI3/VqCcmPZ
	 jkrkWd+BSeQbTKKJowB4y4/VezQr82w+/U7sHLVCm+3K2bOM9PWSFasAzSOj27ydTyXxo
	 FMnBC2bA5kaZS8qONK7eOxeiqOR0Sy/9B6Jnxm9Cxs1IW+qzjHtzITMkA1LQvWKXV89VX
	 twOakWCp6UjwGOuzIy8IF0LHR6DJpRz2iL1r3RHCbF+PJK1g2vrUgv4Fyz/uA9uF6330S
	 g5ZXUdvX11Fb9Y/FNoei2eRltBVnmCii+K42YU7cWiqFMeWYyzSEwz56vnL3FR4sTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr+BnXlk;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A2C606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A2C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr+BnXlk
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5563bb6eabso3816666b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957965; x=1797562765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tizK1/eAPM/RURu9Gr4HW/H9/qMXOl2owkFf1Jb+15g=;
        b=Pr+BnXlkmGvWNlq01AFr1tJbtJ4RMaIWM0v/RCGy//OJnISaW6OwOH8SVRJwlvXNL3
         QK2QYW487PwMwrV079EprUD2JbxD2cUT7FyuVoMDWTOUBjNxvxeaS2Xk12QmJ8FaulGf
         vpKZNygWC0ZrYSWHlVEBFbV4+/tQibOcRny8UhTczneaV7H0+3DmfnZXbnZtmxcB7pJn
         rBr3KJTzKVB+0fKJ5ZuVsC8jLqjzMlXC01gnQ5pJ7k6X/Im7zOH6+TvD3T6kFvac+1Gy
         ONPMJQUTI+HGFbgSaskblOdeggBFbMF1IR01cpMzeDXIxUER7bjMCQ0w/AymtKit1yOi
         lWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957965; x=1797562765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tizK1/eAPM/RURu9Gr4HW/H9/qMXOl2owkFf1Jb+15g=;
        b=cUx5GbnEmyrvTJa01dkLt3Xc8lVjiIS+CYauJkWTiNXvGQRGRN+S9mcWjli5RpnFqm
         hUuf1xI7R/2hAqB//s25OwT5HU1dypXrfL9NaXnQxNwaPZyVyaER39N6hfls1SgO4kP0
         SHxRv0ahM03dx7dRom7g2mGLflpYNmdaQr41oy1uuCbMDmuIqU+NSpt9vCIHF+YKxd8j
         4EE56hB6Bv0jWwlEe/jEOW4OOX90Ej7oe87+lb2Ra1/cT/83yHmh29BZ9YWfSY8XMELr
         hmuPpNacgturD7xbT41T0MxUeOASMbXAfzNCisFMHpSplrYcUzR3IcQgXA1RcqaDe79Q
         +nZA==
X-Forwarded-Encrypted: i=1; AL+hErEUCc6QuIjCyAynKL37kW6nkr/xKxHLf97TYt8COfMvAajMNbfNEpKAAOA97XN7/lI5xFhBkthrkqYJ3ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ByfX+nmfaJrNkwuZgTlCoDqqvSPPNkFjflAVbv2RahSj85at
	G5lBZrbuYNEoKmUxiCM6NsY9lvD3p+9Us4LI5ao1QeTzbZAhAtVQl94w
X-Gm-Gg: AZFdTZdrXLyKB9HuWkLv9LWpcwK58D3unwI4ChR/acdxwTHEhNxGLQ/W3DRD2+mJ+kn
	ju236s7zcy6SN2RAxt7DdyWbPBbA2f/5CKoM6dRWqcqawgOPOWXIWOYZIB7aAYElT7UOwlk7bsA
	dR13+2Rl84y26BR5XQ0JFupp60ktHpZRgjoXmd7cpJI/CPsMohDyDOYOzB43BEsXB8NytGX2Gjx
	oru2t8jwVXfaUUoS7yrQ7j11TWd+xexsAqpZ4LC7IC05vXlzEw66e46QivK9tYiP5htfBrz71CO
	pHViJ4rX/uvmTgB14VPFA70O0LCEdd5VDzwQWWOrrWr3wl4/TZJa0jCR4y5L+JwW8wON6AEdswd
	vpIBAvRqyoZKGzq4kJv6Lg2/D6G2QYsYOirSRrI3j9Eex3b6Xa8NunjZpL4NrXa46T0TTG7L849
	Epet32gKDK8vxxG8w5IHWUYYRt9Tg6leCmi2q1bxPxyHSEdyx67qS2nh/QArdMlAP7ieK6j7Wex
	l/jL6kfjgLZF3ys2ZmH9xdntz9Ij3CaTI5w4REXbiiEpRRpRZctns94Gw6oumEX2aOT/tjsjR7K
	6BvMYQKz25MSJiAJ5KR6QjUTkQhpdd2v4uO3umo/rZM+zgdDQw8u+zd3r4Bzc4qaeyWXrwluA/I
	ArLI0bnAfgDlruyN/lCPBYA4hqL1M
X-Received: by 2002:a17:907:ea3:b0:c55:908a:76ff with SMTP id a640c23a62f3a-c55d10eb809mr81873266b.4.1796957964798;
        Thu, 10 Dec 2026 18:59:24 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:24 -0800 (PST)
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
Subject: [PATCH 01/44] HID: pidff: validate effect type usage indexes
Date: Fri, 11 Dec 2026 03:58:34 +0100
Message-ID: <20261211025917.2662277-2-tomasz.pakula.oficjalny@gmail.com>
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

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

pidff_find_special_keys() records usage positions as one-based values, but
pidff_find_effects() uses those values directly as array indexes.  The
Create New Effect and Set Effect fields are independently allocated and
need not have the same number of usages, so a malformed descriptor can
make the lookup leave the Set Effect usage array.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in hid_pidff_init_with_quirks
  Read of size 4
  hid_pidff_init_with_quirks
  universal_pidff_probe
  hid_device_probe
  uhid_device_add_worker

Convert the stored position back to a zero-based index and validate it
against both fields before comparing the usages.

The reproducer is rejected without a KASAN report with this change.

Fixes: 224ee88fe395 ("Input: add force feedback driver for PID devices")
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 22951b7ecd17..5e4a937237d5 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1373,9 +1373,16 @@ static int pidff_find_effects(struct pidff_device *pidff,
 
 	for (i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
 		int pidff_type = pidff->type_id[i];
+		int usage_index;
 
-		if (pidff->set_effect_type->usage[pidff_type].hid !=
-		    pidff->create_new_effect_type->usage[pidff_type].hid) {
+		if (!pidff_type)
+			continue;
+
+		usage_index = pidff_type - 1;
+		if (usage_index >= pidff->set_effect_type->maxusage ||
+		    usage_index >= pidff->create_new_effect_type->maxusage ||
+		    pidff->set_effect_type->usage[usage_index].hid !=
+		    pidff->create_new_effect_type->usage[usage_index].hid) {
 			hid_err(pidff->hid,
 				"effect type number %d is invalid\n", i);
 			return -1;
-- 
2.56.1

