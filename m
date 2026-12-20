Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769317;
	b=23tlEgYHswrgOkRM4415AdWvfYO+LVjopKPnOChppFyhHBVdsE0dwbyP85Y5cWMUHiV5
	 /Wa76IDt+xL2jdOloRaDLegYSPn5RAD+5uxin4Nkx8PJSHVOOczE7Gay/ELlBIyQr73sU
	 QWePOFpaaEr2gyz49bYpb0E/+GWnBNvf7X/RrEXpCkebE/RgRgh3JtR81gEXXNBE+GHZU
	 37HENUVtNkNJA5NwpmyCrHNDMPVJsLg6na7LFQ5uRr/m/fcUWz9K7AKGjyaNmaDrZR3/D
	 AiVMyKcdXGYyimZVy5NuN3AbuTHH9yRBSEaZY5w2sTIsARQmxW4XDfWGDM5LR72kbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3QENjDNBT/VIH9z8wuKpK7xJAJkasSx0HXc2ZeijSp4=;
	b=x+JI/xmS445xrlQMdzxqMKONpeCSO+fzeU8qUVF+ijkRolpniBMLp3zNDLyKmZxN3nbT
	 mpe+WXr6Qphls7JtAcsohbK/yzKNvkOArcej4/ZFpNsKfk121NLWpw8d6GraqtlqgsmN0
	 mzB0n5Qi+lk3mRkU/jtRaMskUztY2sKJBlzgs7h6uZ9z0t6Za/t07UlY4rbSt9ZLg4ZKZ
	 7cOvUmPhHc5j13Z1XywqxCtFSczCV+eGjyTXRZ50wMsFHfkfUyb3Ip3OKqPwvYXEyOgop
	 yB8/fEHadWnOqttbEZpkYU1BymkTXDCmKH8tMb3U1Z5aHQxIthaTFGRLs8r38qNvk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEqCe+uo;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A5A606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A5A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEqCe+uo
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dd7794a8faso1588708137.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769316; x=1798374116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QENjDNBT/VIH9z8wuKpK7xJAJkasSx0HXc2ZeijSp4=;
        b=uEqCe+uoDFWBAe8pIW7F0ILhueNztVM0L/E8xGJk546NXOBSujpsecyuKQAVzNSHm0
         NcqiFyuOcp8rfpzqYhM2jG0M66jJVkJ4MceY9VmKhhwOMlgvb11k4CwaE05rpTV4sd/W
         1ccysRUhaKIf7QitIGNf8rvh/ELg3notsY30PM/nH9a4ruI2FKm08VZA2lxkP8OdSL/8
         lMDfcaMKjHu4lcTcc/h2uK2AnIoAiDYmtu9wPBIy9unUv+zwKlYNKEidWXlM4EoVcvyD
         Ik3iGUd+MSDRSOY6UrwobpYtKAyTaBv/seJFEnfi6i2S7QzTRWzRCLwb0jf/bt7RjpgI
         Rteg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769316; x=1798374116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QENjDNBT/VIH9z8wuKpK7xJAJkasSx0HXc2ZeijSp4=;
        b=euy/8Yss2SpWiWUAtPoTmcYQnzI84qK2nhCf4lfDu62VamX4exRsV5sfhnF8bWVa6Z
         a1nlnOeiSACRkZocKAoQYxZzXUeT7uwuZKucK6yFJRY+tDRlKvii/VlRY6aQLFU2QkCX
         U3zPeoKBiNqxb3fbU5DsxPo5f9Yj7JBBWuDY7A0K/CxW9sRTdJtpChCZdtwSkqDFi3g7
         S/6/7uQIgUxotyk1mVDc8b6rUjlRCsHX3J3/muRbh2iutIkWrwO/hpbJfxtwT2oOilY+
         Qgpna0MqxmmbqVaFqm5LdASQ2014YAQaWJy0YEqebOoM23m0Ke1SW2OlVNXmeWm0So0r
         t1Pw==
