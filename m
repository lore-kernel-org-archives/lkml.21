Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524696;
	b=tdRUgKKQWuZ0JcqucJRD9+7nrzbEOEKU4SHuuG7OxRxFgZBYDovQu7wuWL01sAGlG3ut
	 H5yVKMoQFX5X86ke5gRNUdCvE8ALi1m0O8UZxL3mO3IutzgQfwrPk3iEvmyJnRzQHvz5U
	 VpIGVItkr8SwIoisVz4ws5tgIWIOTanhFpBp+ubZ9hspcxupavoixs8rjauY/+kpTEnZR
	 kjX9wXReVEpEYsgvak9BbCZJcoLad/6rLP5M6d9s632wLKkzPXyzePMVouyRHQbSjTToh
	 zNxcNsCyMNNdh40ROCnVjzGZSd+RW4GJ0Nm6Qc3C61aIgWkJ3CsbxJX5ha1AvM/fXsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
	b=Jof2YegQqG97l8l2EjzvUy0s8JbkDkqAXVMbIH9A69BQWdB8eVfOn1m+nWm7yywJ0DbZ
	 8k0FC6kzm3JPNolpcAr1mFE0EV8LB3pqB4FyoBkjHh+eeD+TBFWtHtafFx3OmX3AH2B41
	 8pNdG0wQf73dsB6gcq/kFnRyOS16QqstzLzRmMnqaFvRey7Em/KbPVEsrkInqIjXvn0KX
	 gwqi+QwUkhVwCJdJELpFf+8q30PLU5Ae8OvbDukZHWu3UiHx1vDZs0Li9E8ICeTk2cLC+
	 mDBPYrRbcOXmKyZMZFlSuyufOuOqZKLrxeTZQjmc5L2JQ0aRT6gczOTnbUfiYZ2d0EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEshpA5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.66
