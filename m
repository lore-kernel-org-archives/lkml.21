Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287459;
	b=pFdguoTv3fld2ae8TyEoSo9an/aiwkyc3EEkr5GLirfpnMzIpW3t+w1y6FxNedv9HpyO
	 4pXtTD5HFuLKtHNfj7iDR2gR423Uyjq0dQiKlh48Ug19s1wMbL7CdXH1yc4L+a1Cv78T1
	 5ECOEh8FAwOnU8T/5AUjQz1RaZ96oyC8cxwp8eP/2g7xvU3BnKGBZMy09a2RJ1OO5nSqD
	 /j81LoKxl9IbXiFJXVO4r3m3MQrEQj3PMWaSwsWbC1YVq0QrkOcqwzpFvdlcOojyMyJwP
	 RkdJl447aGz/ob+Ni5y723mgaKFHFermn1ZrfXL3ymmpweUBlqthsMLv4L9y91k96PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
	b=TSswS+uT26O0+m68AF17PCpUHnFeoMvtuLBNTeGIZyK+e6lPdj5nCFQ7QQf9lBcbnPDv
	 10gvHAtqVrnSCqhvTIx6rfORuMi5cToY173kkHyEisoKaY+Try3HTQzqvtbL0LCwlC5A8
	 l+WqeFYa1zyjNfLhdJIzAuVfgWM1C1y+vCcPMCl38eqGGKmpwszWyPNRpZsAxLrlMGZKc
	 zul7386BSfMAi6uEY/TAONCcC43IS5KqpxHpiCtmSwuxttowPGBLGb6OBbW7Rf+RDk68H
	 0fsNDAi6TubJOyEehuTQ1Ti2EW3dg7BfTSfKl+0ri2zXLw35j6rCK22GKLVrVUmxxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEA0606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71dfa6a0734so12531eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287458; x=1797892258; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=iUby11nTGeC9LKhvs1cB6+KIpujwNkQrM52ykpYb1vexyXn0MKH1c4ZOASkuaKcopP
         4/b9keHjQSIs3E/iWKJTsqdwjC/lYRyTn1hBSm2z/mi7p9TllK1aOkeJtqnUUBqlBGMd
         f/Y5s1cc2mb/5fe/iHkG6Xxa1xR7TWvnjjdKtldU3f2V23Kz+Vo/GQGpxVZIC32xfVR4
         dfMaHXVXSrDwrK2AfPapLLOpgnxS/296ICVhX3XvpP6TKU7q2Ke8WgYcsXfyrDzfWStd
         CdrZOWi2HZRiMjmWkV57NTp4YfZuaOzPcGY0YBMgZMR/SuqAeJVnNyav4A2rp6Kw91GA
         N6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287458; x=1797892258;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=zkOgkODwknEnL0wRzgKCNe1GpwQwdyCOcaJ3O7/wQluW4HcotgZp9Fr62QUW3/6vhX
         57YPdbNxoaLapTBbta2EA+RuIndnQljnBI/3j4b7rFvb3hQvWm5oYuzRpKHyMvRAK0qr
         Nb2pZFV01lgZTxBF429wpn0hBX1OWPtWtv6yNZVRJkOTN5g6kVEwp7iz5dwRS90hMgIN
         WDyBb88t43OzLofKfhIwbZa1JEOw/QoqeJuDZKtfXJRY/6fN4XvCYX97hXqMuSl8CTSs
         MPGweJAYweFyzJTKc7SrVVuoDnuxt6XeHz0up5n/O0xI9+UKXOo3o1Cq/vu1PlbXFA0M
         qE+Q==
X-Forwarded-Encrypted: i=1; AL+hErEX0aFkb/52fDx8fxjmQpkvJKvYM1BzzzWoc14tVugTS2iWU2/DOUcOWsujgJFafmMHVU6YUzJ2ff3UHsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5D8XFE8kFGmYd1EjKEVhxB/3xq0KkNlo849iNWrMrAhNoZUFm
	cBJwu6XQxU5cEXcOBu+ErGYw4cZruBDL7knpIAGJ9x6osO808f5S/n+23+SS3l/HhNC8bLSJHM/
	L3A==
X-Received: from oobcw3.prod.google.com ([2002:a05:6820:1d83:b0:71c:3bb2:2680])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d3:20b0:71b:16dd:fc29
 with SMTP id 006d021491bc7-71dfa1d002amr84093eaf.68.1797287457688; Mon, 14
 Dec 2026 14:30:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:53 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222953.2480329-1-elkin@google.com>
Subject: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon lookup
From: Elkin Cruz <elkin@google.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, Rob Herring <robh@kernel.org>, 
	linux-omap@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
optional property is absent (-ENODEV), and returns an ERR_PTR on other
lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
j721e_enable_acspcie_refclk() and regmap_update_bits().

Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
error pointer to regmap operations.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..961674ba3231 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

