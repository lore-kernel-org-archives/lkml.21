Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318245;
	b=NjcRFG9LEzGVy9pO59clq6lymERw7+xkeLNdG21ee8DEVWxFCzhc2QYpFrA3uQ0BS3Pj
	 VKs1PYHRluTm6GWsBkn3K3FWFRwTk63A8ezb695s4gxtGIXl7/cKCahoz8vzex1kU50NJ
	 eldu1x/7tNfp2HnT7YCSg1jQQjulraHLB6TYPA1ZtxC+BsuI7bTc63VUSxLnKaRByr6sc
	 uyXOW+lABKUkaYSuMkam3YH/jB3t1Pd4v4MTkaiYt03GnVvipPd4w4DF27WCiPx3Kip5h
	 P/wte1rQ8bv9g/8ZTT43z6mPCHitazVFJHhQdyMcHHT15mqpoR2CoUZCox/hPLHnGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
	b=arq21jY/qJ0KVetIDc9X/sJslHBMsz9SzX8bbUNV/0yQYKrkrY+FMF0X+8yo3UZDNEgn
	 qIuh7alIb/CugPQmKilwaSwgAc8QcxG7sOTOidGZXZ5ubafhG6I+G0UwHNspOYNpbF7DG
	 STTpuCtZDnMgMfR0tJRFBLIL2+zwFJXpmVihQjb6FeXLwRehSXBtRfXWK55ndm++gCuUI
	 PEdeMYN+55upnRfxBJ7p89GIfDVKAfSfjg6+CefR950NHqEaRoLMT1jz1wvtt+UZ0HeLv
	 FIG3NOY+34OtBhyTkZ5gSarnmo5U8QrPmtRSwL9DlPiGbUbrx2ueR0OHk7iqv2TJkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JFEmu6wo;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703F0606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703F0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JFEmu6wo
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so21791346eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318245; x=1796923045; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
        b=JFEmu6woWCb0vuZk8KpW4y8VQXAcSjb5CjNVLF41m1FFhM7ei4VgNKmdUXKlGQzgF2
         PVrlZt1qO5cGGtYuvKlTuv+dxWAk9p+4yEtF8HzE2F42SiR0aOE5VIeuAQfiOUAmkOHc
         9AfiKrEye7q/x4y3eeSGzxX1mP75YuonfTgxjC9hfkYxuSQ4AMyF95yCYjse8GKJGTa5
         JYxtWl/TwjerLC5uDXE+6WfCD8kND/HTXLpOpY0kkcnI/IPJQ1fsHcHIQ/7K3yh3loK+
         tEwCqjO6BA8A7mA0413tuxIjZ5hy9qDuZD4fzywruRo7qwhDD4cvTmo9ya6O82oYqIYM
         Fejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318245; x=1796923045;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
        b=hUZ2hm0ZRHi5rBXG6JHwBpt0/cyKzmFON5gXDBEMzbnuQL+qwodfzkosHCFpuHIgar
         Ig6VHjkeQ3xQyfJsmCjqyo2WX+D3h0B1Mybw0vOLxNlFVqG+Vw3UN3eUVBgQpT9Djjfy
         vwBFbbNNHVjHRJpHuDr/NJAeBYBTXjPNkhniKdPlxQ9rABH3nJo16N2AJBXeJ806PtKi
         6upUpLLCvcHEuhW/cZz2G5TTGOnbQDbLKXfGXgG4gSBUgUHo1QU+o+o/l0/m7VQ8NqbY
         NveYgV/5N9qJ46gK6ToSkjGTpd9cUEXyrc8V901fhiLrVeSZ452NOuo1BZ1KlZmOzDpZ
         bwAg==
X-Forwarded-Encrypted: i=1; AL+hErHxHYwNd8bi+j1nSZFCnR8xOz3dFmL6ofie6q8f9+1+dx7kDHwoeZhg9mwdWIc+Ou+cJtd9AplguZejalo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xqZJS3QkGNZlNir53UQWtP8PEy+Xin0kBSNeL8/b44FCJ+QYK
	FOb4eSvlfeUerDe/Ng2qYXuHmr0wPT0dXP5gEDp+j9uZlo6qCw5BpYOVGHPqHtVroYrDe88+kDm
	7gX8xoHvRTQ==
X-Received: from dlbrd22.prod.google.com ([2002:a05:7022:f116:b0:1b5:b72c:2816])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f319:b0:1b5:cdc4:c43d
 with SMTP id a92af1059eb24-1b5cdc4c4ecmr2812034c88.13.1796318244283; Thu, 03
 Dec 2026 09:17:24 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:39 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171642.440891-1-irogers@google.com>
Subject: [PATCH 0/2] PCI: endpoint: Set .owner = THIS_MODULE in struct pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pci_epc_get() / pci_epc_put() reference count epc->ops->owner, while
none of the four struct pci_epc_ops definitions under
drivers/pci/controller/ initialize .owner:

  1. pcie-cadence-ep (tristate CONFIG_PCIE_CADENCE_EP) - fixes missing
     module pinning when built as a module (has Fixes tag).
  2. pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep (currently
     bool) - initialized for consistency and to prepare for annotating
     pci_epc_ops::owner with __must_init.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Kconfig
module eligibility and Fixes commits, and draft the changelogs. All four
files were build-tested with LLVM=1.

Ian Rogers (2):
  PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
  PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops

 drivers/pci/controller/cadence/pcie-cadence-ep.c | 1 +
 drivers/pci/controller/dwc/pcie-designware-ep.c  | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c            | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c        | 2 ++
 4 files changed, 7 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

