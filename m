Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885805;
	b=mDvrJ6MWtZ2FVd9Pm0VGS0rvf6X54UF18UEi4ICY4QAr+2g7JevVZ9eQxP6oU3BAoSeT
	 TWid5oGZfNdijm/Fun03IMt3z/1Ylruxdo0ClHjHEsXwHdKvTRjH702OxAAgdqn/hhU/F
	 kzHQaKesExgtTncevGQQ5bMRxMsniKamLqEFMzguhlZoYPHvEGb/FgFYhyFU7OwJ0knJw
	 uHWpIs7T0jfe2QignGEI43WQ5LLlVXbPa6EAhrNjHeBAPWKQrgNIAa+vbGFd6MGFq8FiE
	 D/pfCY2eYBOr9kMFtGdWxVenTiYa8l1bgdy+kAX0W6yrb9AxPpSAoucKrrwFM6VTiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
	b=Tb0cGyZQuT9mPqsCVvP7XaZ4FBLYXDAL7ximVhEjryYSpHtDeDQSiuRSl0JIOda0q/CA
	 GAFK1UjQDSpN/gpz8iLOq6Zq3oiVU1gzPCcUVkAeO9c9yk+yBtM+5q1Ug8DeMp7dSWulY
	 lndaWe6kYjhNMlgHkaupOkDNU8ErPkh5RlX8chbF4qHERbRQOrWD8PjikrGnZFPCZvm8S
	 iH3netrJmWnoEG7f/F18qdRKLj50DmuALisDwwjeBURpMwZbEHeFfxjBRNOFYd1ob5iEx
	 KquUydXaZ+AOxryMmB+A54haKeNILAGmgqT9btm8hPR9GIJ7vPgSZ8ciVN9hXESUjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdb49Rzv;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EA6606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EA6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdb49Rzv
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso233398a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885804; x=1797490604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
        b=Pdb49RzvYdBF1x3Md71H/H9SFbpYrMYlNDn3AEfGcF4nixTUh/82dnXVVFu3W9HZRi
         ejV3YfRgWEeKLhlbIlBELgSH+LE6MffSRYmJTvySbAtElAid/1B6V6D3VzPx/t700Gyf
         LWWFN/ZlvSoM39oW6lunUg2gBwOmI+I66ZSCYsIgEUXIM/DCNwayfO4NhIb0U8PZSj3D
         2RjerEsgRVFM1qC2GOUGqTVB+YSzTSAT66czFH5MSPKrgM/ue4PKVmfEo5irprv/8zXP
         W6ofSBhEXTkzt5gGcuVvCbfHFMOyfT0DF6oAzZadCrwNkb8eMAJGrJKU0/+TerxqtSSv
         sc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885804; x=1797490604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1AoSPLhlqTdd8ZF1jXggIH4qHBevV3/1q2c6cOTyG8=;
        b=BalueNSs0YWPv8qMkALE+dhQXySw1aTlV9rF4kIEqO2fK/rc4HHT/I9IU2Fh3oRROR
         zuFTYUMCA96VPCX1zBwcGqGGjjbELUwSbbVMeLKB9xqO2KMBNAEmImLm6fdVCTicyU54
         uNi7zs8VVPa8/+zp2M4j6Pbp16HWe25zt0mVJl6Vmv9YSSY4l4dxHcRMSsI834tr8fAh
         X3x+FqB3XPhapXyCN6H4rbf76G7VWLf4VKXGS54XH54F3YXhz/qR94aty3UOsnZdVXWB
         CsJ+DKgaW8I/ct2eTPLZygiRCSfMYaNrubzIalKy45jgqbXvC528WXSIcCqcvBeycxY2
         n7+Q==
X-Forwarded-Encrypted: i=1; AL+hErFr3BoyvdnT9ywqvmoUv93GPS/Oes8aGClIIf66NklmGUEokg9YJJEG75Oc5CwxUUPecWfUg2JUtbwrZBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvA0nbrs2sGo5IoAcb5v6vV43c7SmE+eK67ZX/bLd2MermZ3rg
	8Kl/vF/2SXgI+l529wtGXYZrcIZiHhJsPq6qxiXMhQcCHUZcnBq/9YP5V3hi8Q==
X-Gm-Gg: AZFdTZdF/DF5ozxPW69+b+dx5i4PYpzyNBtNZ1UYaxGr0PYd/bqxEiMYqzVqucjQCsx
	ZMoxF7uN/pS6rVeubL1sxYRx5mMB8suY/gI8o1BxT8XFgLj4eDuI5IQgEhsUHuIlC6k3jV/CB/H
	9WDFjFvEuwkMXdLplvHKeP6U0cRwxU1vgW8+QF6A9cZnLC+CzyQrRBXcpqSDefSqI4b7lXiY35Z
	tXsTiJzl7/lF+ogrjajH0zRmO/lOCrveO+zZ9KhqTuRnQ2y+UJczx5Te3UnZOdSW9NgDCRH2H57
	BrhnQgYgjDnkohWXCQTzIT6CxjQEduJPoftyVZtYAsuWxzIrnoNLN2JzDTwB/LIfcyQ0lKLML8j
	CJEUuiD5NS2xpTyBa2UoFter6lA4APF6weoeWOp2KgKjdBXo8dIRzGwT9VIdEHhsWF8GiJ90Lu6
	hrUAFOxYjNCFIjCig/jWQtk0DHd2nVC5IQ51Eud40nO/e5QLRK9Av65r2J7Ko/NQdP8ROo25M5b
	lG/e3RlwrjZHYXVAHPMV/D1fpa8SacuJSrQSanyGPwB/eiqdUZ5oSEFSkfwWufzXjodfYODi3Xf
	gHU+8QbGhlofndlFcgOIgXN16s2AG8uiwajVQFkiIfg18WYn6Cv36gFvxbU=
X-Received: by 2002:a17:90b:2f50:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b86f518107mr5512828a91.62.1796885804016;
        Wed, 09 Dec 2026 22:56:44 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:56:43 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 0/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 14:55:11 +0800
Message-Id: <20261210065513.429109-1-shoubaineng@gmail.com>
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

The DW AXI DMAC 2.03a IP carries CHx_CFG SRC/DST_OSR_LMT fields that
the 1.01a register map lacks. Add a snps,axi-dma-2.03a compatible and
use it to raise the memcpy outstanding request limit from one to eight,
the measured optimum on the X5 DSP DMA:

  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Changes in v4:
- Drop the DT property approach (v1-v2) and the enum approach (v3) per
  Frank and Conor's review. Introduce an explicit 2.03a compatible so
  the presence of the OSR_LMT fields is expressed by the IP version
  rather than a tunable or a probe.

Baineng Shou (2):
  dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-dma-2.03a
  dmaengine: dw-axi-dmac: configure memcpy outstanding requests

 .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml   |  1 +
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c      | 13 +++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h               |  8 ++++++++
 3 files changed, 22 insertions(+)

-- 
2.34.1

