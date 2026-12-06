Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575587;
	b=JRwswHew0S8+D8AgyXWwXVuFkFqwkdGGMpDSzIEZv/6EFmkqKyVTDcgHLskJio7H5Vhy
	 /8R2Dc8FIoBaARBtD1tOQkj4AH9BHydggDtZPjqagbOV5RxC+QWz/FDl0xpsibt6HwAzw
	 Nomi3ovcDApg6XHUE+DqCU322cEWhZybxOHuEdH0ryMuUcdGWux/fjNlSSMxsd1z/Zy6v
	 dKfRHBgOsQuOhXiwBsFTEtmRpM4433rGHJ3QEUw3B7CEGJwWktuF+8DcLrhF++Id01QKT
	 pThPvPhyIZ/a7qJP7e4Kik0PC6gPp6JCMt8bVlq7+HnWlFryhOm+QHHlcGsOjVvreOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QopENm8WotbPwn6Q3t9s4ymBrlvgHfwBqBApPVE5f9U=;
	b=GsY1IKSjK2feyfWrGwGOyCSq0VpfBvRs1n6Y602hBNhb8giI2nxCOvFBexyKvKLp/mRE
	 JJvLytiLI+/50Jha2oVPH9VPGtNoDHase0NC3wa9zrT9ssyLHk/j0Ly5NtfrjVwMNj5XH
	 piT4WF4RO8eItt+p4z+O74yTYRn0FLcQtGxlHMMulJkarZp6DxT8rtrWPxqzRf36d9L5M
	 /6dpD+Zm2POCLGKg5gLeK6cesEFtOcmkp4QFMiJWAkPpZqPecxBxCpINwbw3ZQBaXrhig
	 vOCUzHQnXcqqxPAe7+KMUO5OAoznMYC0kBuTShC4cYOubHeMouI8awibOKcWKNsz4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2BUM2iE;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E76606A33C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E76606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2BUM2iE
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86288992de5so2086377a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575586; x=1797180386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QopENm8WotbPwn6Q3t9s4ymBrlvgHfwBqBApPVE5f9U=;
        b=F2BUM2iEg9Djlwy9XMfFVLbbwbBuo0VlKNr1zwD7PY1aqCsNKZGyLK4l7BkOhQXdD3
         krRqS+GzY+kjEoaN/CvuqbQn+gDBCe4w9h1TMPqnvmzMFSZsC3OgB570h8lDFNq+Jn3Y
         v7txznmFcbvN2fu+Dpg7gKHgiNDvscjcO6QjFchL8xUlsWS4Ek8kOnoFKby3dWO/djqW
         afWfKRk90hRCwKQ8h4JioJQu6Tb8rSAbCKaW98f3VwF1+4PfSYfAuGDtFbBSLJYCDG5q
         o0co3jloo7LpSfYlu13ZruKUo/yJYP61qBGoDE6ysDztGWSU+XKTDplK2gpJGiJJtWOG
         LTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575586; x=1797180386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QopENm8WotbPwn6Q3t9s4ymBrlvgHfwBqBApPVE5f9U=;
        b=QEjPF3gHIQOpu3V49cra3+QVZv6dt6yZ4HuIaBINhlJdHCp57AmaCaHechxxXbMgf3
         OZBuI0Fqzlk49l4dNrHkubPq35P1eggLAfPJoXeGhe3RPozNHz1vyM118NZBPWRL3iC9
         PYENhyY+lPizNCl5+8zkYytmFTkDmWPhNkYSurVXPpDWizz/mcWPdQe2or5/WMd6osU0
         jF0ZGJUjNU32T40uo2DsPlGlLZPhID7XjTsJlFz7I3Zb0Tc9hScBOU16POtFJDz5mBxE
         Dq0WIvngXp0n0qn0ch9A6lFbaD24EK6KcBEZf8waxMN7aHOgX75F46NhyyeXcO/9V9yP
         6wwA==
X-Forwarded-Encrypted: i=1; AL+hErGX0U3WKLiQRxFjP7ihS3ufBcsrtJkOyRyPQqVbqadvrr39IR55hZbpMPCbxo+b4eX5FJWYs9aYi3CdK5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FPp1/CxTfX5UK83o992gAuoc0vp2jJ9Oqbc/MmHlC0nc6dtAY
	y1HbfoczKd3Q5JZBi7vc7CjplO5vVl50fnc1UJpzIPrReNp+5vuy0XQ6
X-Gm-Gg: AZFdTZe593g3N673zyLKk+4l4wkimA6+DB+iIPGBjyLMWnnZ7zHv1587NFm5t2bhVY6
	9wnxFD1tGWhu5EAh0mP39gSaF2kp0GObeTXVuTb7jwviQh1J7HG7qHHQCU4W1ftB18N7rEOknS1
	jb4nxaG648aaSCI7IZ6SfvLd1V5quQSgZ+pmW4M0Rree1JytyD0D5H99RbsucC27EWhCe4x1pBH
	UZ1KAqC6sYkMVREplHntt7zQk5UMhlcLxcjVnX09IJ6Nm7US/JW0wT5YQY5J4Y3PipQUZZIzlT9
	+//GySXyNDRK1QupKXuSPZ1bPmFOJyKVTNBajsQVZoBAbkp3Zz8k04xBrIHrDgicNRSdxwGjFtI
	pfxxlJ+Dwap/dvbNe/NSvoRWQK7FMI8sKhJAoLc6i7Rg0OFG8IxyRBT/1g8ETdddXqVJh9zImvJ
	OjtAocFQZjM+X/HbUxdeIPiqOXVOqAc9xQtwzNTVN34+TkQ3fBXG/RiZQZrJEpxlwpRZ978tWGA
	ELQlqAGcGYGAxogkbEDDjL5ps+fdfKG5DBCPhSyYScxsFZ4f447o9ZDmEnRvQHF/g/mDrRNspTB
	VAIh/lE+ykbNh3sU6dT9X8cQ7bhDjrTvUdV5ZG5Omxpkq7JlXLrVA6z7PaQhAgua7Gc=
X-Received: by 2002:a05:6830:6ece:b0:863:f306:b130 with SMTP id 46e09a7af769-863f306caadmr6645586a34.15.1796575586031;
        Sun, 06 Dec 2026 08:46:26 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:24 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 02/21] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Sun,  6 Dec 2026 10:45:46 -0600
Message-ID: <20261206164605.3509988-3-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: The optional inversion in snd_ctl_evo_boolean_set was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: name the changed function, snd_ctl_evo_boolean_set; add Fixes]
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

