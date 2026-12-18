Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618485;
	b=MdNcoZnj7PvIdrsP+Q8eUIdeZsKrP3lwTL9QSEKblFX1ULSuKDknAtuhTsK34k3Dzkz7
	 api94qs66IkKU989i+dcfkXJG4WpuHpueOGaPPF23nJUkLRcMixLLsLbYqz+GkgBGUvDx
	 D9qLPTs3EpsQ4PklfvqvbS1FDzyJ/Djvssc3AFWAVJAtwcAa0wNpGDHIddSLas93rms6A
	 RZ5rtC2isYnyQXRdKEtHkG5lt734vIAduSMDF6pYD0TdznBl+sr8aGr0WoAq4Kvfj3GyL
	 yjiwKl9/bS17bnixPJdtGMEc10JRZfT2+Jw6mjdXQ4H181ILb4uxJZhZEcT4/EAsLPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6S0D/rKEBnBO3iIju3uCX0s8CeeOSy9/rVEn4fRHhxw=;
	b=AOMnlG5AxFimhKmoqFnW/W7GNbpiEL7z9DUeXbzEfzjW1LO1eYqrXd+j4U0+2Uz254Fn
	 gdHFMoQvhRi07Yj9bSY8k1hJWQXiV/Yrza7a1Ce8PclJtLAMm/Ts3WESU9H3DhwOA0VlN
	 IMU0NQGkEYOES7zTEMxa6v9laANYk/Ebqyf3ePRc9VNJOumZVwIB3dj14ITdwsJRfxZR4
	 RptJRj6+PuFfG9VCBVTyEMbJKc/8Ym2S1W/lU+UzGDKSsZLymZrMo+8lp+ByuDqPfWGzr
	 mx/DP2/BCmG63ygsEk797Uq4NeV/ZrokHma9CxFRsLVLb2fE/C564IhMLcptyXYccBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SydeQU7q;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4C0606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4C0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SydeQU7q
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d59aa5d2so14418286d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618484; x=1798223284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6S0D/rKEBnBO3iIju3uCX0s8CeeOSy9/rVEn4fRHhxw=;
        b=SydeQU7qJ1WgxzrR0sFGkK/HL/yuderz/toajMbjNSggbcwzTleQDR548gXHr0ymCV
         BoNCjhfFbtoG4/e4AcOVow2lTBrhRFky0ZHr/M4hlBsX5h9MmyuHsTbq4xAjOsAuk+TU
         yXJAFbEv95VE2T5QvWNdIeeViJ3s8fzE3e7lEIt+cUzIQdZd8WhZGWacpO06lYM4WXYX
         7Vs1WddDQ3IfA/KSY7NQEwTJvNMg6X1lsMPDhDNjf1NT0oNIa+1VqXtSG+spZitEMLYQ
         PyLOGZ/4A1Y2MI9aqArEt1kgnDut7EU8zx5iCXcMnWWPBUhKVdRQedqWlx1uiMLblVqg
         O3hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618484; x=1798223284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6S0D/rKEBnBO3iIju3uCX0s8CeeOSy9/rVEn4fRHhxw=;
        b=dH2pthyxNdo6gQwZmndZ0mVJaPtAFPYJYpbSfAdaaaqF2C31VBfNx8IiU2JxKk+NnT
         PHykNYVKsS+hRvq+DvenEiTZr/NyDd0qTnojqtlVG6gx1lAYvN8lIUQqEpyOv3otw2Ij
         xtnLHVXu42nme67EXOKKxvHvHfCf4Wwj8/yHSCrDXkAk6l5F/qLjcgiUQSMYFsCylVB0
         QJUll1uEhXaacaJUTzWJMah6bG8AiEuJr0k1/eiPR2EhefxPGNkaheYeVUp1zb0/c34C
         s6OEPIwHJIGloJxBwOvSUbfxKNpLM4OGWsKPdILQTXwsHN8R5HEQBbIP2D2EPgZv499S
         Pemw==
X-Forwarded-Encrypted: i=1; AL+hErGSW2tYdX9oPIISIolTUF9yRmTmV5UL5E9EGBRHEZfMzFwjKOJA2/9bOOM3mfyzq+5jLtnvM4JxgL+8ezY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGazGJJtA1HLF/id+MbeFxQL5XsxZ7JmXLQPxV1vLX4KHLeQ5bD
	RfIW6ruLzvwXc3ISm0lgZ1vyfkOb4nkd8CABhKt3zbO0tboXNPM3LCTEAHjStenSUtk=
