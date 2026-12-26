Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276370;
	b=hbbWfr+8diQVFkzy5pV3EtTaZR75lf//jp8Qniekcsu2yn8lMJrlp1jRB+deMuqj8f4i
	 UKezYpYx3I60aNp6u3wRwRrIsX8HIIYNlBVauLoUKjEE75E0IBtTTnYcgbwrWXTw5juOQ
	 mKul/L61Datam7cKcdPqM4V7CL2Xqp50Uo9pDXRcTSgjhmWSX1eGz0tOU8sVhIjr2hV5T
	 AUd3m7QMLmbmChlDUASi2ERk1XWG62dGr0Gpl9T/m0ZuIU7cBA5pkBKb4MoZh5IS/uBoQ
	 R1iinQ9U7TgcYjEVz+pPZOZE7bPlyMXGj44FH1n7GyoR12mLJe6DNLQ4yRsp64BYvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2P81/798KY/C88LQ74BdFB2An86G+v0h5ZzhZM2tusM=;
	b=f2NEAuA6oWMsCVtj+jsTy4LrM3vRfSkOcV9WRRdSRsDKzTI66QmhdPpcEFNA35QgRILG
	 7BuA+0RIKZRZzvI1YloF9Lr1zmYjItpsf737xZg8v+WBvktglxM3IEpKVbv9caUi+deRn
	 c8PoS8dSTKTIeygPZdQBakOcQ23Ik9IMDxLEpeBmvV1PMmAZsxz60O7P/apJacVc+AKeD
	 OKOVDDBjJqIpyUWHGLuKOXArf3Pb55zrL8MPUR/OJW6caWf4uLe4JciNVhe2aMtgEyJ7V
	 cxE+hrIlBnWtzeeC5OoKU2qOpnGXksDBu135CHLne3v4soPU8XffLMmEBK9/YcqY9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgomsmZR;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D50F606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D50F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgomsmZR
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2771162b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276369; x=1798881169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2P81/798KY/C88LQ74BdFB2An86G+v0h5ZzhZM2tusM=;
        b=kgomsmZR38xisZN2zUgeaM3L9DdzznkQL4yphRCbnHjiWie1nmU/v6fVeCCgBmkUUC
         lDgrN9Y208rc+ek3dgCCXdjTnI5G76EOHkEBXr3BoXRlrC6jTrB9DUy7BWUPXqSqwHv7
         wWDwwkgDh0xG8B4f1WRlsKqKQw+DVv6p+MAVwp19DHjwbFTWyMOOfQ60hxTW+/uxmeFV
         07NlecXbAXur816DlwS0hYcKj9HvlYRfQftqKe75TInuSVFgjnXxmVuSuY3cfjkQO1Ni
         T1CB2xJnG6EXMx9+JJehTXd6VvNgKyNgaSfiCtnW1RGmu/ymrv7210oKm1Hs5BKYHx78
         6EgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276369; x=1798881169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2P81/798KY/C88LQ74BdFB2An86G+v0h5ZzhZM2tusM=;
        b=xnCq06Ml4tQzUSTiHtE4NVpx3ue/gC9Khv7R2zUmXsPr6Qb/nnbx4JT2nLcTjuUeIO
         z4AMV3lScYwUOKNS1rwjO9HYbINQrFJi343IG0xnOhLcP/koJ5y8JBvSRIqNxb/Ixhgp
         Am6+r05JpnfOz3bs4uIvWcgmoxMzalShVdVMaj+rRQUa7nrMolayrg7RzTw5vA1oni5d
         qvc0Uu+77jICRgK+MYiGvQY4Ns8ESmHBBfqPC1m9FB/ym2vNCSahCTNLHRHUtb6FfVii
         o3XR6Qwm54KX68lPdhY32U6h0sRQFbfjBxp7uPbiAi6zx+2vSBPWS4MsP7WVl68M1iTQ
         +ECw==
X-Forwarded-Encrypted: i=1; AL+hErEU4TxoIWYHbCHGmqvPP4uJwJ8xSoRhSd80iaITbhe16OIMEkBxf1Z1V/tJAzovxt3OqTF6alIXF80sY6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3gmqAGYfis6cMH1jb6251vzpfBuPwj9764IwnRsh3j8HCzdat
	hTQAtHCLrWLacH/Jn5K22qgay3mYYto9P02yHj2gvJgJBHp/ssbWbEHq
X-Gm-Gg: AZFdTZeXlr2s3QTipNB8Uf9/6pai0GfgDh6EIrLSVyaY6SflsqmlxY00wukQWTeUftX
	PC0iISG4vOB/cMcw+vwejdIaYnT51zG8Gmcvn/SI4G/+6Y6mos5LmVE6qxho0ATCUS809kFnoxR
	bQ7Ru8ZdkEx35WW/aGKVF1UkgGtJrulVbriE7FAW0F6KaipyxIqRpDSdzctH/bcH2dXL6crAaqS
	tW/jcuwUb0v465CeIV9GVYCPUvsnElknqCRKN/LU+v6mUJUlHUIqS/hNaZnmc8WmsVQoRtW1b+S
	sSgA/wocoSS2YIfQLp/AQs2Gv0dUGVNpOb7BkaEM9iZ/XrTsrX0+mfgEuNvegDjVmGle4yu79XL
	s8YoXAm3P9kv+Nn4JYZto+wfk8TtBes9rOJr1H0I4H5b+xxES2TlMAZk00q/MWpn0VmyO4HET6i
	F7MqZI2iEHqcSPqjL01NPg6D9DYKF483+sGLkSNNuasdpHeRvFpjcIWYDChVP944NKavDjxIs2D
	1+yn5avn7a5QfFUa+zbueEU/YC/usep8xe8flmBSXCt+DwMT9neInI6NSqZcJUGFqrT7URBsQ4I
	MZQAyq1VG1wB/XR27oOxKbS1sMcEb6SwljCc9hUuRY3iWEHi9CFgll0MajNLRvO27GY=
X-Received: by 2002:a05:6a00:9514:b0:8e3:f90a:7b86 with SMTP id d2e1a72fcca58-8f274dca52bmr10402059b3a.24.1798276369231;
        Sat, 26 Dec 2026 01:12:49 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm15910213b3a.6.2026.12.26.01.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:12:48 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet: pci-epf: release DMA channels on epc_init() error
Date: Sat, 26 Dec 2026 16:12:40 +0700
Message-Id: <20261226091240.245016-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261226091240.245016-1-congnt264@gmail.com>
References: <20261226091240.245016-1-congnt264@gmail.com>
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

Fixes: 511b3b644e28 ("nvmet: pci-epf: move DMA initialization to EPC init callback")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fix Fixes: tag to cite 511b3b644e28 instead of 0faa0fe6f90e.

 drivers/nvme/target/pci-epf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 32ef690ab78b..71d343cbf56d 100644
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

