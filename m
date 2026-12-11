Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958012;
	b=c+7tnxiJlokkGujuJYqvlaXOGQ/vacmP/dh97fG+s4u6D80Sg53PyLEs47qPTEqaIRVA
	 LeREWrIcDWPWtAUnKUhAhtEpGVejm/dBpRadjNWEn4mNpvlJfN3cE5haxP9pdgjTDRyWO
	 TGKm39075BckuSmNKnybaSHKp/0HkGExeKeb37l4RR7rVrIDfRbGrclIqlripkRt12XtN
	 lQ9jaB6qAG8XB1I8XbY8OIJDUG2h0ra/KAZ3Z0hIVNX7KzqOlDT3sAsY/snOQ/S9XMp7C
	 678oMHW1v3ZhpTKxFdO5xRNHCyrSj8fWk+p++smtoLSNhxNpMVsVH0J/hwMI2TL3yng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zhetPx8iSzeGR6oJOw4bYakvhF+9ad6csvbQACEQjDk=;
	b=Ux31L3n1+nC0zHWqidyvKyD4JE7KcTrnrDTfCbtSVgQaeDbBzMLXW/snNysdMKXIjlxp
	 gFq3E89oAOluN0TBTmh6HHz8nfBCeiRwIR5sci3uoZSj2DIHp4ecq18PLyM6zpm/Bgifu
	 vTD4KL9CF6OdkoJ7wKz8aUTg/8KZWgGgihimXuqg21/e9IxIVFgr//fJkJ4Z5fD6BhW+u
	 09hNbBDU15P3AhXcZ4bn6crWG8PWKIwblIwaYUJwhne2Li0S4MwYitaI8W7QlVqUKbkm9
	 wODiHZFUYINhqNGAiPTYnC1kr760YCeqSJZcbilsHACtml5oRHrNP7zqCWHF4YGBoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YdWu0Aq;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D48606B6D4
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D48606B6D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YdWu0Aq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4260666b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958010; x=1797562810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhetPx8iSzeGR6oJOw4bYakvhF+9ad6csvbQACEQjDk=;
        b=0YdWu0AqR3tInJent+6FRqEKWPN77DvoaQ86LqjG5YmkFmvpEHDiIOa6gT7yLqs5+c
         DmFZPvJV9GTRBdZFgAYF7xUpbgnrg13UzOBtLTnMerSH3MPlHYJIugU7q72t6r8QDaj2
         0gPn72slddDDgXriuUU9k/nXTNHW2lxB1HbztxIMms4aQEZqtBbM5Iz2owqiNWnl4dqE
         MW8ZkxwzKeswQ5Y0SMM/1/99lbX+BjpsM28qH5gu/HHGrhN2GVc83maHlXunb0xZdEl0
         EMU42nRPtdnDrwc4YKY+UotcPBcWOIPoyIwiZfYuEbwsTJsW+K5PJ0XpuhIlA6sXok/2
         Hf4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958010; x=1797562810;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhetPx8iSzeGR6oJOw4bYakvhF+9ad6csvbQACEQjDk=;
        b=weISWT3SfuZtBrXxXMdnmyWYhGYxmwk1+PJLdQwqVbn5cjV7Vu4hezc6194l6QzQNq
         0V9FikmN2OrZre534qCEIyyGnzk79Q/kfcx+LbiRlSZ5xjtL4I0zH3RBmTDasehlAutt
         v8OAANaTGh6XTXHaJJ3G+LTZlHxi4XTqjOPNbUvAdS21ejYBhlx+o+7Eu4VIfh6V+UO0
         ya/mr/HKvKKBku/S18W/CsoxzkvfBLttK+tBtvTsiTDgD2Z9sty3JSg0KfbgeZ51eyta
         wKNbNhssS+subjWBS3c50ANZoeO0+yZRsy6sb2zH+tLq9PJhoeo+Q7z9mgzxy3Cbruvv
         I7OA==
