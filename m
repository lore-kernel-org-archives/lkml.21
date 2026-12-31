Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706533;
	b=UfZK0FDvsObNbs3Ji0yua/1+ooG+Fk6x7LmZtw4yT4d20aJt57XFsE0pC521lp8j6u7/
	 AQLO9GrCkB2WgWyT9wQm3ICWIi38butMq54BJhei18XNO57E7cwHh0HS/v+iqhSxRdSrR
	 aW7e8X1HPDKcdxtMa00sz2m/+q5KLkKJL3pCIk6m0OxEXlQ/AFZuQ+kLz1ACwuGFmfTJA
	 8Kz2YR9bEXlzoHjrVfQWHn8ErXWsAu74dCihdHN1Br8AAcMPCPAh8hhjFEmgUAbdjoGy8
	 JosPbIIMqxXIDirBoDxdnCi1EYDy4WBZX0hJj0kWJxYJm1fZyxOj4LjP/a+gF2jyMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
	b=S9deEVLj9SN6M4xnNdpUEs/q0xc0Rsk2sx/kf6H2QC0x+q3AwaQIMn7SQ5XlnhchhdTb
	 lqvc6CoRVuuUxgffVqXjzlKTic/pJ953WuMv3aaRrWxVObqoytLdSgFaAEeLBBBo7GvDX
	 EP1nHN7y74mWXDcoRZX9PoMAK5n9luZU8IOLXFrfZZwB2YmYNyyAg727zj943vViWRCNK
	 SvXMnC9w06AKRasBXP43lN/JN6FaKgpkD3lsO/yN7Er78qAGuyULO3qDfdXCs+lAqk9mC
	 NRbP4aI2IcqQNZxm/TGMRUCKijWHyUwwVsu7ygX9hLsnlEreq2nNgNT3GS1GXZNoTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="suFX/4hu";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B301606A68E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B301606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suFX/4hu
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso2080345b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706533; x=1799311333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
        b=suFX/4huKK5UY4GnjvfXh9qi2VsYBmp8tUHHytyQRxvcteyX3JmlxQFnV+s93jdoUa
         jYrJGeebK5d9A8J1q8Nt8XLzcXDo9pHsxYQe2yQNfe3TYo3UcCIU2sv5rXzAxEH8Mt1G
         5cnTzhC9pR0YRdvBXkYCTDLkRm2DHbcVUexWi7OZFnjVMmtWCF5qLqgprEzlq1Zosihd
         8weNdq16+d13k4wW4zBUs+XGU/Rh5B4BODOUJNe+fBKXJuOryeLWjOZJVxMlBE2EF3vz
         9Wuk/wMNTcOLM5/pAk/ahL9Axb9roonmvSZhy8xOolzWzpAaGpnSZFtCSRrIRvMBDqjl
         XGfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706533; x=1799311333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hX3secD1nzvaQEN79/4kMAveibgu2OGiZqsWgunWNaQ=;
        b=Vb+232AS4BLvaKG9H+hW1wLRjykR+xYWfaOeY1SBivf7uDwJ/0kDt/fMJ0MtMDgscO
         M7XnxlVn/H4KWimjjncRcY5EBYqPolH1N3RFauis95sgraNW9Pdbnkry+BTtAawv46Fp
         vxkIQDum7nSjdCAFGbSQWEjcqqMWFoQQquS6nj2+meKw0bqluqzLVdygJACu1pi6CK8C
         XeKLeTfqdHWllSxvoD2wB+ClU4eNeGxS/J3lqz6MYbSRoOftoyU8pzafNTMBcNGNGawI
         I+sept8NTOM0A1vs/og39kxfZrBUMqtGa1+5or0OvLun5pVJHSXbjw5Zr7VTDNETrt9L
         wIKA==
X-Forwarded-Encrypted: i=1; AL+hErFblb+oaiuPE6kOK5RDYiTTzNTwcPeIaBVA84N3weUJAfJb+LVFxW2FVa9zmNrHsj7UFXkRv4PTXBf0UrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdS9Gw4lJJC94Igf+8GasXUQ7R4GojbK7FtVbU+ETUv8cBSFFR
	mw11NRq6pVZ5FJaP/LhS5DbxXN2w5jcPoV+8ChOKJDgkczEvzfw22XlR
