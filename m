Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605350;
	b=G26Ayirdj33fEDT+rTyhJwtbNvlzvrXW2jH7+5NKN2AnlzZYNzv/3B9sn7sEIM6Y4s6t
	 g1T27fn2bfTIwJOM/+IgnJIkHjXtobmBRVZsUuiOJu3tl3kGxwLeLP+Ij7nOyGDlE0lfX
	 ZxWtRUqQRSVeBDqglXYiy4iZmSDInFQtGfDRlWYatkJgphtFBfrKu+0fAeDOsZ8E1lN1T
	 wZ3Lc1zs61ACKmfvxu9cGBytpgqBWCo9JzXbyQ9aEYPaTEPDKIgi8+tC1Tan7NZT5rZCT
	 eMVewILbuT9sEe+8vkFCg04P8pVG+E6Hy7pSQmCY/0ZER2gqwYPcGzHcdiDdGdZbC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
	b=y8SAKI9wMH4VLCVqdn2b4YY+i3t0vf644nd9xqpbFsKlJ4W4iIYYWo+OrMcCTPm56RtX
	 GeU3c/HYvAsFI7RFy5+z8U2ns7MIbhyPbBgheIW35wGLRJiyQ7t0VBl3+KUJk5g6RKwZ1
	 ofvuBCsc0vzjhJHaiLJKQLTeY+KJAhzg72keC8eW5rJR2oULTN2xsnv5UqjZAAZxXYhp9
	 MvS5JSgkShCaB0nzgtGD6omlwLpK0tTf+hs9JmUHItx/aJJegIoo6qJWHJtngogXtkCm4
	 wBKhCyraCypVg2EJyvxiDhoQJ+YyvtNj5RciqJw9zEOFiaUyz3sNzHNdgB9ADEIrSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThRq44PG;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9376606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9376606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThRq44PG
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so310142a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605349; x=1798210149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
        b=ThRq44PGE1zA4E+LsYfUAYCQMtpfv2CG0i4rVcKTVmreFJX4k1RDnsWLRtq/dYlMfY
         VUy37lCL4X/ckhypbAFvb0b8iNulmqLHcpDQukVajAjEs8tPBQzybSfYDFsCV+wKzNct
         f+sg2ySeK892sclmMasbthf7fk2uJxqpa8kfssbpIsFjH9bXIMXN9w+mArPcl0XTnE7g
         /6vZD+WdRerkjWDA11eD6/cKK0+EuDsMbU1j/I4erUBvqTTcS0LF53oHlXKkxdiTvtMc
         C2cYPVliROn4Nazz3OTjq5mvZ3H/djMTrlxcvF0Me4LszIfmlU5owWCBZplhdwepOHBK
         1xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605349; x=1798210149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
        b=KFZrauIjVjsykgtJKevv+wJxy+koVn6XXZJPDNlGpw3/VsUolX1ZML8PQnlfk4neZ/
         oDsCNhdHLTbAi2PSUgAbms0QYvA4YWJjNnrcVMPi2cSl6J0CUii90Yd5Xl6eHNrebrDN
         unAWGCCn9Mb0vyIO3xTCuCHgZvy7cPespBdE//NNqCLI8AkMyhQQgT4iSbd3W/3bmbMN
         CfkDLQC8pMdVTaFVGOO4mgWayf08eyWoOSxnEa3eM4HmfFUmntNTXt2D5kEGYXA5b96Y
         DPGbHgX4kCDkSRq0AUQ4tzGajpIMeuTtGiS0mCLE4uZrL0vB2nMxL2Q7NUypICN+Tit5
         Nk/A==
X-Forwarded-Encrypted: i=1; AL+hErGobztn2j+ktW7kejQ2OYcqjVeIlojvBzNt85NYQ14UQTlJiIujDfgTzJqioDR9n9rMKeRGY1B+/ixSKTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJPeo2fu3G8klEx/fWrJkue9dTHUgsiqVaNf2uE/tc36gAg3na
	ePqq7tDCrGFqvDYtfEO35r31Tq++4SzyUrgx4jhqa22WDnfphZDAcEev
X-Gm-Gg: AZFdTZf/k+avTBfOfvnM+yAmL4/EMg2mqqTJq7SVttdipeYArt+AN8DAo/DXKmykNqE
	Ke6ykyAtkaLPi82Lkc9/X8AHMQvBH0p1Uz8L2o/Rop84enGVlWF3SRedqj1lCVLsmfQAJ3crlOO
	NfP32rXqKzdlhtcXrFd0fYPdX5eGq5zQ6TM505ukQSAGRcczHFZ2lrYDhzIwfx8nU3xzkUgakaQ
	ZhPtYs+FRFlrj1ZTwl2so3xzlzXSY5MLCpwB2DhEUNYPmjyGcOyEYQ0FWWmOyg+XMXoXOExbXyz
	6qXV/F4PRpkfBBZeQoH/S3ngqwg/pdyMl6V0m68pbBHqzIbyBiKbh2LLgWsMTBLNTwGGcZib3S0
	X4n2TI6Zh7fQOeGr0kH/QfU66Evl9hE5k7V2oZhKMUUAcH7wtzrS9q981COSu4osjI6wb2pPeXN
	mxoPet6tN52n1c6je5/w2Ach4E07/H1uYb+TNU4FuEi15YltOBUJJVr/N9D7oBCNiyAQgbCSXw7
	3rB9Kv+qpBudY5cOe39GYDl946ixZrG+cvFK58S8Ty7JW7+LZyk5w5ia6+gHbE6Sp+kjOEDolAz
	pGn3MXvNZEp2R/GpCYv5kZgb9IyUtWuIdWc+9czh66PlPR51qbm9GaIZsfI=
X-Received: by 2002:a17:90b:2dd0:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b97029eb81mr4840307a91.52.1797605349045;
        Fri, 18 Dec 2026 06:49:09 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3f8da9e90sm4364139a12.22.2026.12.18.06.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:49:08 -0800 (PST)
From: l1za0.sec@gmail.com
To: don.brace@microchip.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: scott.benesh@microchip.com,
	mike.mcgowan@microchip.com,
	Kumar.Meiyappan@microchip.com,
	storagedev@microchip.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: smartpqi: preserve LUN count across rescans
Date: Fri, 18 Dec 2026 22:47:54 +0800
Message-Id: <20261218144754.3482528-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The LUN count in a pqi_scsi_dev is used as a countdown by the SCSI
device destroy callback. The device is removed from the list and freed
only after the last LUN has been destroyed.

A rescan of an existing device overwrites that countdown with the LUN
count reported by the controller. For example, if one LUN of a two-LUN
device is deleted, a rescan restores the count to two. Deleting the
remaining LUN then leaves the count at one, leaking the device and
leaving it on the device list with a potentially stale sdev pointer.

Keep the existing countdown when updating an already known device. The
count is initialized from the controller when a new device is discovered.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: cc9befcbbb5e ("scsi: smartpqi: Correct device removal for multi-actuator devices")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/scsi/smartpqi/smartpqi_init.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d93..31adedd 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctrl_info *ctrl_info,
 	existing_device->sas_address = new_device->sas_address;
 	existing_device->queue_depth = new_device->queue_depth;
 	existing_device->device_offline = false;
-	existing_device->lun_count = new_device->lun_count;
 
 	if (pqi_is_logical_device(existing_device)) {
 		existing_device->is_external_raid_device = new_device->is_external_raid_device;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
