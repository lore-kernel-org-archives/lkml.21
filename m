Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792851;
	b=KJmoPPnQCWXsk8XUPt3OurqTuMnhXgNw+Rzbjg4NO2DCADnUQ2z7RryxvHdOyOEN7CC+
	 0/tRk6MkcJTQrGkCvJ/dF9fFTJN27TmxY0EEAQOUxvlOAnkojVDFy7DTB4wJP01SLKfT7
	 if1ZsBna6N+qbFBIpRdvyVJNHTnynAHr43mKoiYDgsNjMUXUiPVSnQGoVuWtYv1b+8VpU
	 5dH8jNuLhNZ2K3cEZ5XiaM/3nK+3KPJyyjA2GAciCCBYAdruaUtRYriIHDilreX42eMzh
	 0c2FGASGHisnaMpR853ncLMGbYdETTvo0aEDx6YBYFcqlYqLdX++/Zm2z/s+qI5p1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BQHm5HxHehWUxZg2Z5Rssj1uQBslLI+Qr+iV7rYGSO8=;
	b=C390LeCH8+Lp62Aj7FvgSzsog9IygdyLGNW6Gy30qYcjbkkW2ZInWAKjBmLYGwH/icyD
	 foOyAHJe4lEtXTus9vX/JlmVmSkRP5kHXV+9X+naH7sJN5sjbRPpKX/Uv8huXGockQerC
	 UsclxprduFg4f75SjZJ0/hRVc5CFYwMXgaujXFYFIKnKM0TuiwlSBq+aecFDoSRXQIAV3
	 M2QBHYAJkaQtuuIXQHA10TJyAykfng41iMPZkyEuWUU1fOZ23mN0GrRrBta2coTlw8VXK
	 vDwHJtg58n+2vnleDTEC4cWpkEhP+LPaS6I8aOsLuvFFesG/qBKnNlDQrTrlHIgIUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H7O/+24o";
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC36F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC36F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7O/+24o
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-490d838b425so2126491fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792850; x=1798397650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQHm5HxHehWUxZg2Z5Rssj1uQBslLI+Qr+iV7rYGSO8=;
        b=H7O/+24ojHXlFCcvP4YJSGU+Mj3xIzdeovwoIVmpDJcIhjlWIOv0l9JFF6qWHfwlo5
         pztqEgfkLom3Yb55g7p72gOd4q6OerM2I1xSXYsw84ANjA/1A7tExGdlbKl/Eu9RInnZ
         JJ4fmfe0XsUK9SYzNqsgS9UMX9bkT10gN60jLdQAmcCybuOIzE1VoquBzCVV3KSVxHyg
         h6q4eVtbnj/fUjNXALdG9NUwBjkWeDCxmKSxrGoyKd19vtOMfsu6k8Bq+3Slc66mFI6C
         sknxK2zRabyK7oUkhcDijjnc4+K5qQHpwM0G0H7rucLnCbkKW5I6NGXD3H0znfJw0yJA
         DC7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792850; x=1798397650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQHm5HxHehWUxZg2Z5Rssj1uQBslLI+Qr+iV7rYGSO8=;
        b=tQniO/GONZsR1pOkJt0i2RA7j4rpbsSlL/J86vXb7VyC0812Hy5tvSGjFjeJnmuT03
         vW3INwlJoU18MSInSLJxdbTTtsv5Cw5ibJvSZgU1a1qq87FsFKnFn3OwU0eR5GvZ0s8X
         1w0KmsFQHMsFo3C2KaxOgmnqkUeREelP4tDwUySW0Envs82/Fp4IXL2mptvLtpdT40xN
         8pXVcxjXVdODja/9uN62ah5+PBAFU+KJX7dz6MujaXQp/KgkCYNbZ9YSx2YO6f/gUwmU
         8O8eBvQXlY2zWKyoCsQkZA2fj2DB9h3YRPLZt0DLDDxLfD1L5fDECBesidPvYBLyAlQA
         TJfw==
X-Forwarded-Encrypted: i=1; AL+hErH3pVZwOzIjBDwjHYJ7w1WFDB3+nOkI0PL9mxxZXhsW7qOgYoyUnnEwspygSF5U9NU3cuSsogPSpFSldHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7f8cJ3caK2l8S7gn0edsH3qjQgL60X/6TbjNyai3dOEFuuzjt
	j9CGNhbOZi2Viu3xuc9ktVoTi0F/Cjja7EkcGWJ3XYqaSitwG7Q/gShn
X-Gm-Gg: AZFdTZflsfgZSYzPkUJAfqYXgFVlYPmWRc2oxEscqYGRXbjaRJbusPt7mN5ix0cVXqX
	4JpsIufz6BkT6fVuMDIz43R4uvO4H52iCjx+Qz+G9ffaWYcplCLqaxR3oQUBmGXshb3+J9Efz3P
	4s0s9lgNmAb1x+GAWCaFJk8JSelxWGWCH3ki1aEU1I2PfsEwSr/mFhK1bodM5NcHyRSsq0VkEBO
	SHeYv+ksXIIQzy5xN3zgdLNBYnEJ/ptZV1KKNZJdWI1+H1eDqqOJ0QPGGm8mDHL6UjVbgcEM2rw
	LT8gNh+jTeux3u1PZwWTjzBT8hCIQFIdWiTkoSmPf2K3YWhJIFarqZC1puUlWEJaWobR/rIbAz1
	9rPxst+578VW+3g3hPrv8GN//eylUIYX9+QtBJ45cEXqoUAonN7hOAqimRh3QqEjI+hWOnlqWn0
	6F8D/uHnBE+FEO087pYci0/p8Gbjkk9XDGfXSaNrjfoF8+uwqgTqpOHGeFLvDGEXmQf5eQL55ZY
	VunZjTy7zMXYP+z0j0aq8dVidA1wZPfcrRTPNtEv817DCHLMBzXjit3GZGIOrbRFmndHniMJ3rN
	yOk43fyMJc6fVG/c/lmjo05X60lXikwOIECK3MvB3SWfxCdWxwbZkywPRehd897W9f0wGq2BSmr
	ZimBiAwk3jhB/yS9aW29GJglichByzV+lfobTM6s=
