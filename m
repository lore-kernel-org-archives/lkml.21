Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575616;
	b=q/7RPg0Lv2joz1/Xvin9PbN8PZpKQCVRbFZSPTyIFgKQ3DWjdn5u0QcRqPFNaOx90om3
	 UkkW7oHLlEAodInwWIJ5LaqJIaxigR1NT2Enxmkg732OoO5b4r9TsiphnHyw388MirEye
	 gHQ3pgDKFCXRmEV4arRlDjpbvU/2CTcvdDuN7fiialRqd+og/8K8Xwv3dycTu522atH2I
	 i0nyQPfP3wRA4yGPxoW4PKyb8XMkzuMw+X030hBqnbl0mhrCv9bkAOBuZyQTxpjUZwMuk
	 jj41tTguvVCjzWzbtITCkRyiX1sOL3C+2XA2Yvi02PkFVgDG0jYdZUqOr51iGUMjBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
	b=GZFQUVerHDYyLz+v3HfyVH2JAagapqo+LiPfaCo8cApwifYYgZ8LIJDqwXZuK+V3dkWL
	 yj8dpDou8Qb2PAKfztsy8HBuknSq9kOoJMrScbmPlvg9xFVoCk+EhC4twm7Nzlooh1I4r
	 q9dzOf7W12oknztyNDQ1Q47yvrUCNpmmE3MLsz+4EduRhpLhO6VmkKWBdBbo5tPX9sa2q
	 RPJYKy0xmXjwZ2uNYao+l0WJbcyJfm7/uS0MWuZB5M3itVG1oVBv4uQ6hJ6YDjtcveP4w
	 bWad03Hr4qNa4EpstJWKnktQZ/XFUyXAgERlx1vnj25K/K/Ac8bqvABlQwtWQc4BrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KSe/rb6A";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745AF606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745AF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSe/rb6A
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6d290b10a35so1059389eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575614; x=1797180414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=KSe/rb6AxLv8gadRvndNIX8Gyw22K3w4XG+J1EYObOUuFrtvWO7AIyEzJKAfM+HIfW
         HpOIt2b8qzWX/QndqbrL8GF1QM9vpdMG9LS09n/vCiuvsD1TfFZHBLzyxLXj31Xv6Q9j
         l8+YD2ga3t7dKPeCkYPZlS2a6AjrG2Iz0w7oqOiMCLr2wkvVl1Ki3zb1G/6i8Q2CbJ44
         n5gL21Mfk7+NmCA5UTs4+M3/NTorAByJd2cUvl1NhSR3Lqt0BP3FgvLrxtwNcnzS/sZS
         JrvCITASx3WydLCu5/o/bih63PjIvtM4aUW2eiG5hwsMVt5AnzUpJr6+2rQagC08WKnW
         kbPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575614; x=1797180414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=FGmuLWarXN5/ranne4Y69RAGR02II4OVMRkzLsJC9ZmUfWA1ts4hDcjxdI1mw9YNGU
         B4prfBbPlkIKQPIh3hvRkxHkFUKnmDe/Fe6wP06/H9O4ta65WSLtMRX5t7mjw8OURfMY
         mfJbg4VTC/0KZHatciU32Npz5kQ6G2yfTNO3OEl6XHFYrIp2LRIdUCBF9aj3KAnKA2RG
         fk7sQdmENGxvosYMQllTwKMVn4IDdw/w2U5pkkO8+0rcOAlMXHHEVw3UP3oFngjyt+f/
         CvJUW8CoWXb0MkzovuQvP7VAu3SuFxIePQKfXAY5QlhqD5GVTvaxxlAuDi3b+kW/ew9p
         1nWw==
X-Forwarded-Encrypted: i=1; AL+hErHj/Jp26cbBVjqlDbsWLSWF1OHO0om4dyT6A4QgQhVKRQ4U7u8OiZRCcdRV0trWGCDxwD84ajQSJemBSHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GptsVcAbNQTZlC2Ijlz0IUiOGVJMI2zr3qI18ddKZl04lqNZJ
	SRIYEw/0PZgMJE+0Lz5iZotJtjYVAt/Jb+k6Oy/J6bhc69Fdu+JsjzpS
X-Gm-Gg: AZFdTZembD9A0NZa2t8Fq7wbrtSkWGrVv1LBvtf3Cw35no47YzgIYNcW1sojr9hatL1
	4uyTTBVZtKXR+UJJVAM4i/khOK5zoHarIvTthrS8qx2oiGW+q1ZK5f1fJ3V/Kp7BKrXAr2MhgNS
	XUy/xLjpFO6b61TYfkJ5BGAK7LgsGFgEmL9iUc3/QrGQWasgYnANKuZwbBOhFRUCElpJ+K0XSCt
	CduwpP0GA2KCace5EU87K2YJPfWTVvKciB/sGZXeBkyl1lf9hTqiImy7Jp73zRNTrDyE19ohAR3
	dzn9Ye+rVodJVJ23f7aLc4T/hXeUfG9fCXOvzdoBvd5g04q6t3LxBTQLU7d4DSr4dHCEYIq9W7D
	92+5jju01QNqyBL5vzn3S/MAIp8dDCql2MAP9SVXSHjESuQ39Gwrw7lOYDuL25Oh65tqm1sQ6Vg
	Yvu4W1f3myssxBEL4p4BDUQbShWcXDJlu3NnZRlqS4K41SscSEzontJGnkCIHTLNDHHC8wSEVQP
	Bw6sVk2FRh+gUrg6nrw2eP6nEKDo19QDiLHYsUmHSAoWxgRegisM1Odo5u3xM85cbbIS1mFU5sk
	3SHgf3xDP0vOZbC2gk8nxxRMImys/M1wpOTuWTJqhdCdL8UHH6zH35RBJShYz5BpaiU=
X-Received: by 2002:a05:6820:c00a:b0:71b:c1a8:c6e4 with SMTP id 006d021491bc7-71bf2038a9fmr5617684eaf.17.1796575614462;
        Sun, 06 Dec 2026 08:46:54 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:53 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 12/21] ALSA: mixer_audient: Add control initialization at probe
Date: Sun,  6 Dec 2026 10:45:56 -0600
Message-ID: <20261206164605.3509988-13-mrwillporter@gmail.com>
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

