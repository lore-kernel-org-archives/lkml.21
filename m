Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797402;
	b=0q+34aUD8N0PvU75vQDPwFqHz41FTdHww4/xWRa82QB/ZO6IaNKHjCWiZh1/K2xz2oPI
	 7Fa5xSVmpKO+M6DudUKimcNIaUYZWQXj6iFPIWAYU8TIhyBJQRQcx4KP7T2qnFUDgs8KR
	 wOMnGlyQDMRZz9OrGrOfYPCvEGV1DY8HAHue8AkIivUjvy8/hZQepvWY2v0I/5qy6pDFT
	 bQfb6YiNKyvnZQYdp778lClc5FPfmVFgvgoLsg2rBAl14ml4LC7q3AFQ7tPbPp3ygoLY/
	 oG/rdpXZDTvOgtL8slB5OvlHMG9yLyoaCfe9vFyVi3OeS/EP+iKDGUcW4D+CEoHFsnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/V1MTVa3DDqbQtRLtGzZ1fZYgd1LiwOTMhcmSV28FH8=;
	b=eSlDl0WrM7/lpoRxm93p5/38cIjt8Md0PkBi+DlPWj66WprdLKagm+6Lx+XaqDMRCtL3
	 rt/j+2nvumEVNMT7Kd8tMEvs9P1fjKm3cplDjQAvg0ObAAz28zdyGNhLlmwn98m5KrGSD
	 A2lUpGHHZ/xLdrHvFt4rYfAcxEa+go4StWl+0YDFMXdFecJuluNzLdjJ14eyl/65R6c7A
	 pbAoJHA0Jh0ELTd6O6oQrBJ7rgeP7CGNOkGNorwewong5ZY+I1ljJeT9KU2x2xUBHdmCw
	 xomnTilLKBH5KvMl3JvzjlNXDlWJgOzCoCMjJN+8L59hwzwFxqMp5KzSFfLs3LffrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7kz2kG+;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE73606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7kz2kG+
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso349166a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796797401; x=1797402201; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/V1MTVa3DDqbQtRLtGzZ1fZYgd1LiwOTMhcmSV28FH8=;
        b=f7kz2kG+2qieOuB9qtz6xOEKfd+uRauUjUmk2Z/x8vZkyGSS3XRFcFHzQjRgpZZV0r
         JiknbSCsenSNI4pMnOwhrkkPn7d2VsfY1uhEZmHiPitemM+RGG98pifmQ7QETcHSzdtt
         zQZP3nUH/cprm4jGobGn+lp5uX0LNpvXGink8MCPi1XAqmCRWFN8jBdDmj9a7EFFjfL/
         e6ZFHsfcvdrAMhCjawx3wwHec65XQxJ9KvDx8wd2bh3eRWrXR3qOSiIoR6Oo49CnyhO7
         XIqQktSYReXvKdAO3MdpoqX0L6lJgnz+t2iZpT7jl5z1KfLE1QvQQ4BGmJR8xpBGa3vp
         zE1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797401; x=1797402201;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/V1MTVa3DDqbQtRLtGzZ1fZYgd1LiwOTMhcmSV28FH8=;
        b=cnaO8CnabsVY178MsGyOxcTZ8WMxvTIcbhtxHBcSBDyD8FHYZKBhXq6Rgew6QZE2CD
         KL10j6X/z7kCh8GCZNDxKvBR2TCiSoxkz8O/XAgSGm1Cws4Eob1PykpMydA4BcxHFnX2
         4W8mtv+IC9MWt+E3rhBTnNWrMElwb7ti26ttmFCG5uwYAuoKaFb8iC2sbZEmg/glvq/V
         HcWxLKAXzGHMJw1iXGZQCKwYGOCwiTOLBxeZIQWwCOs/sKQOD7AzImh2Ja1mcDMxGZz/
         D6lkEgBaQKzOcissriINXrO1H5kmHZeMEULLJopwnbkvOOgdcLwkoDi206G7cXvFsCKR
         f8oQ==
