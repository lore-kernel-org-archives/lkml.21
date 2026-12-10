Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899209;
	b=KmIf2B8CjycVFxYMkw2KYPCSU0BXWHXfEzxJ2Z+Gh/yz8RNyFU8m1kZfHRURfpiAqx1h
	 An30uVxQu4/RLM15dZyWoVZ+OJqftG1IoBga0Hh1wUDUU2vI+ps2QPwa8wq4wVbpfWFP+
	 v5mmqUyahTBZAuW84v+uELxu0cRyFu5OK6qKY1FpHvc0uJvn8q1+lUfxreYbtettTnj2s
	 5V/wYk8/s7rRCchz4RN7F3tYF50/tERUbk2KdM3GcXpNmfXyFGFfO1HFpF7r9zeNXcDBU
	 w2fLkXlZ75oSRxFN1mG1qBj0tAWobDO4BVWkXRW1zTqtxcG1r8YIF26TPPfG323Xosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Jy/zmnU4Y7mylAqCohl/w3lHjHInhp+crSbDc6Ba9Y=;
	b=G9GKL6ruAdrANwbJjgKQcKX2qTqGk0mwlWSZkdNTQKpXYDbhJt7lULLAjoOmWKOGwcta
	 tbPguS+SvYd2ij4090aDtUfqOTrFklyiVUzMfLN4FKNfBBBbhaL9VpbPcDHkMn/nOL6kG
	 Of2Gbk5s3kAmmOc16KrwaHFC1DpveEuIQlNLKzXW+vL/e8zdG4/VFXtoLmKvFdCmSHYFO
	 rdaNKXYES6nCb5afAn2LN14ebADw+H42Q6COXae1kmjO3lyYTskt6yB9DBgsVCnn874Pg
	 Lcj0JZ9GM2oi392MadDig6ToMGvjyaJfy7+kEamUe4f3JR7TwPqNu1crEai1z9jBLmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=o8OBz3hL;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AB1606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AB1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=o8OBz3hL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899207;
	bh=QW+kI713Q7R7EplZnI0WaXxJT/VuO71DzrTlvOKcuOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o8OBz3hLwPwPpvSvZ+mL15Az2iB25a+yWgn7MnhvkQxEPa2bhVzBVoQLLyaDF4yLn
	 lzi3ar5ET8HtEc2myyrWkGKc6KRSaPmYGfQBGpL4LjPZ2f5nH/DgPLr6+Rk9Bw2qIb
	 4yFu9jQ5XnsZVRNXyBkmq91zaeyOPuSPjEGAxRfAsDejHUEcdORb44GOcxinpW6Ya+
	 j/J9FVEVyLrdHcG1wWSq5Nu4IVOADacNym7MMcs1CXGSQw9d12RMhyAV8V5dvuHbpV
	 A1Pnmd0JKdEQ33gsvxvyTlkAzSaNUTNwasthL3HptDrwUnZasQ3pcKIbeOF16zkmQj
	 0pdbGbU4tC9Bg==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C081917E0955;
	Thu, 10 Dec 2026 11:40:06 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: abelvesa@kernel.org
Cc: sboyd@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	nfraprado@collabora.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com,
	Chris Chen <chris-qj.chen@mediatek.com>
Subject: [PATCH 3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
Date: Thu, 10 Dec 2026 11:34:40 +0100
Message-ID: <20261210103440.11083-4-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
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

From: Chris Chen <chris-qj.chen@mediatek.com>

The SWINF channel registers are only filled in once all the buses have
been added, but spmi_controller_add() already probes the slave devices.
Until then the channel offsets are all zero, so the slave drivers that
probe from there poll PMIF_INIT_DONE for the FSM state and write their
commands to it: the reads time out with "failed to wait for
SWINF_WFVLDCLR" and the writes are silently lost.

On MT8894 this drops the RCS ack and the IRQ setup of the MT6363 PMIC,
which then never reports the power key.

Set up the channel before adding the buses.

Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
Signed-off-by: Chris Chen <chris-qj.chen@mediatek.com>
Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index d93a8da8c8d6..6a582154aeba 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -821,6 +821,14 @@ static int mtk_spmi_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, arb);
 
+	/* The slave devices may already be accessed while adding the buses */
+	chan_offset = PMIF_CHAN_OFFSET * arb->data->soc_chan;
+	arb->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
+	arb->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
+	arb->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
+	arb->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
+	arb->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
+
 	if (!arb->data->num_spmi_buses) {
 		ret = mtk_spmi_bus_probe(pdev, node, arb->data, &arb->bus[cur_bus]);
 		if (ret)
@@ -838,13 +846,6 @@ static int mtk_spmi_probe(struct platform_device *pdev)
 		}
 	}
 
-	chan_offset = PMIF_CHAN_OFFSET * arb->data->soc_chan;
-	arb->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
-	arb->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
-	arb->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
-	arb->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
-	arb->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
-
 	return 0;
 }
 
-- 
2.56.1

