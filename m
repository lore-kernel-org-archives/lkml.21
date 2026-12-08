Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755753;
	b=UUKeaUu03f5PzJc5+LB9TjPMEWBsTOKvfBu+8jMK55BYQ53pCC6uCEZkYZyp/vLERuZS
	 40U9omFOXwoEMxxGLmgzF4yEh2E2ID3y0ekcTTlLhLNRySVb5bXwUrm+ujKEZmHPCRKl9
	 M3WNX9Fcy5Zpf5KxONS73vO2bLP3devhZn0yFF02eHytwm8lu1StnhGSF3xOxx0/D8r5f
	 CJh31iI4KXTC1BLVpx8d8qilPRJCkU/HxnU2JPQX3B8tGj4VfteYd9TuLjy7cKVmgcDLY
	 oIslcefu9CZBgsFf9aJb+frMbwQWKhMaWkaX50f9NhJ2w9exm6G6/uqXlqj/U3M9t1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tb39/vZV/e2mNVCvdKedq0xXyhMVU//GMpTAc7qygiY=;
	b=GFELdnfJTydvMekeV2Z8xJyPwwgVJl+i9m/KfVH8mRbb3FyDCKC9Y7vWuX44YRFBB5u0
	 isgZto1dq1KLpCtbXp2vxWwEbTveuD5wA+eNBK8fevXvQp6dWjLxN+ZKk+lzpdkVR3djF
	 fUgZ5KuYsivyTxTiIVmPR6DbOagMqvjrDRS6ifHQ1MknGPpdMsbplxMREaupEyXFkliyQ
	 fBMAzVZLK8eqD3VDWxfTkFvaf8NPjtRp0uGRCe0ms9ko84CgFX3fU4lGxHcZsrkFbxmyx
	 LF1ZXgReVqwcBupH0+NGhbGQ/50iyHrdCLXC6Xmp/L8+u5jW6P9/PtYTZ8zOX+HVh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtZoFIL5;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFC5606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtZoFIL5
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2382bf051so97999b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755752; x=1797360552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tb39/vZV/e2mNVCvdKedq0xXyhMVU//GMpTAc7qygiY=;
        b=xtZoFIL5AJY3d9DpwV5G5qX51zF/ho5Q3miemcdoZ4UonsTarF22agDgz3uiOYiRaF
         8+VJaI6N2ozvorpVgmNBz30/NR44upwaFY233ztUEY7vlSwT6aFjWm6lghL1RxhoG/rT
         KA/HSvCWKDuxIDFeXxFuMlotRCSATE2yTCghh6od0CtD32gAnBJYhQkhg552bL0VjpBC
         DSf71y0Ok+p8K0qEFFs07l1U4NAcu2asOjijhfmXOPC90t48EqXDnt2842Hn7FN3Y9vz
         YIBFenMCMrVLMMG7eg9epN4jX+ajjd6ASEJfXfp9BOe/ZV5Kap2jHfykB5DTdylWZ+tt
         ahJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755752; x=1797360552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tb39/vZV/e2mNVCvdKedq0xXyhMVU//GMpTAc7qygiY=;
        b=2krBmk2qIyZNsm7iX4HY0N9jCnDQYw5SYoNwu1wByPzgnGAeaWQ1gMrUtLPbbTS6e6
         oRZ27X/909lU0v0FumKjQZnsfvUQcUg/teiM3DY+oXlL3D0je3bWX1eFAU6qSILz6RDD
         G3QhcMhZuN/7iaBYhfSLW/zlIFKdXeTWjFUBKFFEwne3+delU8whINwLIrk9cTKokA7a
         u03MTi/9IUS5ow3YvPclvHT6oHRD1iEUzd0z8dx0kCBrugieYl/nvHqNJ+vzHAMB1q30
         jwKJ1k35fZAf27/dAXM840Q8g93ObVn0cLX2Z5D+H/Ms1bO1Sh/Ci8rbCI4O8hk8Rbde
         bdlA==
X-Forwarded-Encrypted: i=1; AL+hErEJwwBXhpz/jtX5xXRSUbUoD62Q73z/W7lexp7dDAQS2zT9q5oCIXSMwIq72cPU75SabrwnubW6z4uL/es=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYSSU2dCLt4/cfiE7ctaLN3F9yd83h2PZMEIMM40RRnnNLIWln
	iRbPdIvOjWXYIULZf+oMSY/QnoqJZw5nJaRQ2Hv9ul/+ibQtmPn9O1U=