X-Forwarded-Encrypted: i=1; AL+hErGAARE+iYVvZy3hWZxmKlw3Wldw8Gt1VZyH5J+HKF8SK1BUSzYQhwClXFHR6Y1F3uf9qPDc+LD9UfpNSS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj3BzbiJV2KPGu1L8lUTJ4SzvTpz/Vgx8NC4zj2G+Gz+4+q15O
	O+ZGQ+o+of5cq5B/ZWgQi/PoVw7mZhGuRws/xPkreU5IqvXl4CreQGof
X-Gm-Gg: AZFdTZeJJYuJabo42r2EF3cvezw87Qn+6u+L9QBjOs5PldHlTbzeL5QIdVu2tqxAgky
	+kmYCKl4b+obwfdiPpgLLeQeeBd39HqW/CoOlOkE3azvD3RVdOo8hyInTtb3IwKmWgJqzh9sdu0
	rbJTGlliFr6phl1PUjCog0X1WxDQKqE9Isi7MyPVoFZxSOVM7LgQi/T3ID4RXdL98QcCr/ZpXK9
	W+dWWQ9qh8sYrIr+I8MJij5+Kzjp3dYn06/M0XaYZVHhVxPrH0BgYTpRP4qry4DbhKhb2LG54AL
	V4/tqjj/MFHtLDzo0v1HGGK+28zvEqwpe/LtYjQl8Qon+RdElK3iDKhJZWh6H0MUvrMF29ynNkR
	4wBk2rhClXxDc1zTXZFuEQqOKbhzqCOXFKh6jqzT450H4eQXoHw9rZIIk2vkp7gaikfIDNPawQm
	gIsg2M4pcoga8OJyY95gJ+WLySbLsfQ6GE3nJkiwQAEUOl3uzvs+i8G/OzQfd/arjDx5kAX7Pqz
	uNOReRxdUHyfuH4f++r490ZHn/T8zxnU0JKZhRaExLF/8zfW5rSOocuOJzfnmefPG2sI+Sc65jN
	PUoWU+dXnVsTN9g44sjTYqvImAIPtmjX05H5kr01dOnHsyDdvrdYZa127+dCeKT5eN7oLkHOQso
	8maF6HuQ=
X-Received: by 2002:a17:907:601d:b0:c55:8a64:d325 with SMTP id a640c23a62f3a-c55d0995a88mr60659766b.0.1796958010372;
        Thu, 10 Dec 2026 19:00:10 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:09 -0800 (PST)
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
Subject: [PATCH 39/44] HID: pidff: Refactor check_autocenter
Date: Fri, 11 Dec 2026 03:59:12 +0100
Message-ID: <20261211025917.2662277-40-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index fe14f6c3c0b9..7e6c01e0a1f8 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1688,8 +1688,6 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 static int pidff_check_autocenter(struct pidff_device *pidff,
 				  struct input_dev *dev)
 {
-	int error;
-
 	/*
 	 * Let's find out if autocenter modification is supported
 	 * Specification doesn't specify anything, so we request an
@@ -1698,23 +1696,25 @@ static int pidff_check_autocenter(struct pidff_device *pidff,
 	 * effect id is a built-in spring type effect used for autocenter
 	 */
 
-	error = pidff_request_effect_upload(pidff, 1);
+	int error = pidff_request_effect_upload(pidff, 1);
+
 	if (error) {
 		hid_err(pidff->hid, "upload request failed\n");
 		return error;
 	}
 
-	if (pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] ==
-	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum + 1) {
+	struct pidff_usage *bl_ebi = &pidff->block_load[PID_EFFECT_BLOCK_INDEX];
+	s32 effect_index = pidff_get(bl_ebi);
+
+	if (effect_index == bl_ebi->field->logical_minimum + 1) {
 		pidff_autocenter(pidff, U16_MAX);
 		set_bit(FF_AUTOCENTER, dev->ffbit);
 	} else {
 		hid_notice(pidff->hid,
 			   "device has unknown autocenter control method\n");
 	}
-	pidff_erase_pid(pidff,
-			pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0]);
 
+	pidff_erase_pid(pidff, effect_index);
 	return 0;
 }
 
-- 
2.56.1

