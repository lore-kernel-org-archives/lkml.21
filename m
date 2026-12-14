Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229121;
	b=fzwk5fvWrhayf8d0DSSkHR5uxHhQRWV4fCY/Feix6E6SCW5GWs36u29fmrKkCgRd96sm
	 1dDoUI/vGQANf8LsQQwJc7jx3D7kILMFYnhRE2HCyFiPRB4y4+Yje58WxxZJTWAgB9pec
	 6yymjWZECBhNJr/6K4a1YApMDdcpf6VRLRJlS7W2lNlwQ3ufYp3qWvJ5u8R19+2RoS9+E
	 3LtRa8GRuUlWNMhE6Hdf+n5CSvfs/wdB38xq6SW0E30OSFBtFbxacCr6a0lfDThCCrbtD
	 SLANlRYaY71tNRt2ybUhNotlnjj7FzQPwUhTe8VrlKimMXpwLKITzwmJrX2lNFTP6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JqfhIFX7bhiZBsqLwimiJ4kF9AO00IFNe1X2BZRmfqk=;
	b=YO8LoGaRygeGapdKFugbJ4tZ4nhYdOwopkpFL0zn5WQVVBXP10sPkBR315OQbq8iq6yq
	 ytluaR/o7TcBr/O+gBduMV8TU0ElrKDXI3Yvk/C5vK8WCsvZWJLKwk45VD3oRJyLc8tna
	 NGbsop9zo5do9vl1Co9bxGLPNAe5GkFVBZUyKaLVN7Nc/IKgV4sFNyvgRkn31skN03auZ
	 d5WVwCDAE1mrm5XZkW1PLXH3yQ8EU+SZGOWwMgQJcr+BdK0rbfDUHNcf8C3Vmv0OC0R0y
	 ZzQXaWWN6LViO78Ubhfs4663a7fAo9tEHShv6cbkYztzcovr1AsGFGNWUH1/8bsOGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYfZIUNq;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842F0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYfZIUNq
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eba406428so12047651cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229120; x=1797833920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JqfhIFX7bhiZBsqLwimiJ4kF9AO00IFNe1X2BZRmfqk=;
        b=SYfZIUNqrpzJioWsYRFRXCRIZzG5c9xOpYIZ4SEWywtuyEWCfDftR4J0oCT5MWEsk9
         baV6nHGCstp9MgDZk8XQQ6C0QRlDtUY9jUc+/aeTmbaqIU/axWEnysPC+oi5Lt4/tWJw
         ZTFje1e7A3GcHUmfIJRJ4gDqc2f6Syn/vx3fj0eYBsjx1WxlegqIzMW9ELkOo0e8L0lL
         0nV5q6fK84HectnMPBrgMWRil7KC8ZlyYHekqCGz8OUuDnXbYK8Mbspi8n2w68ozCum2
         LHhixrrAO0003rA7IHPUl61uGxEVwelYq1BABMtr1TV92qjQYKBCSKpyl5LytHel5lAb
         LHQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229120; x=1797833920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqfhIFX7bhiZBsqLwimiJ4kF9AO00IFNe1X2BZRmfqk=;
        b=hs1Wz1LFeZA4HPkSt2GjiuASvWJwts2L7yv4o7ePu06gWeD3PgRkddGo4riFFCPJWW
         OcZy6cNL8RWktckSGa6QSNQCFCSykZ5Bhg7Xg0rXY5MJmImwu0km93XOXLgVtPThiYk1
         mV4QJo8QOtU8s2eNld7KyaDzSZ6uQP4TwzRZHFkTMRKsVPGxUB5pB+ctOp9FszDRSOMO
         fPLOSTY9fbi+ePVy29p/uE/V8Yx4VFxeePMr5P4d3qsqLYRGalrgs+yMY8MoX/I4yTn5
         tvmSPhdcFbEK5PQhZnk89cDc4P8cH9gwDgv02vSNpiYHK3ETpZvP6OhRbrZnCvBKT+Le
         GQ6g==
X-Forwarded-Encrypted: i=1; AL+hErFo1vaEp/W4Oejbq4VcjZFqVw8jJ8MRSuOphYGiGu7VKntqaaajC0lVbcj5PaB9FIEljnG6oGRCLRnQH6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6vroVJfZ2tKdfzf7Ze5nyuzAwIi/Db8BMc2VJ29Y0bHA1WNO/
	xgaBEx1t+woBVZ+Ipwo6dCus1lLIYk64VdN0Qkmyu77d3fnCkF1y/pA3VlXXTZPCASo=
