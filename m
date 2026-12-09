Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801328;
	b=dPFapey3ySNBYwxRHyF4zSXhKNlny6fuF4YYaDDNa010wMdfT1bK3aDUuZ/dEMKDbTlu
	 yGT8Az7OjVj86QmG0zYbn6zEXdf5zOycZnZMi3sFnMCvtzyvWjrJaIoqo7k5B29a05pUT
	 gxMF1FgMY96vR7QWKiwpZ3j+6kg5wycPrOGzidxzzZynTq1QDBKJVGtu/QOQc9se2x6X2
	 z2WRTZlbF9XR2fA1IcMDgAUCkp9U9e8hk1exZ7yrKRNHcm2Ijkz62b6vUB0lyfbeY8df6
	 xZ5DV1ICuUK+dYA5X3cwjgPeTyb5SzToXa1XYoZMDKI+X2p2g7qDMJy1zD4Yvch2OWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
	b=i8ZmBvges7FPfAz6VLTHw62Rpngbmrc6VlOHsm7v3ANkRYdUrD3KX5iwXI36APJQ7EuE
	 kLIRcSTGOUlt96cDyFXXR3Vc3RJGlVj1i1O8JuSHs89YQu9V6u0/lgz20WdsnftwM7doY
	 lKce2TEXJEjNi+MckH6IWNAIU4gSe7TVU7s2RsMIabhNZ72uZJn7sKLtUqwpaPQBXekkU
	 rg95ziNo4qtJOhEZcScWNwZn04OMkhw+2PW4p839XO2LV+s0j9wg6dBH6pLG3/g6Kb8eZ
	 WTAI9uKOEAOMgXxIs+U/cTnXDDaJUn0I0dvcmU/OQhm87OntBsSoNywe0+Fa7UZk5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IVkvKhi/";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F5B606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F5B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVkvKhi/
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so302107b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801328; x=1797406128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
        b=IVkvKhi/g0+TMQlA8kX0EUHNpOOWGuAvfqZFa4WIEQp5FXQcGuY3vauqEfJvwb3yB2
         qA5b1j2QKipywV3iJlirXXp7bDpMrbnEhl92Cb1uQFwhv313GvO49t5tkwnrFYMmZnck
         IlmzcISxwRT8btD6eFuPnT9+hj338ILggp/ma4Q0mgsMsMm33/6xx9UmVi1lFN4Bb9A8
         4iWwZPW8W+1Hr42I0yyvAV8GHstgWw3ITxnRnEGPxQkn0kQxir/EXuhtvuw6yr4ZAwgM
         Py6N5IDzu7CEcfFLVZwzriqpe8w1/q6pXF4mYW36+6ulXjVwqgbfhrP7fTBwdLSYaOsZ
         5/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801328; x=1797406128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
        b=JngyrDi2RwoIACS+zsqkH1Kp/Ss8Pj/zCVxqva9RouLcfDfXlzwEwxH+riNI6bRjpY
         N/1zTS+nIjVIFUMWoRsc8xo8wr/RruCamC0yxwMYbEUqRBgbzlF/XabZtBDdj0VKzRrC
         qxfZVUobpoYa6VGFuZFfqbzueahm8ehgm3cgOozHFFQ3+sgWnleQzM+CaxQ3/RYVk1+U
         xNmCfv3oNTGLG+Bjy2RM822J84MlDCX8SHeF0178Ur9MnmB/bGg4DOREKzu20fsoq1Ki
         NUDY7CV3A/XOCFeTmYk8iDAp29LwsBfnPed+dcG9FgswIVmjAgE8sQXBzZpDuD/tIRHM
         hD1w==
X-Forwarded-Encrypted: i=1; AL+hErFpYZe78m52mEifOoJIcIKQ0EfaWSDoAROR6Yn0H9Ys4AnG9TABh6OPPSahr8SHhrtfB/++kuhE5q7v2Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkhlL8RliH+KK6s+0a//pXRD1dwhexOz6ZwNiOHCvoDMX6lsiS
	MbA7OVmz2Kns+Q1Jg7RX1cFFbR+hl+zTao5Vm/ky9ViCCIGUJAjHDWQ=
