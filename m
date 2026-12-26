Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319975;
	b=PZMivo0Db8wYr0vDWIuIernA7VVOvl88Z+BjomAiNmSOQ/xnT353ygbUwVL6DfViqAHw
	 NIcmBJXimSnIMqH+JHFJtfRea0ORK7fq3nMrB1DpEYr/NEqBRG3qliFTqUKHYnnO3snYj
	 /+w+9GXphx0tel6qoUagBTQHn+JhRZ0V1paqpGcmBF6zVMIcUZXLjkRwwnLkrzdVPWeDD
	 /rD+GXq1OmZ2p5FnWkBfQOrwitJyYzw2QJ0jD5QdfE4UdP+lIIBUozND1ljt5xODWVXcM
	 ucuzJMwMMjlnxRd7DQz+2cu7IgSHi2PVavXavoCa5rf6HZ6YnTlUM+xyckhUl34EWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qJwIyt9OOO3DlLGo3Hm5f3gTNmOgkkzake//x6C+6A0=;
	b=dE8ZzTkNys9tsRIYwx0rHGwIrAkk9PZI1mNv7fFZxUYFcXvlPXLnxFyxutabOf8On2i4
	 6twYwKmxVCUr13ETRUz64J4bw5XmWtHmoa/KAsIaHc35HAbmtc1xB7kp/i+Oi7WDObmK/
	 n3SP8QF9wQOR7YtIPE6HxStLooWlWqfhgkzxkY06P5907DXmKpIk+/c9iVXzjwf5GD241
	 Zlh7B42Ew+fVeRPiZvygR5L3ol2Hfplcs/koRHiHWjv3Xsw/74cReVLWziKa3KtMrmZU3
	 AmmvsRs7fnUyDWvH8t73TKn3zQ6BMKQhPVnYZ+xOkUlfFrydGPg79OzSW5Bo96WrBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fRNNMal/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE940606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE940606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRNNMal/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso38480345e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319973; x=1798924773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJwIyt9OOO3DlLGo3Hm5f3gTNmOgkkzake//x6C+6A0=;
        b=fRNNMal/ONmz+Ri2e0pYxQQd/I5//Otk/TWqSU0wdeWM9qZik5hRc3GQCyOE1YOL/2
         Rou0/H/3OOzDWVBb0JpHVaf7uA+4Csl6RbmXGdjT/5aW99Aw6ce7kRB9oWlBD0qEV+V9
         SnBTa8M1tm8gatVoTA/jCI4ce2QzwN0l3yjsTxkghpXffLHXq+xrrkb2o8gD1hAlURqP
         eAjOYspOYrDAqag3fyGgIGZ+rH+IQZZTn8jkJWr69bH24FZ5PFJDzvkerIIhb2AHKBub
         xz67HbHIPHyT2UPnWugVsMYxsP2vZ3BbJeIpGaYdoft8B5T3T5zFkOFKORGU5GsQLDXu
         +zcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319973; x=1798924773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJwIyt9OOO3DlLGo3Hm5f3gTNmOgkkzake//x6C+6A0=;
        b=gL/TY1cJMwackG9X+5NL8gfMF4TljtVxcK1QkAvC9AF3TMi/xPi8as+eWXMCJyPKjs
         d1Fe+BrjzMBBkM4CQsakbqtjr4eQE5PZlgpSCUfwrYBSJQLmgCipHi8Ox/bMdi6PPjJu
         o8GnFfK6fwZC0ioc5Q3pagW+dHHHZglufjEw4bMVTUIM1ypPmSWAUSBPmovPSVZDQDrB
         /JAxPa98BSAcs9fDsWps3Ylm9MKnVl/lylwrOWSJBY64FLuC/61VRv72pI8x4sOzqh2X
         CLat54MjkyXXUJB7R4piLpyA+E4De3kYa3wXnk6syPIETaIplzD65EWU+wkBNxbkQpYr
         b13Q==
X-Forwarded-Encrypted: i=1; AL+hErFj4Du1YEwXwPTGwro2jivq62Wk+2jsnFb4nVqHpmwQbFwCMQfGEro3XhJvH7y9ivUcVGNH9NSRgTDQlJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEukk5b8HIYkPkIEdjffECWwYDoy91kUCzrPSl0By7St7J1W0rK
	OCFJ6QPjJFY43ODYvcLxdvAf8ql7xE4UGLeH/2L4owGLoNd3xUMSL1pN
