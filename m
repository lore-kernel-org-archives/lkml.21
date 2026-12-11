Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957994;
	b=idupmsVkzgBmmxWAGxKo7ZR3rz/3vqc/JC4Sz+gpG7js21WCM4Nxl1mVIceRrFU7Ph7m
	 4aMlHZhaSECZ+KEIBOW2JaFhUmlxpYsPfWc0Bg1Xd04tAQ8B+R3kWPH351/WV+jaDCyfw
	 M5hlbqrJdgciZRCcmp17p3ZRjMnalwoVlHpAgboILV+BI//+PbNp2CY0OcxlQKGLrPaRD
	 b7ql+otQYlScnIpLiP+iGCsO1USN09EyKIxBoPDp8ZpmGNjL64av72ZXBvJqquxvnARm9
	 /OjzZXMJTacjBVdrmaSNyKj7XnVvjPC8GmxZ1jz7TTNrZrp9p0jlqxMIK7kVk4I9jJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+Q9agXqbK/otPhNuOslYuFmyZhbN4gBa/t1jHFdykYc=;
	b=BsM4fSUthfAos5F+b9+PD5jDluFTWye2lnXF6qA37CSUYiFXsPF46aoVh7FM6/RXB/h4
	 /vQRNdPXGuxmlOVYWZwRx+BMcA5zluYTg1wI5e95iWUwbeb/uoh+GqsiDHO0odh0VuKL4
	 beCW6EasZQI8yZOz+W5FnldgML+LKi2WGd1nyq9zIjqbGB1P0ppFmAc6HhsmjVPNnhYAY
	 jHSyQWaeZqsvpkhKUOIzUVjoMMjyxzCnI82AIbyyP/pe5Ifg8U2HnsKPLP2ZSTdbmCnp5
	 s9dN494hSD1uxroEsMlFxnBK+VgVUeqZC8tuCxyvId3I12kIErH95l5dPu1D6kz5oqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXPlZmS1;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA9D606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA9D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXPlZmS1
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50327a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957992; x=1797562792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Q9agXqbK/otPhNuOslYuFmyZhbN4gBa/t1jHFdykYc=;
        b=QXPlZmS1dRmdAxzynCP4IrhLW53x+QGetsUT7Iqsb8kuYrijtQs9yL34yIPzAntd2W
         XImgx2QYrVBsire2wOgw3JhMtWihEuv5BZiUtLczCg2IIfWawGQ9KtOc3M86ykYmNJQP
         2Vdrz6RoHbyJaTA31puHBI1wZiCBsj1wrRrG88gjJ+3oimZ9hrQdHoEDzQQ2DWfavl/x
         2JIyOnXpelLzb8za8qDFNWT8fybS1PkomPrh5KQFp3vPq0KolST5Deotg90ti3gd4B+P
         a9cllis7QQPuKwzBiI3PnWR/+W13ZMzmKuw2akOXKH+TiScEQf1nuBMSwt3Yf/ORFZnx
         9nQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957992; x=1797562792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Q9agXqbK/otPhNuOslYuFmyZhbN4gBa/t1jHFdykYc=;
        b=CZykm+qsPoQ4JMOFkhjXxi3beXemxXCpLZmR1nwcpW9wqO8kActXiiCLXT2nMQtITf
         SP8R7Khi7Ga/EzU3amryCgyftmLZ3MKxofA2NMttFUqoPNFsTEXKYOlolsQ5lKeb+FnF
         G727kN7VrRP81OdHWd8He9Dy06cVbXn+Co5i7MVFxNQXeeFSzAQoSbaPh4mRqroSzdP1
         t3UhKRUbM8A9N1L8SMuLax51erUxt4CClJRUmdkUui1uveuCTPEH1uzlCVcv98EbXgZj
         cmV4MYUz8JVmDV28RuX3CkIZsRcLlh9F2gdGhIrdiUsZv5M/Jtpp3ppbdNUbugB0ROcK
         Jtyw==
X-Forwarded-Encrypted: i=1; AL+hErEiCwNgN9lfNHbGjkKWjCO0UpAJdAvjgSSuTKOlZmlY8J1y+JCDau0GG1K8D0fIsivequ/qNrJPcs5fvpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX75jI2g3G3xMC6PIYyIZVnzYmkuG5d6vxbUAdtDPCKVN8JH7o
	RWV97e3kVSHHOLGkk7B4XsRag+G31gFPLCZlXIGw137zBGb87P3F1lqC
