Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174461;
	b=U3P/yfSsNbwF2N21L8U7XitmbwlmJLy1jQjQ91f4zlDi0vr2QM8RPZagxNRfjHQ1cKKu
	 Dvz/zuVZUBLJFcEIaflLLIHyz1dmzPD0oz8UJdrJlMNqKKyxnoNgd+omwBgvvJXukWoA4
	 plPzmtBi4KtRqErI2hmemV6BsbruGuHrZjYUHVng0SEebSkrzNX0urSnKgnbkUevRTKXR
	 vS7TTwDHLjJ+OBrWacmKvThMtyfTk5WMWtylQaU7L60BelCdJe6RztEnstJ6ROPbLh75B
	 4W30kcdd5uliQDDvecFjBVOIrixL+zs6yM2v5D8K1rY0yN0vAilWG/gN18O/r44/jgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsFVy2VUBkX+aL+wfWEqGoE/J7PwxQo+7yGkp1i1YvA=;
	b=exvvZBARePOeKzo+3R6PqIqtlbpTj+varnCwwyEzhZDvnsJm1J5v558QYzNO3pI0Gwvn
	 yVgiABJ3AIV2AXP32fV1rEvgbJUrwyEgz2ixqmtnwa11BIB9K7SMe8xJXAwkirbudVIx3
	 YltfJDh8phsLBcUYGdWAOw/tPX7FaSFLg/Xnu9t2NlZbXOQgjXkxNFm3+9HR9Oc+MGIyN
	 UDZV2QdAsZqWJ+9TXktlJ360REZ/6FCFdhdvu1FrJNK+lcYW5jcArFniYXrDJQNl4TMXk
	 QRzHPO0IgZv9OZklkNE6WQmoo3CnisIToeLQF7XkGsAMMjRWvRh+35TWFSnxLHFpt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wxx+eB/Q";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4117606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4117606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wxx+eB/Q
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso8036435e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174459; x=1797779259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsFVy2VUBkX+aL+wfWEqGoE/J7PwxQo+7yGkp1i1YvA=;
        b=Wxx+eB/QxLBwldukRoiwiNLLLqjU6dx1Z7XwVZybe0Xf21P7RTo3NceF4fUqwvGXZv
         vHJGAAHd3ropbAPn2DxRYbpcds67Od67vew3hUkLO1q67oe4CdmhypWUrOk2gigpJosZ
         UrLwGes2JgN7IB1QrqyFeCl7H8F+YWlX3YtC4rtBPe4oqcpNwd+gM22UFSgSA/s/+Boi
         yQR6Tm9EHp42BUnncXVdsVDdp9nPn+G4Hou3sEkxmPKme+OObxgbyJAvCsebRsDCGfce
         qlKXk2qcfxI4zpX4H+LayVj/1Gc/Hglmb9Sty5JIbTWsxstKx4HbhET+GgU4m1mca/U2
         W3Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174459; x=1797779259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsFVy2VUBkX+aL+wfWEqGoE/J7PwxQo+7yGkp1i1YvA=;
        b=RNc+8m1gg3MHyUrq1hxmJzT9PLMiOtvpUmXfzJnLesGl4KHEShC6+LphMY8HMF8nTb
         HgFcrRINPaSnbxAjjfVj/baanZv+S2YVBVbCSr90GEakmf/nN8Dm89DJoMiabzFG314s
         k+JxiUdCGyr8R4bonvU+dFUlV2nVYjH5PaeZCLtSwlYCjftCaKwihzlhSzmI3aRcOuQn
         VUuA/oDzEfsC2X31+2NffGCt5Tqa6jwfHc6ro87TDebEyY9rlB7cT1CyPo5n8wUYCpDn
         7FEyDnb6xsZi2l8n8mzZZl+h83bwVF/POjElAewNMkgRObXCKz4J1PdzK/4MWpExTQJO
         u2GA==
X-Forwarded-Encrypted: i=1; AL+hErF5ztwB952e4ASl2BWMW4NDC9a5yj/iTJtsPxqmxvr7/TQ7us0J3yTH2SFszErzh1LERhimBqjIr8lL5qM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/73YP0RKY7+qf6cJUQrmkRu4++hd0Rz5w0Og8efOW/gOireoKA
	euODfsBSITbkOUdNazN8c0GemWU8+oTS5Utwsjg/k3e0auJ8qUOf82QW
