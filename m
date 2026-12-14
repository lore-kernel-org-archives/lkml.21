Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240416;
	b=sM3UX/G0Fg6haH6XlZ5hyR7OntA3YYX/7XRr6y2+CyEkAQX6VJX2YWHq5AzbNCUTP4yz
	 TXbhrsmuuF+b3TBLLiCB5x2/rUXyyMXtAMCWx/dagCHGfrIKbOXf/hhyHjCE02DfhyLrX
	 8l6TzhB+cZth6UIgyV4X9KaC02vlbGkcOSBjNGCH/jjvDUslPvA7G+a1PIXNHlhblNfcs
	 otUZzwSMZNnkPuCQgp22iJ5Ff+1Me+BhUwzWnUkJkqkzl36V4p5kFi4Bp7s88RTvzOzi/
	 VJXDCmxJbuH//Or0BzEg5WJxC3w/yoPnIXfMSSxo6cuxKUMeL90fSHxyspSjf9mJDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
	b=QKgSBl9C/0AdvaBdcHu5mcQi9pnxReWm5AH5b3KhT9e95ndErHYULfJCqTC4xhI0JwG3
	 bz7vqr0hhbkc0JtNQjM9GblVaMyo0b45ZeUbzq8/jgVMlrfY94vmrrjVcINH7RhoBujlv
	 x/YhYkfDEQV8maAVh5zluHQ88xVhKgKRjZvee+odoaO+G0F5aI1FwdmOG7coD+kxl8oWz
	 5R6D2sb9bmp+iuXUhVQG93J/3h5ROFHlnVQDzyXmxs2XedFoUa9fi4cxkwSh9hLAo1EBe
	 IWxbDSfMEnfRDo2PqXPduc/oGSsmr+/u4BU8bHbdwD1FGCzpZCNcpMYk+JyKkQWm/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGrYWwe/";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744E6606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744E6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGrYWwe/
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2618548f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240414; x=1797845214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=YGrYWwe/orESguR23hYYTtpbW0cxe9+wrKL24hVymzpGeZp6minAOza2yVuKGM5EVs
         YYlkdkXARrNF7rccr/I+c4NNKhHWZLyNavhp8naiU6irmlhPjbu4QImL4b3QwAuKe3Wy
         t4OnWqeCX2lkViH8x91PsvFP5mqbgTYfZBT59zP5I4+V61OMQO7c7/TP4aBzMJPEGuYG
         GEep8Unxry1IyaT4fyKIickGNplOeuubZ7fmp+D8Q7GAOouJvlbBtJg4eek1DXDM85Vm
         pAYgxpFNm9npR6KuP32Dl5bETrOh9+gYChUX1tXkzlE8Tcnn9wEHsmkyW1xNiJ8DOp8f
         Eg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240414; x=1797845214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=hCedrMjBjhoI38wtKQo9OsyuKYXCVlySdL9KYULvqRxVETSF1W+gaL5xSkP2hYdIlD
         9M4Jq0iacDuoDbB+8AckxSXDKJ1sR9Uc7f0WZN+EsgsM5wCShxWm6WgHhkUkKcxMmtFH
         UQWXXiTTd84jNvr1nLryJuQ1cRaRhcaW0LGeoINyXjq5eO2e3coP4M/0nl34GYmA1jTT
         4WFb56Gc1WXLQJDWCo1CTv2bC8SsxJbVQuoteeoUHn47/s3W4WBUw2sGzQBl7amB9adm
         iAzcPblrfKdVvdkkb8S1eDfTAlpJEywXN1MCosHF8GpinfuLq7dFMzgaDf4ZpTCB5rIb
         YKLQ==
X-Forwarded-Encrypted: i=1; AL+hErED2a/jG7RwZQuIP3Gb9TTYs0So4ltheBPwIoQyi80kRWSgfezFApAKBqKRLntESQsZqpTIRNEc20btTus=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZUbJgtPL3sAggeoq1vQkct1X4SAJ9Bhs4A+XvY+3V1gAk+aAY
	lYIiTgVB5jxyj4rQ7Tyhjpk9jLrzj9Y/c4EdsOO0vhT/7QgzPLUbKlgO
X-Gm-Gg: AZFdTZe4AqqQJvbupKgC+pGxZEVtyr1YeEoIwLeRqoBQwkv8ZkZCj0n9S6BGZac/CSd
	yK+BPRSdd35b9NNegdJSQsuJjJmxsldAvFxCEv8qRr2eLGta6XW22rJV5N0w7lmQnhNu4OH1hoS
	lKXQy3wOkvB+MIcTXjeZPwCLVTFneeDPSQN4OsdHbuy+Cp7iJfcC2yRbiLJzNSls9sNmS6SCZ1e
	81/5+LRaf0LElKtQeOSMg8xpVkkT7eUKRONBDOcyeA+NkNcaEpLIl876uHPOp5CXgcRoA/u0zue
	zS44yi2dQVwxRiWG4dRwLvsMlz2T1b8iNc3j8/7RK5EYwuLa0iS9EmvILqdKgAKfQdlo+YoGC4J
	6ySXDMvlvtuKFA8lBn09htMOXyHknFE/N1oRCSInEZcrZyea+VtDHmxWcixqNzeUI5NRByt+qA6
	tIjNIfT7/Ep2ulJ7CA5Wl4E4FxH4ySepjG31nWlFKMyqVD+APnSmlemdPKXH6uNNMXXY8Fls33Q
	SxuHx2AFMndJNaEcmwtQeJOh8Ru+hqN3sT7OrfacotvffJXNKbcGU0z++mLLUVL41AKrvP9XLE9
	rjM6m5LcbEJsXY1y9O6mOB4u8YukkhPvzg10mN8NeTMapYuVhRARng6quqyGBAssnth/qw==
X-Received: by 2002:a05:6000:2c0c:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4e559b5b18emr9038092f8f.18.1797240413540;
        Mon, 14 Dec 2026 01:26:53 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm9770465f8f.23.2026.12.14.01.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:26:52 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Mon, 14 Dec 2026 09:38:46 +0000
Message-ID: <20261214093849.3877-1-a.s.protopopov@gmail.com>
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The j721e_pcie_ctrl_init() function checks
only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
which uses it as a regmap. This leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Propagate the error, so that
the probe is retried.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Reviewed-by: Aksh Garg <a-garg7@ti.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
v2 -> v3:
- Rebase on pci/next
- Drop the second patch: pci/next has the same fix in commit
  52aea5b45089 ("PCI: j721e: Fix OF node reference leaks in syscon
  phandle parsing")

v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/
v2: https://lore.kernel.org/linux-arm-kernel/20261201113427.342670-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 25bab8c8bc12..ea17ca321d7b 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -337,6 +337,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 
