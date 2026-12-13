Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195760;
	b=HZUS57dw/oGIP6gl9mExxheOxh9Dj/b2Do1UKlhIKmF+FHDA4ZiWyH9N04g1y7+EA2/V
	 hWFyuWVORL3j8eq1uzODbMFYg0yejIMD1It/m+P54STgpYyK+z9FYGT1NXDlVP0DI2ofu
	 2SDJKb52GWpt3SHtyPneWEU2PVNsQC0bkgMmUgKaRP7LFF6LfylhyPIj4jsUhuAH2jLqc
	 zluQveM88w5VBJ+sXSsFs3k0uHryw2FxFsLZnjOnQLxd1wMSQeY7L4aQODrwaJ2xFbwHc
	 L/YREBkC+eoesYMcXQUEnrAdJhVOspACU59MfLGWgHEYoHEdrW5w5/TlOkUvHu6ya7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195760;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FXbtj4QR3J2KeTYcHJvqxhhz3LZuXqbHzZQbriirty8=;
	b=EAGxg2X9uqDQSd+0JhUeHSUT4NRYhENyrHdpIX21VLost7kV4gkfWvFlNU2kUueSJ5V6
	 H1tMwsDJhrZvLOGMs1X6e2AFPUuZYyQnL/RxPEjq9h4M2J8BaP9hJ9Greqagcku89PAml
	 aG03zjD+wHUsM59+1dNKwyd8XGUG25T8/oZ3KSl0B64jH4Kqf7vJydAWzbbnw5fStkTZm
	 eSQR6SclBfLumMqfXhW5Fq8Jg9k4vbdlTRovl2CTPdCqYV2zvIudLSQu4IFbG7XKVNnjG
	 g8EELsAuD05qkXR6ZR2dTxeJH+tSd7DW3p7nzlTJRh7vbzQVEOfJHC7lTBpHj1hdydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tbz7DJTl;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA1A606A31D;
	Sun, 13 Dec 2026 21:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tbz7DJTl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FX
	btj4QR3J2KeTYcHJvqxhhz3LZuXqbHzZQbriirty8=; b=Tbz7DJTlJjeyl+l4Bu
	eDX93sw+Jqqmp4NYNMWRRiafe7jpKwo8WQmDJjZRRCNqYyAKUZQSPBEijUby9ZrG
	ADkj2cwgwVr7vceH3VUbyQyW4dIUB2RoTsJbSlKq4p4xR64KE8HpNh7MUkliAhr6
	h6Fes6Q1P5VnY6SHNBqMfaXOM=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXn9PiBx9rd+DsOA--.19123S2;
	Mon, 14 Dec 2026 05:02:27 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH] arm64: dts: qcom: reparent the DSI link clocks at runtime
Date: Mon, 14 Dec 2026 05:02:25 +0800
Message-ID: <20261213210225.26663-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267190@kernel.org>
References: <sashiko-outbox-267190@kernel.org>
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
X-CM-TRANSID:_____wDXn9PiBx9rd+DsOA--.19123S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZrWfWr18KrykGF13KFy7Awb_yoWfZrgE9r
	90yryDGw45Jr9xtw13CwnFqrZ8AFWUuryUJrW0vw42kryjvr4UXrWvywsIkw12ga9Iv3ZI
	kr93KayxWrn7ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUjyvVtUUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QOcoWsfB+OR0QAA3H

Hi,

The driver support is in a separate patch of the same series, "drm/msm/dsi:
reparent the DISPCC link clocks at runtime", which the review did not
include:

- dsi_link_clk_set_rate_6g() prepares the PHY PLL clocks, reparents the
  byte and pixel source clocks and releases the PLLs again, so the mux
  update happens while the PLLs are running.
- A bonded slave records the clock master and reparents to the master's
  PLLs; the reference is cleared when a host is unregistered.

The dtbs_check problem is real and fixed by the binding patch that goes
with this change ("dt-bindings: display/msm: dsi-controller: allow runtime
reparenting").

The DT ABI point is a deliberate trade-off: while the parents are assigned
from DT, the mux update runs before the PLL is started and the RCG stays on
the wrong parent.  Keeping the properties would keep the bug, so new DTBs
require a kernel with the runtime reparenting.

Yong

