Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600652;
	b=5adAWiWofHGNiqS2x6iB8XKh8NzLkwabEhGQDBMKam3Y3taWVe2cMfZgCo03XbLiSxIZ
	 yWMHsRWGSL2olthOA3d1j6b/JeXkfo+kQJcmCPXyuZLyWtFmWgTRxa76YtpQUR9iw95I1
	 9MeFP5ma8SuXeMUb6oRvGbTzPdZWraE4g8iYl7a6Yu8cu4m7ibBf51AGe+HXqlxu7HDZG
	 ZxAkUBJMsMM+5FENP1TARv1b14gGz4liq4f4CFfzieQN2IVzilwu+aEzZFMPVeQPB/a6V
	 yo2udU0vakERh8nlqWookj9yViqNnHYSRUmZirSSKi3eV+iHicGYA823I16a64ui1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XtUkv11pZl96OSyCti3BkgdgJaQtA9hfJ3iqfaUbtVk=;
	b=GoMGi19BtMc/Db0hGbwtyrpqfOw3CKPrHmhgJyN8orb+cdT4+28JQMfpgBVLuL+eqv2m
	 1A/vJfvyGMw/eRPPHni+mQdDhOoVDMiRuzEhoc8NsN05JKk1pErLKbXzbgtIZUlI7SwhK
	 hwqIDnvHk8jPo2mzucRwvNCj98pE7O8iRofICWJnJWl3RvJolMr8g1/JgVR8iETbc99qT
	 90rtOZ8H+GEdwdFD4qEEiuAZF0hG8EGOEvAKor1c4t5ncaGxwRQZG3qR/dvciEEuR4orM
	 EuQald6MUM+gmIdgEHhZK7JefP+DnmAtj99/tuk5n9K5NDHoORq/d0YV/qehLRL0tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4Dg3dX9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE985606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE985606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4Dg3dX9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so14340575e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600650; x=1798205450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtUkv11pZl96OSyCti3BkgdgJaQtA9hfJ3iqfaUbtVk=;
        b=M4Dg3dX95PUFZkFKYclsJ870YOPlkeb5pslTIbxh9Fuqm2qtoLV3P/mYwfcQxbVjzM
         +WwiMx5xL1lG1yMb0SoHxQ3tWf+hMSclL4JrTZCUaCj1sLIQzt3j2db6F7rVbIaNSDwG
         xlFAIOhwc/VKmJhcFco13TaRqs3I+eIbLFUpAMw5Wsyow+OaZE1t/5azfsfA7mOysru3
         vwSoOQw69DqdlI5PApQxC8kv0L54p7o0/F+DO9HFvCRsOKlXqcV2kgqJHIAZes09omUN
         AqONlarKNM7/rkzvg6rx5iu2UmD2X1DR8WH63ovutRt9qdbnRmrp1Rku8ApxIne6/ayy
         FFkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600650; x=1798205450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtUkv11pZl96OSyCti3BkgdgJaQtA9hfJ3iqfaUbtVk=;
        b=UBNHZsZyCFGcYqA6aGSnZLnkxBbRBYlvwnZE4dSAal4zRgBzCm7pg0lYUqbuODLSlJ
         gVlNcIpdovHTFNixgSVR6MF3izCCbzKJBNT3WMJ/V/heRJEOd+nRN7Y34XmkGnTuG/Aa
         lQ6jOgqGSLlk08daVx0Zt0aaB4f2SSYNXhPb5dt6DAUuZGrL99dBhhW/+50oVlzzMK7Z
         z6XmB/+BDqffIkBGZCh5HaS+Pq967M2X5cuDNcPQpay3TDklZmI6+9na0EbrvN0Q/jCF
         EU90ss+/HoGJD8ucouf26X8eFEoAv7r59TTRa0Lby/SSBZZrRWswsrRqe25h1J/KoChV
         eSCg==
X-Forwarded-Encrypted: i=1; AL+hErHSYF0XUTFw5A8AkAgNaFCLgIklLJFEqsBHdvXlApC9+AKRBV5WrUeZql0N+KKXVD/UyzTVK1NO6z/O5Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU15CR31TKoEkZ0FVPMyXSTRQ7pGdKAGIPGiPYU6jNv7xEQ84X
	o7BubX5N3sbJhteYupE9jsN80GuSTHAMyN1kWOrNP0Y9RvrOFS+axVcI
