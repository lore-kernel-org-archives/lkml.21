Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124166;
	b=DoV+O/62r/ktlroiYTq0i4ZvltVuQqJp5eXJGp3qYBizjqD9hPDgjZH0/VzCMLV6T2Q7
	 T70jum9Nl2gGIOU+MaFt5VCXhdQOjFiCVfvtXRco6KBWQyHnQOA0gu+GEo8rm8x8tPYAU
	 o7rQdrVwQVuB2QMUw8Upb8wtSqcKfleAGdvjO7A3h82GT6qGJAM7fE4OmfhDTNew6Hacu
	 evb0MAQwIFfz/vGCNd8kefNPAF6CrEDkS8xokHYatlKQ84+7JTCtmmm4Rch6nKZxBtnMM
	 iIuqXm5k4uUF0YLw6UtwuhsaYOM1OQp0HRlXCkahfUwPiDQplnUrWutlxKz7B0G3QYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
	b=iYx1wRsERowlArU53qlQAxpcwOsTZ7LSYjo0go1B6verxs0jQOXwgwh/TTi3cklqwqN2
	 iZJ3eCdxQjM78WPrMVXh/PAZlqMQYg75uft7y4ouu8YzlQ5C36NxxGN1x3AEZwv4A9GEI
	 j3P+wwyooSU1e+3/bfDMaKjUiatNhFFiEvltk0ylwtmXJy++FpVc/Ytdr5RZhQ7KcBfrQ
	 h01MRW+Yurz2PqfCQEOGcl1VqRbgObBpxpma8RSAT93tt3mSD9dHq1ODX5fwQgwOL2vKj
	 JMj5bMlubYswJ6//CkjaXL4yWxtQsGIq9JaiSGpiebiETRiCogphxJkYFhDlSzx3iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlppJQBF;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A9A606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A9A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlppJQBF
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so98661885e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124164; x=1796728964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=hlppJQBFKVIwJ3mhTClT/Wt2Z7Wzy5/VDxha5Nc6+GF0R2donXuaCfuupjrtCN/znp
         QIIHKV91iFzHkp8D+YqW7djvr3xzPwNJPSUy4MQ3cgx357EwzdBqG3KmxWQyDvjdO8Nm
         cEykSARAjJwAJlWX7eawxJEae23dUJ1dfxFNauQzMj1zajxY2U4k8q4rSGQ+dm5Kkr/K
         lA7Cq+a8D9lhY7Xzimts0QK+f0KkeERSV7lSuBUK43sRgD1YR6V88AEw4rvEhTlyj2D0
         2d6twlTOGq27wsONRR9aTP1enduOpKV6OwCPSbjGeKFMY4AzKFr26RI1Ft6O6xaWUXQQ
         ZMUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124164; x=1796728964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=dBqODigPdKyPtSz8bTkGuGPMlozrT5sWmZX4+B0AEAfr30aX3afC2rTBrbCEKQVWi7
         BXyoPzPgfh43jK7pw760JXAOkwVDuZEaqLTxQtWp2l1leRLB8jXKn+FXEEhdR+9bkPTD
         z3txVFtQTBlCVsKxT35yi1pomcIoFWX8xHGIpEofQElnS84vdlfpD32DOHVCMsYPtZnR
         OBrauBTJR961Py5QwlgJcSGnH4Fpw0o65ikJlzeHTDTcyJufe0F4LiLVRwgAYBfq/pjk
         1NNESQLSiWnbx78UG9LdFvruzDwYjFrB6HpP14zX58Tn4MG55fEXHW72pHD+9goXAJlZ
         G++w==
X-Forwarded-Encrypted: i=1; AL+hErG3+CsDOmdyckaCHl1qOYvkVAyAr0IkITI71CBsXF9o5uwF3jCKywfSPnnrF4wvU8WN4mU74Mp9w10UAC8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YgfrNs/N2emTPOcslD+T3ymZT1TvrchG32+7FDBB7uSDiv0ki
	OOkkPAIiPRC67o2JFfl89L2cddHHuljTok5MqrJunEdUcMszaFbUpX7c
X-Gm-Gg: AZFdTZfE32VT+jjoJAAXZUDljuwq/5XNUshTx/teYJQlj5Mf8LIvnaMSzFH7i3Xqqvz
	0jMOhy1ZNN0eOCDR5mI7BFjyW99i24rxRQx+8v55r6A67AANBTeP+CAmfjKVFPjrD+u29YCRa1h
	sVj0PHRYtHU3PW3GsuhAKxISdENujB861RtIDKkp8TLW06QBjKNqcCQMD3A2INbn/2T5u3J+nTy
	JUlUoXV9J09xB3zPQhPyULth/LaVbovmPsotmeOV3eZdbhbgXF8inN6SpvKMkjN61t6ZpINH9Uv
	USiUrWHEtUaMc9Z7sWAJIveArnYlrilhC1DVIOLvGov95wEqzi3f6/PWuJZREDHh2idyLDbhVAI
	21NvqhLk1Kj1EBp177J9KVzFszqVlJ4VyAGiGs2YOPdGyA7GoPUaqHMiJhA7lcHDpRtJf0mLq4h
	FN5RUTe96VreXU0q/6VDYNzc3foD/PNKZBqmhTxqZM7ErEE3vrgBm0/sFfAhj2AagAq1QxbxhFU
	rTICzT5Mc6t3PzD25+2Prv8S/n/zpRscN1cBVeUQZFQ5nuR/4W/IOeWoGqSA1SQ1LOt/Mm8/cjW
	O0jy0ZkJbBaBGuw/GqDZMkVJmKtlRk9R4I7iourrCMdP3rsn
X-Received: by 2002:a05:600d:82d0:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bb88818955mr909723635e9.23.1796124164214;
        Tue, 01 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:42 -0800 (PST)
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
Subject: [PATCH v2 2/2] PCI: j721e: Put the syscon nodes after parsing their arguments
Date: Tue,  1 Dec 2026 11:34:24 +0000
Message-ID: <20261201113427.342670-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201113427.342670-1-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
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

The of_parse_phandle_with_fixed_args() function returns the node in
args.np with a reference. The j721e_pcie_ctrl_init() and
j721e_enable_acspcie_refclk() functions use only the argument and
never put the node. The j721e_pcie_ctrl_init() function runs on each
attempt to probe and on each resume, so every system resume leaks
one or two node references. Put the nodes after reading the
arguments.

Fixes: 7aa256234c4c ("PCI: j721e: Get offset within "syscon" from "ti,syscon-pcie-ctrl" phandle arg")
Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 drivers/pci/controller/cadence/pci-j721e.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index fdae51e368e0..a82e208cb6bc 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -256,6 +256,7 @@ static int j721e_enable_acspcie_refclk(struct j721e_pcie *pcie,
 
 	/* Clear PAD IO disable bits to enable refclk output */
 	val = ~(args.args[0]);
+	of_node_put(args.np);
 	ret = regmap_update_bits(syscon, 0, mask, val);
 	if (ret) {
 		dev_err(dev, "failed to enable ACSPCIE refclk: %d\n", ret);
@@ -283,8 +284,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	/* Do not error out to maintain old DT compatibility */
 	ret = of_parse_phandle_with_fixed_args(node, "ti,syscon-pcie-ctrl", 1,
 					       0, &args);
-	if (!ret)
+	if (!ret) {
 		offset = args.args[0];
+		of_node_put(args.np);
+	}
 
 	/*
 	 * The PCIe Controller's registers have different "reset-values"