X-Forwarded-Encrypted: i=1; AL+hErEKMzhUAcehr08kjOAEKL5xyQ+DyHqZsTVccxhf2QdkJklBMYSjJvvAVDhqpwG7VC3m1l3EWcBhuZhGXBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbLXonaTtDfbhepQHnp1etSxkgAAVcA1KRCNuFQFFDMqPQ2Zzb
	0VKn+RxJQlFqTVMgO3oP4coE+QHnHJACr8Skgf/DEHLwTl2xL/WQ5vpZ
X-Gm-Gg: AZFdTZdu/m4YFeY5hwMVIYHa+Awb0o64lYAUDzU3hwD231Ew4TYWpyfZZB8n46vm3Iy
	dzt5WFm7/HrB/vP8R9cT+pWoAeNOvpHxGkhs2b0tr0sjVcsNJ0eWBmdVGUXRCsPSKUPbFZUCG0A
	6pygGjtJJGUwg/iae4mntnBSh/H+QVpIOL3vytuHWVjVm/fVFPCUEUj+3LiVSZIVlYZcl7WQ043
	gHqLFPj6rlgaQz0sEMPP0JpNxswdzsJrKYwisTXd3RyKA+b1glsZZSI8oYcGfnfA0IFN2veO+Yn
	xm6HhGyeOcnyRocCQcWzD/EvIlPRqYkqhD4TsGWjNYCjDkXVAxv/RGKWgrHuJEXd1Rwr6mSur/w
	XPHoXlYbZ9CWhbUQUhSw10g0k8NP5DfvPfZhiDZrYXVESiZFj9wZg9cA2L7K4zMBq2O6A3nhgDk
	g6jicwVtzI9nkHrOGXfSUKCE8HCTVMvh4bvP2yXzhtIaBZP6LI2F8aFctg5TB5q3BucID2FsmeO
	JWiczkHhpM2HPSN7f5erhcAhIQm7PuP/lByiRPFTqDpcj9j7vkbbxhDe2Ux13dJOEaYNzm8BvGr
	NWXWH2OwHGdNAX8RK/vuX1HqUeEis4K1tyRw1QFxpqtV5cW1r4ek8OWYIEARIzQ70hwvgCy8qas
	DBIftTzojOYf77llE5+WmHoHoFJIW6q4GPHiQaePkPnl0d7jEdbxcPc/ehsaSUxSuewC1kGtBa0
	WUTVV13/5K0TSg/OfVOGDIH4239dbcq0WSG5x6RrWkR3A=
X-Received: by 2002:a05:6102:41a1:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7dd908d579bmr1212561137.15.1797769315840;
        Sun, 20 Dec 2026 04:21:55 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247d3asm1049355241.8.2026.12.20.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:21:55 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: chengyou@linux.alibaba.com,
	kaishen@linux.alibaba.com,
	jgg@nvidia.com,
	leonro@nvidia.com
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
Date: Sun, 20 Dec 2026 12:21:32 +0000
Message-ID: <20261220122132.4030-1-davemadmaxxx@gmail.com>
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

In erdma_probe_dev(), pci_request_selected_regions() is called before
validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
err_ib_device_release, bypassing pci_release_selected_regions() and
leaking the requested PCI memory regions.

Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().

Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

 drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
--- a/drivers/infiniband/hw/erdma/erdma_main.c
+++ b/drivers/infiniband/hw/erdma/erdma_main.c
@@ -263,11 +263,14 @@
 	dev->pdev = pdev;
 
 	bars = pci_select_bars(pdev, IORESOURCE_MEM);
+	if (bars != ERDMA_BAR_MASK) {
+		err = -EINVAL;
+		goto err_ib_device_release;
+	}
+
 	err = pci_request_selected_regions(pdev, bars, DRV_MODULE_NAME);
-	if (bars != ERDMA_BAR_MASK || err) {
-		err = err ? err : -EINVAL;
+	if (err)
 		goto err_ib_device_release;
-	}
 
 	dev->func_bar_addr = pci_resource_start(pdev, ERDMA_FUNC_BAR);
 	dev->func_bar_len = pci_resource_len(pdev, ERDMA_FUNC_BAR);
-- 
2.43.0