X-Gm-Gg: AZFdTZdPCgMoMaOQQ7LLYuJlY0xP4zdFXqBfogdtYlWRR2jRe3STAu73MsgVBvfkqco
	RPYkEs4++0EJ1MhJRPQHq9MyJ8gXNTK0MUwbpT1Ffo3O4DzZZ+xC2THj6N4HusJ4du+Ptyry5mm
	nFKO87OHlx5RGJbJ5tYumlku2f4e2NOaLdtC0uqGhdkST4ckgu5Ha5t6OBrEbZDmdRrmehJCaer
	XPg56oqETA7J9qzCci41vcmewRut7Csa1inP8Zk6dFm9v0jKfbcaivBndTGkvM9GVG3PFV+UaCj
	LdoRRpXmlK5ABd/9Eo84NAdjjAdmBuiJx2a9QE+kb5sg/YCXWEf9tjvswLp1PblN/frg79JLPMu
	HYJRUnz+mS1oNHfZ9x6JQKfgvyJx1m1YgO0RsOIUR5fIjurRsEvOwj9xgfpbwMcJP8Ide+nWGvg
	WQC0WnJ/BqWlkwpPQwAm8Fz8wIolqA/z003ZPoLJ4NhwPvR+VAEyyhglNgbJJWGnJJN9ZmfkkzN
	TRO+qwiXh39q955aNOXkuU7CyQUJtjK8ZENhzOPNYarNz351RadLOtVYwhx/aKDy43gUD721b0G
	kvzFsm0knPnTtl+DmPd+82rvfdzSPziPl4DNoz4LZkhpMXDacrOt1c7sgwzKVvQLbQunZV/+6jr
	TDU5w5BjsNtTBGXQqOfYaYdI2l5p4tJ8=
X-Received: by 2002:a05:600d:6507:10b0:4bd:b035:9cc4 with SMTP id 5b1f17b1804b1-4bdcf85c89amr165458305e9.1.1798319972983;
        Sat, 26 Dec 2026 13:19:32 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:32 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>
Subject: [PATCH 0/2] KVM: x86/mmu: Fix shadowing of nested NPT PAE PDPTEs
Date: Sat, 26 Dec 2026 22:19:22 +0100
Message-ID: <20261226211924.49393-1-guido.iaquinti@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If L1's nested page tables use PAE paging, KVM reads the nested PDPTEs
from guest memory on every walk, but loads the PAE roots that shadow them
only once, and checks neither for reserved bits.  If a walk and the PAE
root it ends up in disagree, FNAME(fetch) hits its KVM_BUG_ON().

Patch 1 checks nested PDPTEs for reserved bits, both in the walker and when
loading the PAE roots.  Patch 2 reloads the roots and retries the fault if
the PAE root doesn't shadow the page directory used by the walk.  Patch 2
depends on patch 1: without it, a PDPTE with reserved bits is never
shadowed but is still used by the walker, and the fault would be retried
indefinitely.

Found with property-based testing (an AI coding assistant wrote the
tests and these patches), in an x86_64 guest running KVM on QEMU TCG with
an emulated AMD CPU (SVM and NPT). Tested there with an L1 that uses
PAE nested page tables.  Before patch 1, a nested PDPTE with reserved bits
is used for translation, or hits the KVM_BUG_ON() if any of bits 63:52 is
set; after it, L1 gets a #NPF with PFERR_RSVD_MASK.  Before patch 2, a
nested PDPTE that becomes present while L2 runs hits the KVM_BUG_ON(), and
one that is pointed at another page directory makes a shadow page shared
by another PAE root translate through the new page directory; after it,
both translate as expected.  KVM selftests show no regressions with npt=1
and npt=0, and emulator tests for a PAE guest on shadow paging
(npt=0) pass as before.  Not tested on Intel or on real hardware, and
kvm-unit-tests weren't run.

Guido Iaquinti (2):
  KVM: x86/mmu: Fault on reserved bits in nested NPT PAE PDPTEs
  KVM: x86/mmu: Reload PAE roots if a nested NPT PDPTE has changed

 arch/x86/kvm/mmu/mmu.c         | 11 ++++++++++-
 arch/x86/kvm/mmu/paging_tmpl.h | 24 ++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
--
2.43.0
