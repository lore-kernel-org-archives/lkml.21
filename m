Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057119;
	b=B/nPkA7+lbflNxwsqfKgNPTYvliB+D4T5sQavrUcrS/HyWiXprN621cu2GjbFdAWl2cD
	 pmAAA/HCSzM9vF4EsDYIdxeyj53ogXRXmq20jKU4KOuaXrY9KYF7QVHaiJhrZ8bTGnYD1
	 XqsH0T+DBQE9/V+Eu+tm/RVkw2PqliTqY8Yy+ETqAi6EPTDovggUine6tCDs/8RTgt9ey
	 eg9q/MJ6epNMxbkQQ8TQNVmg29vdMDAPtgOJF9kKuJ+ImlqB0EPz9cjnL0qKXoifRG4w4
	 6DzwGI8UsbKmlYY41lVMGH0vlkeJMrTaeQ757jQZaFJ+7jwNc3JscNPTMfPGCK05JIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
	b=bRr7QI3xacWARI58kunRnrDvX+V6YO8srnci4FvHi4aomnmCCAxs5V0hGIj2gi0q/rhQ
	 qlqPktWBSdGpa9N8RutK2u7OGQldNATgX3ms3miQfrQ+d31XznCh1EEA/WOJAKsfyQ9EE
	 cS7yLlIwVhlOHHzXj4nOGqaBF0wq6GXnkrC9W1t3qPqyzy/nm8ZFDK8byxasqNbP5ui1k
	 RNlWRLXU/mCrYYTNMwx//+JgzJDOnNvnmuPSj210NLhlLTwPcx8fqM71i8K9wZIjXtaSQ
	 IRiFei9laeYkM+mEf/IpcDBO7pOKcvzHh5epgQ52h+y2nEWnBGP0yfFFmOPzoXigD8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WfT0rSW;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20827606A683
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20827606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WfT0rSW
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4d02cee5554so1205366fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057117; x=1796661917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=0WfT0rSW80vq6QROS2zk5uCWqAtxAhENgvwLouor4MVifphIcZkCIP2R3esLztQih6
         Cd4eGq4B12fH/tzuMdgZiHRXTjBicI9nMTzyEU4e3DY73AYavvfkf1n7KBo7escynyhb
         36Xfr4AoK/440zGQAj6P4baHojVkMAQpiphPK1tdrIWBuwBja5Vn17+N9W1Jkpru7czQ
         vDt9s6SM5VwoIdKF8PJFVPz2i/JbKMXZbwZ1DjJNQyUk1226s+bXWG7yHjNyiMq/AOsn
         t566ve1kPhDaFFIaiq1ZhpSsGUragHe/knX5nA8OvjTNbeLhmZXWN9+UVZUP0TFDV1++
         ADSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057117; x=1796661917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=Voi7QcGACPC9Fsg538rflE1QZTKSvxWihiJ7Ie/biul+Xf5OqmblJ3aP+aafKlwDH7
         pPP7o1lQENuYsYzWw2yuw0hynz+WsQjZFOmgkabTa1VoTKGa9IMneXVtyHJyRc4AtE5Y
         jqwPMvmKI6UKvj8ZVrwjJcvOAgT8Leqwzb1Zr1MSMCBB47gpzg/wBjIK3ZouJe6Uxp69
         j5ZgHXW5OOV4Vc7vHftHUAhKvjIbfWB8HiWfUZCI4soaO5pxwrhe1QADdZfHgGgDCNe4
         NHYpgCXBlrvPaRfSCqpdbpbGVOKg1mWjpuCdzKC5ALTxl+6/4x1ijzOpBZdbx0fmTxFG
         bllA==
X-Forwarded-Encrypted: i=1; AL+hErHp3BZcqsEwrgZ2RP0nTsNlV1mCxz+koao18KB6yP0iaN9h4AvughRqEqVXSxgzkAcRq1y42vJjE8nAAI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KkTQr+S30ODRPg01O7QcKCCKWnf75XVTC6M77cMbpijNRtbDd
	/HuaS9iSgNBLJ3ozcPFQUDpUVimiEYbExjCLxfEzUY+J1bHrSJUZbexc
X-Gm-Gg: AZFdTZdq9yvrRBpkSxnL4X1MxbZIxDdMl0d2vHyshGE6wtRdPFgXn6FPE3Lf+4CHdfw
	zow5kOU91e5HMuhIRIDrd5t4UMk+rmDRxcjEtNiPc1DugRcq/k61ShrDr3CyrRQcWZLqbClZbF1
	Lycb7Qqety7l8Odt8YVbUe6l0YeKX7EdNIWA9SZImWg5UohXYNyW5todLkcjDfNzTJ2wI4mhJvk
	DHipr3pc5Z/B3IijIhpxS7H+iX/XdEIKilPkKotdTGESd2rKjBKTfOsCSsedxqlFmhdGFCNsC1V
	DDMqyyBHINQ2r7BDjtexAOPaWptATmWNWU09ePgSFEuqU/qLAeu76NZslPu+HMCoyAZgAtvwy+4
	h9X4aFIoMYD5DlJngRMxkLYvbyyTCqQSn9b8z6KK9EJZMqmKh5rTXt1qS2UBjiJMtnP/8AmyzIn
	XKVDWTaC03wOcpU5nFVMvkyvwmZBDvp1KmfYlZq9NoWR6Xg5Z81He4L3xrkTzPatiV+Hag+l0Uu
	IMny8It7+WxsqzGaGRAdwTbktiB9E0ZbA6qimPIXLAgZRQi7wlD5hkmPdt1saGWG5dNFRGaoy9Y
	q4e1nccnwkbP12jmnIeCHV/yeCteGXyj4OVl2Nk9N6RZ3bA=
X-Received: by 2002:a05:6870:810e:b0:4a7:8aff:348b with SMTP id 586e51a60fabf-4bc81ca0d2bmr30119254fac.16.1796057116882;
        Mon, 30 Nov 2026 08:45:16 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:16 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 12/21] ALSA: mixer_audient: Add control initialization at probe
Date: Mon, 30 Nov 2026 10:44:19 -0600
Message-ID: <20261130164428.2930348-13-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Add the possibility to initialize certain control types to known values at
probe time. This is particularly useful for controls which initially read
wrong values and for controls which cannot be read at all.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 433bb5479d8ef..70ec3274a5e4c 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -38,6 +38,7 @@ enum snd_audient_type {
 static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
+#define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -49,6 +50,7 @@ static const struct snd_audient_ctrl_type {
 	union {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
+	u32 init;
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -533,6 +535,20 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
+		int i;
+
+		for (i = 0; i < ctrl->hwchannels; i++) {
+			int ret = snd_audient_raw_set_one(mixer, ctype,
+							  ctrl->val_offs + i,
+							  ctype->init);
+			if (ret < 0)
+				usb_audio_warn(mixer->chip,
+					       "%s: cannot set channel %d (%d)\n",
+					       ctrl->name, i, ret);
+		}
+	}
+
 	elem = kzalloc_obj(*elem);
 	if (!elem)
 		return -ENOMEM;
-- 
2.47.3