X-Gm-Gg: AZFdTZftSjtGtvFMzFR8v+Q9cmlg41B1ZyXqnSRTf78HnJxKnCUzy+SlzaZX6nEMvS+
	4tHVnngLr7WNgo6TXH7k+ugz0Sdu8Avo7OFHolA8lzJcROWE8iu1MUlUEckJnY07AuxflWv3Cfs
	o6Zrxndohvl75vwvNN8OsVWQWnXSwZFK15qBuWjdaFgvie9oZGm0KnSnYlxmJozVA+tDQCNDT2B
	yjPeQNIX1P5HqIE2S5CMmHyXd1Ctxy2p0ADJfPtFCKe6QKVdXPulIrahwZHMmSKUq68k6EVV9Bb
	E1JS1ETyHk4dZLoA30QQAnLC34m5ZEneqFbeXQf8U6x/fpQ263tqulNKFPFuQBm1VhudhFIiEHg
	8MvjJiUkQ3Lxl2zRDzvltQ9Wou7XzjRwZYUhDaN9XOpqqUs94k+eQKgx3stIfdudS70I9hvoJPY
	8QooUuRSF/P8IA4cTOM3jBbRiB2aMGrkBK7MatVxyuvXGq/NfFlT4AC51ChSM2LvFC6RUwXXH/b
	8fTktrvY5M/0ly/s4Lxs4jrXuJztnhTBRHn+scbE4+4ms3yrfk0cD0svFZSSsn5m6k4OcOVwak2
	VHHMtPQ09zNFbq6Mq9xOAeiFBUZVe6vwVYstCDXG1AXTPBWHIje+tGofVvhtc/8pfjha
X-Received: by 2002:a17:90b:564e:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b86f6d73camr475478a91.34.1796755752148;
        Tue, 08 Dec 2026 10:49:12 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b86fc96b20sm414465a91.0.2026.12.08.10.49.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:49:11 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Aleksandr Mishin <amishin@t-argos.ru>,
	Russell King <linux@armlinux.org.uk>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] fsl/fman: Free the MAC on probe failure and removal
Date: Wed,  9 Dec 2026 02:49:07 +0800
Message-ID: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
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

mac_probe() calls init() to set up the MAC, and init() registers the
MAC interrupt handlers in the FMan interrupt table. Nothing in mac.c
frees the MAC afterwards: neither the dpaa_eth_add_device() failure
path nor mac_remove() calls memac_free(), dtsec_free() or tgec_free().
Once devres has released mac_dev and the register mapping, the
handlers are left pointing at them, and a MAC exception after that
results in a use-after-free.

Patch 1 adds a free op to struct mac_device and calls it when
dpaa_eth_add_device() fails. That path now also drops the device
references it leaked, which is all that v1 did. Patch 2 calls the free
op in mac_remove().

The free functions unregister the handlers but leave the MAC exception
mask set, as the existing init() error paths already do. This series
does not change that.

Both patches were compile-tested only: arm64, GCC 14.2.0, W=1, with
CONFIG_FSL_FMAN=y, CONFIG_FSL_DPAA=y and CONFIG_COMPILE_TEST=y. The
fman and dpaa objects build without new warnings. No FMan hardware was
available, so neither path was run. The series is based on
next-20261109; the five files it touches are the same in net/main.

Changes in v2:
- Also free the MAC on the dpaa_eth_add_device() failure path, and
  describe the stale interrupt handlers as a use-after-free rather than
  a leak (Paolo Abeni, Sashiko review of v1).
- New patch 2: free the MAC in mac_remove().
- Cc the author of 1dec67e0d9fb.

v1: https://lore.kernel.org/all/rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com/
Sashiko review of v1: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com

Yige Jiang (2):
  fsl/fman: Clean up the MAC when dpaa_eth_add_device() fails
  fsl/fman: Free the MAC in mac_remove()

 drivers/net/ethernet/freescale/fman/fman_dtsec.c | 1 +
 drivers/net/ethernet/freescale/fman/fman_memac.c | 1 +
 drivers/net/ethernet/freescale/fman/fman_tgec.c  | 1 +
 drivers/net/ethernet/freescale/fman/mac.c        | 8 ++++++--
 drivers/net/ethernet/freescale/fman/mac.h        | 1 +
 5 files changed, 10 insertions(+), 2 deletions(-)


base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
-- 
2.50.1 (Apple Git-155)

