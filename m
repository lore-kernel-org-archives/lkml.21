Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467817;
	b=yg3N8lHKHGk3SV2CffKokiKWXd9m0ZlM/D2Dip8z5jNSmlreedNHYU4SsM7oTrK7F0YG
	 CkN5bhyTeBWENZ9b2zOO6O1NBosl8ct5ByUEpGmvmL2mWyBFUqmABAEtk+HBpi0rdWv/R
	 kXOV4yB3MQnOV7K5oQuDRYIzh87Dfc6kexdkq6QL9YIyGuE4I9tghUftojJxlf89GvLqx
	 s7JaISgPnqOY76kqr1dj4FRBMBqFpe0v+46c0ne/W0ForQdFeBv3B3Zmo9stLGuNp+s/9
	 C9hGTxsxF6xQzbZ+gCD2wyvwZsAKOGujHpN14CgxQ4iG+MdNvSxjcSlXNgj+2bNER7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467817;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Scanned-By;
	bh=WOxMAWAfmN8erSrgc6ch9SRgdhL+SDq2kdT9AKQs5uQ=;
	b=yxnOFRDXit1W0tORIlyF525cigX+mbFuhPlL1g6DH//mT1+ZzMQsAjOySpn/VaG/s5ne
	 dt3xrmk+xutUAAzaP7glQylLeN1/9JEV3AH3ofiObSTYtIKQH/d+D8350aXLx/17ei03L
	 /gWqSNNuBa6ty5irJsdzXmNvgL6wWz0sFe4JQEySRk3AtEXot1H8TUIgUF9EwPeHdRqR6
	 KmdVgnBPKqz7TDy7SYSpCAiGZCwt7YHEHbkjF4Fr7s6w80OwOiru/kOZfC0cz3stAKUeu
	 rcOQ2Y3N0r7hsmv/FOyidZpURwe9utqgNyC1IbzYdUm527pdrSTtq8O/7pgD7SsKOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aVJdyNid;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B67606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aVJdyNid
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WOxMAWAfmN8erSrgc6ch9SRgdhL+SDq2kdT9AKQs5uQ=;
	b=aVJdyNidr3n0PFIcGIf8TGtLxosw/mZzEAolHo35UZ4NwVXeY9GuEC4UUyC8HUKZKvkCzI
	etSEFMuTXT0Riu1k77lOD7lVv4NwKfLg51r7ov4U5eh5DoS3wFHRRuMaJWaona3CJ52zAW
	LrLU1lgI4Jgkm72VxhX1lmjcbHkE4c0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-189-dTYc3CfLPdSWMkprq34gpA-1; Mon,
 28 Dec 2026 14:23:34 +0000
X-MC-Unique: dTYc3CfLPdSWMkprq34gpA-1
X-Mimecast-MFC-AGG-ID: dTYc3CfLPdSWMkprq34gpA_1798467811
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B87E3180047B;
	Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6C5921956088;
	Mon, 28 Dec 2026 14:23:23 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Subject: [PATCH 0/5] Add USB3 Port A PHY support for SpacemiT K3
Date: Mon, 28 Dec 2026 15:23:11 +0100
Message-Id: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuEvzbQyaClcxXpQjtRs7GSoYMi3
 l3oO8A7UdRNCxKdcK1W7LsiUWgIn2VYZ2XLSAR5SBdEIv/KGHlbDs5uVZ2fU+zyOGh8SYuGsLl
 Otv/H/n1dN7uro9xhAAAA
X-Change-ID: 20261223-usb3-phy-driver-7f36dbae3925
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

The SpacemiT K3 Pico-ITX board exposes SoC USB Port A as its USB-C data
port. Unlike ports B, C and D, which are served by the combo PHY driver,
Port A has a dedicated USB 3.0 PHY outside the combo matrix,
consisting of two identical copies, one per USB-C plug orientation;
the APMU orientation mux selects the active one.

This series adds the binding, the driver and the SoC nodes and
enables the port on the Pico-ITX in peripheral mode.

Validated on a K3 Pico-ITX: the board enumerates on a host as a
high-speed mass-storage gadget (0525:a4a5) with no
manual register pokes, and the phy exit/init round trip works cleanly
through dwc3 unbind/rebind. System suspend cannot be woken from on
this board yet, so suspend was not exercised directly.

Full dual-role operation and SuperSpeed require a driver for the
on-board FUSB301 CC controller, which will follow as a separate
series. On this board orientation is handled in hardware through the
controller's DIR pin, so no orientation graph is needed here.

The DT nodes are based on an earlier withdrawn patch by Chunyan
Zhang; the register sequence of the driver is based on the downstream
driver by Junzhong Pan, credited in the commit.

Link: https://lore.kernel.org/r/20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com
Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
Iker Pedrosa (5):
      dt-bindings: phy: add spacemit,k3-usb3-phy binding
      phy: spacemit: export USB3 port init helper
      phy: spacemit: add K3 USB3 Port A PHY driver
      riscv: dts: spacemit: k3: add USB3 Port A nodes
      riscv: dts: spacemit: k3-pico-itx: enable USB-C

 .../bindings/phy/spacemit,k3-usb3-phy.yaml         | 117 +++++++++
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts       |  19 ++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi       |  13 +
 arch/riscv/boot/dts/spacemit/k3.dtsi               |  38 +++
 drivers/phy/spacemit/Kconfig                       |  12 +
 drivers/phy/spacemit/Makefile                      |   1 +
 drivers/phy/spacemit/phy-k3-common.c               |   9 +-
 drivers/phy/spacemit/phy-k3-common.h               |   1 +
 drivers/phy/spacemit/phy-k3-usb3.c                 | 287 +++++++++++++++++++++
 9 files changed, 493 insertions(+), 4 deletions(-)
---
base-commit: 73c7df93ca82b2ee8c8c3b91770361d0a3ea7519
change-id: 20261223-usb3-phy-driver-7f36dbae3925

Best regards,
-- 
Iker Pedrosa <ipedrosa@redhat.com>

