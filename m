Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914673;
	b=Emopwxwa0Vs/uGf2FdsPIdTCv24XlTL91v9U2vvIcP1s/d3LY4fnuelKlk8B5a2dgjuT
	 Ab3LAiU1VHuoDHyA5W4rjaCWCT9OP+nr4ojknC9O28HmtZ+O+gSL09ttDwSgGiqsImvaR
	 X+L+nf5bkBuRnKQtXMg9Lmtf2iSoB5vSJ7Kv/lrd7ioD2aT+xKaKZPV8shvnlqDkREiaS
	 5yKOl/hKWIGNdOPajArwKjFJCAg2SOEH9moyy8hIickGwd4lgPGr9M+jA1CYJInstTbVR
	 FEuGZcOKoumwgBFiIR6JmC5bpsIksLuTlFHLbGaMwOI/yKpOHdb+iVTC90QGzBhufCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hu1mmsS/Xzl/iUcZuq+Mx8iUsg9/C/vrg9i5x317FXc=;
	b=CJHo/zFOqwjk/Ef9CVxR3QcfLPNYY1k05+ymduBkgR7E8NAsHj+v9u4z+UOxEtSw3Fa6
	 E0ZD2MNw2+huRzyfQ1Bnsh7NMMm8ImatNEcRn+0fpyx7Yd+1PKTwlubawqqNeYbqO46HR
	 fZF4WE9kaC/V5OHGmhgGDAjmU8aS40uHS+kIyofTnkh1siZTtw3fY3To3DFyesO9aCmwC
	 4Ajt/eQEH4Syom6FpdBe4CrNvtQTioEez323F24HRz6iBuWvB2v+sXtvaOgHF+8jnSeHo
	 OahyGFztU+0eyHRBd2teic8qesrDxf7nCwxfYwC+nLc2ih9Be/6HmSWKOlu+84olm1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl7yGBjF;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF65606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF65606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl7yGBjF
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94960131b30so177956685a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914671; x=1797519471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hu1mmsS/Xzl/iUcZuq+Mx8iUsg9/C/vrg9i5x317FXc=;
        b=rl7yGBjFBS778ostbXkr0R7E/Wo7vVEfcmvuiRmHeBw8C1tP6q2wF8xV5jgc1MpIwu
         0HffUNFCoNwqROiNoFX3GjewhNEqiy+HiTRfhKY/5MJsk9mMTjNpMpFo/+7hk4PiKfYE
         cfpjfhwUoM9TPdmSWlMnB9pVl4IIeWS8IdInhf02jvGZVyPFZipMjmSsi20UPmE/7JVG
         vkWq5HwM9S9LbgWflGyN66AZMCWTKjB1o8ImIHOhJEzoiECN0LQzW8O5gDbNZlHM7+xn
         ik2OXaEtxkaZG6DG2tICky0cV6aXFhwCNpYTYsZgoreSzI7DB8ejTXRUKeDTSmrVkphj
         L1Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914671; x=1797519471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hu1mmsS/Xzl/iUcZuq+Mx8iUsg9/C/vrg9i5x317FXc=;
        b=v8eA22PFCPfKxOEqUp5a5wNc8ydsmk8nNnBBrAXi4OP+FuZo+wxzwVi5qMbmDgiIPr
         Wwuhj2HS92My1HYd4sshh/WGyqdlHx6psoUgCiyMxRXyMZM9Kyk0hXjMmvBczqi1xkru
         k34myOIcAwutDoTK4JZp46TdU4N5xxtkAVCYV7AAXSKv70Vjixr//ZbTakcwa/m2ukFr
         Mh+2bWgQHzmupYWIG6QJFMsAD1gVFOeQgPPyH0aBNsJp5B3mzLT5jQPxj7PbJ8HhuLSl
         L2DeyYEvT9kBxSjGNj2jijw5XUFuyBWQ8q/SigmtnJzAs5uiYqr4AjXqdVUJWVFkRwkn
         GDRA==
X-Forwarded-Encrypted: i=1; AL+hErECFSABiauPBqouesrSu5KzP3YOwdYoNE3IcZY6TFRUR8cM4IQFFTede20Fbkte6oh3YqohHa7Hmx0DyB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UJ2a5KYLorK4n+3S9o30Lkn+NdxOFnj8kc2EW6HNahNDmjFvA
	EQNwVogpTA8kSQSJ16s8IcCSE8LGMg8JLcHqGOnK+9IQCcGX157PHIdl