X-Gm-Gg: AZFdTZf7OWFmTh41MqZWgXatQs7bkcPKHgg3e/REjCj4TqUTPFOA9fBGbbBMhdiY54C
	MEvGRZE66PEJuiOS6dOys/Fag2lzh64aVg+Mz7gyVG/Ku7qCiDSD4bGYSBkK0C8hFbsQ/6asCwn
	4deTvIeLlHxWqSDuUPo7AgfbF2If/Y4S0U2MzIWCloccoIYYlk55d31a1yXxzua/rDl3LzVRT1/
	QFpd+PRK6pgN8zQV8zWM7DV878s+DIPNOxWwLH3tzpu8O+BLp+b7Sdc8if1FkvaSpOe4S3OShvp
	/KwBZ+e6zyKevhZG89hidx9fXFw3In1G7HVrtLRkZ1V3ElThh1XYSqW4Ojt+A6L6NzdjHYzWeqc
	aBtNauPoH7sOIpwUPsiTwnZM47UQgQpNCFZDwSNpu24X7u+b6jtjR2ULmXZW79eGyUvv2YoCIf3
	pkoRYe035nnmegZELcQL8ciwJWNz8apafc1UFKWisMRM1cQ234S7ml0bCe3LgHtYzSWZR9NgeuP
	1E3ZcokjB82fLU4ssvGJ9kkIyYUrrY70aQH61v+9EAXtbC+f6ipT+vozwMFCOPvBy9FIVvWmLMv
	HcOkjGizO4ZqXzlgaunMBMk3APe3H9JcI7PuR03bJtrRyA==
X-Received: by 2002:a05:600c:a04:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd9e0ced26mr99873855e9.24.1797600649919;
        Fri, 18 Dec 2026 05:30:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm321708455e9.8.2026.12.18.05.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:30:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Abylay Ospan <aospan@amazon.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 2/2] media: netup_unidvb: don't point dvb.name at an out-of-scope stack buffer
Date: Fri, 18 Dec 2026 14:30:24 +0100
Message-ID: <20261218133024.1839475-3-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
References: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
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

netup_unidvb_dvb_init() sets fes[i]->dvb.name to a function-local
u8 fe_name[32]. The pointer is stored in the vb2 queue and read later,
when streaming starts, by vb2_thread_start() ->
kthread_run("vb2-%s", q->name). By then netup_unidvb_dvb_init() has
returned and fe_name is out of scope, so the kthread name is built from a
reused stack slot (observed as "vb2-" with the name lost; in general
arbitrary bytes).

The names depend only on the frontend index, so use string literals, as
the driver did before the stack buffer was introduced.

Fixes: e4c645f48a82 ("[media] New hw revision 1.4 of NetUP Universal DVB card added")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>

diff --git a/drivers/media/pci/netup_unidvb/netup_unidvb_core.c b/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
index 882f5f2..868b9a7 100644
--- a/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
+++ b/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
@@ -386,7 +386,6 @@ static int netup_unidvb_dvb_init(struct netup_unidvb_dev *ndev,
 	int fe_count = 2;
 	int i = 0;
 	struct vb2_dvb_frontend *fes[2];
-	u8 fe_name[32];
 
 	if (ndev->rev == NETUP_HW_REV_1_3)
 		demod_config.xtal = SONY_XTAL_20500;
@@ -423,8 +422,7 @@ static int netup_unidvb_dvb_init(struct netup_unidvb_dev *ndev,
 
 	for (i = 0; i < fe_count; i++) {
 		netup_unidvb_queue_init(&ndev->dma[num], &fes[i]->dvb.dvbq);
-		snprintf(fe_name, sizeof(fe_name), "netup_fe%d", i);
-		fes[i]->dvb.name = fe_name;
+		fes[i]->dvb.name = i ? "netup_fe1" : "netup_fe0";
 	}
 
 	fes[0]->dvb.frontend = dvb_attach(cxd2841er_attach_s,
-- 
2.43.7

