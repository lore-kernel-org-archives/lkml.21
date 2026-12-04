Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370642;
	b=nPlXJxBjbMYY/dAXzI/5Z4GPalNOmvnF95/CwmbxDaJo1fIWrNtVRTnzzSLFrkQY0vAy
	 uJzZX2Oq3swH/oMDBMRnvAfJVyBAncl46Z7MDC/YbnbdF9TabK3l+/TueeKEbr7Llq36x
	 7M2Wb8bAcn3wgSnKs+PTRAG1xwV6mhBmYSvWik1oHv9cOZKQUFEUYm20dBz+ggQB3jA5z
	 toFgXjqJa/VbdtCZpCCvN0cwijt/jt63OKNr/7R/CFv+rxz06dbDI+lGYosx649JzewHA
	 ezQedKk/GKBHXdOr+vHAwdzZiBewPbZLgIqGVbZ8bRo3j83GgjESTLfnDkASvP0GJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RoaNveaYwfLlA5utZUVKcJgzJqrMXbgohNccpkxpvP4=;
	b=153/x2VRyrB+yL3h1NwFIJE4qLa59kwTBiVNgHecDDWuWawiAOUFoybGSCAqq0h76QIz
	 fqSRyFCjAyY8pIcU3vXcmAO5rTnttqX7swbNr7VuxByvgMdGQXRoDKiW9v4NoUPF3azQw
	 JMnqFeAKV1FkOp7pTyJBfC3Jz4vHWultRBrYBNFcscsVFxbfyKSkgVjkkAhPpaWUdN9eJ
	 9oG9o7gAsZaQz0lJthcyZ0HoGW359NhLWzQxS1znBhZ1xDdeiTfw7wAZoGyoSEwkBIGJQ
	 YKhIcQmxITymCw3gxGc1YE/HbDTw4UIdDDYRGKQe0QXwnI+lWGep8MmKVBGvUqwcvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyR0Qqaj;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E75606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyR0Qqaj
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387504e1934so689660eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370641; x=1796975441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RoaNveaYwfLlA5utZUVKcJgzJqrMXbgohNccpkxpvP4=;
        b=uyR0QqajeMDMFvIBXMAm6LTgFm2MXH30q6M2FTLDOIuMxPoRAtxVXSHKvtZ6A+RmFk
         SvylJAQrqScmr/pFsREh//P4YzesswK431m9u3vgWY9h83MWGLS3tx2rjMUIn+xvML0U
         8WsrjWDUbSIj1+DcZjlhqTxvBnpuWKBOnN4xGFWuqTY0GvY5oTq0kl/SQX37T0jx5ue6
         /pJazIyzEXHVI4VIAJK0DTgHcDpeRAm0JFAaDGgSejG0RiZb6VSSXglaBZNGg0Lsed5z
         IwMuop1uXrKjBLvj/32pAW29OAuZg5zx2TwBOMMYQtvNl6HwRZP/OotQi6YSE58GczJe
         yN3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370641; x=1796975441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoaNveaYwfLlA5utZUVKcJgzJqrMXbgohNccpkxpvP4=;
        b=Ty2DMT7oUtwfstklzhx+nhiXdmYCg0Qhq7EDXA24QFwA/9B/vpsW1AflwaQqGV4wQP
         Qrd+xsE/eKSsWR5UEggxKg4qmV8Yte4+uQLlQAYNhtXWPwqC0dL+8KjeD5m5fR1rwUHQ
         Sjcncyc812dJbn2+udhPvW4EZq7O8s1Rb1oE0gfUVP42GQuMRifZVv7miuyp7u6gPDPr
         8tFjB3J3iWRwrrTPZYFDy35EKS2iCW2Zl2dpHfm6QbUpujHQ4nND/alSvJhuK2ESDHX1
         Vt1uaTWZtvzjD5pg600FAPJ0dC9BZxxsqZY7PphOcC4lItEra5yxDjDC7m1cuTs5Nv2i
         /QdA==
X-Forwarded-Encrypted: i=1; AL+hErEmOXw+b7JkCTJbLV0A6Uq4OGcFgqpQxvz7Ii2HSMIQ5GhaUzs8oANMgy7C4GPQ04clcy9XvpyMpCqrVzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OJe+7tBeXnC+UX8pLUXOueWl0ue8P0tiidGyuUaMMWRayFPqU
	8FuG4PoBKMhF/PJwVrvuDjA1iv1+gm6WW/1m4uB4rJu6dxRh+rCj9I+JFdC11g==
X-Gm-Gg: AZFdTZetrYD0G+SzKhxRN30eMrfVwbpo2Xa14WHEX6QK3qKd6Ft9tiN5n6X8FeJ5mbq
	ELxF3xaUVeZw5jOmfyY1JHWQVd9OJZXoDst0op9r/ZqrmIrIs9EmmO9f3xWkk2A/6BMGxNinTxC
	0Rm/yEFb55VvaUCLnyYgz9DCiruK9Evk4WXHV3RblmVSUDkV4In/re+48TiAZKpj5Oh46iBhOkm
	ePOu9Hr34CV30Y9ZE7+nc+k7TEdZ0+aajaSUFp+RJqLZd2QMbt5jH6ekcdBqdJ99t+tNe2eLabN
	hrDIPnRC0L9mcGWBNVx+IfogB/kq+4En4YFMB3hqd0McQQK66eoNv+JQ4KeZWj3gRCIORGu39yJ
	BVrdI5vvz7m8hxbj5N1YkV6JzCwuC7Gc4Xl1FU+4So0m2trE2LeP4rApGqPLG3WrZie1LL1gdV5
	RyMGAmqhom+aS2kJfy5uZq0elIN3KIJyEiB9ym9gTlPGmbqDhDJF8VLIizrZ1EL8VN1b83pflqz
	FnClANWGwz1L003yBz4LrML0t27S9uUf7BDaw/VTMHJnOI+1LAx31YWyCPVxw4k584F/eGgUfEZ
	nITwXUICdLFF9G7WELWKKnznFGb3xGkJFYTfZVWEyzzjRlmDQ7i6
X-Received: by 2002:a05:693c:41d6:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-387521e1bbamr1377925eec.38.1796370640834;
        Thu, 03 Dec 2026 23:50:40 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm7402992eec.7.2026.12.03.23.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:50:40 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Reset jack_detect on failure
Date: Fri,  4 Dec 2026 07:49:22 +0000
Message-ID: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Reset jack_detect to 0 when enabling jack
detection fails.

This allows a later call to try enabling
jack detection again.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/common/jack.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/jack.c b/sound/hda/common/jack.c
index 6b8aa1a6c008..9fda0bdd97e9 100644
--- a/sound/hda/common/jack.c
+++ b/sound/hda/common/jack.c
@@ -364,8 +364,10 @@ snd_hda_jack_detect_enable_callback_mst(struct hda_codec *codec, hda_nid_t nid,
 	err = snd_hda_codec_write_cache(codec, nid, 0,
 					 AC_VERB_SET_UNSOLICITED_ENABLE,
 					 AC_USRSP_EN | jack->tag);
-	if (err < 0)
+	if (err < 0) {
+		jack->jack_detect = 0;
 		return ERR_PTR(err);
+	}
 	return callback;
 }
 EXPORT_SYMBOL_GPL(snd_hda_jack_detect_enable_callback_mst);
-- 
2.55.0

