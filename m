Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958000;
	b=EiEQBEMrLeQPz9sN/NY2w2fHwlb+/Lq1IKoigcTf72Yo2VcKe+x914UbI0CBn31CHsjv
	 CRi6Yrs0BmGj3FYYUQCMiyCjVokzYi1NPd/3XKZtTIO0Ce2j2G1/rF7jGlZx/DMl3XTjO
	 V4oEmDrNYYvlQS4b/2x4hxBF7rku9V0noKsC5WlF0yDJHw7bC3Wyc2lFn3NORxji2AOo7
	 j2rfZ3r0bFC4sX5DD7B+n7cYWbQkfKVNAzxm4JM3oRDHn9NIvNFgBtNyHvi42mqf7DXgJ
	 0lPyyFgOAKylyftUoze8azCm7rKYvTmiIbUAer4ehHvui8jp4nLd20AZj7VZy8EtOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uW/7pQPpA4ML2qRBJix7sr4r0Q6LLwFx9vR0XaGanpE=;
	b=ElAswTPno2FSMd1748CclgbXV4zmXJkUKGjGiZH9kUjnk74a5k8bjAeANiG5vAVbhUxQ
	 5h7ggV9SCcKRmSUoeZNHR+Soi76aIx2IBnQvOYuErPkJlybuC0W4KJAOKnX0P5p5RA7tB
	 /2qX/oakO2tABpYNXlDfUbhP5bZp2ojgGYMe4uyjAfMRKKoevm7fXBlifTUmhvZ3fFzRU
	 gHSlS9axTDq6flC679afoerlNw0gNHSGBEq8ha7TJ0ypn1h/7TZ3Qyxdia9iNHlTxCpYM
	 3fVnCBdbACDonoX+LfEEjjVl8IYu33Vg7IGZsJXuLopjCJ/ZWTGgzPoIelNXWcUpowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeM8xnGR;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B322C60A5BC6
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B322C60A5BC6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeM8xnGR
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so62144a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957998; x=1797562798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uW/7pQPpA4ML2qRBJix7sr4r0Q6LLwFx9vR0XaGanpE=;
        b=LeM8xnGREvPQfObgya83gfhmX9+3R50GcxfLslN5iIcqfPL+gfdWdVJXTeyJmEgs/8
         aX7bpdms+9bRm+zoPy0xzUo04TcaXR81K/nn8v4t49eLYZQr3y9CPpHmXZlLtYwD6mRj
         9baazSxFI/+SC1xlYB/s7oEuA3xX2QNyCUbv6HdT8qJXELTsLgz5pGXUz6AMjKwL7wPD
         RKyNNdeJX7yD+Guh/a3cShlvqfT8GBz2cSxE8qxD8dhC3dE6J+tcoWdU7NRmidSCDY+5
         ydFWHDoWP3npGnzRyjAk40O9tzjuJGLOdVb+kBhH23he78SCBqtUXAquhzbzPBeCZNi1
         vHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957998; x=1797562798;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uW/7pQPpA4ML2qRBJix7sr4r0Q6LLwFx9vR0XaGanpE=;
        b=rs4aJiySQXVEEL74mSAzjf99fQBIJjQgvh7WcLmtrR/8ItLzBhSnj7wvRD5/BaAq9W
         /6rUhwGlZbgAj2UsH2MbtiDOaNlLOR/XMWXyy1B6BRN7D6eRK/vp3zKwz534ftvBRNQk
         kSqRKhOs8WmyJdK1KdaUzc8n2rcidWmn52Y/8ScT1ZOrIXzMFRuaoA3EqJteCOHP4QpT
         FB3xcVr+YAJkAn0hBL7pyv+EAbyiq700/GH7sPHe8J/P+VmCCAgN4xh6BABWQrSidUrn
         JPwIY6jtafeOfklUbbd6jHc6AR9/09nr980i/2cqJk5oyoCUW72Bx+Ny+yx5SKYuv3ld
         7jrQ==
X-Forwarded-Encrypted: i=1; AL+hErHlylcwu7iNnviO4W8vO8InvTLxNO0DcOQTwypKBJqdaczCpdlXjca89pQc2A+rb/vid/VqQQgctSXEeUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uENtyK6x1ued6Upaxwguyh3JFeDX0p9mhVf+CYwehQ5gt8rIirx
	JN00tpytZ3L51t75GO1VD2SSPs1bBO7LJ28ZHoG6IRLt2ZdNRIDjKddC
X-Gm-Gg: AZFdTZeLqGwRc0KHTRVJ3liCtXpxte6smQi/NKwNLzU5cVrtnnCiXeebGohqzNjG3Oi
	Heg/pizVdZb+nR/JOBbEuJbMI9DOonWEEfV6a0lbpyZUoUwsXPVDwMcq9HSpdzKnG1BUqzvNl4p
	iFqyHXqPtzIlwQEF7Q02Lkc6c2xgOLfBcO2d/+WD/pYAwQ3LmCAu2sz73d6DIqAc0dhG7PuYpcV
	1WqEqdR5we2KZ9OXO4ci3XTqYtEuay5D8reWNZKaaOkwQQ5hREagM4/T4iVl3suztJEiu8KZj/u
	zypsFgLCpmp2f20Yl9ijX63RhOm819ktDgfVziFQ0nYWjIVE6rXB14rHMKqHW/qdwuqwP8OC3mr
	ZRWlD50E6b4uc0phLE/65bYm6/JhGbVS5Enq1QFTbRWSMNLSj+/ZGDkuIaqsNK5wGR0UZtX4LON
	pXuWqEoGymlOkHedp27ZjTjVtrywUzZTf+OsbHsbD0JSOanj4FqrqgpUePPLhMKviFlIpEUSSaV
	/8+QsKLK1Lv/oeN9cZhZ5wK/8z5KzLHZ5aqiWXHizExln8rrXYJczwV8x6PwjxD9m9WeTgPp2aw
	ZSZwxZD3FMQIhpnjnDa+cLNDpG9OCH0edz3vZ9qyGSZzLe2Ama4FZnStdD2VIpx1WH+lKot6DiJ
	PCmg0O7jG5n35JeKApjMHHEnxgkQr