X-Gm-Gg: AZFdTZfjIKE5oZrh902waTfYXHDL2c/usDLTBx/CjpaZGD+iASELxDfdqBH/73oPcku
	cMJ2YSWR+3gSQTEodX4c809nhPddgKKaFFnZjvZCNvF6PvMpYh3KNDldE7TmJPU0iPrGSWdfbFW
	9XoLk2xCVFq6PwPKPwtsFW3t+DlN2i3mud6McchJGKgw7VTTK1oU6FGtaj7AFp2c37lT67X+bTP
	a8w6vIqCFGcXOaJcR3CGeZfMz0DBj3K1LCNJJRFpadkv9gAPYc7EvkCSMGysKiPBsO4v1jQrp6M
	ZOhbSWf9NvV02qdiGz9sOaK619ijbHhTUliU8lRw3k7Gca3dmDwyRTgiund4ZjgY0gx5FKtiTDI
	BPBDKsZ3iTO1KQmXyxtoCakfHOe1ah9aVQTiEtQFeJ9K0Ct3po1IMGo7WxHpf7Yqrm4HN7wnH5j
	ZwlEH36jpPXzqwvj3UwUmz5GIlV3v/qoZx9HsWt23YnR1eoK43Pqdp4Pi7puK2KSgQ0IzIl0aD7
	l8b2PCGo2Hx3xXM92cWfVkVUyzDS40+hYCFKGcvPUExn2NMmhqFrhjfr5UsTa6/mB75WLnYDZbH
	ODq0r38AJ/6ipTA0N9RsccqMcRlvQM1i5/ydeceaRFeaj+pbUGENLuoMktDlOWhlWHXtYXAWbJ5
	vlA/ajVg=
X-Received: by 2002:a17:906:85a:b0:c55:738e:ef08 with SMTP id a640c23a62f3a-c55d0a9d050mr66016466b.0.1796957992326;
        Thu, 10 Dec 2026 18:59:52 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:51 -0800 (PST)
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
Subject: [PATCH 23/44] HID: pidff: Refactor set_effect_direction
Date: Fri, 11 Dec 2026 03:58:56 +0100
Message-ID: <20261211025917.2662277-24-tomasz.pakula.oficjalny@gmail.com>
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
 drivers/hid/usbhid/hid-pidff.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index b469c1d69168..a3a50668b41a 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -617,25 +617,22 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 				       struct ff_effect *effect)
 {
 	u16 direction = effect->direction;
-	int direction_enable = 1;
+	const int direction_enable = 1;
 
-	/* Use fixed direction if needed */
-	if (pidff->quirks & HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIR &&
+	/* Use fixed direction when called for */
+	if (PIDFF_QUIRK(FIX_CONDITIONAL_DIR) &&
 	    pidff_is_effect_conditional(effect))
 		direction = PIDFF_FIXED_WHEEL_DIRECTION;
 
-	pidff->set_effect[PID_DIRECTION_ENABLE].value[0] = direction_enable;
-	pidff->effect_direction.field->value[0] =
-		pidff_rescale(direction, U16_MAX, pidff->effect_direction.field);
+	pidff_set(&pidff->set_effect[PID_DIRECTION_ENABLE], direction_enable);
+	pidff_set_scaled(&pidff->effect_direction, direction);
 
 	if (direction_enable)
 		return;
-
 	/*
-	 * For use with improved FFB API
+	 * For use with improved FFB API. Currently disabled.
 	 * We want to read the selected axes and their direction from the effect
 	 * struct and only enable those. For now, enable all axes.
-	 *
 	 */
 	for (int i = 0; i < PID_AXES_COUNT; i++) {
 		/* HID index starts with 1 */
@@ -644,9 +641,12 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 		if (index < 0)
 			continue;
 
-		pidff->axes_enable.field->value[index] = 1;
-		pidff->effect_direction.field->value[index] = pidff_rescale(
-			direction, U16_MAX, pidff->effect_direction.field);
+		/* Placeholder direction */
+		u16 dir = pidff_rescale(PID_DIRECTION_EAST, U16_MAX,
+					pidff->effect_direction.field);
+
+		pidff_set_arr(&pidff->axes_enable, index, 1);
+		pidff_set_arr(&pidff->effect_direction, index, dir);
 	}
 }
 
-- 
2.56.1