X-Gm-Gg: AZFdTZdFa+NUMvjswHC27HQFAsY8k9GZnhD7C/bqacG2z+xJREVDOYm2TrvQHGUllgE
	U56ug2YfF0L5WAm45rUVFSGKOWbTzDPuf+XkJzpkitdE6cjm8+TCKseKC5od7lwV9OWL1Wyk0gZ
	MgYuUg56ss74NA9ab8xf4lrp1QCax+98RGaPZ1FEm+7J/fqb9hpoz9qnmwQRB2ZIUcLfPFq7v5H
	j9VmbJWATRIAiibJg9r/MwDW5FaInHL3ez+bk3VPnH2mHpjXvtNrhYnUsuVcYMjiJF/AqnSakM/
	esCFBbLr4UDdCA2jC80nDO2l2FwuSHx7L3nJ2qL8HTO81KYygV+1aATG3+nQSGMfrrUWSFcBL/v
	bS43PpavAmkr42LO9t4VUJEQWV7RAZ1vovBROW8intAVnhnjfWX3zY7JH0IXvPUYLKa1CBudP41
	aTxmg9UeOnMaFCAThRw2jrqtTEFNaVTZxr4N9Qtxo1YzK3DdlhTUr3wdBwneM9oPFVEdJzNrF8W
	a2WfKUpdNcwebsnHHuUJqL3VEla8QUd9EI5SFAffFU1ZGkva4DAHOrjVDsKLvG2dpPowpA2GfD/
	Ptsct6u+62FmH0DCrDhD63DOb8XWlwFRcekXe3vztrqgV9Mm3PJRmMous2JcYSBCbN+BlUH7JB+
	O/rYLhzpd9AUQV0a35FdkICeLRr0DUKrwSThIF0TG5X9rGRmpjGnOLkOtLIH+gQ8uvny8vV/k/o
	wKtgaz3w==
X-Received: by 2002:a05:620a:690d:b0:945:f099:8776 with SMTP id af79cd13be357-94ad3111d64mr519522585a.4.1796914671480;
        Thu, 10 Dec 2026 06:57:51 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3189686sm43151876d6.37.2026.12.10.06.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:57:50 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	kwilczynski@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range
Date: Thu, 10 Dec 2026 09:57:48 -0500
Message-ID: <20261210145748.321976-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With the iATU-based ECAM mechanism and a host bus resource of [bus 00-01]
(bus-range = <0 1> in a device tree), dw_pcie_config_ecam_iatu() programs
the CFG0 window for bus 1 and then requests a CFG1 window of zero bytes:

  atu.size = (SZ_1M * bus_range_max) - SZ_2M;

dw_pcie_prog_outbound_atu() rejects a zero-size window with -EINVAL, the
error propagates through dw_pcie_host_init() and the host bridge is never
registered.

resource_size() counts both ends of the range, so [bus 00-01] holds two
buses. Bus 0 uses the DBI registers and bus 1 uses the CFG0 window. A
CFG1 window is needed only from bus 2 on, that is for three buses or
more. The early return tests "bus_range_max < 2", which lets the two-bus
case through.

Return early for two buses as well.

Tested by replaying dw_pcie_config_ecam_iatu() and
dw_pcie_prog_outbound_atu() in user space against memory-backed
registers, for every bus count from 2 to 256 at two ECAM bases. Without
the change the two-bus case fails with -EINVAL; with it all 510 cases
pass and the CFG1 window for three or more buses is unchanged. Not
tested on hardware with a two-bus range.

Fixes: f6fd357f7afb ("PCI: dwc: Prepare the driver for enabling ECAM mechanism using iATU 'CFG Shift Feature'")
Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
---

Notes:
    Changes in v3:
    - Sent inline with git send-email; v1 and v2 went out as attachments
      (Mani).
    - Dropped the Assisted-by tags (Mani).
    - Rebased on next-20261209. No change to the code.
    
    Changes in v2:
    - Resent with an empty mail body. No change to the patch.

 drivers/pci/controller/dwc/pcie-designware-host.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 4983cb458..fc407a828 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -462,7 +462,7 @@ static int dw_pcie_config_ecam_iatu(struct dw_pcie_rp *pp)
 
 	bus_range_max = resource_size(bus->res);
 
-	if (bus_range_max < 2)
+	if (bus_range_max <= 2)
 		return 0;
 
 	/* Configure remaining buses in type 1 iATU configuration */

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.56.1

