Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957292;
	b=cCI1h2y1BMOMz6t1bm5RVsSQb4W5yEQ+/Xw/aBPAJuRN4JLgh2vdyZdjnN3s5D8Hk/lu
	 KDiiOVFHH88nL1k3td599DVzY3CHBhrP8eLrGVy5DnDQAkU5GCDfGsKfYox3wjLy/B+Vk
	 Nygz3HG5B5xKr56YZfzlpHT3k6EBCh7ARj6s6iDhS9TbBA6qEDVPzC4povuLhNEuWgJKA
	 pxCQbRsPkxrLy1o+0hG1QKxl1OT0THYLL2VHOscIat7oY3lTnGRxSQoIgJilInxEO/tpp
	 YXex1pdS1xpigUmPP08TNixMxLRn8MFWoEDRKnoClQl72gjB9kcx33RcxgWJS38NZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=+sWeoM7NR/TomWyvi23ZM+4WtMH5YkvhcmJYJarYoJc=;
	b=fRVAWxQjHWulZB2GNlXn8/qOVaL/Gm7WkiYmreXaewjD8WOGajkCmTciqUsOhMRSlqRo
	 AZX4iF+4SwYcmLdUboaGjuVVrwdTuceM5QsKfMikxETA9n/owFjUon5sB4lDEwsTsde4N
	 Gk5ynlZEhYd6N42hlSnbq0KQLIM6iKYqsY8t/XmoCcBFRuawCi8/9zfe4dhM9LIBe5O60
	 ysSHdAbJPpr5KjGbs31FL1NRFF9HSOuBVM53Zuo1ahtPilYYNaUbfu+8xXHVewnB4LXcS
	 iTA9ZDXGSHlTLGaJsLQcMxiWekeDzd+wsWamB+PbAa22Kab4Ar7ga9SiyaxwrMLpr9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0zfPXiKt;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3F9606A31A;
	Fri, 11 Dec 2026 02:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0zfPXiKt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957291; x=1828493291;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=SS+aPS/IeyQy7z7ODMgKTOt0Lb1W5Sy8knuX00T9hcc=;
  b=0zfPXiKtlL4imxq9sbOHRivvg7ZtPPVdUSGpDZKbTVkP55Uacsw1B6Ly
   CYhoqHkMWkNAofSuHNqYAGxdo0ZiwKX8MpBjHiA5/qcV+2Dt9Z4mYpH4t
   +y09+21Hkyk74CgkzVK0LORcwC7fGAZvU3l0SpRVRGytsKINEKwYHwSZu
   Q+oK2WRjDUp3Olv1QfFirPQlq0NdwTccdV8LUKedkdcfhD1+ehZFkkou7
   oos+y5AVtwe1LTY3BgzuygbjJn1ZW+HJG4YR8NHS7CHZsbQe88CF+AvaY
   8Sm9F2ASFb2uNaZabrzl5kHHub2ikXBxlr37VETR9LtUp9rLRFd0Smq9+
   Q==;
X-CSE-ConnectionGUID: QW9UwZ79SaaqUE1JC7ClCw==
X-CSE-MsgGUID: EgYwPfhYSBmrF5ZWRmqroQ==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="234779330"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:48:04 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:48:04 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:04 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Dipinder Chhabra
	<dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Tristram Ha <tristram.ha@microchip.com>
Subject: [PATCH net-next 00/11] net: dsa: microchip: add KSZ9897 IBA transport
Date: Thu, 10 Dec 2026 18:49:17 -0800
Message-ID: <20261211024928.12686-1-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain

From: Tristram Ha <tristram.ha@microchip.com>

These patches were implemented by Dipinder Chhabra and provided to me for
further testings.  I did some modifications to minimize error messages
coming from register access due to the USB controller being disconnected.
I also updated the IBA driver to work in other switches like KSZ9477 and
KSZ9563 as they can be used to test the driver.

This series adds a DSA register transport for accessing a KSZ9897 through
the switch's Ethernet in-band access (IBA) protocol. The standard DSA
CPU-port ethernet phandle identifies the fixed conduit, so the switch does
not require a separate SPI, I2C, or MDIO management connection.

The first patches add the binding and provide the small KSZ hooks
required by an Ethernet register transport. The IBA driver validates the
selected hardware ingress port and complete response frames, serializes
transactions, and recovers from warm-boot tail-tag state.

KUnit coverage exercises framing, register encoding, retry policy,
tail-tag transitions, hardware control validation, and per-instance
isolation.

Testing completed on net-next base 6ebcf5074cff:

- x86_64 bzImage and modules build with CONFIG_OBJTOOL=y
- x86_64/QEMU KUnit: 7/7 KSZ IBA tests passed
- scoped dt_binding_check for microchip,ksz-iba.yaml
- Dell Latitude E6410 boot/probe with KSZ9897 revision 0 on CPU port 6
- untagged DSA data path: 20 captured IPv4 frames and 10/10 ICMP
- consumer remove/reprobe and USB supplier unbind/rebind recovery
- 100/100 ICMP soak, clean fatal-kernel scan, and kernel taint 0

Tristram Ha (11):
  dt-bindings: net: dsa: add Microchip KSZ IBA transport
  net: dsa: microchip: support Ethernet register transport
  net: dsa: microchip: prepare common code to work with IBA transport
  net: dsa: microchip: add KSZ9897 IBA transport
  net: dsa: microchip: update IBA driver to handle enabling tail tagging
  net: dsa: microchip: update IBA driver to handle enabling PTP
  net: dsa: microchip: update IBA driver to support KSZ9893 switch
  net: dsa: microchip: update IBA driver to handle the very first
    request
  net: dsa: microchip: update IBA driver to handle the initial delay
  net: dsa: microchip: update IBA driver to handle turning off conduit
  net: dsa: microchip: add KUnit tests for KSZ IBA

 .../bindings/net/dsa/microchip,ksz-iba.yaml   |  100 ++
 MAINTAINERS                                   |    1 +
 drivers/net/dsa/microchip/Kconfig             |   26 +
 drivers/net/dsa/microchip/Makefile            |    2 +
 drivers/net/dsa/microchip/ksz9477.c           |   52 +-
 drivers/net/dsa/microchip/ksz_common.c        |   43 +-
 drivers/net/dsa/microchip/ksz_common.h        |   16 +-
 drivers/net/dsa/microchip/ksz_iba.c           | 1171 +++++++++++++++++
 drivers/net/dsa/microchip/ksz_iba.h           |   35 +
 drivers/net/dsa/microchip/ksz_iba_test.c      |  265 ++++
 include/linux/dsa/ksz_common.h                |    2 +
 net/dsa/tag_ksz.c                             |    7 +
 12 files changed, 1712 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/dsa/microchip,ksz-iba.yaml
 create mode 100644 drivers/net/dsa/microchip/ksz_iba.c
 create mode 100644 drivers/net/dsa/microchip/ksz_iba.h
 create mode 100644 drivers/net/dsa/microchip/ksz_iba_test.c

-- 
2.34.1

