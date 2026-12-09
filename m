Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843716;
	b=IWMeNHZLRNWhSf2lQy5WGCC82KVauYW/VQpz6Fsrx19u//+DaE7SOWdXDQQpd55Fxcpi
	 c0KwMZyvW6FPaM+2h0eTaHxBPQurQvgX/gGKfrN2+RMH/7Qp4V/nAIQAIBI33dl1BoA2M
	 21ar7b/RoD8rpwm51WpWnzDm8rWUKvLRLgY6K6ZD3B3jsCFe6FA503YR57FK+bPr0YPEW
	 4uLTy2Pig/Gp65GqA/ZCiMuTv8iZubckj5vMGkK1ZtbnQJmlHkPsFmSqXtEzFH3zWiXD2
	 kOUversTB3TZV2zzUi4IznGYlsHIZfeXsprwCKNV/lk0k6BIpGrDEs2i3A3r+/F+kEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
	b=hh++rNb/SZD6dxryvvjbHwFlwH8TgELDs0sFHZPou14eKedEHd8YgfmrnDgqhH3HsTO4
	 gBu0tG74NZS7yHxI+Kbq1isO4H8uza39PXvmhPvnID5LLmib11o2d9179NMHJqdfsmnvz
	 nyrMlBP2nijcTQOr028N5PmLOP9pDwk6dCMRr8T7Y8XyHp3/GkEpB0VzZFwnAgCqOgUGR
	 O+h+QUyDN9pD81bvN0V2fD9tEsQoYKAeB96v2TxhzRZhiPmMG2PB8j/SJzxzec+3k7TCL
	 3Z+LJVX53YEvNw8+7nxWzD/r/XbcIwuueDpQ3/pqL3TU8an92O0sg6StRyVajIUWIJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2WKufn0+;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E767E606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E767E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=2WKufn0+
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86443cedf93so395130a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796843715; x=1797448515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
        b=2WKufn0+QRNDWwFWLkjPgVTLsS8FDc96jgm/cEBM2vOU45F8JwHTa9tr5MaX/q22Pn
         4OXU8wTlFbzq0SAYTajJZngDZFt/xL+vjKPDTM6LV+MBHbSJGJGonhLN3WqrYpq/YGH5
         /Y54/G9dz9hCSX10woAslrYIoSerbbEy9gXkIysCqQwsEc8dftwrFc8+sb6+ud8I8Ge1
         yiWfkamTKPG4zx05aMMthi9lSrxdiSn0N8502gLwcAxze1Eu3w0H87OamA4G8+PsPY3m
         8XHedojhQ3isBiSJOxe5++WvppdyXuoAno+FYvTG+IafqKOrLppxRRbaAlha2XJllGla
         P92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843715; x=1797448515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66XI9E/RT4O/8aPQaoYK7PQygnSVD6O/dXvRCYlCnQ4=;
        b=uQ6QX5D6y0rVOJ65JUFgduyVvtIIGGCrvTdqz8tW/kkhJwSuP6xxeaxTecOGEdt1nn
         Ag5o/mPUe3yrrtsISn6CCw8ebyXOd2atcODOu7W4G9mQ3WwojuPZ801Vp1Uqy8ggwLF4
         3rs1/xouvkdwWLk+v1PyNOVyOEqbLpqtE6CXpk6qsqhYFDlNm4rb6nBtrRey/zfT3fvy
         qY0KA2Y99o6kY+PwqTZsGuNGtkzPaHvL4frvsttCgD1fFQEoiz+WSd7oDbCHe85c0XH8
         vZtbtcFxe5k4PZdtbaacVgfMyZZz09n4kBZQ5D9GmDSZ6dxw8Wwqpczt047GaEYy8IhX
         b12g==
X-Forwarded-Encrypted: i=1; AL+hErExECCo3JBu1dzKZczh4Fb012ckkPB8avGi93Jrph0laGjytlsOSx9r2WgcgBt07l1ft89BhqUZct0Y13o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GtWSAbCU+7lkzWzyHIjxzp2bDAKvZKPF7xq7uDlJ3zL83eHO7
	plXKlJU1SVrNjoY6FUwWPMKsAYzI71a7N3mK2Dz7zQA8091LzY+gj+sfpceKuJuzUqw=
