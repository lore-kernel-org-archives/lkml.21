Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124170;
	b=xoJNCSEGqc9DrVFsczob3BOoCstdgk/AYRf3nRD9ETX55n0wkKp/H3/ZNqGgy0r7Q7AE
	 Dg7r8PpR6S6HHR957H3P7nNmnXTJo45KdCna/RE2FBVfhQfxfmzVfJmRyFAjWaJUVT2EG
	 cJqH416VicvcwLkeJhUo0ulH85PLzl6pdZRfBO5kskBp+de7wCXfd5c7T54XcdSlpk++y
	 +Qzp1LMspRQ9qXmm82mTf+TQqta3vsZ+rZykn0MxZycvWQHwZTmpPD2dl744uji2DeTmA
	 2PXPALILTiJ2v0n+dcgnsrCrjfHkdGoBLJyHnEmgpXSbCcb9nEk7dpdJRd6aYssrt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
	b=V1O3PXwysRvVhlmAsuVOPRheLhcVQFZ7B8lR4IyRM6rwHV/qvfanXUmnXLylL9LQhXWC
	 PWoVOGAWWimHjYMNoQYCAXUlRAFKSke+5cOXIAtRcvPslSzp1JrdqZfIVuKWqUDO2uyY8
	 U/VCzVsnZZ5izU/BReM8AZHpTRWwtI0/pnG6mLru+HzVBD+iHZlGwMeK/V+woEYCnPB1v
	 QAutzWzOvVbCgRwg5XUAvEFnBJkVJplBzZnpFccKrU0b2wRIy51sK49yOshGQYPnE7TKd
	 SIK54oKLc+6D6Wx+FCINiTxH7XWWUauHDwOiu0g7htfA/odVs3wIWUL75HCHquH21hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8U7ZgZd;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0FB606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8U7ZgZd
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso8098642b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124169; x=1796728969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=f8U7ZgZdJ5ZIogmHiT7Vsfu375oQOz8hkoDWDfgWIoTMaX+lMDSOwXUFOuTbD7vO32
         T1Nlop3zcS8Q3vxixx0k9U6VkR1yhpx90Jw8rxV2vn3k83gntVepjhUqxIjZTQKM0LHN
         GftGDnAkdhilZpcEshRVph6IirUFFXiFID/+xJBXXpmK/SCgd+jpYfvoYsQgtsZYN+C9
         qQqJyk02vyUxqbe4tLt7366Z6ZaCwfOKJSOIkewn+bMBtJnC4lEBZ6c4R2mnl8V+ob7u
         6OQgh3r+ri47sjzOIw0s8ygZsAsnc0kXD0VbqqlzCysLWhOdjvtFx0KldVdkXK+nQ6N/
         wY0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124169; x=1796728969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=AhmEdQyFzOGDYJXJt3Xi1F7mL3O+QcWVxaJfi0hoxztlebrppnsU3YknZpxXw3e4XI
         7qmXVbZc1QyM+OedQrZeEf89WnElndUf1Ngc81dfCg890ccoPk3X/US1p5m4+bLWQ/bI
         r7LQ9szc25YKpYfUSETBaTtFX8pND9KXetoEzpJKfLWWmYRUKONziDme5nczrUkq79m8
         GoX92nrvLq7/J6eCUqVfmh+383hNvpzvT3oFEopIHlL33i6FXETw0lG5hjEwVu7LJTKh
         82VlOiYHxw/Shdq/Za2mUU6RYgJzKaoMWH0JosFRuTdwwQ1usUlew4dvbVYKtk2vz14T
         silQ==
X-Forwarded-Encrypted: i=1; AL+hErGwTcGycnSvYJnn7dhEXnr9olDYDRAiIjAaMA/Z8URRLzwMXetXQ51gx7zDt+mb/0vBTWgrAxTAgC5e0b0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fhBVarKbA3x6Tpr1TxtFdlvQwhsrFtM4puSbl7HgXnoy7/wOa
	2yIQCQI7QUUOaljsRg9/66lt4ySGZ0AgatAjoh58DhXCeBc7uZI1DwM=
X-Gm-Gg: AZFdTZcRFUBJIL58/LtwEjDj1gJP1Xkf7e3WGKTRDvCfQbt3j3vWgdqrNXyPEOxJhqO
	0RVtXN71itfLVcK8maQZxiWxoxR0aUwnyHXbiC8H0IOtHR2ck8xle2pFg91xD0bHP+VZa1ErtsU
	GBGyhXcemgbsR64MK6Llp6a2GMSgm3MdMAtTr1jEo98QMQGHa/mNro3uYTc821wuOEkVMRodz8s
	pQAtZ3104wCY//AklYxJj67lx5gT/w+FLadmFXd2PnqddfHMA+jkXZD2uC0e6ViT6/VZn93vs3i
	1eK9hw5LtqPe24FhR6wL8QFN4vinYh1ImozNd9jET/EE/DPxxhCEj/eB1vuMpgTGSdrY7AQftOj
	FqiFmvC8c7oSJcNwx7urP4PRVCCJ9MphJzQZOg79BADt5h+l9mmU0NkIqOqpSl8LUrE90h/7INX
	vrvdLH3vnu0BRuY6LJCGleYq1kVQB5A5bTZBRMWUsbE01txLd0qVbzNylC0he23YFCJQXXiNfTC
	mcIb36Jy9Dz1FpjGdK8/CqSY52s06z8EHP9MjCaPp65Dn/btTc9N3GGi6lN0RV1pajIjI9XuXSz
	BSuUKrikuwNULqXR8nUHqMvS6ufQkT1rz636IRb/mHCMR38sT9QLA9MzVKgVC32epLch
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr38855169b3a.51.1796124169415;
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm19739721b3a.9.2026.12.01.03.22.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: imx: Hold a device reference for main NoC QoS
Date: Tue,  1 Dec 2026 19:22:42 +0800
Message-ID: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Tool use: Codex helped prepare the commit message and check the diff
against the interconnect tree.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {
