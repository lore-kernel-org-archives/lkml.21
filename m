Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057108;
	b=q+HJo+oM+VPmU6rRKt0iZM8dZhk60xI3AcC3Qt7FDTt1NoyYCR+4xRpCZm8m/05cl9Na
	 qkinKN6E7LVfdn6kimbCJ/frjOXSgmbEvT/59OATqqL9ddXlKRDBPVlLlDDWCptdADbvV
	 +LjHLOuIuosMj5ajWkeLJqT1yIjqMRDlmT9pNYbXoMWbYGJRdesOTZlSgt4bWXwwCm0TO
	 RujPLyDCWjKw3Dg19P92VYnDsq3J+758Mh2Wuk5hZ3W5xsk016ZctBAH7dUjFnN+59UiU
	 9iicHlbys82jMtGpkSs7mbICEDpDS6JIgxCpl/iT9OAIUL3ODbc5BUZjBjWR0UYvsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HuKA4+MUg/iAkwAOBUhT7Wx2zM7T8Ap9pe4rx/P3ouE=;
	b=DQnqujOawehMxnnTLRFPoZ8+VAX5W9eyuEz4QtwvR2yMGGwGj7RaMuqyJAxtoTFm3GjS
	 4F1nrFEoneqDksAesZUrH5phNsLXNZUrzllJUmvoKRdYhNN3CJ4GfI5p/LLjmwSNpTz7f
	 /UKkVEgiM1kia68tPCb57GVw64Qh0SuHRkiKoYFCaZ/p9KGAE57ltE/7AZp2PpU9YwnwL
	 I57W1z7gKlm39KQdRF0Ni6LokMLVLLRZt90N2c7boiEFt4b9jb6s0N9c72Mre5HoUVP46
	 8NOwYvHtbXm1HtaWvijV7Ho9s5Wj3mXgUNpoS6ukz/1OMnsUPtPiKGYtiPgpzherObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mK/Vn3tw";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248CE606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248CE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mK/Vn3tw
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-847ac7ccd85so5947911a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057107; x=1796661907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuKA4+MUg/iAkwAOBUhT7Wx2zM7T8Ap9pe4rx/P3ouE=;
        b=mK/Vn3twCZb2b6N1JOrXpVWBL9DbxNzdw5tJpXcqwg2ajLxEVDZZIrGmCPAEfyTH6p
         ZqxEIdATeF6lnp8k+R8nhZwAJoNOTk94KLFdapALK900BjwcMEo9Cq9pbaSYPn6JBLN7
         wBH547hh/d2p07Bj6Vr3wlaSXACdk6TmmmLGQKwkR79e00awS0b8qUjwRS88XumxhzvC
         0sVwTJcBTLWGimqu1uLPcWMbo3sjLhjcmRYZWuTgzeNFsNQUkYwB1CIY6VQTSoPTB09c
         mV+lSeez/jxMDMnZRsPyQt+p456Sn1MEuSlEIz2nc6DWG585ITSvAIQ25i+7jhKtYY5K
         SsBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057107; x=1796661907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuKA4+MUg/iAkwAOBUhT7Wx2zM7T8Ap9pe4rx/P3ouE=;
        b=SiXiLrHF0qa8tjUtX7K5oynYYGhi/+h/FBS82gA4R3BGU2r8i0GY81X0w9JCY2TVIw
         vak/a0E+eXt+0LadxkEZAvvL0HWllKSQ5UcmtGaM5F5LqYB7Ly5GwFwOPveW+Z8JksTU
         a3cwB1Cuz72g6Sqk9q5posJ1BZHmztgXNmFfSAARu+nhUzq2cNd+Yf6rtVl8Du3sdwsC
         618d5GiuRSRPYDayhCStn9u60tSustwWKy5ycuyd/uHSKFjkJ3Nmd+LXgVjeiNpQlIoe
         2PrspV9ldps1WZyFN6+kpbjKDtU3mNj4E26wwAqJCS1SbyLxWHQWppMQ20ISt/N7Jgtj
         EExA==
X-Forwarded-Encrypted: i=1; AL+hErGxXwki7z6s0NTJE1D3Ac/Dd+IrqR9uTWRxUm7Lllb2d1QRBCRegfhsCt5n4QCL7SRcIK0MxXMG5TVGURM=@vger.kernel.org
X-Gm-Message-State: APuU4Z95rxVgWuQVKbMqRZQnboykW3c5VlPLACITRLsyMCWLmKETJAQy
	70P8RC8EWZR8i0HCfL+owzHaE3/Gja1A5TOZdJ8tbAdJUhsRFTPlqSS6
X-Gm-Gg: AZFdTZfpztTKMZEG4YL259n6igQMKFbx6OFrfkX6mnkj+7g0/+J8ZWZ7jDuwXoHA/75
	NkqOLRtD+6njzZpQ1PCea7M1xiyEEK7LFWQduJstHeFU9olAjlRiPOFdwrFfWvTVQv/9t9yXzOq
	4kxpX97i/Uqup8ncXZ0Ycpl5Ml/4I5xEAYbcVZvs/FqNbeR7p0HgGFF0YhBX9ClSUJQNZmlDrNv
	Xk7ag10en1wvCdEZo4Lk4gVgDpQ8/88bsSPqtdnlO3Xg5bdyHR7ckQgqmZ5du9o2sRc6ros2DKf
	3rFwdq2GHjh3krCICcg6gkjFHJLKJkc5oRwVpB2IEpjviRPvcJFwQjBQA24RJeFcUSK5xCQ8RCw
	X1XsCjrDim5OsJ9m1oPc6lk7cOiWpXxjGS8nrriWZ8jGiMtdwF6sthW5AB3DNJ2Y3NCGWf8h0eQ
	gAG2dGV5TyzFPaFMKMQZBjL036T/JsHOCvYV7wz6BafiM4EqF8ApgwH2vkwKriUTSpvpGzjpf5m
	io/zDH/OR21y7A4BSyluduzZxdAJkWHuk7E1jTQoMS3XiDSS3j6/2IoZH4BVEU6ve3P0WvmlHkV
	Q+wQN+OcsnGKjEG6GRCBJCQjV17RALlzzxihroxRKf9Naw==
X-Received: by 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr28100413eaf.41.1796057107011;
        Mon, 30 Nov 2026 08:45:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:06 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 04/21] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Mon, 30 Nov 2026 10:44:11 -0600
Message-ID: <20261130164428.2930348-5-mrwillporter@gmail.com>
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

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