X-Gm-Gg: AZFdTZeJkyP5wAdCe7OMRWSjKpG1OvU4AvQ/F0yhbUZbk0C3G5t5eeRf/76Gdkkhbl2
	O+9c4YZ/8eff3Q9xyt4OefZQc5jxBkNmIN9RDtQrDiepvOVtYohIEAlYVQPY8gwMEXXSkzkaMCg
	QzdLwYU35mJm0NgWJBjr0683Bkm5GwOUX5NpOE3NicA7q5wXePYu5Ybqa6fMCrhCXGsX/HKFGRL
	mz0oGHGkd0DDwCH2l2fIdYJ8GSlaJAtNRJ7cCCsA40/pOrCIlWuK6vl7lTW3Xe19KRJbmuXdxpe
	FXEhgunema/p/fr45x3jrKou2K0jOHpg3ijmSe+5vFTnnBum2EWfOkkcvP3JeTTTRW2xZPdA8ND
	wwM4s6Bb3g2esrfDV1Pl3Jv6ktJlcoICxDg9ygevwZ9oDo0CFIn7vMEAs4IhPEYAQtt5gocvuQN
	GHTQs6+SUY6blqY8ADqQcFzjt8cMV9kfy4mQoc+pc352YaSpkUIKUbs06mvdukQzt6q3sbjTg1R
	VCV7OVDa07HO6AJxmHYuWZbqj2s8MEMC3OD3U/mkl0qpC1GKMRSN9WD2DWVQv34HEpIL9ZPb22W
	nK5mQoZ6xYvmFPOcxgPEkAjZRHzE3Q8ycVxfPAnynNTAaPRee3q7GyxYbVHPC7WLqK2SUdmp1Up
	Dlgkl820qaGmZHD5/f1foewhxJeSa/2Wa+Ucy7ZnQxOslUVeZOoo=
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr59391081cf.39.1797229120485;
        Sun, 13 Dec 2026 22:18:40 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd2a314sm34277961cf.4.2026.12.13.22.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:18:40 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH] ALSA: hda: Set up the BDL again after loading the DSP on resume
Date: Mon, 14 Dec 2026 02:18:29 -0400
Message-ID: <20261214061829.1024971-1-jdsangster24@gmail.com>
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

When a PCM stream is open over a system suspend, loading the DSP firmware
on resume borrows the first playback stream from it.
snd_hda_codec_load_dsp_prepare() saves struct azx_dev and
snd_hda_codec_load_dsp_cleanup() restores it, but the BDL itself isn't
saved: snd_hdac_dsp_prepare() writes the entries of the DSP buffer to the
same memory, and that buffer is freed in the cleanup.

The next prepare of the PCM calls snd_hdac_stream_set_params(), which
only sets up the BDL if the buffer size, the period size or the format
has changed.  They are the same as before the suspend, so the stream is
started with the BDL of the freed DSP buffer.

On a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) with
kernel 7.0, playback was dead after a resume from S3 with a running
stream: the PCM was in the RUNNING state, but the hardware pointer stayed
at 0 and there were no interrupts until the PCM was closed and opened
again.  The IOMMU reported:

  snd_hda_intel 0000:07:00.0: AMD-Vi: Event logged
    [IO_PAGE_FAULT domain=0x001c address=0xfec80000 flags=0x0000]

snd_hdac_dsp_cleanup() does clear these parameters, but restoring the
saved struct brings the old values back.  Clear them again after the
restore, so that the next prepare sets up the BDL for the PCM.

Tested on the same AE-5 Plus with the fix applied to Ubuntu's 7.0 kernel:
a stream that was playing when the system went to S3 kept playing after
the resume, a new stream played too, and there were no IOMMU faults.

Fixes: eb49faa6a470 ("ALSA: hda - Fix abuse of snd_hda_lock_devices() for DSP loader")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/common/controller.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/controller.c b/sound/hda/common/controller.c
index 18dae022b324..9f6edc71d5f1 100644
--- a/sound/hda/common/controller.c
+++ b/sound/hda/common/controller.c
@@ -1007,8 +1007,17 @@ void snd_hda_codec_load_dsp_cleanup(struct hda_codec *codec,
 
 	snd_hdac_dsp_cleanup(hstr, dmab);
 	guard(spinlock_irq)(&bus->reg_lock);
-	if (hstr->opened)
+	if (hstr->opened) {
 		*azx_dev = chip->saved_azx_dev;
+		/*
+		 * The BDL still describes the DSP buffer, which is freed now.
+		 * Forget the parameters so that the next prepare sets it up
+		 * again for the PCM.
+		 */
+		hstr->bufsize = 0;
+		hstr->period_bytes = 0;
+		hstr->format_val = 0;
+	}
 	hstr->locked = false;
 }
 EXPORT_SYMBOL_GPL(snd_hda_codec_load_dsp_cleanup);

base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
-- 
2.56.1