X-Forwarded-Encrypted: i=1; AL+hErFO2E2a8exl88yt3lkeQqSeIiQscBJBROzyOPrvaobsU/StykDJvSlgctqub9Y+MU8Fh+CXoypJ5IAnhcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LU3+aAMQrffRXazsma4Z9yYjTmmx1naqRhZd0ju+1SerYcEq0
	jHO7DfRU5sziJL1e4EREo0EBWvvzcsUa5xTeRbTDOK7zv80qD7yqG36ypbISZLLSxwiRAj/voyb
	qNeMR7WsyZmHH2A==
X-Received: from pfo24.prod.google.com ([2002:a05:6a00:2f8:b0:8e2:9228:9d48])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4b54:b0:8e2:1c28:59c2 with SMTP id d2e1a72fcca58-8e4ff1f5457mr2100774b3a.30.1796797400805;
 Tue, 08 Dec 2026 22:23:20 -0800 (PST)
Date: Wed,  9 Dec 2026 14:22:54 +0800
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
Message-ID: <20261209062318.3749399-1-powenkao@google.com>
Subject: [PATCH v3 0/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-kernel@vger.kernel.org, Brian Kao <powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Single-shot RX FOM measurements during UFS TX EQTR can exhibit
run-to-run jitter, causing suboptimal TX EQ setting selection when
nearby settings have similar eye margins. This series adds configurable
multi-run FOM averaging and full-precision FOM sum ranking to TX EQTR.

Patch 1 factors TX EQTR steps 3-5 (applying settings, triggering UIC TX
EQTR, and reading RX_FOM) out of __ufshcd_tx_eqtr() into
ufshcd_measure_tx_eqtr_fom() with no functional change.

Patch 2 adds the txeq_meas_loops module parameter (default: 1, range:
1-100), repeats steps 3-5 per TX EQ setting with full-precision FOM sum
ranking (tracking best sums in struct ufshcd_tx_eqtr_data) and any-run
pre-coding, counts failed RX_FOM reads as 0 against the fixed meas_loops
divisor while storing the rounded average RX_FOM byte via
DIV_ROUND_CLOSEST() for debugfs, and leaves TX EQ setting selection
unchanged at the default txeq_meas_loops=1.

Changes in v3:
- Patch 1: Pass preshoot and deemphasis directly to
  ufshcd_measure_tx_eqtr_fom() instead of deriving them from
  h_iter/d_iter via is_updated (Peter).
- Patch 1: Use "Return:" and "non-zero error code" in kernel-doc (Bart).
- Patch 2: Add kernel-doc for ufshcd_accumulate_tx_eqtr_fom() and
  ufshcd_finalize_tx_eqtr_fom() (Peter).
- Patch 2: Change MODULE_PARM_DESC wording from "per preset" to
  "per TX EQ setting", move best_{host,device}_fom_sum into
  struct ufshcd_tx_eqtr_data so the per-setting accumulator is passed
  const to ufshcd_evaluate_tx_eqtr_fom(), make @iter const in
  ufshcd_accumulate_tx_eqtr_fom(), and round avg_fom with
  DIV_ROUND_CLOSEST() (Bart).

Changes in v2:
- Patch 1: Keep "Steps 3-5" comment at the __ufshcd_tx_eqtr() call site
  and drop "Step N" prefixes inside ufshcd_measure_tx_eqtr_fom() (Bean).
- Patch 2: Enable pre-coding if RX_FOM[7] is set in any run instead of
  majority vote, and drop redundant RX_FOM_VALUE_MASK on avg_fom (Bean).

Link: https://lore.kernel.org/linux-scsi/20261208023330.1546554-1-powenkao@google.com/ # v2
Link: https://lore.kernel.org/linux-scsi/20261204114249.2115343-1-powenkao@google.com/ # v1

Brian Kao (2):
  scsi: ufs: core: Factor out TX EQTR FOM measurement helper
  scsi: ufs: core: Support multi-run FOM averaging during TX EQTR

 drivers/ufs/core/ufs-txeq.c | 220 ++++++++++++++++++++++++++++++------
 include/ufs/ufshcd.h        |   4 +
 2 files changed, 189 insertions(+), 35 deletions(-)


base-commit: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
-- 
2.56.1.987.g2ec0ab4260-goog

