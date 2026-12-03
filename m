Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294567;
	b=brU0UFD8rCZZ3Mhl/mlQ5JtpJJjH2oAW0v11OfNugtAyClrlkWGWPnqhGdWuwh/k/3kt
	 8TkZGDtmciDTcAxbcO2gdu5pgvaBGnIJZyjzMVZ2B1HHZpXJIqu88Ixc+bPrJKEsz3bmo
	 MvFonA4ZMG1W/JF98LTessUOdwrfXcMN5pa10s+YXuwl8Y6Ck8h+c0MyA+OY0tg+K83Hn
	 YNUjjWPdL4/mDsRjYODyM4GYp8LbHcV5ApG/OjxBIxGB9EOqWfaQau+9FI+NWWemfuzfg
	 3X28wBgt/oRIeNUrG3/UL+aPGXkoZN5oUgJ7wVpGf7wDpZhqSJkhCQ9hUNWVxnkSCzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
	b=P6iDPBpT+4/qi/8WX0tHMb7aL5/HxsS5GcgZhR/v4PxtfjqVmqFS0YM/OVw307WpBJm6
	 l2X7KKNzIP+HWRhCpEOYeNUT5WQ+tQSZNZFSOOJujhoI9fh+gxA3u4nx2dkVZKa+pufbI
	 mNDeDXBtf+wCHxeEe6wJR/aYixDDkYquiLYJMiVlYcek6SWlM2FXx1qGilndPbYz3mHVd
	 jkfVJGN7Z3D//fSqHwXH0W5scJNWjTIa9KId7mDBo8GDZ/FyQ9lYQI/y+y0tXEleUBcCd
	 0jXn61v/dMUYheYftBLXktDPdJw2Be/5+96ncVYCMjlcxdFALY9UOPi98Uy6eQIEBuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7a8qRsz;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7155606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7155606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7a8qRsz
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2e9ae391a05so6202855ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294566; x=1796899366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=E7a8qRszUmLXtuicTgohQfO3sMCGyb7myf10UfipCHknV6zQfA5ilJz0qGpdmnH3mw
         ReBc8w5z8PzyxDJseuJ72bvPye3vtuK+ue4vo9CsctArsaKCxwL5L7vN4c2oSUmhOkCx
         zhDOo80Rn5bi0lbDxiC+7WBSv4HgeM9u16qKmBfCdvTRyOQnJA6cfbIMVq2oJ4Hdfrap
         biQxcu3eKA1JZdDaDt1ooaBZsfy/Dxyl1iDYtfskbnyQlc/dcsS1iEyo3sZ/ns4D/u0t
         FFj/uI/oAhjq7QA6YR4jMDhenlrJwrOHntF7tedkGV0pv6JJ9LB6iybmjIJH0Z5QxByC
         FYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294566; x=1796899366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=kk2eGtrAIKG362yRJjSWzTvTBqmDy70+lj1pWCZ/2bE1YbWcPXPNeaIMc3agumT0vt
         xSCrreoEu/x27341aFDP/rMwXPn3nTaUc3OZIUtwypR3PD6d6RE6DDE6MMKRFX7dQLCC
         /vobtzjlFywOXseMSmuWtnAp06qdn4YmVcBSUMS3Erqyj3GqaXbUGhmkXJm2bzwfEBY7
         VUGY5TrToAL3cFQlBwFg/HT8JuNm7IgPuNZ/jz/xIZJgUS2xnOm+mgcJugxzSAw3gBbm
         WlhPi7ZpPbNEtxKKpLMKtsp5qeNhOXZ2h9Ohti5CWabMeBgy7bB3daDcFT980AnFYmGq
         gfpA==
X-Forwarded-Encrypted: i=1; AL+hErEP44tqe+uHghLBGphWkTZNjFOwnYXDYJa3ZwLfMgY4ZQafaqcLJE9sZZMjuCPlNFsKfgjMIQ3Gm+oMkeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6SNpJ6urR8ahuEC2u/u9DmADNGCqVPMMB0I7EDVq6GBi8UsTM
	8Kv8vxuH6Kr+bltIRMzA6Jfhfc+wOlYwcXTTCqm4ushBHVh9D8BgeME=
X-Gm-Gg: AZFdTZd8TTHv3hpTU5x1hykIOpNCK7uWIrfQVM1HV7TIczC8xNQGJiDVuzVKETPE0J/
	ZDGLKwCWkFIZKNxLT5Kla56LrgDB4dLKojc39XYZJFq78456OS1TltyAFPmdqwFJn07jcvPUpnG
	yJTeob4Pr/1v8Ee8K2oLL0mMuh5ximkPSoHncPk9FVtAo+3td3Gz4ojUTxwm6ahUEO+t/fD0txP
	wqCmHHy4n6yLy88pHFFSWBEv5+BGVTvuK2HrY7CIfK0LIZf2xaXVxAzvXGMkWRMjJleEc7tURAC
	qXRnj39ZDPV8yuZ76NLM10lRFOk5ig2nVED97fOXFojCMKJd/DZo+Fj3dwbAt4Sj7CpmARLBqyo
	CbOL1IKHGorszKsEnsgmUQzGkvKH3EsYSXbwshC12KtH5o4W3eDkThrl8CDiE1K8JH20+mJ0fUt
	3mgGg152VxBJp7aJEtabw7nJyz8o7FzXO418KRp9t3pW84RKX/aXAmKJRvgDCOOc9I/zyxTW4Ph
	887kpQnzrBj0C9agutkfxUHyfioQ3LZH0WHp163aiZBpKJCMHu6VIFXW26F6svOowM566MvPOCP
	DQmMwQ+40ELbGcA6Pm8SMrxnZ/bji4CMzvDMSoV1Kzc5zUZxx2ggpmxal8pivyhFvyt1
X-Received: by 2002:a17:902:f685:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f1970dbf05mr13669135ad.29.1796294565957;
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm60132705ad.36.2026.12.03.02.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI: mt7621: Release port reset controls on probe failure
Date: Thu,  3 Dec 2026 18:42:38 +0800
Message-ID: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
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

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port and adds the port to pcie->ports. If a later port then fails
to parse, for instance because its PHY or reset GPIO returns
-EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
controls of the ports already on the list. A failure of
mt7621_pcie_register_host() returns without putting them as well.

On the next probe attempt, of_reset_control_get_exclusive() for an
earlier port finds its reset control still acquired, warns and returns
-EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
probe continues with an error pointer as that port's reset control, and
the later assert and deassert calls warn and fail.

Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
failure path already does.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on linux-next next-20261109 (630059a5a632).
Compile-tested: arm64, GCC 14.2.0, W=1, CONFIG_PCIE_MT7621=y, COMPILE_TEST=y; baseline and patched pcie-mt7621.o, no new warnings.
No hardware or runtime test was performed.
Hit when a later root port's PHY or reset GPIO defers (or its DT node is malformed) after an earlier port took its reset, or when pci_host_probe() fails.

Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on PHY initialization failure" (now in linux-next as db7c929526a3), which covers the mt7621_pcie_init_ports() path; this patch applies on top of it (checked against next-20261111).

 drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..2e5f42cbefb0 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 	err = mt7621_pcie_parse_dt(pcie);
 	if (err) {
 		dev_err(dev, "parsing DT failed\n");
-		return err;
+		goto remove_resets;
 	}
 
 	err = mt7621_pcie_init_ports(pcie);
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