X-Gm-Gg: AZFdTZepD/VuKWDo55qVz6yBIfbXvUX5Wwio2DCQJRW+JkGAUtMNT25PdQH8Cw/ueXL
	iVaJEWfdPYf2NSIz4tV4Q+FT232/8E28p4kiaW8nwOy7XM+Nk0VWICBHDEIlzMjRzRwuLWDiWAA
	3w0HIefGq2tJFiSUhQiKPDPZQyxcB+ewnd/QBWrZM2an9pBJhLK1znLYDvTIkOyW1z2JlNH14Fg
	5uFdbxUyBEeDDoa4o5CdDFAkL/p5zgRbmZDDKfv5jEZ2edVKXirOxUHGoJOLI9w1oKuT/lZlPIE
	Bfzj14G5Bz9fJfadFKDmteO6d1ssa/s2t7PcaTwa4Re6dfMW4eoHV2FxE7O3Axab+NZCby4Ff4r
	1h3Km0TDMlAz2l06LtNO8ltQOOmzFNT0BUQ8KWGKREjSNgIXNs4zl3QFLJx+j8E9HFPHLxx03XZ
	Jo443rV7tVBxWLLeJ6J4mDg9CXJtLbZH2Dc3JzJWtGn2cIi6D/QdhgQ+tEhmh7XSnfUCRbfy6Bn
	hHhHz7414PoAREOu+gC7bzVkfQkCtzxLhmFWilweTsvTurN0kBBoeqR6jHvtkkp9I4jc6MvBn1h
	55+TIydg35dN1kjzZpnaVln1M+cW6vFnSDMq
X-Received: by 2002:a05:6830:3e03:b0:861:57d6:b2d8 with SMTP id 46e09a7af769-8643c312fbamr2977278a34.15.1796843714574;
        Wed, 09 Dec 2026 11:15:14 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm2838692a34.24.2026.12.09.11.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:15:14 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] PCI: of: update endpoint ranges dynamically
Date: Wed,  9 Dec 2026 13:15:03 -0600
Message-ID: <20261209191511.2042230-1-elder@riscstar.com>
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

This series fixes a bug in PCI devicetree handling code.

If a PCI endpoint function is represented in devicetree, and it
implements a PCI endpoint bus, its ranges property must be created
dynamically.  This is because the PCI function's BAR addresses are
assigned during PCI enumeration, and a static ranges property cannot
assume a particular static BAR address matches what was assigned.

The solution is to dynamically generate a ranges property for PCI
functions defined in devicetree that implement a PCI endpoint bus.

					-Alex

Version 4 is available here:
  https://lore.kernel.org/all/20261105212412.591931-1-elder@riscstar.com/

Between version 4 and version 5:
- Updated the subject lines for both patches
- Reworded the second patch description.  It's still a bit long, but
  it's much more direct in explaining its purpose.
- Added Tested-by tag from Alexander Stein.
- Added Reviewed-by tag from Mani.
- Only one space (rather than two) follows a period in the source code
  and patch header.
  
Version 3 is available here:
  https://lore.kernel.org/lkml/20260924222444.1351466-1-elder@riscstar.com/

Between version 3 and version 4:
- Dramatically simplified the description in this cover letter.  See
  earlier versions for a more lengthy explanation.
- Dropped the first patch, which allowed a null pointer for the flags
  argument to of_pci_get_addr_flags().  This wasn't really necessary
  and didn't really add value.
- Indicated clearly that Andrea della Porta has tested this series on
  the Raspberry Pi 5, which uses PCI endpoint bus for its RP1 chip.
  The current statically-defined ranges property works for this system,
  and when the necessary PCI quirk is enabled, the dynamically generated
  ranges property works correctly as well.

Between version 2 and version 3:
- The ranges property for a PCI endpoint with an existing devicetree node
  is only updated if its ranges property has an empty value (i.e., it is
  "ranges;", or is not defined)

Version 2 is available here:
  https://lore.kernel.org/lkml/20260910021919.3421449-1-elder@riscstar.com/

Between version 1 and version 2:
- Included the first patch (which was previously posted in a different
  series)
- Modified the last patch so the ranges property is updated only for
  PCI endpoints having at least one "pci-ep-bus" node
- Rebased on v7.3-rc2 (and the prerequisite series)

Version 1 is available here:
  https://lore.kernel.org/lkml/20260813220717.1394644-1-elder@riscstar.com/

Alex Elder (2):
  PCI: of: create a helper for building a ranges property
  PCI: of: update PCI function ranges dynamically

 drivers/pci/of.c          |  97 ++++++++++++++++++++++++++---
 drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
 drivers/pci/pci.h         |   1 +
 3 files changed, 173 insertions(+), 51 deletions(-)


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