X-Received: by 2002:a05:6871:c017:b0:494:116a:b0f1 with SMTP id 586e51a60fabf-5126c7effdamr3861822fac.21.1797792849739;
        Sun, 20 Dec 2026 10:54:09 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm4641972fac.9.2026.12.20.10.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:09 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Arulprabhu Ponnusamy <arulponn@cisco.com>,
	Gian Carlo Boffa <gcboffa@cisco.com>,
	Arun Easi <aeasi@cisco.com>,
	Hannes Reinecke <hare@suse.de>,
	Lee Duncan <lduncan@suse.com>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: fnic: Fix error unwind order in fnic_init_module()
Date: Sun, 20 Dec 2026 18:53:59 +0000
Message-ID: <20261220185359.3912264-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

fnic_init_module() creates fdls_frame_recv_cache, fnic_event_queue,
fnic_fip_queue, fnic_cmpl_queue and reset_fnic_work_queue in that
order, but its error labels release them in a different order, so most
failures release the wrong objects:

 - recv cache creation fails: destroy_workqueue() is called on the not
   yet allocated fnic_event_queue, a NULL pointer dereference.
 - event queue creation fails: fdls_frame_recv_cache is leaked.
 - FIP or completion queue creation fails: with the default
   pc_rscn_handling_feature_flag, destroy_workqueue() is called on the
   not yet allocated reset_fnic_work_queue, a NULL pointer dereference.
 - reset queue creation fails: fnic_fip_queue and fnic_cmpl_queue are
   leaked.

Reorder the labels so that each one releases exactly the objects that
were created before the failing step, in reverse order of creation.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired
yet. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

The path needs no adapter, so I tested it in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c by loading fnic.ko with the N-th allocation
of finit_module() made to fail (fail-nth), for N = 1, 2, ... Without
this patch, the first load in which the recv cache cannot be created
(N=389 in this run) ends in:

  fnic fdls frame recv cach create failed
  BUG: kernel NULL pointer dereference, address: 0000000000000128
  RIP: 0010:destroy_workqueue+0xd/0x350
  Call Trace:
   fnic_init_module+0x46d/0xff0 [fnic]
   do_one_initcall+0x67/0x2d0
   do_init_module+0x5b/0x230

With this patch, all 507 runs up to the first load that no longer
reaches its fault complete without a crash. 258 of the loads fail, among
them 8 at the recv cache, 27 at the event queue, 14 at the FIP queue, 14
at the completion queue and 14 at the reset queue, and none of them
leaves a slab cache or a workqueue thread of the driver behind. Not
tested with an adapter.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 8d26bfcf1d2e ("scsi: fnic: Add support to handle port channel RSCN")
Fixes: 0e07baae55bc ("scsi: fnic: Use mempool for receive frames")
Fixes: 5efdd5cf9281 ("scsi: fnic: Add the NVMe/FC transport path")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/scsi/fnic/fnic_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test program used for the reproduction above is not part of this
patch; I can send it if that is useful.

While testing I noticed that fnic_cleanup_module() does not destroy
fdls_frame_elem_cache and fdls_frame_recv_cache, so every load and
unload of the module leaves these two caches behind. This patch does
not change that; I can send a separate patch for it.

diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index a19c0b0d812d..44a3978d2d20 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -1521,17 +1521,17 @@ static int __init fnic_init_module(void)
 err_pci_register:
 	fc_release_transport(fnic_fc_transport);
 err_fc_transport:
+	if (pc_rscn_handling_feature_flag == PC_RSCN_HANDLING_FEATURE_ON)
+		destroy_workqueue(reset_fnic_work_queue);
+err_create_reset_fnic_workq:
 	destroy_workqueue(fnic_cmpl_queue);
 err_create_cmpl_workq:
 	destroy_workqueue(fnic_fip_queue);
 err_create_fip_workq:
-	if (pc_rscn_handling_feature_flag == PC_RSCN_HANDLING_FEATURE_ON)
-		destroy_workqueue(reset_fnic_work_queue);
-err_create_reset_fnic_workq:
-	kmem_cache_destroy(fdls_frame_recv_cache);
-err_create_fdls_frame_recv_cache:
 	destroy_workqueue(fnic_event_queue);
 err_create_fnic_workq:
+	kmem_cache_destroy(fdls_frame_recv_cache);
+err_create_fdls_frame_recv_cache:
 	kmem_cache_destroy(fdls_frame_elem_cache);
 err_create_fdls_frame_cache_elem:
 	kmem_cache_destroy(fdls_frame_cache);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

