Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429933;
	b=iHUipazxM6HPGgyqGqskTnXCPCO9KWxBbGBkxCfKR1gs+IFxv/y8AoO9VTE3+a92cqGr
	 oOQFn6DBIYoudB0KBSLCHsA1UVUMkma1ZiYNPJCND1bNzfHz6uc1xilwalH6rtCcv0Gxc
	 K0yp91GmQoOW7RpR2PgNmvMwW41C0Vmf/NKyDAcAEXXN4smknZAsYToiWLarpMI+O5diB
	 imijpp36XP91VmnI+XBDjSXWyiiiEL+f61I6IYg/VeloRmCUtig8EOFKrnn7MVJ3Wk0Jr
	 9o0qO5REfr8e2eGBRvkXaIVLoD7X15H53SmpbSK1UkcLcKSSw4MWNSXyaH4Ya5XiX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
	b=gWMtEeSDjn8eNQvjn7t3y9Q/iX/fbZf0HbKSJjUzTKTCiq9cXuaTykvwkAkg8IXAV7G7
	 9Zyy5yYpFD5iHaP1UMpBmNXOlbV45hcciR4ShetPeUYa6JlR36lvKty1GjbcUJWQyMKhW
	 //zsByr6jsabJcOpVxio/hKvaPBbe7rCOvWtoaVDX9HDA0ygT7WE8Y7yOKatyJAc3LnoV
	 9XwkeNVBr/V8mXPB1X1HnR1s7iBuCY7dJxlQC4qZTTOrbzZBpCS+8tem4vCSnLUag+Fif
	 rQz83Zwn9VDhDeXKib3ZdDpIGpOT1bayE5Y0Yo8q2vDosTrWXA5DNmPD5r8f3xuxf+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9X68JBk;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE42606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE42606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9X68JBk
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-57ed36fe639so1263671b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429932; x=1798034732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=m9X68JBki3bSgueOnlZjV+kSmZF1g9RNjzbyYyuWi6xCozdlpKcqi4daqrjzCyrjSp
         /5b6kWm2P6XLZkCwz2MDsvn/OkrJ/TtiS1qOo5tkrls4bfRkwAGrZiVZrUm7uqESHQ/I
         KyFAbIG4yxykbYYIMQPSVpkFYg5KLrE8QpD4kJWjITTQMXmLCs6QwX8dpgkdDtyPV7Lj
         Z02EE9aR5uNZ+TkNH30t6sHVZk4ihGKUfAZrnyciVwehCYIXzd/5WnYrvpw/yw4o11Zh
         /VaaIzRKsnpHetRk9mDOr2ce7T4lqM6HxSWpiNKTO9P3ua+jBXCwLmUgxWd+jKwJ+P1p
         F3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429932; x=1798034732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=EioDShSmcQ8eAs9HJzLb1kuElOuH2lANdvfZJOejrqU1LUSji9fU+tzrs1Kb7bNOfu
         aBLlARaJ26g4/Z/BlBnz7UuDAJPtmk/g27rgccuwG4BWaQoHQYwEMyAajfgN7WaJHuab
         1uRX6cPwHzku62tPJJoviCEip+EmVuTAMI6kEFqiImXTaVhkuo/2dcY1vUGVK5xL5o9P
         ymKJBJCZQ2OqJJp5myAuU9mCQwVoMl7c6rU2fU49Csf5pF7JDUkf+3waCqP7X3lQ+gdk
         vMo8DKruH4B5N/aM3L1EJA504nOVhfPGKjSBQCZcdr+4c53LZTsIez2YhCW/3txLLXEr
         vLUQ==
X-Forwarded-Encrypted: i=1; AL+hErENOeE8AhRrHLhcISEfdk9PWqachMhrGNpBoglnEKQGErdxOQUMMK9jJTfPjpTPf4q/okSRcVqkX24E8ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp+QnWRitID310RsnjRjzb5CrrlERDsQyWGMlQgldL7VNvkdFf
	CiLoI5W/ad/Qdl5DYGuZfNZr+IBwdPpr6kDHZBafeZYVoQzAyMpceYCz
X-Gm-Gg: AZFdTZcf3IFxoFQnMGdm3eZfdtovk7r65ey4KXDUV+EzChOahv05DQAFhgDgmEZq287
	o3lwj4SLRuesaiKrTN/WUoDSaY5EHfQkk0iZMasSxpHbWRnkR8CkUQ58KULkAVjEXqbZ4k7f9o7
	db3+Ih10GPLHjDdBvk+PMw4I7Ej51yvhoYVBV6SsZ/+huDw2SolSeAmIZJ99lN0fl3dz1bRBjgM
	pzh5ioUuc2XmYh1vL4cJrPmREir+qVU6oFcpyvzcOTSo6lnXddWPbrBbBWDtvt6jg3hpnqC+tOS
	F4zk/a1qUpx0bXqIaZtMjQwYkFtruv3iNULdvslOGTK4t2I3LEWu7tYoHwOqaWAh9Ws/2cNgoJS
	9r0TRSwWnRwIVO2BysY2cC04p4/jUnuycfM6+fvRkAPlPUnFpm9wbWrHHC0zmGWYLZ3lw6LufjR
	NWIGaAEWHv81fFWjPNy7OgkuT3VNamsfLlnvZFXoGGRuzR/weh86pXxhu4MebR9pTm3TqhM7nkM
	4uaDTXGfSyaqGRyS5521vqpv6AIrpdilvDDJi7OXUFM3+FOXVgef+7jygNqW6qqjExU/BSXcSUo
	qzcnCLYifUsP1tYX5vxlE7ap+Vxu+3+RV71lgojpshxL2nZs2fg4P4dXmA2utS3ZelrEccoJWcB
	MpSgKuKq3bfeT
X-Received: by 2002:a05:6820:61d:b0:71a:fcbf:248a with SMTP id 006d021491bc7-71f68152a6cmr2259321eaf.32.1797429931820;
        Wed, 16 Dec 2026 06:05:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:30 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 04/22] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Wed, 16 Dec 2026 08:04:51 -0600
Message-ID: <20261216140510.908450-5-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

