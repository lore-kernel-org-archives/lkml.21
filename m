Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273153;
	b=PXv4jFKIEHk0LbUXkI9OwxUrX4PgOG8Pek010rTPgk8ZyhrFFXkeJSAfn6qkCTRFW71E
	 lkV2iyDdRSntW8h8qcg/8OWHts0OAiHasovfjYEkVBtfAtxz2bNlgta3GktToagfBisBN
	 9NeyYh7i8P0e8eupB/krL1fEo+Xm5ll5tcldGhrpuJvl+oCDB3ExtZg8eOlD5eSPB2SN4
	 KTvBARtf7xY81LLn3ZQyK1vmuGLl4jJk537zGuewg0leo7Fc0dKEVxAuT4zC/OozNUr/U
	 vgqFYn3HSDeuxCW8j6jhRRMq6fnMcX32+NHEXp/iKHUBUOvcM2+FahzT6KnK4orrbrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmJWefwwk3cPTvbLoMqfFwHZykYk0DLbXTDfErJK9ZY=;
	b=BEePL2m373VbsXOndUNYt9cBAJgcCcXhj03S8JkVKOSfdvYJF3OvNLaVluNw7wVku7pW
	 5Yt0aqVaoAszQkMmIjNfkkXraZmq2IKEZub3Swyoic544e95D+5rWJGiQfs6ah/55ZFDw
	 HzYMLAAcMmQKhzjPk9gxkX1xxqsjoWtbxCewfS92qUnEF9bKH113TIZEskRcqFB5JBhkc
	 o6Kaw6pfCYrxkCLlwBCVIIILpicR6w0D+0kMyIOoK5agxYaIsvXfmcRQbtb4umqc3x29R
	 Y/TrYQwGPi1AA1MgwxWkfwjkEcUHDuLyHfzPffJK5lWvmJj3o5Gvh/370qZLjS3fbjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwREslhz;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01AB606A329
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwREslhz
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3cb325425so1685919a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273152; x=1798877952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmJWefwwk3cPTvbLoMqfFwHZykYk0DLbXTDfErJK9ZY=;
        b=UwREslhzMTg5YHGcoMbJusnNxD3p2BmFY4rMKo75GiLYM9L3nbH6aRUFixddS+P1b0
         RQG3LK3swRaHXzy5sh76+9k0aEfAg9i0f8DTbP0j/tKm4xyTYyEbsK4ifaIFEEsbpRlt
         5epTo6itT3Pkb9l7LuQWn14MKXLOUmZakWb3hveX3AlOIU5Zyjt7K7E2ujfl8jUmPyQ9
         AVIiAS5iSawsuL1AGddWRaGY+mcaVnyk9oRuy5RV/LCPiZ0ytyZwfLkOf8uvmAI1cPEr
         chPuuMISdmV5/REtIcMmbDwh0FUPT+pg2Zo5W/TGou+sU1m/Q7IPRGc+lEUEerco6c4a
         l1/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273152; x=1798877952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmJWefwwk3cPTvbLoMqfFwHZykYk0DLbXTDfErJK9ZY=;
        b=S4qN163FjRTaFrbk1NKktms1f0/kkgdXcXWe2BTVFxfL2CaHNPaPGLtWAgmcRNNJ9S
         w8oNQIAEZg0btKuCZXXtpwYnbdLp3CcCUvIJ33GVvUVnOgvwrW2Wl/IRoUY5nijdjnpu
         AIQ2co1oSA4vVx7pX9lXd3qv6HzVludnREnnVogaRh1yp93UnR8oQ1d9tP23Bzwmbl0Z
         6V0cpV1GEqRWqTV/wpUiDtP/8/5Ydt9a+JxKywXT4JlI4k9A5wh+bgLXkdgxnmlyMrUA
         t4+y8GQG31bq5o9oGpBlkKI5UL8jKwUn94Wq+GuXj+o7G5DiAgIrUzLe8HnUCqv9I3ps
         elUw==
X-Forwarded-Encrypted: i=1; AL+hErGX00JpCQJaWBWem5FQdyGtiLuMWIvDMYnd8783iL7jaKxdvM3wiJm8O9TEsHP27eXqnVseEDhzdcyXvFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Ugig1hlhoVcQzRuAp1OlPhgm1O0aQoml4IPwFAR+Vof4gNCw
	ET5ZriH2En98JfmjAIuKUMjG3oVjSjByhQMNtLc6vjz/sbKOqoEnOEVJ
X-Gm-Gg: AZFdTZff9GJaOMsp5e6rEGOGqYc/zg11hRnsAPzqgzbTDPoCmIlEDdM467qgFPpmjR0
	re7Q/+8LyJeKqTPUHuBXzhow3eseqL3/XcXeI1Ug8M2WskVBnLaINRo/RYPljGov2w2SiVcYraU
	SrfT12gIs9CuyaAgcsvGVtBZt5NWkCRoJnjjVysACp02WWoYMSIfvvefcRwr9iWtAS5NI9vQLBJ
	aQ1/3FZqXJDVikLA5cJtLopszp9Ma88vHdosr5xbexsEAyUa+VMiSKFbqTiiU8N7NruhxTtHVCo
	Q06jlgFEhUhQK/w6nnRVPqr5F4xOduLX8hhpEvaGXc0kbt7KMjoAMEFyPGE1UgF42iCMOu9ghe0
	PEoGHEED1ev3FJ+FV9oi5j9Nkf2BZnLnbfBVjTB6V5DctwDghaB2+y6ndFMv9Fu7Le1z+lTNhi7
	QESZku9l7PiIE/h4Nxh8Z5JZEneonZoYB3e9JORXfL+OeS6W+43oEnbtU0d3kerq55LPJ7U94mG
	Yee8Tn0nR15CZgCS+j+2M3f4nZhJBbkyBTm5N48IPns6cQCOwVA7BiBtUeEzrBwk43NSJXkSIzb
	dn4kLFI8jFwgynfIZ7LxdcPSOC7wR+ZYpq07hssd5Pi5Q7MR2H6UabEoRZFULQBrc+I=
X-Received: by 2002:a05:6a20:a105:b0:42f:772d:ebb2 with SMTP id adf61e73a8af0-430dd31dffcmr13689977637.13.1798273152190;
        Sat, 26 Dec 2026 00:19:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm16041386a12.18.2026.12.26.00.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:11 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] nvmet: pci-epf: release DMA channels on epc_init() error
Date: Sat, 26 Dec 2026 15:19:03 +0700
Message-Id: <20261226081903.125079-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261226081903.125079-1-congnt264@gmail.com>
References: <20261226081903.125079-1-congnt264@gmail.com>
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

nvmet_pci_epf_epc_init() calls nvmet_pci_epf_init_dma() before writing
the PCI header, setting BAR 0, and initializing IRQs. If any of those
fail, the error path destroys the controller without calling
nvmet_pci_epf_deinit_dma(), leaking the RX and TX DMA channels.

Call nvmet_pci_epf_deinit_dma() on the error path in
nvmet_pci_epf_epc_init().

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nvme/target/pci-epf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index fd5343caabd4..26a12d4dd667 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2369,6 +2369,7 @@ static int nvmet_pci_epf_epc_init(struct pci_epf *epf)
 	nvmet_pci_epf_clear_bar(nvme_epf);
 out_destroy_ctrl:
 	nvmet_pci_epf_destroy_ctrl(&nvme_epf->ctrl);
+	nvmet_pci_epf_deinit_dma(nvme_epf);
 	return ret;
 }
 
-- 
2.25.1

