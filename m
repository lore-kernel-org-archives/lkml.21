Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167629;
	b=XMojVr41FKlDRTOEkdk4O9EjFW3YA4eYNfC/4HWSRdFc7U6kfW7I4laRmZc+LPchZs+x
	 5eeq/1dkKpX32oUtogZsHeqf8vJjL3z6ctdpBKrn8dJVki4k6VPzraEUbROiTtG/hS1UN
	 b1ghxrHyZX9ly/AoqPoQQyaqVdk5IeqrVi2Zvg4bBPy+DLb2bwtzgq5A4d2Nsd/desfTq
	 XewDZLDs8T1C20Rh3Y/0a3G+u8w6Opfhc3lImOLK7IJCe1CnStZBKwKBtM9KaSOdYVBSM
	 OWawvfAsfxIlzGVa1+9oXzPZ+odaAmsSjg6aidsmhYBsAYHJLUt3p32Qhon4ddvX5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJKeB80fNhWYmBmzzCpDRoDqxp4yNEhaM9aP2x1weJU=;
	b=EmNeF8BB3fNLzkXWUpnYVYw2PSbPfJh3bWUJrmJ1fAB1vdkNSFS/di+JE578pWup+7XI
	 R3O+HixTRyndPK+/5urIpnFGdPMFWK/suV1d12dAyLIw73EjCjoFMfV0ix3bTxvn7ym1G
	 OiM2/8Ji3KLG9QLGFuatAbZhu+U1t0iNk7xzRjeDNnEYYDE1i60Nu0OlJnhNzeEM1bvwz
	 07aMYifPRTVD6bfPxje3CaNWOsFyTJtTMfCSPX65ckER3yXwzm95elr15dmiNkoym4A+5
	 HsY9ODSWn7+gz8c/S+Rqbw7HqWewgjDob0n+qMVqgdnTwNAEB6TlyEIW8sXzvW9YMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wb/pahs1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D08606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb/pahs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A131F00897;
	Tue,  1 Dec 2026 23:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167629;
	bh=KJKeB80fNhWYmBmzzCpDRoDqxp4yNEhaM9aP2x1weJU=;
	h=From:To:Cc:Subject:Date;
	b=Wb/pahs1eL7NdS6s7lfI7N62d4EwShNWvsq9DnvRYalEvuYq22KS2OKJy3CuoNcwM
	 iAWGliVeiveUbwfeGotH1yOYjfFUvW3BVUwfYwFgphFIvEFn63xOE32fX2uzDOc6I5
	 QKQPEIidoFX++at49iuYckj36QQN/q7nMwasSV/KRtsW+MbcwwmEbKvIZh4vsj2tex
	 1Cdsrg29PFegnqGL4NkvuAFOGmZVHMEmOy99o0stpguqqUEyDtqFBz7AXfbTfxtrGp
	 iU7CG6aJNInsPh5q5Q5fD2MT4slTp6adsdIAkTii/gJb8bTo+QLZto8//mKrZw22e0
	 8ZHkh/JJg6pTQ==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 00/10] nvmem: fixes for v7.4
Date: Tue,  1 Dec 2026 23:26:47 +0000
Message-ID: <20261201232657.537736-1-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Srinivas Kandagatla <srini@kernel.org>

Hi Greg,

Here are few nvmem fixes for v7.4, Could you please queue these for v7.4.
The branch is based on char-misc-linus.

Patches include
	- core fixes around provider disconnect: drain keepout/cell
	  post-processing accesses, exclude disconnected providers from
	  callback admission, release write protection and retain the
	  provider node until device release.
	- bounds and input validation fixes in the core, onie-tlv layout
	  and sprd-efuse provider, plus a DT cell-bits validation fix.
	- provider fixes for airoha-smc-efuses SMC function ID and
	  imx-ocotp-scu raw_len assignment.

Thanks,
Srini

James Hilliard (6):
  nvmem: layouts: onie-tlv: check both field header and value bounds
  nvmem: core: validate DT cell bits before allocating the name
  nvmem: retain the provider node until device release
  nvmem: drain keepout and cell post-processing accesses
  nvmem: exclude disconnected providers from callback admission
  nvmem: release write protection when the provider disconnects

Sanman Pradhan (2):
  nvmem: core: reject reads and writes beyond the device size
  nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Stefan Ghetu (1):
  nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

Zhengping Zhang (1):
  nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read

 drivers/nvmem/airoha-smc-efuses.c |   4 +-
 drivers/nvmem/core.c              | 237 +++++++++++++++++++-----------
 drivers/nvmem/imx-ocotp-scu.c     |   7 +
 drivers/nvmem/layouts/onie-tlv.c  |   9 +-
 drivers/nvmem/sprd-efuse.c        |  17 ++-
 5 files changed, 179 insertions(+), 95 deletions(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.53.0

