Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851731;
	b=SR6aCtU1/J/WXJQPK/NoZWeVPgQdzxK36rQSHu7I0hlyb9do8GzVwZj0Y1kQoHICR+iT
	 o2tlbGsI/g+ZUHk2SdO3o5b4HlpojkEToH7yHjbqyR12T5qGjI8iPfNnkGEoYUWky1bwF
	 AO26pNJfxy/kbWhQA+E3K6XMMCpiGq5LKbwNb8H6eLLGrNEGCVjDjSicUyWGyYaM/oo5+
	 ur4u/ob8i1urklXdTlVtqsi2x9G6r1MFHyMdnzdBNAMWbsKLO1PKUIO4znsjhxu20+GDV
	 KiRyzXfCywPhrZR/C5s01ON3gvXt0aoxoMbK/yrLVbdnUEnlAAgBjqrobONTD6K/dLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
	b=nX52ZsqAkqP0CDTQXzrAQZ/0yh92otOnZffgEkzjiHGiMnmOpI9juovg47kMqUTnGsnl
	 iDqoOIyZzqkFBefUvfRlHx+jOkr8R249TmOJNTxFeghneIyAvtAUYMRWlMd35Agfs2ph0
	 0y67l1HS6T1W2ZGVudEjPDIzenar+SZQFuf3j0zygC/C6xE3Ntqi9T+JyC1//xhl0IUN8
	 FKZsTmTFIFq1DwxuM0lRi1hF/6+jtsIqq7d4AO1P8MPONzSkbcvaFU4UfPiBQ1bSIvaVx
	 Ada/tXiov7KIZgH3kh31lmaLWbPZPy1kYkBESH71Ya2G9LNBSmiZXKKOoE9GxUe6yjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXgMDp5K;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E89606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXgMDp5K
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bd7so541594f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851728; x=1798456528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
        b=ZXgMDp5KO5QMxgLtogzTZozKKI6dFkM9U7okoozQMN5EZTVdWzQBZvoNjcNuFgT14t
         rxxBkd5TUB9pwkMKPeswKsfiLSeHpA/sUFW792pY/NZf7gRbVeNvO2odqcwG5kufp2i5
         CZp8hsBa2i88s0rjFxjIEad8oTTTI6JIpPUhX+RuF4wX0VGG/Q3K2J8SDexD54UUCaHM
         Aq5RPce/NWEIC9hTCbFh6EuklDflIokNFt6myp2WFGHVbMEoRFQou8OHuGXrmjvacJks
         GZHC1SefvGeb/xdTQEEw+Dn3yxOpWx8xkB78sWqBt6algiU2s44D0Sl9/psaaOpaHpIA
         jSGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851728; x=1798456528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
        b=AUj71LD6al2zLzl0SBqPlnG17JFPbDWPob39+gHKrL/W18S6aUQzzQMgKUEdVKm8t9
         qAnllyqwK9NQZdZ/sIGYMiNl2hfxXZImxUy3diE8OjmtsrdT8NUytdJIUqmkh2jF1fX6
         UfjZ1ULgqvS1THCcze3BHCiprpQ9MZNTP//8fZGSafCPSL9A4TNiNkWRMD9ZsSev7D4L
         NGRNX/2Sbub/xQKACr0+1cSt9epjDlUtjHDlURMRBhwZcQERc44OPw2NXJDc0W2OAE5l
         jQ/w8NqSYQ0D1BDL3fq88lK6kOjPiRoBHukUoqbWRlDX1the6mUQ6d/T3Ly1UqAgUahr
         e9zg==
X-Forwarded-Encrypted: i=1; AL+hErHWJi9O5NJZpFm+JcOF2pLL8/cK+shk8H7yAUNvyJQ1PYljZHeXbckDCnvIkcAsNti7uV5cDLRn862RrC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAwnQccHkljLA/9p16Zzay9iF19o3MhHqtpbLIqb3Hr4nURYdP
	h7o4UAydFyT47OXqAnKcLkc9HuWU0+NB7KFxKO/5z9UBYZygGnQJi9Y=
X-Gm-Gg: AZFdTZf+o9K23SZibdc+wYElKDpVbKzKfEEAE+0UKklzXC7LbF/Hxj9wYOWzAR/2Cz6
	s7UUAmitz4wvHMudeEhi4098v98Tl64tspuHRfNf0YgHHmGyxpX1r2uVUBVgMU24K+lY+6+RhOw
	MuBr7BZZbFVNbOmopPcwLudwrDA5twCXL44Gwgyp1Sh2s3+PDxzNzPQwKlmvZui1KAujL64J+Gw
	XtbcAMZnri7tMbnjTfAMOzoBnnqxLfV7UIzGic+KfYJxwIpcTIECNS9zDSENcYEH427rNqLt1Zt
	p0vC6f4b2DOEkMtRLoBJU+4r+EzqX6Xz8D1AC6+vr+guo0fkYtUf+jBdndl4QUVzSXeMwj3UGYU
	1AkyfYNxWRUsUX90GnRMqSyaVEHecqUbi5BsuUqEzaDAf4/XH22yk4pihQ4EOtEK77S5ejwaPcr
	Ram+gExBQQqnT03KzJCRqN90ry88c/xBZk72GKpH4uNVsqCyovyVKKEI0BMEP4a6ndSDcYRuYgB
	etZZNhQcripB3WVqcORzcQgTGna30i8MZncyo7U2nCMeiZK2iyFNSCYJTjF9L0aUR0F6CL3n+0d
	5jwPIew+C0f82XadCD55GYloabRxkTIfu0L/V4GYbncuXRkQQdqdsvrVf5s9zMRUHUyM4/oJt7f
	n5XOKoO5HoefEypoS1yT4o60=
X-Received: by 2002:a5d:5c83:0:b0:4ef:ce18:ac83 with SMTP id ffacd0b85a97d-4efce18af5emr5542420f8f.51.1797851728227;
        Mon, 21 Dec 2026 03:15:28 -0800 (PST)
Received: from book4-edge.tailba9a2.ts.net ([77.39.161.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm16017563f8f.43.2026.12.21.03.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:15:27 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH] drm/msm/a6xx: clear initial bandwidth vote on GMU resume failure
Date: Mon, 21 Dec 2026 12:15:26 +0100
Message-ID: <20261221111526.12324-1-nicola084@gmail.com>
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

a6xx_gmu_resume() calls a6xx_gmu_set_initial_bw() to place an APSS
interconnect vote via dev_pm_opp_set_opp() before booting the GMU
firmware. If a6xx_gmu_fw_start() or a6xx_hfi_start() subsequently
fails and jumps to disable_irq, a6xx_gmu_pm_resume() returns the error
directly without calling a6xx_gmu_stop(), leaving the boot bandwidth
vote pinned.

Clear the vote with dev_pm_opp_set_opp(&gpu->pdev->dev, NULL) in the
disable_irq error path of a6xx_gmu_resume(), matching a6xx_gmu_stop().

Fixes: fcf9d0b7d2f5 ("drm/msm/a6xx: Add support for an interconnect path")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1411,6 +1411,7 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 disable_irq:
 	disable_irq(gmu->gmu_irq);
 	a6xx_rpmh_stop(gmu);
+	dev_pm_opp_set_opp(&gpu->pdev->dev, NULL);
 disable_clk:
 	clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
 rpm_put:
-- 
2.50.0
