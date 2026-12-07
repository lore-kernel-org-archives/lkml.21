Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658260;
	b=E3hf4zGlJCfiy7M5Y/MsMx7skPbXEUQmkcOlIajWdnap0J6uq5ko9wsf/wVhqNDqGVTK
	 fwWTlm9/3ptzEWeUNFe/C2KBnqlzxMtFBzhDg8o+b/f69ICvOa3HPSGkGeowevTroxogx
	 NGix1aTW/PB6cO3jSx/Io8WMOUuu0+wKagnVhWDAQTZJLOqBIujxjYelyysz56R+WcsgE
	 bfA+BsNVJB0hU8KttvTE0e+1g/Nv1tTTwPJSygetazFoVa+uvPV+2QllO4b9W+Nru0JW6
	 NMgM/b+Au5uHGZjr1lm4FcTHb2MtnndShSsO8RLL8RDonwvOZRSMFeJ1zhBUg7hHZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=xHgwn/Ly0KEYA7PBMFkGjrGTkJzw/z7ikBPPTZKBoZA=;
	b=dqFJY3ef396KMUzOyFQ/C1/0zW4iy610okznyPm1dY+ijhZ6Bza+Jhk7QdNGB2DlEsaK
	 eTjAcnHmvxALdFL6j6LPDr7Y90SrrdTEtoFhagDp8uAqqbmrdNQud5rK7uTPpN4f2kQWx
	 nrD0nddJhxJXkTh+WqO7MM48Gjl2j2AHV2V+p1IlbQcL9R0jw+KH/xHMswf+SvRsFLTQy
	 5t7hJL6yTou2qJZPSHyDUcSF4Tms1Dj1SbcdlYnb1Yg18apQ0/gcmHvE3hZ66FDSrqL2D
	 C96wGza2OqJGkVIQElMvcQvda27mwJIhaoV5AwHVMUBtegbfy7lpl/8tJTje3xsUfsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I7baDbYP;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C620606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C620606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I7baDbYP
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2238296a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658259; x=1797263059; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHgwn/Ly0KEYA7PBMFkGjrGTkJzw/z7ikBPPTZKBoZA=;
        b=I7baDbYP0HJFw+7vXJ0IhnCLwv+9mXc3f4Vq8z2wQjZQmd/G/2cBIT4LZOqegEUcNb
         OlwhJtGezb/+uHvMVxDK5Xcch82e9iqNcGCw57p0hSmURCxfJxGkZ0QjsdFGT2HPW6Hb
         e9EVw/2y7tpO+eJUs6I8Th636iqY9zNjBD1i2NTcPX/A0eDCCadf/UtQIfU1FSFt0+tM
         P/gkUBFLJ4OcrNPjv8RTQwuWgwlhvyXMB27MUdRIE/CZqfn4XL4G1QPw2lPfHyNpYzgO
         mKfqmlLL3fVhP0Po0sPyP1oE7qbqbHJN2dYek5IPWCghblOmvz5KtI8HgVnaiA0ugVn6
         qFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658259; x=1797263059;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHgwn/Ly0KEYA7PBMFkGjrGTkJzw/z7ikBPPTZKBoZA=;
        b=NIcuZkAyxDmGq8XMP6kvZVuPBJymLdWSISlMtLWHnp7MpscDW9aTyRYnupDhtgZ6Iu
         Y5bF5adXzPqFj+NEaQFabtx5OMFhZSi1DVGe2EOITJ7npKZfT9XhcqfEcVmAklma6Ftl
         FU9QassbviI7YqqP4dBuFp3XVQwoXai7j9eHXh8oSDZ8/i3Px7CEbLu2LmqU6lMhFcEt
         fREhhE3qoM45/VpThW23CQwzXWrZ+rGpfR1kS9HW/W3nQowUQj6C33eo+eksILg45LOz
         yDZ0TYFSuJVdSoHB9vL3rce3DoMXNGtx/bg/ictwsWBsn0xg2Jwh7LCNEU/l4Zp1ICPA
         NIaQ==
