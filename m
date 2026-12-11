Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957989;
	b=chpKW9Vg0ch/EGHJWutF/Ew8PmHNay4zg5BK3kazL+ZrrmRp8e4/CDLVqt1Tzutl/KZf
	 PF5D8A5MMip7Qs6QPwGS8BQsSRsQxraDWiq/Bew7VeqAYrw3hBDt+PgWKh8J1NPypG/SK
	 ngoVFOesouzUQPczU+cElu/7h4kyIMFiZjrqIVzz0+t279TPczuQgA84p/PaWl0lkhXPz
	 qS/NGT83oi5Mh7NiTRtlYs5Rc5KqLEj74io0+bS1I/ETiOgmi40bQHDszXF2oY71eqkPl
	 QdnulDA0h2h9fZvN7aIkfghENp2qtR1PUgjOsgkadSE8nLNLv4+z7ybBYxbQ6uUIZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ilGP0wBpIadaAVTCx2vzsuXWGjFM7PWIIozuZeXOw00=;
	b=GJfIMQwNplLmyqbuIZ1CoarMQr0zS33H9jsNNBuDlFa125RV9d5o0PZw3xSTyRp631Hd
	 uPnj6fBl3n0Rcgjiz9Afj/BuaHkgKi2NPP22tnmK/2tGAJZb3TGCjQYHHMwV0iq+1AhiC
	 YMfPrGVEqZXS1QQnaGn+ncyqmxh0zTpWrpPZq0R1oGA66iQ6ltsabcOFZFNcR50dcH0jO
	 vu1hl14QH/SfpZMeIM5dpRJK10WMwVrUc4wKOFRoXgrS7FI1qatGrzYAFfeI0PZWusxvm
	 iazYvYjtA7OKwcbxYEeFwcbiiG2RJf2Kv26cC6y0wysJ4OLb3RFfzIIK/HXJkpWaI8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R10Xe971;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B7360A2602
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B7360A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R10Xe971
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c524ceb14ddso4007766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957987; x=1797562787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ilGP0wBpIadaAVTCx2vzsuXWGjFM7PWIIozuZeXOw00=;
        b=R10Xe9718tb41XUFIm28mTjHClarceUQavaxYzZR5Bs19oHBP1i0acKgXv08+74yTr
         1UmhxvbjoqUornbRw7Ak5Fzi1zbp44zMgzEbOcws0Sin6/uMfSMqBA0KvKoLzUBDKflc
         BWhf4vyhuvxSDQqs4sWaxR9eAhqtTf3DCrdntS/yF9aUNFN3YxvPzN26Ns/JTxtDqEN/
         DS3jHrGcIrs0LVam2b9Frkn2dkyKl1SPaVnbat7hfwlv0kQH398TW8gJeODsiNPxvpRT
         nLWUNN/Tk03f+feOAKqqYwTHBMaRQBHcFbl9Wg1OQkrr/Aw3AtzW1dbPNDa7tDtK36ef
         uNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957987; x=1797562787;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilGP0wBpIadaAVTCx2vzsuXWGjFM7PWIIozuZeXOw00=;
        b=maLTnyT9zOrnrN3dCebhZRwEdhlvRI0igbBup2RZe7xBZLa6U4KfCCz4Ylv7jn55fT
         nt2mtZiYdwvqbyyzFeDi7cvwvaO6/1xezsJzTPYOLWsrKKciN0OfCqJYn6XnlO9BmaoV
         snATMPMfhoUdRm+I7QFkjhTE8ncDXa17wv/psymuOd+dJIkmIyXU9WnPtfnblemx2bvh
         ieMwMcBbRmAQsWl/r0/EsHtD6OA+7I2lz9T82vSgikEaW5L+oIKt2Lkde6yk+dT3//Ij
         NfuZX40q4AVHSH6/MrVAtm+uwPc8Nk1L0E3D1FlY1It/VbWPgfpSVF+5XzSLFsIEevPj
         uqHg==
X-Forwarded-Encrypted: i=1; AL+hErHzHlSbxgMm1sVoYXMb7ZN3qhqawxeWXHJeL/3s1pQtXQpyPa3HLOYpHb0fVzjbM7RehtAIO8Y4eZI6Nkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f1G6YorE4QOOmG3tY2J0GO88zhIZCE/Nb/HDZuL13JjesqiVK
	R0Vt9ivcwALBvLIvN9fX/TSYetNsTX3VUzWvPO4QspafumYQvJjMvxbP
