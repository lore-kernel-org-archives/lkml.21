Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600098;
	b=1gAjOqTK2oA3obxelIZ2A8/OAzf60Kx1KcEmPNpKLQejoZBzXP1+HWiYWC7E0eswVe2x
	 EmhZOv+1dunE/IC7qSf0o8AuYjyBHNnKKDTXjHy/dJWsXiw3Osjh/sNPdYr6tsqhb5CM0
	 RV1r3N9cplkp+OoVu6eMMC3iehRyLj9mB+GE90760ECtHUkG4KZ0eWed2nBoKaSQ6Zn0C
	 Ib57X51e3bZU3fFW3ltar5lfwz0y9N6BB+eGhl1XMd5bYvwS5hwiBYfgdZjskrawmLjZK
	 KOkGv0YBWWtPMScYf0Io8NBDvQOd/r2jxF0ljBNDuIgckqGQZendTj08w2bFCHHL8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600098;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VaXv77QsRF4ZpuVYNYa9K6D/HGfW9yY2r+MUZrI9UTM=;
	b=RGuz3dNWkHyHQeCNnjDdcXSl6sMdAoGVKOqVcjGElkTHeynR8fFa4ecp1f6FZU/3J/jt
	 YT8lJM8hhYnb1RNLpwUGDggCRz6LxLlU4+fiotdHNVRuAOjgFyXQr1s4sAEugPFaetF/k
	 LnUkOSwbmueaAd25JsWxGlbKUlkD1tqu6zZmtyaoL8IMwL/RTxC+BsVg4+wTsZiZIBNGI
	 n0mmWIqx0hKI2z7Ro/4nnKvpGo2oeTUoH3rFMOErJk52di0krmv+cxY6x9nuiLC/VBW4R
	 GHSTN95pqA+NMynSz158gaidowDRRycRAfqMIgtdaG4a8NQspdVzoMPAuVfdfjLk8Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="i/CypYPa";
	arc=none smtp.remote-ip=91.218.175.73
Received: from mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7D2606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7D2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i/CypYPa
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=71rW/jNqhXivo827ucDhN0HHVTpFKO4hcamkwfXBUwA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797600094; v=1; x=1798204894;
 b=i/CypYPaXP/ucbsulZ6oHd1/02tu3mLiWrP/J3MW88dsYk70Q6lzkEXK4+b2lVeOa8t+cYuv
 nkB2uPBvdPUewCaLBRyQduam2tKSEbD/usfU/vTqAuh/jj6rOvg0U7Uljfw6iSr2SoxcALjJU+q
 yb/xXx2PU8adZkPSo//gYBHk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 993722ec3cb04c43;
	Fri, 18 Dec 2026 13:21:34 +0000
X-Mizu-Trace-ID: 993722ec3cb04c43
X-Migadu-Flow: FLOW_OUT
From: xiongwei.song@linux.dev
To: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	boqun@kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	paulmck@kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiongwei Song <xiongwei.song@linux.dev>
Subject: [PATCH v5 0/2] Add RCU docs Chinese translation
Date: Fri, 18 Dec 2026 21:21:02 +0800
Message-ID: <20261218132107.5357-1-xiongwei.song@linux.dev>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Xiongwei Song <xiongwei.song@linux.dev>

Changes in v5:
	- Refined some translation as Dongliang pointed out.
	- Changed the head commits to the correct ones as Weijie suggested, and
	  followed the way mentioned in how-to.rst in the meantime as well.

Changes in v4:
	- Keep RCU-Tasks, RCU-tasks-trace and RCU-tasks-rude as is.
	- Keep volatile as is.
	- Remove author info for both.RCU/index.rst.and.RCU/whatisRCU.rst
	- Tiny improvement: "volatile转换" -> "volatile强制转换"
	https://lore.kernel.org/all/20261208140348.8057-1-xiongwei.song@linux.dev/

Changes in v3:
	- Some translation improvements.
	- Deleted unused label.
	- Fixed indentation warnings.
	https://lore.kernel.org/all/20261126132802.6627-1-xiongwei.song@linux.dev/

Changes in v2:
	- Fixed build warnings and errors for both RCU/index.rst and RCU/whatisRCU.rst.
	https://lore.kernel.org/all/20261118131636.5131-1-xiongwei.song@linux.dev/

v1: 
	https://lore.kernel.org/linux-doc/20261113013054.5662-1-xiongwei.song@linux.dev/

The following 2 patches are adding RCU docs Chinese translation for the first
time. 

Currently, RCU is not listed in TODOList in subsystem-apis.rst. I propose
adding it.

Thank you

Xiongwei Song (2):
  docs/zh_CN: Add RCU/index.rst translation
  docs/zh_CN: Add RCU/whatisRCU.rst Chinese translation

 .../translations/zh_CN/RCU/index.rst          |   44 +
 .../translations/zh_CN/RCU/whatisRCU.rst      | 1212 +++++++++++++++++
 .../translations/zh_CN/subsystem-apis.rst     |    1 +
 3 files changed, 1257 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/RCU/index.rst
 create mode 100644 Documentation/translations/zh_CN/RCU/whatisRCU.rst

-- 
2.52.0

