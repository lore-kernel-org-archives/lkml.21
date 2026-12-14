Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247632;
	b=VuJOOLWP4EPA+oDBbvSCpYJ26PTB97nhN2iQb0JYkHKbUfdLpe0msrClzuBNmEme7nEl
	 2I+xZe2Dp0rDzm/tUU1Yj+U2A82SZto64SveBEr162cN2Z0oLor9UxUJI/iIyleMooB5o
	 tMl2uiI7831DXWdoosF1xlWsc5yW9Jmz1UNAaQlXd13AJ65658KPX4ZarUf+XdQmxS0lZ
	 5YKYMZm4heJbOQcEJ20tNTPgXeJX8PB9hyXWWwWRldsUaBZmD6rvrB9RV/U/Jor4zE/rU
	 XGafn42yv9YPVjwgL+WAc6XpoIFyanrJYtclQGl63tajedthiHicM75+zfrBvrYyqXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNhJSGvywGJpwsJb6lgSkhOGdZ3KBXQFWH6WhejgMXw=;
	b=M7+b+81WO5L3Pf2zzOOsXrSVFIFHb6pvEWKYMdRDRhSX6uVqsUETUfInTr4wOga1DUUX
	 BrY1EBJOWU6juVuDUo7hjm/x7SwJaz1jebcrUReJVhrc7Os7D63jsdRRuy9IxpJ2j/vlO
	 XGBFrs5qTk7gzHTLrWxxtEo3rQTxRPDQaHdTE1is5kzN4UeWIjUvr8vAgrsREjAriTYh4
	 fiP+rvhO30qQmLhG0UaIBDIxq6p+MRKamy1HoRgKTaaxvwGixigLltMOg/8MNzpn8VLZG
	 bNZ1+ImqH1tXv17zfb/fg6BHqN5lSaMxkyPjQxYCQCnfFn631dMm+IHDL3eVtrP2FVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAFqZRsG;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE049606A699
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE049606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAFqZRsG
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56026665960so6586571cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247630; x=1797852430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNhJSGvywGJpwsJb6lgSkhOGdZ3KBXQFWH6WhejgMXw=;
        b=hAFqZRsGMiwDKMfGb5IytuRmx95aLY8odL3NFydYMhDxtNSTcHttRzf+WHJrUxrwot
         cBSNzxKuu2dfl1pqkgmAM5xZxQoUqFK1h5Z6joNhTmGOhX6rLmK6mSv2AgiXIJUCWd/X
         u7MRHvZMEINBCrdB5rbIoltBLiUT7No8ChKDpWCw87xIHlA+zoWe2JjvXAtSpdVGNLjY
         0SImqlj3EN/gLdvl4JMIgFx7tv6TSqWMZsrjZqjkq6qP8jjPi5WMv0Af8ON7hW4TOEmt
         zD8HHdDGNUr5V0ZobextuBTdaUIv3E1MmFMloLY2AQR9r7QGWwaz18MNlgn+4F3kRJQG
         HKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247630; x=1797852430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNhJSGvywGJpwsJb6lgSkhOGdZ3KBXQFWH6WhejgMXw=;
        b=B2i4d6ZTrFyMEGgCl/nbDE6lkDAU/FKw5TPgYxMQSelH9nue4+RWa1qzllmhvtvUoC
         ww/WB9szqr4u8OztPDTyh5/mNQxMA+0i4ZhnzgCaSD69D6cKQcfPBcqHBpKhedEFIepi
         XOTxQ/NHvXJVgCLLvYSdab7RxdxfnmtnaJoovK5yjnmkV5QJXCyv1O8DssLXhSorHDFA
         LohA3ntnGF5jjyhbb1wgRd/d6QO8v454wUcAC3p7HwIX/kEMq/uC/QW2t+MmXOh4xgI9
         CTySaZLTQVXKj2sXZCiPd0a23/ienLVJHxGR1r9Q0QZ69jZnhnSzPX57+FhkADqPL5Nm
         W4og==
X-Forwarded-Encrypted: i=1; AL+hErH5FqVO9q6LFuGyG+iPy/i/aoMFielL2HrpHoY93uQ1Ul/M1nDvDFb4axxBkKpKPNDK3Wx2Z+lhCGf1l9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2gfMoaudH16RLkxQ79KiEGU4r5kigkoQbksnswEryTiMe71fG
	qGfw69X6KIzZMm+E7hjpGWlJokfpGZ3bWv5S8zPTRfTwJXqxjT9qksbRrFragfbVKw8=