Received: from mail-ed1-f66.google.com (mail-ed1-f66.google.com [209.85.208.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A19606A689
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A19606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEshpA5
Received: by mail-ed1-f66.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1470638a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:24:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524695; cv=none;
        d=google.com; s=arc-20260327;
        b=DhXjgtm1yMDV5G2KiIdx+EGqM2JfsuXQVKnobHoraJV7AxWtvCdG8uq6BAmY/y0X41
         T8AEGyDY4Am2v93DzQQWdMGBtlgPzZ+bzlsCcLKE7lFFr9g0snEr4VmO00thBKX87ap3
         PbcECWgfLdxWkYc3Lxa7zVlKcSTDBibCTJ8toDGDK0MaGY/VrWOKU6zVRUmrckmca7pm
         kOxRcEp6U1WyEr0l6UpDPHUSJuwFFTMQUH+mFY5Z0+w8PvzhZL4NRg4zOc399EvKUuKz
         4yGxQsbbl3El84ZNcMRzmeARS1nl61vLC25PWuCZJcy9gq/lZO2qskcKorzWdYXzlbW3
         VZEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
        fh=xR4xZKp2GUw5DkiwbJkJPcrNXVVsPkLM01b8IHdleNI=;
        b=TALarnDj3KOG/ATtGCFG4sBu9yMtgrC/Eaiiuf68oDidN8qapYQ6Wy67We0swo8AVi
         f4H6WihNKnSbYD94HrNFtgDqlNvsJhrhyErN5pjoofGUiJnS8dVEZivzFhserG+aHziG
         nyiCPxwAZhOp3jo4CvTFbZrQyad2GnWo5LUKMCcMk4oOqp50jXr9LFmH5aarSWBzq5ik
         /8AQ/lvFGrmzShOf6A/SdYpCMcFFC2jXe5Ohaczm/hea1UAuF3749tC4ekZ5YAzyTBZG
         4KihKQyb8Uhq/fwoe6R3HNrw00xwRfBYfidQrDao8vFDx+ZH/aeAulyt1cHb++xKWa52
         rdoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524695; x=1798129495; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
        b=VUEshpA5t+3qR0zFEvAoTUkS2FVpvEBH9RwGg1sqK4S6yAaw9Zwx7alUP+e+EtZgaC
         BEQi+1F7nYKbAgly0umVnjdeOg7kgMZsCCRLbgRA5AHjao+PyfSWQ8O1sqmcb0kkiLg4
         a/nGzlvVWxNI8GOlUQGGI/STXMWm1FlU67LBrEMoqODu1ht1Z/D85b4c7o5ql8O+NG48
         yjsmh7rHmau9UTq0psJ4J8enbQNZVCodnVLdNvCsK0hgWPUtddfC/TsjoF3yj+bvJSws
         4iZNkuLCsyv6K1XM/m2p9tPjcLmLmxhAgnhynbqsFBFTlpViZAgSb1WpTIPCz8rf6Ige
         P1Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524695; x=1798129495;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V0BdSgL9Us/XplUs3zBtIH/kwBbEKfXnAD5qmymR3Yg=;
        b=kIe3J6Mw1ofruXIk1JfIs3dX46fgqrUW+aDZ8QhDwLyVwltzPgvkau9UE3LK+tsb9G
         y+OUO8qvnDydg9ekwOu9gO5hadgjzSUoOATMdtmUPEmb36TNzKxdi+jO+lVHsfy0RuMM
         Tzso1PWvvRg0YGzwC/jTH5qQn95PJGSKcmu6PvYyvXgJz19J6WfQItMc+Qj77Fze4L8X
         CGAuaXWHZ/daJ/exkzf8L2u/jHHXxTRUwyX/Ed/aSejsYdJ1UguRjbmyAeYk5xEbXctK
         tnvIx9npVKiIzZMXNwryji0JeWlJVbapq0USssFwwcb/PjtuGSMbIzOKWypUyM2GtyG5
         FCxQ==
X-Forwarded-Encrypted: i=1; AL+hErGeBOW/4sZCTq1j8py9pYon0KMhLwkK6muWYSXi8IvYSGw5adXu6xsHxiCvb5aCOksbdQ3YdO+gMLCNWMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/OkCjEZxBkI1SIUx5xJ0D132m/etlG6KMrVcOv51nVjCkIAJr
	A65GNq8WYxZmB4uBMkSOb2cKQtMF/DZM/ZwIBcrhON/n2zt5wqbwEueICjC4Osd62/KoRWlAkPk
	0btLWtonuThv0Ik2od3ErTCWuG7nw2ew=
X-Gm-Gg: AZFdTZefAxfHRf5PEiNc1o4VZU/9UaIFcjlwtmHaWWUYHQ5p2pbn6h+nhyFBV4AIAwL
	SrN+xDRcqhsTevgFXhvtsMa7WzIRG/90JtYW556jS41pRam8tte6pk9a7tNbCj1ZUjMLoVx9+PZ
	4wjd6DeRq4KUPauT/aYRDnlKllqiDi4YbnVb1mMIT1A6LQ+JiG5eL6uc744H2N1fLPDcp4SQvl+
	b8bM0nf3yadLI0oKSg5ttp6NY8nL9wQjXEwH0xQcHCc6npxf8L6rulrrN3zpFpJ1j3+/+IZmA++
	hF19sZyTfERLFdVguEm8qHEkvlYMnX0O1dsyc+sdiQ/73VVNAVITL4KA4jACuRW08Knrph84KVV
	WdDyEh+L7Smv0n8Mi8SpLmqzjoweksVORaaX0AvHRdAD+Y/X0yK/qdLnmLQ==
X-Received: by 2002:a05:6402:1ec4:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6ca959cbe55mr2426591a12.18.1797524693651; Thu, 17 Dec 2026
 08:24:53 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:53 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:53 -0500
X-Gm-Features: Aa3M54rkJ6y1-HocY8V_G95XdGjOtCPGNHypI798swrrjY5FS8vjELVZo4PjA7M
Message-ID: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
Subject: [PATCH] PCI: dwc: do not treat all-ones read as enabled outbound iATU
To: jingoohan1@gmail.com, mani@kernel.org, lpieralisi@kernel.org, 
	kwilczynski@kernel.org, bhelgaas@google.com
Cc: robh@kernel.org, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dw_pcie_prog_outbound_atu() polls ATU_REGION_CTRL2 and returns success as
soon as (val & ATU_ENABLE) is non-zero.

If the DBI or iATU register space is inaccessible (for example when the
controller clock/power is gated or an aborted read returns 0xffffffff),
U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true.
dw_pcie_prog_outbound_atu() then returns 0 immediately, and callers
proceed with downstream accesses through an unconfigured ATU.

Detect an all-ones readback and fail with -EIO instead of reporting
success.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c
b/drivers/pci/controller/dwc/pcie-designware.c
index 12f102f..fb2ded6 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -587,6 +587,10 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
 	 */
 	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
 		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
+		if (val == U32_MAX) {
+			dev_err(pci->dev, "Failed to read outbound iATU control\n");
+			return -EIO;
+		}
 		if (val & ATU_ENABLE)
 			return 0;

-- 
2.56.1
