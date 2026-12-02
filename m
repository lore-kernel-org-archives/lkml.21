Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238080;
	b=44MMi1IBHwgec40g/9Bmheh+U5yOWY+vucQ4IHm0gXz6XqMbMtEJ6qqQjitCDIm8hBBZ
	 zNXvsdWDCRp7M+oJvqR3dIz/Q8kTP1jsRGzSoyThmHnu+D6CT83Hx7cNKhgwX05T6rGMh
	 Y6TNGgVg2ZNyYW5dA7Hje9v8Lq/X15HwfiGodpuwxiHGee0rqpMwmm/xbcwEzrwe/Pk0I
	 jLEfIrSgMWhwmJI3xy79U6pxTjzOud49kZjKN7r6rxaXhwxJZ32wnpemVUtRADroZVc+k
	 dNjPkoCb5JQ7zgfVB0ty2B2Pzp46f4Jdn08a7lY3Pdl+M9VpeiXHsBApjv/FsWZq6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P0hpaZWStX8RSoURvtgXbvfCkw+4K5VOMxlKd7jvDxE=;
	b=AOJ89Lv3SOhMUa1Ankl4vzTbhocZ0PITwsizFOZ0lIdnXsYduzlmHDDYkvVerkgsaW1l
	 y7sqEhiBR/WQtewNXL6xm35xQFHvOOdPJCQNNOqsRohBsYoWDTWdeuXByyok4vltCyt/S
	 M3S7Gu1UAAVpqc6XLx7HmIDiVT3Y3IHM3nD4dv2non1PstaKtA+Wb56qFFDI1hHCFOzwb
	 sfbONV8DI3uHFqLj+qPTDvtqkcwqqtHoGsYxeE70UGVjx41jMbSIiwpPjhKgmJeDDV/G4
	 GII997vY1ay0Y5iEfAU4x+vptj+jt4GxfCrSVejPfEid88/WaS6F3pFS96nukAwhaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ihzy5sD/";
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D213F606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D213F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ihzy5sD/
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ab3b29a1d4so107897291fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238078; x=1796842878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P0hpaZWStX8RSoURvtgXbvfCkw+4K5VOMxlKd7jvDxE=;
        b=Ihzy5sD/ei3axl8BAnhnchBIpfxRs88RgAm1TZTgiXln06eVSsumxwJsJe6qeaKq/j
         xBfUSHCQr4Ozf4uC0xakUy6VcfXBsIOH+fK1UYsNIw2V0uPluycSYpBw9lVZPforw2Dk
         zWlv77G9E67wOXiDIMpzBsh/ZY1Qa1fRlPUZ8dP80jyS/Ki4IRtvn8IVBhRHAgF9axLD
         4zhqaE7qvY/3cQXVLdvPaT6E/CTgQ78Z/gEE9AV3dv0DvLUSv37ba4rsMbf0pF3c1tD4
         i+rIQMkJaDRRYLSdPpVlFHZLraYZBh4zMx1k5jUv+9Zi43yLpKnIZiT7B4ikhU6jNfHu
         OMkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238078; x=1796842878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0hpaZWStX8RSoURvtgXbvfCkw+4K5VOMxlKd7jvDxE=;
        b=ZQ0FSHSnG93WfgHKlz8L+SYZKQhD/u8U85BXuGKgoErY9nFL//CN8wuhKJm9GS+PQk
         8FulKICaulYf+DHraeT6/BQTW/yLwq2b02mHCenr1oFawWIWM7GdLoYqGjSwil8t7VeB
         R7MOlYoEvsFWqBAIQelMddHb080Jq+D5wGALho47KBxBk3hzRIMpMOs/Deh6BqJ7fKZd
         HdPZekvHXhv8u1X8V4aqE7MnNTOQcJZwS+GSfynhC0750F110bar2y3XnftegjDVFGOo
         e2AKHgjsG9fno/CV2op9N776o5dovqVheTfQ5uQqi8ysYSiONyvIJDe4JdS3xd2bA50L
         1RVQ==
X-Forwarded-Encrypted: i=1; AL+hErHLS2CLMmaU2eGHPNzCeSojDppUOfw51GhzYEeS9sH3MkwmTraf+ddKN/X7bH8jiF3sexrFaDay4x3dTpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jECYpjFcPnqdQ1Ys2A1A2g/+w2vlm7wbNKjgAqyC3kzr3j5HX
	3+Ib19QL4D0KMvdX56zzzvozwErRGurzhq9Xs10wlr1kQ6AVJWaPGTuA
