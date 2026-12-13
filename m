Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138245;
	b=POYn20wdT7CKNceOdDRHi7QpCAEMWyLNHgxhCqqGcsV3JA95+AaBOW+712Sq1MkgmAsL
	 6F6c7vd8JFbfleyCkQDBGSSZadEd6AB4t5LpYzEs9HZ6NW/OwPoLLwcWzAlT4cfOb0jJC
	 wdSqARi9jPVCNkZ4j9WQzlIv3clOEw+l88+MR9bik+r269srJNOGlULv0maHAWVbpZjYX
	 hvSJoW5rOauEEypynPA/0bGLJTwHEw4THYG6uoxeZGDDX75q3R6enRaGi9gBqVS8liUbI
	 dXbJ3GWIQ2PsR6uy+ZeJJGn9k81zGEi1t7IdZe5T6BbBrkq163d+oP4OG8sWFfOLpLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
	b=za6Tnn1QQCdwAnQDxBdZ1aEqTxhomnVAWvrNWMDdM3bnmO2BjlNgHNtWL4qSgPhXA2Ky
	 ETphOcc8bwmLncTLEQPtT1zwGqZaekS/LJNd1/aHe8odqhlSovDORtU13btZ6sRS9pesW
	 ogz9hSOOVEwYzAWTPW3DGTTkfFD6eJjOec0WtFvUG3a0HiXnSmBCHkwQOW8soa/2fOECc
	 ZQlcDmVQsD8ULtHg/AV/i5X9WbIzcE1t/HMMEYpfCVtsdVS6HbwQlxWlatK8zfbGISuNg
	 4+VjkjkFUqsIUALgcaBk9fZvGEdZsPkmZG8SCgENP3QPH+YNHPRmRbINoD0MI+hirzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BskAXyF3;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57018606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57018606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BskAXyF3
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b30ed75a1so1512429eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138244; x=1797743044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=BskAXyF3ypKWHnV6IRsEzEy2W/ibW46Jap+ONq8nxFJSKTG4DGorwkVWitb3DYvJ/z
         svU6SFbzJPyxw5WozvEPe6MaFbv0gmy0cpT1jf4IFJyVnOzvNoTZF9v2WGfP0ScgMW0t
         6LmUjkEs7r/34y8nAtdaFVJnoKZHpl16qjY05ZzfR1dw3vytJQJijIPX00FikdzYBOem
         6ocZah6CStJMjr/zLyLDqbfqBaMUS5uk6IitTQ+L9sHCHHsTNqS8/RFHOuUZBGOLbpuy
         pi/lz2R6XrLCHo0DKnPg/1ejPBMFIQ26TnADxIk6US71MJoF2pPVJcATBQNgR1tl3KIm
         3Qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138244; x=1797743044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=OmuZLU1PY5UYwu33BnbPxMTr4vDNXrLqERov7vDBrTFlyLqWwPObBC67aCPfX+K62F
         pq9gWzJ7n37zKzyfX/sflanwHmcIqo1cxhwggT+N8gxOO4FOxBeG7dZ47Wl0uGaeNsnC
         +G6Svbr+reD8yNFfMD09Y2bGVDkHrXVvvTB0iZC6bgZaX7muYmDgAM2x7+0iYGk6m6yZ
         kYmWvSKOvnpScKMixnbj49bkxs/Qhv5YTq+YC6a47fMbCs/cfPNNv1wZnZWriahFp5Rx
         2s6XMLYGLSsbnhIh5D++ArjNSgo4g2WnSvrDU+QDyomudZ1ESx7hRsVx9Zl/Gy3x6hi1
         1JlQ==
X-Forwarded-Encrypted: i=1; AL+hErHgEZS3EIkvAYuPilBEF+ckSjMNeTSi9yVtxKseoENWAfmDP98dwwIsLFUqppZs+XgOTMPIMxpZaIOQf10=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VtsfFrH2mzVtvt/cOqnpIGUB3T8/niZEVHf+f9WmWn0tCazBA
	mpsMjdMlQqMPo2DrrhvtpDRKeHQa9JUVp5g0yu+e6/Pd5p8osQAI4QyO
X-Gm-Gg: AZFdTZcXLWnyoWKuncsvecUD7Q2ALDQEEyYPC4i3rRHiRDE1Rlp8ZiMrQ4Dxl66SbyI
	/ytANxCI33vrfpvLBp93x/ixgz+4fp2bwJOwx+LlESNaFFKf38OcBf/t4vzg4InXZ1n2HndpVXv
	ne1RK7cQ6cQ6x9HDcFU3EKlChnqNS/ywoxz/KE4ylDH+YPEnvqdY5WbI9/Yh4AlRmDa1mSkOLHr
	+c5mjJcS3PJKMW9F878HS0ktRAX9e5WMYHG2x3qpNN88PrzBQCJgIB0YIqDvXCywE+hT9vhg7wl
	eNZZ4nQuMj4m711JC26cc6UI+aOgCEFHJXYeIfADIYVZtWrhP2kp/VrWfZ8p+9bYu/Nm0zASyM+
	3Oq7wfIlqKa4naBf6gD8UtoTSZkUYNbSePmVKY1BS4Xakc7l7Liw0tt8iges/rF1C3ZssxJJ1tS
	5i/E95eTLwRSaNV4vN2+8b6z31h2f7wW/OaTOOH43sHc9kWPRgjwvvotqoIzwFmG01pgw58ksME
	KSmU/WhJ5WrLxr0yQ3gY62hmIBXQ96A2I9LQKyG9V9ChND6FEl+/WTP/Ox8ViVvAru66biqNgrd
	r+/oNmxUrItAuYR+WSq5wj0VXqW3ytwzzGoXgxc/B4UMZQ==
X-Received: by 2002:a4a:e905:0:b0:719:1ad8:a352 with SMTP id 006d021491bc7-71c62363576mr2574084eaf.27.1797138244208;
        Sat, 12 Dec 2026 21:04:04 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:03 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 04/22] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Sat, 12 Dec 2026 23:03:16 -0600
Message-ID: <20261213050334.4145299-5-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 29b41c9ce1c4f..c1e0332232f2d 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -282,6 +282,10 @@ static int snd_ctl_evo_boolean_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
@@ -319,6 +323,10 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 rbuf;
 		u32 buf = cpu_to_le32(ctl_val->value.integer.value[i] ? 1 : 0);
@@ -359,6 +367,10 @@ static int snd_ctl_evo_integer_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u16 buf;
 		s16 val;
@@ -393,6 +405,10 @@ static int snd_ctl_evo_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		s16 rbuf;
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
-- 
2.47.3

