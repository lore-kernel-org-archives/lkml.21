Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806210;
	b=fDD5DZ6WEmbKESpIPFsp06duu3L09kfU4Yhr+NUlGDH/r2Kbybv3x5pNZP4Yg5eTxfis
	 FY/TiRKkgXuG0hakYPaBI/BDU0vJiXBYJzDDILRQ5KsOx+j3MY88u16eDlpfbj3XzeBV0
	 JpfQkt1z9bcH6BjRhMkfb9E3BtBYbsWsOIGXH1llLBJZ5YvzlWyGf8BI4/+LDlH6gWodp
	 gwKxvHNJq++ZGFYO/gsdge9fZXfr4DhFRPcE2aHIW2d18SzA4bsoB3PMYvXyHL6GZ/XmI
	 T+ULnUpdJxXamekVHCTyxA++VArjh69ZiCC6kSwnkarOFnXlCi3I+t5jqG7eFLdmeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
	b=zem0gU75s0WstPxDtu7ITV+nXVZZV6LH1mIt7cDai5hULtER5x6BDLn7QtKo1v9j4CYA
	 4Ok6fFM+6+FZA4PmO3vS21OPdbYFA4+5H6xg21JLngMxTfgLwc+0+VmxcI1CqF+j2lq61
	 X4b09EgFlxmmwcpp/2Yy+5FxMYTJrKJFwOzU3qKWDrJecjh7HOLNOOYBEz5QXVSIFoTY0
	 eF/d5hdKEB4vau6Vp9a7eViYR4hIBWgII1u1Y3HwxuO7K8dzvzTkqZJEeb+glMq/4ZG/t
	 E1ellHFmoWjaQzKL4tqPQM1PM1K0TmWCGnQPJ1YxjwRpyoNQaxtmGS67Ymnkc7e4eKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GF4X7qM2;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15B6606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15B6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GF4X7qM2
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso5652457b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806209; x=1799411009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
        b=GF4X7qM2MxNudWD9OtsNOX2Y5gbsMyh1lVOFDG2spH8dihpPy50qRzVEgpHU20eWn1
         cH0swFm771/z3AGOKLM5Ix36M5dJ3++WmxUOXTJlm+04U1tx+cUC7afSRk7hfD5KNgeC
         0ir4RKQ0NyJBhI4Pv2lVAed4PUOFkRQNgvy6Qh5K756DN+h5CC0B25j4kSRIfTPsmMys
         qDD1Hbd5BDEkok55t8UnUrrCoo514pNZD2Gga4Bz9FWTOCl8NJpR/Er3vrSba3QecKrB
         NsZdZ2accue45RH2EtSfdL1zFgy8fKvxZBfmgAlvFrEPeZyWiir2mwCpMFaXiSQZRYRz
         PV0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806209; x=1799411009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YUO+ZLcdQEjNr10ZwHyyLzlnCjlSk/PXuNua2Pu35PE=;
        b=yIhcvVFt+2DfK5P8U4IrrjFyS0Tyf0fL6jc6DwxX5WiLACBNad0oFV4tKAGuAaBQsx
         AM7JyDWnFZU2+/1+PfYx34joYwj2FhasanFCYa7h6ZEW3K13uWDrbAUvBTVnKM6DcgCs
         U+gZMBJumUyg46J6N+JCvAvkpzwncH/lNDO5jAWa/bsYrgagFSFiZOOTXpzAvwhl4GDL
         ZwEdY/ezX82mkROf+KDHujOUmeqzX1wd3NwMxv21nxh0qF8D0LACmSK8zrncwFaEtDv7
         zGFMhLIoUUanvD2tvk//EWRyB7u2/2OT0RQPBFtNKlln7LjBnG4pcD14/gRiD1bwZnpH
         p+ew==
X-Forwarded-Encrypted: i=1; AL+hErH5HrTJ/BpNgjfZvanV6djAO0ydL1WD2LcJCC41i69YOX2F/PaGeZDeUJaNwx5J1POLmcYjPnMuAYxn1aA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY8hgfw+boJHT7n4zazjUsNqRcap0OMo/bVunEoBucn9CoRQSw
	3spAjScqk+BPteTy0Y3Ks9E6f/PobvrXv08adP6qDiqqat2en8Tfeuk=
X-Gm-Gg: AZFdTZfiw38r9v0tCUhYJPWnNc82O5DZNzCNYmgwP1FzVT2FeUjNPQ4GWG6kWewo2mj
	/6tW9k5qsSkoqsNSwNbBzJ7r7rlOkVHymdq4PqwUtzoZHUkFm4bR6W4hPalyOP5l6OONe9EfxkA
	wz2Rqpg60chffQ9RHIAs7jDT/FCPaLslCaw2hJwHlle/ZBLTuZNTumYGNmL+jn8XQ73i5zrpK3A
	tziNzJJp4CJ4+8rIfKkdE5KQe6qRp8gtRoNlZWD4VGxzgI8d04qtnUqhLJ0byA2w50h6Bz4YCI+
	57pFG9ZRMcSBKqYqUiKyHPrep684GG3qtzZrkpqeVA3zOlhkYNPN5yDKSZyKGFTRmkXHmtTO6Ty
	nCDPbKJNaSQmWpjXfeaQiGXtUwprftM+GnZ84aQTYDr4w4XqkO5AkZcJJLRItH7Pb19bqJ7kbfy
	M825c23Y+yiitMuoPwaqLztgjf5LMad3kllCsHYaNGlNw+bIhZmlxvYxCLRtQFnu9Tqk+iRvWaK
	kMr/6CnWyoNbJasAKAxMzuDy6fgCcqIdqoH9H8gUz6BBsN+d8hsJo4mL4oG9Yebaexp8F/qOdQU
	O/2ITdpmcYEeOVhWDkptQXINOrxg4lU2iQkKRwHCLHks4DsMW9OTfqMBhR7yUw==
X-Received: by 2002:a05:6a00:2c86:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8f274da3718mr25261730b3a.17.1798806209156;
        Fri, 01 Jan 2027 04:23:29 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:23:28 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 19:23:21 +0700
Message-ID: <20270101122322.637080-2-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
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

If a job completes while ethosu_job_timedout() runs, the next job starts
and gets cancelled instead, even if it belongs to another process.

Disable the IRQ and return early if the job has already completed.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_job.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 820d9761f3ca..9d9542021456 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -298,6 +298,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 			return DRM_GPU_SCHED_STAT_NO_HANG;
 	}
 
+	/* The job may have completed by now, and the next one started. */
+	disable_irq(dev->irq);
+	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
+		enable_irq(dev->irq);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0x%x: 0x%x\n",
 		running ? "running" : "stopped",
 		cmdaddr, bocmds[cmdaddr / 4]);
@@ -309,6 +316,7 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 	/* Proceed with reset now. */
 	pm_runtime_force_suspend(dev->base.dev);
 	pm_runtime_force_resume(dev->base.dev);
+	enable_irq(dev->irq);
 
 	/* Restart the scheduler */
 	drm_sched_start(&dev->sched, 0);
-- 
2.34.1