X-Gm-Gg: AZFdTZewz9WVwCtwzQ7lkSh21QY7n4oThrjwqXtMtqyliEKl1XMBYZbJYAU/IH1MzY7
	dDf2K2TTVFVKn0CoUHa1ww2C18SCetnAWrYnwKlbpVwxw7jndFAcEPwX6kJKSBUYFNI6oGxLkdR
	/C22LyNufZF9ENhm3QG01qfdogx2KUSx1I1wdOysShJ1LAN4vADkflGDC8hLil3R9D8PGUqHMHN
	XMl1vOCziXfMIYeASlMtrt9VKNK8YyKCIwoeaI5kWPVeAKL5fbyaHtmoIU2HbPqZVR05mqm2vVP
	bUroXexCxisAl+h0uaYV+V044vdlZBJClg0bmswbq6IbQb4iei1chFNXL1Bt0/TjwufeQcHJm4f
	IMiJkHMz+dei+OueaW9kZKahoet8hgA/vw1GHJS/kvwKhnoHI+f7AiVGIiXamvaa/0NAM84itOL
	+pjuSavdE5N5sC0FRgRPJujqAKaGfe2pKe35SNTk4Mw2+EigeuICibYdInwCpZPDpT/wplrUe4D
	d6Beie0ji1DYFcyvbzajR6maiAK9Dziudpsi23FpKOFr8KApWwGNOmZKuIEiELYKqr68k3x9khF
	xFH75iVi/x4fpzU2P3DOBbfoHZstBzZFpF/T7GznOGX/YIrqRueukAO08a8ED6ag+L4=
X-Received: by 2002:a17:902:e80a:b0:2f7:348e:4e14 with SMTP id d9443c01a7336-2f7722e751fmr236675655ad.18.1798706532619;
        Thu, 31 Dec 2026 00:42:12 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:12 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 0/2] soc: renesas: Serialize protected R-Car V4H MFIS writes
Date: Thu, 31 Dec 2026 15:41:53 +0700
Message-Id: <20261231084155.39401-1-levietduc0712@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi,

On R-Car V4H, Linux and a Cortex-R52 can both ring MFIS doorbells.
Each protected write first selects a target in MFISWACNTR. If the
other core changes that selection between the two stores, the
doorbell write can be lost.

This series proposes a lock index on the MFIS provider. All writers
sharing the authorizer must agree on it. Even releasing another lock
uses the same register, so the bank cannot serve independent lock
clients in this mode.

The first user is a local remoteproc client for AP0 and RT0 on
Sparrow Hawk. Protected mode supports only channel 0 and uses the
sleepable direct mailbox API. Existing device trees keep queued TX
and the generic hardware lock bank. The client and board DT are
outside this series.

If the lock stays busy for 2 ms, TX returns without posting. Once
the request is posted, the driver releases both writer locks before
waiting up to 100 ms for the peer to clear IIR. A timeout at this
stage leaves the request in place.

The RX thread verifies the EIR clear before notifying the client.
A failed clear leaves the interrupt masked. The peer sends one
reply per grant and the client checks its sequence in shared memory.

I would appreciate feedback on three points.

  - Is a provider-local index the right way to describe this lock?
  - Is reading the target back before the separately authorized
    unlock sufficient to order these accesses across cores?
  - Is clearing EIR before notification appropriate for this
    payload-free doorbell protocol?

The base is Jassi Brar's mailbox for-next at 378d1cd62e07. The
revised series passed a RAM-only Sparrow Hawk run with AP0, RT0
and MFIS lock 63. It completed 100 checked RPMsg exchanges, four
PARK retirements including a stalled guest, and reattach. An SW1
cycle restored stock MMC boot. The host MMIO model exercised the
revised error paths. The ARM64 objects and binding check passed.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Thanks,
Duc

Duc Viet Le (2):
  dt-bindings: soc: renesas: Describe the MFIS write protection lock
  soc: renesas: rcar-mfis: Serialize protected V4H doorbells

 .../soc/renesas/renesas,r8a78000-mfis.yaml   |  23 +-
 drivers/soc/renesas/rcar-mfis.c              | 213 ++++++++++++++++-
 2 files changed, 232 insertions(+), 4 deletions(-)

base-commit: 378d1cd62e071d086eec9aa9a0a480d432861fcd