X-Gm-Gg: AZFdTZdayYxahd6j0bmmMTRxUYCxv9FussOC3fhKgzo+j9nWllRabokpfri2qBLEssz
	mBZofFuz5h0crNyxQPRMR4QLpGScOKiooT38TEEVv1nOgXW6MIOemZJjJ+JXIdDXOfi5wVb4RIF
	rUf5CIqhw0DS2ng8RQ61JPkt+IswhAV7XU+0o+BqkdWB90/7JXEFhUA7jlNVYl/i5dN7i6Dr1jc
	cE3XkksdHysV80HuZXWX5qijmTpyHZ6DPAe30dbNgfRjjE7U5uotCwbuiKJPKj3Zn+n5xtsaCgj
	vTam6KSLPyVFDyPnKyOSfs3He8iJRMXhZ5ouVIBbqll2C1eekaHabBeCHXHoPp8OwUF3/K8I9DW
	8Ae6H2QzdwsPX0S19NbPtrBvMFRJA667vB6chiRkmotCtRaUJDME+ggGlXpOP+sgQdc/fVpc+Rz
	6wkMWbUpjo8mK9bNfgyW0wrnPQJc5yQOdWS2LtYILkBBkD/TgYovVJME9XW9Gl6hfSRYIobn1cu
	oq6ULacAcBZiEv52+1ACRX8bE4yGbug/iKS/z0u1AMez4zwxgjRBlb2xhrFzqL0BVNxAJUU3Gsg
	oW8DzlxU0hX9E3FqeagSBPkd9UrGfMK8VMyK89k7a2N9/qu44ZE8xyMT3gH54MhwqsXuQaKdpOE
	18jTvDx9sLAheb3sbfW2VdzqWDIeyC4gHcDHKnKKJ885C/P79Dl6+
X-Received: by 2002:a05:622a:7a10:b0:560:2320:33be with SMTP id d75a77b69052e-560232038a7mr37123641cf.66.1797247629770;
        Mon, 14 Dec 2026 03:27:09 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm33618546d6.41.2026.12.14.03.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:09 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v3 1/2] ALSA: hda: Move block_report out of the bitfield in struct hda_jack_tbl
Date: Mon, 14 Dec 2026 07:26:46 -0400
Message-ID: <20261214112647.1442693-2-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214112647.1442693-1-jdsangster24@gmail.com>
References: <20261214112647.1442693-1-jdsangster24@gmail.com>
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

jack_dirty and block_report share a bitfield word, and nothing locks
them.  The unsolicited event handler sets jack_dirty from the unsol work,
while ca0132 and cm9825 clear block_report from a delayed work of their
own.  Both are read-modify-write accesses to the same word.

If a new event of a jack comes in just while the delayed work clears
block_report on it, the delayed work can write the old jack_dirty = 0
back.  The pin isn't read again then, and the plug state stays wrong
until the next event.

Make block_report a separate bool, so that writing one flag can't undo
the other.  It takes a byte that was padding before, so the size of the
struct doesn't change.

Found by the Sashiko AI review of a ca0132 change, not seen on a real
machine.

Fixes: 0f568959de1c ("ALSA: hda - Add a block_report flag to jacks")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/common/hda_jack.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/hda_jack.h b/sound/hda/common/hda_jack.h
index a06b315e4b05..a45b6b64d936 100644
--- a/sound/hda/common/hda_jack.h
+++ b/sound/hda/common/hda_jack.h
@@ -37,7 +37,8 @@ struct hda_jack_tbl {
 	unsigned int jack_detect:1;	/* capable of jack-detection? */
 	unsigned int jack_dirty:1;	/* needs to update? */
 	unsigned int phantom_jack:1;    /* a fixed, always present port? */
-	unsigned int block_report:1;    /* in a transitional state - do not report to userspace */
+	/* not in the bitfield above: written while jack_dirty may be changing */
+	bool block_report;		/* in a transitional state - do not report to userspace */
 	hda_nid_t gating_jack;		/* valid when gating jack plugged */
 	hda_nid_t gated_jack;		/* gated is dependent on this jack */
 	hda_nid_t key_report_jack;	/* key reports to this jack */
-- 
2.56.1