X-Gm-Gg: AZFdTZcT8DQYn18dQa0eJIRHC0u0W5qU62GtBAxvLaYarjp+j919nvbcJgMImpy5N1r
	053T0eH99YXlfL2iiWJdpqRiKmVVmtC2JWDhDlJvECXVxqDFJK41fwld/R7BLjgL7mi7eC8l9rT
	jL8LecjINV4EVfAmptC4Mg7rQ9c54nih9k2xGiCM2pNo/B2h/XPcZF3XjIJf8oToXBe4d975QWh
	E5UeXLZVfOLN0F1oHkPbO3uPpTKTlqcX0t4SlHBiYDkOLCUdqjU/ADjPixTzfn2II1Xm3J4vs1/
	T85SBq9CQ/pHME+Wdm0Li2hwmHUxAnhoFBYjBsNy0gQPHec5yghEKEQ71zM22MfxAtD8IPy1yQe
	Rx5i9W9IHoAQq4II3fGnQPwvRPibPn5zjKtJM3+5UJrGumzYOgI/727EOpft98HXg14yBO5eoQ7
	yrAJFyOTX0EAweorM5lGXKlImBwxn5UyNaaD6xAPishK2xt7llwdtxndOhcnXwMdlrW+oCZBN+3
	s3xIbE/A+BAh10UcuSMzVk+AONG1nvvLWvTobPJGHykIc0XiHRL/WpnE8JF9GBTuOed2HtgN+pN
	kBo2NkEjTGgQ6ldQCnnrc7T0zjRCdfRUTbylMY7n/NG/3g==
X-Received: by 2002:a05:600c:3e0f:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bc34d620dcmr76933465e9.16.1797174459442;
        Sun, 13 Dec 2026 07:07:39 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm176242915e9.15.2026.12.13.07.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:39 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ptp: Create debugfs root before registering posix clock
Date: Sun, 13 Dec 2026 18:07:36 +0300
Message-ID: <20261213150736.1791-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

ptp_clock_register() creates ptp->debugfs_root only after
posix_clock_register() returns. Because posix_clock_register() exposes
the character device via cdev_device_add() before returning, userspace
can open /dev/ptpN before ptp->debugfs_root is initialized.

When that race happens, ptp_open() reads a NULL (or concurrently written)
ptp->debugfs_root and creates the per-reader debugfs directory directly
at the top level of debugfs instead of under /sys/kernel/debug/ptpN/.

Create ptp->debugfs_root before calling posix_clock_register(). If
posix_clock_register() fails, put_device(&ptp->dev) already invokes
ptp_clock_release(), which removes ptp->debugfs_root.

Fixes: 403376ddb422 ("ptp: add debugfs interface to see applied channel masks")
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, and CONFIG_PTP_1588_CLOCK_KVM=y:
verified per-reader debugfs entries appear under /sys/kernel/debug/ptpN/,
zero top-level debugfs leaks occur on open/unregister, and failslab error
injection on virtual clock registration leaves no leaked debugfs dirs.
Also verified clean apply on net/main (035e85510185).

 drivers/ptp/ptp_clock.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 67f53ab4d..d928654fe 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -448,6 +448,10 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 	dev_set_drvdata(&ptp->dev, ptp);
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
 
+	/* Debugfs initialization */
+	snprintf(debugfsname, sizeof(debugfsname), "ptp%d", ptp->index);
+	ptp->debugfs_root = debugfs_create_dir(debugfsname, NULL);
+
 	/* Create a posix clock and link it to the device. */
 	err = posix_clock_register(&ptp->clock, &ptp->dev);
 	if (err) {
@@ -463,9 +467,6 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 		return ERR_PTR(err);
 	}
 
-	/* Debugfs initialization */
-	snprintf(debugfsname, sizeof(debugfsname), "ptp%d", ptp->index);
-	ptp->debugfs_root = debugfs_create_dir(debugfsname, NULL);
 	if (info->n_per_lp > 0 && info->perout_loopback) {
 		debugfs_create_file("n_perout_loopback", 0400, ptp->debugfs_root,
 				    ptp, &ptp_n_perout_loopback_fops);
-- 
2.53.0.windows.1

