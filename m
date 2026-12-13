Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138263;
	b=ihKVbMoGx/kBUyz3gD0o4G0ZSG4UUYaqevQfnXgW2aHKIvhuE3g6T8HD/+XGy+zBho7B
	 XTtgt3mKzbHVnO3qLvl9PsGX5TFm+I2qbxzB4OaghHOgo+Fka5jynjyqbUKW1Yi/8Jeas
	 pKTMbb8Bf/+8MsynCqKz6KapdKopOs3cJiqxVv6QMdWgexStTsZ7LYCTyLRPD75WbKpVo
	 yYiePoiFqosDWaSsp9BrqnKjvZZq+q+L6muf51v9Qxwqp09UZVLUvn8ATCgUXA94P3UGQ
	 5DPrJHJqd5AP0nl7LKHnBoWRQSOPVzJvtCA2lwLXaNQ30IIOd/KBlst8dNr7qSTPFgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
	b=OAtXIxIu+C3L/qSJprX+g8GRC4QE5m8dX9rrfoCWg0y0Yy61qlsUHGrkI1Kwohfo8Xht
	 IullIWozgttcvLnd4pvYPORCGVM5uIRz93YnXIii1Uhf3qzs9+Ms4hWmL/Q0cSJRHrx1A
	 UsKSV0hI5MWeQ4tq21EbLW16/dV//EhITjVlbi4I6gewfmsJjZe8lQle7j0ujj0OhtU0i
	 9tZtET+sduqK1wzGkpzEXINENMCQRy8oKA7Bv1FdpTnZAYAhFmNIqOwpr5IbBu3xdpqPw
	 OMi524OePrNWK1Ay2klpNrQoL2BQaAFtvfk8eTtlxJf36X0RzEE0vYPzMmpfM5GT0Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWeb7Oz8;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABCA606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWeb7Oz8
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c60b5443fso363489eaf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138262; x=1797743062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
        b=ZWeb7Oz857VsVMYDVZkKDMOyu2SOAffqRzc57IlkgAo2egXwL/i+kAEnil2x5LS6cw
         t69EuH7RB4ZZwgI7n7wvZt4gH1g1Fhxag7jfkaBkk93R+V5Ia4sKE+hzOah2sKxQt3sm
         uvw0FcJxTP4Jxgu94mxKDeLdPYvF+rE6HGGcwMPVt0K4iSJakwayG1UqbTEaiNDdZdeO
         N8BDU8NBrRQ4E8J5VLtw5VPc4TpOUbCVI0HHh4sDNYC8o1Ugd9KtsTSQE67lrw1sDxd4
         mmZmD97JJDHt71g3ck5H/5Ptdh1qskO780dCE+PQEJSRkYrZau37EuC5Vwyi7lX/bPuj
         xvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138262; x=1797743062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
        b=YxzcM5nuYBLhB9zLhXmjAL2KKe6S3l+1vjKt+ou5/ogDawBsnA5LRQTuIPc3DcPRls
         R1j62aNQslFvNeOScaqLDh5z68Pz0FPXswcGBZA3+INwJ+xGbHWwEEdxZya36ld9gALW
         JL31yJ9Qu6ns4SXX+s9MONOAEetVWDVnfXjiu1NFVgFqm/CFs5+pdt0ceIgCfviygGzv
         mIIkIWCZ5z0xJ1PnTd+kMwwU0Kt2nKmNSnBKUb3hDZZ/bhhpUkjAdKcN+f2bQpAWm7MO
         Qj3DVc+2jwfBc0iWVKDn93+R5518WeIJKCocFP9oMlihKbdyUL49iI994Y5yh6GPrlL2
         lyRw==
X-Forwarded-Encrypted: i=1; AL+hErEdkg+Duy5D1wYJwdyXGicU4XKqvvQ16fCAmSPoN5s9qMmykURotcbPqwLOzX1cGokuwImUZNN4tjWlszM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iynSxpRKG0jgFEiPXi+1ld7VQwDVvY5MyXmB5HkvOZOj83QkD
	vipvMIOlKh2RaoadCszOOZwXHRtDGMhMJmlMe56rIlIlPIVxIXqZ7MBH
X-Gm-Gg: AZFdTZc+FbZOWkRqSvQ0ukKAXsIvZbJOxz+axzySyhlh+D9Ixjljl0IJ/2vmDL6MWqQ
	SQhK+UrW8gEe/uUOU7K8sgBZ2Gfb7pDdNIQv3o4tu53ifTGfnyUcCBXpxkztH4QbdZaFfx3T98k
	pYPcedJydWks/NVgk0BaOgtL+7HXUydABeDXnb804/nCZJ9REUvsgnQDfC92Qv39lvqr4vACbt8
	KsGkTD/jt2tQEsYvQzLWmKnrTG9JkFu5vweHbuU/BIDpA9j3aI662SXyJa9WXDTrtKr5ajPw1rO
	oKfo+tdqdyAl/8hsWHRnz6IE3d07woHNzzwCjaB9i9TaCJVl4bLh09sMbdrEQ5fneDijlN0awWY
	05HnXkXc18gOBJRJhMn/mCpnFOY6fk3PWlLKRoOkA+Jm2rTprPqUgWuTV9J6RNOZ8xpB3AmM1RU
	96N6yOeRpoDckR8s+xQtRLd4d7fuKdUptiAflsPI/0cMLOynqWFsjsEoPG1KnzFUiFfy1Cy88HA
	ziGqMroP3YdJ9QIffc5c8oVKgOEBVfyLxkBaLQ9+XHDCr+RooNOtuiBnTyqpPgGu7PW4+bz5uHH
	PhHiZoOjEtUFef9Y8FVxgFtFwXolKm8P4t39UZIhMYfqFA==
X-Received: by 2002:a05:6820:82c:b0:71b:78a4:3892 with SMTP id 006d021491bc7-71c6252d53cmr2805160eaf.85.1797138261722;
        Sat, 12 Dec 2026 21:04:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:21 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 12/22] ALSA: mixer_audient: Add control initialization at probe
Date: Sat, 12 Dec 2026 23:03:24 -0600
Message-ID: <20261213050334.4145299-13-mrwillporter@gmail.com>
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

Add the possibility to initialize certain control types to known values at
probe time. This is particularly useful for controls which initially read
wrong values and for controls which cannot be read at all.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