X-Gm-Gg: AZFdTZfx9JSLRsVW0O8PYrkDg5xIKaPEIUEE6foGWtDcm2+4oesm9NpXemqeuieZV2c
	8Vzsm+EO9fkuesNvHCC+dYQkGn7rWQhzi4pZ6KQ/wtTFfjEAGkcYgnkDr5/difAGKrHn2/hbxw3
	NZoxtFPCnZSd7UJC7sGenVbeVTWD2DvqOP9dkMLhXCky0YLmA/rQuD3aCEXVhDejI/BCoNr3JMD
	KD/bKZdNaey8fPL06eDcSvUpQVCZlJWN13/t+OdtZoGbvkSaB23k/1l4/HTwz9+fxgYp327nlO9
	e2WBZtXq/3oiWNBc28Ce1sR2a82+clG9/7OZly84BxrI3VmDDto8OuJEwDfrYHX7yWovsBYWK+m
	1X+Ei1ixCaXgE5UZgmPncDYdZ+lTl364Rq+7S8JdFe8sVE4p4OZJP8M76CJmYgN1Ey7tU0bMfuB
	4DWWZ8Y/XPJqncgqQEL0o1XpsOGuJ3mPyZrB+BdVON94lf+ZKf/4aHLvfW3cCCk9wfMZn/hVJ1e
	B687Ed7IOysNlS1WytDyZdzDKLSISiztk4sGSwYpLFFJE4z73Pn6WcEhML9xeDX10OzxdQZpt4r
	OTzXf2KMfTSh1FwOHi6NDueY4/ESdTMUCFnlGjmAyyef/EIVkvGmROGPIsUBK71nCdNcqnXsLdK
	hzplQh/wHocUa2XyYuhAIWjuIOIYmmkzLV9UUmb6qKrut
X-Received: by 2002:a05:6214:1310:b0:924:269b:7160 with SMTP id 6a1803df08f44-9245338a97amr121246406d6.38.1797618484282;
        Fri, 18 Dec 2026 10:28:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92455fd4295sm40629796d6.21.2026.12.18.10.28.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:04 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet: pci-epf: bound the SGL segment walk
Date: Fri, 18 Dec 2026 13:28:03 -0500
Message-ID: <20261218182803.61372-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

A PCI host can send an SGL segment containing only a descriptor that
points back to the segment itself. The parser keeps fetching the same
segment with no limit. Limit the number of segments the parser can
process per command to one per byte of the controller's MDTS. Commands
with longer chains now fail with status 0x400e.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: store the limit in struct nvmet_pci_epf_ctrl, set from mdts in
nvmet_pci_epf_create_ctrl(), instead of a macro (Damien Le Moal).
v1: https://lore.kernel.org/r/20261216151918.84169-1-bugs@stellman-greene.com

Tested on nvme-7.5 aa83af9da4f6 in arm64 QEMU with KASAN, using a test
module that includes the pci-epf.c SGL parser and sets the limit itself:
a self-referencing segment ran past the module's 4096-fetch stop before
the patch and failed with 0x400e after. No PCI endpoint hardware.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92f..3f14ede33db22 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -180,6 +180,7 @@ struct nvmet_pci_epf_ctrl {
 	size_t				mps_mask;
 
 	unsigned int			mdts;
+	unsigned int			max_sgl_segments;
 
 	struct delayed_work		poll_cc;
 	struct delayed_work		poll_sqs;
@@ -1020,6 +1021,7 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	struct nvme_sgl_desc seg = cmd->common.dptr.sgl;
 	struct nvme_sgl_desc *sgls = NULL;
 	int n = 0, i, nr_sgls;
+	unsigned int nr_segments = 0;
 	int ret;
 
 	/*
@@ -1033,6 +1035,12 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	}
 
 	while (seg.length) {
+		if (++nr_segments > ctrl->max_sgl_segments) {
+			iod->status = NVME_SC_SGL_INVALID_COUNT |
+				NVME_STATUS_DNR;
+			return -EIO;
+		}
+
 		sgls = nvmet_pci_epf_get_sgl_segment(ctrl, &seg, &nr_sgls);
 		if (!sgls) {
 			iod->status = NVME_SC_INTERNAL | NVME_STATUS_DNR;
@@ -2038,6 +2046,8 @@ static int nvmet_pci_epf_create_ctrl(struct nvmet_pci_epf *nvme_epf,
 	mutex_init(&ctrl->irq_lock);
 	ctrl->nvme_epf = nvme_epf;
 	ctrl->mdts = nvme_epf->mdts_kb * SZ_1K;
+	/* Allow one SGL segment per byte of the maximum transfer. */
+	ctrl->max_sgl_segments = ctrl->mdts;
 	INIT_DELAYED_WORK(&ctrl->poll_cc, nvmet_pci_epf_poll_cc_work);
 	INIT_DELAYED_WORK(&ctrl->poll_sqs, nvmet_pci_epf_poll_sqs_work);
 
-- 
2.53.0