X-Gm-Gg: AZFdTZfmwy+vWUZhq/vX+FuZzytACTg+cGtUHiNXVDoiKw7/31oSBiI7HSPJVjddHel
	Q7JhO90DsZOfy6TJgO6kNdjKB4I7JItpuoHNCtOgFKENwwkm9Ek+roAPEQxcwz7I6Dw7O/9V2iE
	+5jDseXEZ+nOlz7lwafco2S/rvi6RE0pz36987N5ZbgwJstIsMWaiwPoQzNX9CVvNFo6kZmbbPa
	MnCYPnBNcaQwnEWCG3qGiq/EughD+LcULEJ46U/vIDp0t2ulPp75WFBZJbQSjEd2be78Sp+kIOr
	d1DuSYkPyTWAeAPMfqqgssaeAY5v0/UF5LrnbZGnxXWDFVt9r1tXMCbvivdyd4JUXgrceUOWHo3
	4fL436QaDw4txOQcUwIBOQ+vid8ZcIogkB9AclvyT4U51eKgEMqPETDnBJfByjBrmfr+0CmGQkJ
	NtcvY9dhPgfbihFjsxZbPb0qeg74M+a5tvM85av94j7Ap9Ms7fyv2bOY/UB68Zr2w/pnGFporOF
	LqBCOevUEOB9+dbNkvD1tLFiO6+cpT3AnZ84pC7SMXV7TYuO4B1naj+cts4+Jo8osuoMpSktI2o
	Avy1b3GiEv9iRQ3rd5H3zM1GYkS2kORdNYD5no19JUqTGiNkL54tC/cje+5w5W28RdfIk/tse5Z
	LMZ9SLJQ=
X-Received: by 2002:a17:906:5946:b0:c55:8aca:1aff with SMTP id a640c23a62f3a-c55d1deb1a7mr57560266b.0.1796957987473;
        Thu, 10 Dec 2026 18:59:47 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:47 -0800 (PST)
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
Subject: [PATCH 19/44] HID: pidff: Add effect count helpers
Date: Fri, 11 Dec 2026 03:58:52 +0100
Message-ID: <20261211025917.2662277-20-tomasz.pakula.oficjalny@gmail.com>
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

Centralize effect_count operations and logging. Easier to detect
device quirks/anomalies and no need to log in every random place in
the driver.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 41 ++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 1e27ec0dae53..2dec09df51df 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -256,6 +256,47 @@ struct pidff_device {
 /* Check if HID_PIDFF_QUIRK_@quirk is set */
 #define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
 
+/* Effect helpers */
+
+static uint pidff_get_effect_cnt(struct pidff_device *pidff)
+{
+	return pidff->effect_count;
+}
+
+static bool pidff_change_effect_cnt(struct pidff_device *pidff, bool increase)
+{
+	if (increase && pidff_get_effect_cnt(pidff) < pidff->max_effects)
+		pidff->effect_count++;
+
+	else if (pidff_get_effect_cnt(pidff))
+		pidff->effect_count--;
+
+	else {
+		hid_dbg(pidff->hid, "can't adjust effect_count!\n");
+		return false;
+	}
+
+	hid_dbg(pidff->hid, "current effect count: %u/%u\n",
+		pidff_get_effect_cnt(pidff), pidff->max_effects);
+	return true;
+}
+
+static bool pidff_inc_effect_cnt(struct pidff_device *pidff)
+{
+	return pidff_change_effect_cnt(pidff, true);
+}
+
+static bool pidff_dec_effect_cnt(struct pidff_device *pidff)
+{
+	return pidff_change_effect_cnt(pidff, false);
+}
+
+static void pidff_reset_effect_cnt(struct pidff_device *pidff)
+{
+	pidff->effect_count = 0;
+	hid_dbg(pidff->hid, "effect count reset back to 0\n");
+}
+
 /* HID helpers */
 
 static void pidff_hw_request(struct pidff_device *pidff, u8 report, bool wait,
-- 
2.56.1