X-Received: by 2002:a17:907:fdc9:b0:c55:957b:a57 with SMTP id a640c23a62f3a-c55d10ad198mr77340266b.3.1796957997919;
        Thu, 10 Dec 2026 18:59:57 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:57 -0800 (PST)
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
Subject: [PATCH 28/44] HID: pidff: Refactor set_condition_report
Date: Fri, 11 Dec 2026 03:59:01 +0100
Message-ID: <20261211025917.2662277-29-tomasz.pakula.oficjalny@gmail.com>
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
Quirks helper nicely explains what previously was in the comments.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 63 ++++++++++++++--------------------
 1 file changed, 25 insertions(+), 38 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index a508e26a601a..84c1f7f53471 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -791,43 +791,30 @@ static bool pidff_needs_set_periodic(struct ff_effect *effect,
 static void pidff_set_condition_report(struct pidff_device *pidff,
 				       struct ff_effect *effect)
 {
-	int i, max_axis;
-
 	/* Devices missing Parameter Block Offset can only have one axis */
-	max_axis = pidff->quirks & HID_PIDFF_QUIRK_MISSING_PBO ? 1 : 2;
+	int max_axis = PIDFF_QUIRK(MISSING_PBO) ? 1 : 2;
+	struct pidff_usage *sc = pidff->set_condition;
 
-	pidff->set_condition[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
+	pidff_copy_effect_block_index(pidff, sc);
 
-	for (i = 0; i < max_axis; i++) {
-		/* Omit Parameter Block Offset if missing */
-		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_PBO))
-			pidff->set_condition[PID_PARAM_BLOCK_OFFSET].value[0] = i;
+	for (int i = 0; i < max_axis; i++) {
+		struct ff_condition_effect *c = &effect->u.condition[i];
 
-		pidff_set_signed(&pidff->set_condition[PID_CP_OFFSET],
-				 effect->u.condition[i].center);
-		pidff_set_signed(&pidff->set_condition[PID_POS_COEFFICIENT],
-				 effect->u.condition[i].right_coeff);
-		pidff_set_scaled(&pidff->set_condition[PID_POS_SATURATION],
-			  effect->u.condition[i].right_saturation);
+		PIDFF_SET_IF_EXISTS(PBO, pidff_set_signed,
+				    &sc[PID_PARAM_BLOCK_OFFSET], i);
 
-		/* Omit Negative Coefficient if missing */
-		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_COEFFICIENT))
-			pidff_set_signed(&pidff->set_condition[PID_NEG_COEFFICIENT],
-					effect->u.condition[i].left_coeff);
+		pidff_set_signed(&sc[PID_CP_OFFSET], c->center);
+		pidff_set_signed(&sc[PID_POS_COEFFICIENT], c->right_coeff);
+		pidff_set_scaled(&sc[PID_POS_SATURATION], c->right_saturation);
 
-		/* Omit Negative Saturation if missing */
-		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
-			pidff_set(&pidff->set_condition[PID_NEG_SATURATION],
-				  effect->u.condition[i].left_saturation);
+		PIDFF_SET_IF_EXISTS(NEG_COEFFICIENT, pidff_set_signed,
+				    &sc[PID_NEG_COEFFICIENT], c->left_coeff);
+		PIDFF_SET_IF_EXISTS(NEG_SATURATION, pidff_set_scaled,
+				    &sc[PID_NEG_SATURATION], c->left_saturation);
+		PIDFF_SET_IF_EXISTS(DEADBAND, pidff_set,
+				    &sc[PID_DEADBAND], c->deadband);
 
-		/* Omit Deadband field if missing */
-		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DEADBAND))
-			pidff_set_scaled(&pidff->set_condition[PID_DEADBAND],
-				effect->u.condition[i].deadband);
-
-		hid_hw_request(pidff->hid, pidff->reports[PID_SET_CONDITION],
-			       HID_REQ_SET_REPORT);
+		pidff_hw_set(pidff, PID_SET_CONDITION, false);
 	}
 }
 
@@ -837,21 +824,21 @@ static void pidff_set_condition_report(struct pidff_device *pidff,
 static bool pidff_needs_set_condition(struct ff_effect *effect,
 				      struct ff_effect *old)
 {
-	bool ret = false;
+	bool need = false;
 
 	for (int i = 0; i < 2; i++) {
 		struct ff_condition_effect *cond = &effect->u.condition[i];
 		struct ff_condition_effect *old_cond = &old->u.condition[i];
 
-		ret |= cond->center != old_cond->center ||
-		       cond->right_coeff != old_cond->right_coeff ||
-		       cond->left_coeff != old_cond->left_coeff ||
-		       cond->right_saturation != old_cond->right_saturation ||
-		       cond->left_saturation != old_cond->left_saturation ||
-		       cond->deadband != old_cond->deadband;
+		need |= cond->center != old_cond->center ||
+			cond->deadband != old_cond->deadband ||
+			cond->left_coeff != old_cond->left_coeff ||
+			cond->right_coeff != old_cond->right_coeff ||
+			cond->left_saturation != old_cond->left_saturation ||
+			cond->right_saturation != old_cond->right_saturation;
 	}
 
-	return ret;
+	return need;
 }
 
 /*
-- 
2.56.1