X-Forwarded-Encrypted: i=1; AL+hErF4Dqn3mSMkOYgJUmsvFPQsvp/YcdTMv0FmD8xY3yQ0NJXToMzCKoQ7QSD/jlhOFL4dbhhIB004Qo0GCIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMTplrdmfPAYCKSYJE/s5F4y/x7XRK2uLafDdVeRKyoPyHRS3/
	fasICVxpgSWUqr4ngu4h+ooC7eUsmmSFQzxtIvmrBqAdzwKe0dv6+sdp
X-Gm-Gg: AZFdTZd36N4APeO2w83YDbTp3ubU7Ta8DmSoN6U1AvCK3LpzF0SWZ6gOukIC+9cJNTg
	UQfkNlMH8wqmQh1nBcMGJoOKo2UYG9PiJ/EiIhib8U06tcJnNBuHCgcTdB0r2NwY4A08quvzMpC
	x88h8vVY+jNGn7qpxOpPR4lyApf59YJM+D18zv8lwSfMUHgRpdVeSO4SAHHQ8+NeYvHsaXxVcWC
	Hilo//+fKehI4YpjbaXlAi314ku6s7fHq2ZI438DGmOMUiyA4BiGJDJUl01E6ZRWrDWo06m5koS
	/bEdAP+m18jbc0jEyIp6FEM2iRFcMDj02XSK2MYiGBaDtKwn7oTR2Y8gKIRWVHaTIw4lyCcuOpd
	bRSyyDCwXc5OfZiawEJJq217ge4z5wbMQRoG4QY37ig8B+dt6jZ1YwVazS8/+FRGfwsymjNhY3c
	PsE6SzzfF1wFW4OC6yfCMwwg5/gRsGn2US3lYEaefV4zglxmWa9+Kzch4MR03bJNqJUSeHGScPQ
	uWhrbig4n31jMnNtphBCM1iVMcatuaTu/n/inc8pRMpbbLpPjMvO7y6HQNqvzCtZVdoazPm1Snr
	+UkbGQxm7crKHtGeECm0Qip24igw3MMtrFGiDVFF
X-Received: by 2002:a17:90b:528d:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b5e0619995mr6417398a91.12.1796658259204;
        Mon, 07 Dec 2026 07:44:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168f6d43sm7587159a91.4.2026.12.07.07.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:44:18 -0800 (PST)
Subject: [PATCH] scsi: aic79xx: Free critical_sections in ahd_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Hannes Reinecke <hare@suse.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:44:13 +0000
Message-ID: <179665825342.1185873.10052911793548071294@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ahd_loadseq() duplicates the critical section table into
ahd->critical_sections with kmemdup() whenever the sequencer program has
critical sections. ahd_free(), the teardown routine, frees the name, the
SEEPROM config, the saved stack and the softc itself, but never
ahd->critical_sections. The only pointer to the buffer is lost with the
softc.

The buffer is therefore leaked on every controller removal or module
unload, and on a failed attach that reaches ahd_free() after the
sequencer was loaded.

Free ahd->critical_sections in ahd_free() next to the other per-softc
buffers, as done for a similar missing kfree() in commit f305a7b6ca21
("scsi: mpi3mr: Fix throttle_groups memory leak").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
- f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing kfree of a driver array in the free path)
- d1ec20a55f6c scsi: aic7xxx: Remove unnecessary NULL checks before kfree (shows the plain kfree() style used in ahd_free/ahc_free)

 drivers/scsi/aic7xxx/aic79xx_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/aic7xxx/aic79xx_core.c b/drivers/scsi/aic7xxx/aic79xx_core.c
index 4abc7948187f..b0265ced36a3 100644
--- a/drivers/scsi/aic7xxx/aic79xx_core.c
+++ b/drivers/scsi/aic7xxx/aic79xx_core.c
@@ -6166,6 +6166,7 @@ ahd_free(struct ahd_softc *ahd)
 #endif
 	kfree(ahd->name);
 	kfree(ahd->seep_config);
+	kfree(ahd->critical_sections);
 	kfree(ahd->saved_stack);
 	kfree(ahd);
 	return;
-- 
2.43.0