X-Gm-Gg: AZFdTZdCS8sVPGIzLqidbGx9iSUjOZWwfU+WfO8fgyiOp+uePpPiyFjydySa/F7ooJI
	1i3DCgCuoRNLSdUm9ynIG2G6kKK77tehCDEzF6HtBVcPE8ovTm65YP5xsJTx1lwRyH+q5gdYdEk
	lLARtWcodsSF95Fq2AyWjaqLV0cHOP2fvVUmfIx5ppndHXDZ64gNZOsv89F5MMKgLSq0gFYenlE
	WVWjpy5GpAtW1GrEzgaSRba4kCym7nOhvHtAzrhpd7YsTOY0ZfANsCH18pun2U7VktVWp0UkGDB
	PADubVrp+6uS/ju+somtPCs29OXBKR1EcMsT7aLLaQe0LIIgDDmH8+fUvDHVr8E6O8KEpcge4zx
	T5vBiz4z3RnRf1ytwzbLqufso3EFxLyjiwWF2gLcxSKE1fkPfh4eH+bXDVeUH9lahLoO0CuyRbG
	OxqAatbyN6n7xFmiE2f9JjBzEqSfSaJHQrAPvNZ/xl+s94Nz31vZGbxBGAAuPrgriUH2mxNZkf4
	miL/KmiLik0/7x/IAlJB6cU6nS2HNMyPeimuQvX3btAWDkQhNZHm63SfMYLlm5Rhl8vGNwgq7ZD
	O9sPniYRinbOTvSlFumVu8zAZxgHFGZZXHtCBRsxTB5PZ9n6h2lFHbG+BBW/i0ae2PI1G22KZp8
	NSnvekhA5M5264g==
X-Received: by 2002:a05:6a00:2885:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e4fb2cc83emr1874534b3a.20.1796801327456;
        Tue, 08 Dec 2026 23:28:47 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm1150168b3a.1.2026.12.08.23.28.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 23:28:47 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Ralph Metzler <rjkm@metzlerbros.de>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ngene: delete I2C adapters and free IRQ on buffer config failure
Date: Wed,  9 Dec 2026 15:28:42 +0800
Message-ID: <rc-900-20261201-vc-459-d0712707e067@gmail.com>
X-Mailer: git-send-email 2.50.1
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

When ngene_buffer_config() fails in ngene_probe(), the code jumps to
fail1, where ngene_release_buffers() vfree()s the struct ngene, without
calling ngene_stop(). Both I2C adapters added by
ngene_start() stay registered with their struct device embedded in the
freed memory, the interrupt handler stays installed with the freed
struct as its cookie, and the CXD2099AR client and module reference
taken by cxd_attach() are never released. Later accesses to the
adapters, such as reading their sysfs name attribute or registering
any I2C driver, then use freed memory. The path is taken when the card
loads its firmware but does not answer the buffer configuration
command in time.

Add a fail3 label for this failure that releases the CXD2099AR client
with dvb_module_release() and then falls through to ngene_stop().
cxd_detach() cannot be used here because dvb_ca_en50221_init() has not
run yet. The client is released before ngene_stop() because
i2c_del_adapter() would otherwise unregister it first.

Fixes: dae52d009fc9 ("V4L/DVB: ngene: Initial check-in")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_DVB_NGENE=m (object only, no new warnings).
Not runtime-tested.
Trigger: the nGene card accepts its firmware but does not answer CMD_CONFIGURE_BUFFER/CMD_CONFIGURE_FREE_BUFFER within 2 s; the device controls this, and any local user can then read the stale adapters' sysfs name.
Found with static refcount analysis and LLM-assisted code review; the patch was drafted with LLM assistance.

Guangshuo Li's November 16 patch, "media: ngene: Fix potential stale
I2C adapter on initialization failure", handles a failure inside
ngene_start(). This patch handles buffer configuration failure in
ngene_probe() after ngene_start() has succeeded.
https://lore.kernel.org/r/20261116-c29ba55625-media-ngene@mail.sdu.edu.cn

 drivers/media/pci/ngene/ngene-core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/ngene/ngene-core.c b/drivers/media/pci/ngene/ngene-core.c
index db6796240bce..2bd261db5ee1 100644
--- a/drivers/media/pci/ngene/ngene-core.c
+++ b/drivers/media/pci/ngene/ngene-core.c
@@ -1691,7 +1691,7 @@ int ngene_probe(struct pci_dev *pci_dev, const struct pci_device_id *id)
 
 	stat = ngene_buffer_config(dev);
 	if (stat < 0)
-		goto fail1;
+		goto fail3;
 
 
 	dev->i2c_current_bus = -1;
@@ -1703,6 +1703,8 @@ int ngene_probe(struct pci_dev *pci_dev, const struct pci_device_id *id)
 
 	return 0;
 
+fail3:
+	dvb_module_release(dev->channel[0].i2c_client[0]);
 fail2:
 	ngene_stop(dev);
 fail1:

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