X-Gm-Gg: AZFdTZcm339+97UkY7A4ItsqOC+R1qoEdLCqd8Ef1ucvZHbYlYMYjUIQHeVAhwUAd1/
	E5KTjJ4m3FCvrs0eQNKRT3lmDP+0mQeqOfUmATpl6WZ89OUxhWL1KHhqB1U3z/oMWwMg4eN3gxq
	zQuEtsEhXml0kA1UJfLF5lQEq7bnBhCdf/AZFNPTpd/0z6JtfLTy481uKpbERrO1UNBJqOanl1f
	NmX6tkwWrQVmVhIOkp8BKb71WP7Rp7IeZ+7ODCRl+are0WLh4aW4m1qz55KEIXOER2AchEVqKa9
	MF1laUSDS0//Id97XuECIwn8ywiVKMWKNtLBWxEacknJ6CcM0VWY7GbMXn2lbrecFtO9wXnAUGe
	MopjAwf2jczLaYHabGgOFoDHL1NfXnB0RjBtGNZEWLAKhYusZFExPn9hgg6oLP8VFcyI3kx/yII
	5CXwSnKdM37uGRJvjTnKWD1stZ0/DVT4V98QjK50WVhNv23wcZB0JxhO+49jfweTOGelZCPiHtw
	Jpyq8fYKDkiTMPkVGUo8DZbPfiaXSbSj4/vXeCc6Cj7PejjticVUaMfJ3GkXtGUSIcneDFQdJtI
	4gQdzz190k/rAOu2S0jBYoMec285HkYm
X-Received: by 2002:a05:651c:a1ab:b0:3ae:7dfe:c212 with SMTP id 38308e7fff4ca-3ae7fa07f62mr113900801fa.17.1796238077845;
        Wed, 02 Dec 2026 11:01:17 -0800 (PST)
Received: from archlinux ([109.95.34.84])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae80536a6asm104851871fa.26.2026.12.02.11.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:01:17 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	vaibhav.sr@gmail.com,
	mgreer@animalcreek.com,
	johan@kernel.org,
	elder@kernel.org
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: greybus: audio: add missing newlines to sysfs_emit()
Date: Wed,  2 Dec 2026 21:00:48 +0200
Message-ID: <20261202190048.30966-1-andrii2014hatsuk@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Sysfs show callbacks should return values terminated with a newline.
Add missing trailing newlines to sysfs_emit() formats in
audio_manager_module.c, as reported by checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/greybus/audio_manager_module.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/greybus/audio_manager_module.c b/drivers/staging/greybus/audio_manager_module.c
index dc90cc2d2..5737f2a32 100644
--- a/drivers/staging/greybus/audio_manager_module.c
+++ b/drivers/staging/greybus/audio_manager_module.c
@@ -75,7 +75,7 @@ static void gb_audio_module_release(struct kobject *kobj)
 static ssize_t gb_audio_module_name_show(struct gb_audio_manager_module *module,
 					 struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%s", module->desc.name);
+	return sysfs_emit(buf, "%s\n", module->desc.name);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
@@ -84,7 +84,7 @@ static struct gb_audio_manager_module_attribute gb_audio_module_name_attribute =
 static ssize_t gb_audio_module_vid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.vid);
+	return sysfs_emit(buf, "%d\n", module->desc.vid);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
@@ -93,7 +93,7 @@ static struct gb_audio_manager_module_attribute gb_audio_module_vid_attribute =
 static ssize_t gb_audio_module_pid_show(struct gb_audio_manager_module *module,
 					struct gb_audio_manager_module_attribute *attr, char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.pid);
+	return sysfs_emit(buf, "%d\n", module->desc.pid);
 }
 
 static struct gb_audio_manager_module_attribute gb_audio_module_pid_attribute =
@@ -103,7 +103,7 @@ static ssize_t gb_audio_module_intf_id_show(struct gb_audio_manager_module *modu
 					    struct gb_audio_manager_module_attribute *attr,
 					    char *buf)
 {
-	return sysfs_emit(buf, "%d", module->desc.intf_id);
+	return sysfs_emit(buf, "%d\n", module->desc.intf_id);
 }
 
 static struct gb_audio_manager_module_attribute
@@ -114,7 +114,7 @@ static ssize_t gb_audio_module_ip_devices_show(struct gb_audio_manager_module *m
 					       struct gb_audio_manager_module_attribute *attr,
 					       char *buf)
 {
-	return sysfs_emit(buf, "0x%X", module->desc.ip_devices);
+	return sysfs_emit(buf, "0x%X\n", module->desc.ip_devices);
 }
 
 static struct gb_audio_manager_module_attribute
@@ -125,7 +125,7 @@ static ssize_t gb_audio_module_op_devices_show(struct gb_audio_manager_module *m
 					       struct gb_audio_manager_module_attribute *attr,
 					       char *buf)
 {
-	return sysfs_emit(buf, "0x%X", module->desc.op_devices);
+	return sysfs_emit(buf, "0x%X\n", module->desc.op_devices);
 }
 
 static struct gb_audio_manager_module_attribute
-- 
2.56.1

