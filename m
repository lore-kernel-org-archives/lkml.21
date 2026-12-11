Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963506;
	b=48F2TU2fQhQfQPd81VbDx9WhAZfdH3XWrAilp3+OeiyjQsBJgQ5/YR/lzc1eWObzdS7g
	 QNt0kTDybeud74m9//Zo++HX3mNSK3DaGgiZCGJ+YAXOPMT0daQVkcxIvxG3pBX77W+hu
	 YevaYAz26TnsmwQe0DhdBOmNRQ18FPxJ0GkO75tXpLz4projtYVFsAvNgMBUVMM23EehP
	 aPSqhMcP44d+EgyOCNNEh/AYd7KdeB2fzb1l9U0XEfFa3/7/euT+u79JUilm2HS/e10e3
	 7SsAtZ9pjlu19SD7kBgSvdv+e33pPVJTCPhklz3Uml0CeBdqzNdBkeeTDc14xNI7j6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963506;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=IrxstbRDb9cMVKVT2e+Lc6AxCzk9ROUUGBhQft83l2w=;
	b=SIat4avtvHHR956carNx6lFosSzjtPADdPK/CSvtAuGf0Nw7aDeduivNnANABPBQ7NNN
	 i+GspH1tGN0jcVExGcer+IwG17gt+Qbsvh7hTzL9GGKBq1WKMF/z6+skhzXtDn6+es0fy
	 0tb3fE9nRXXkKvKBuNydG3fyLLJ1GNRUtPS6nEjCFsSqL7qBl3KG/QP5+28RGFsq7As44
	 JtQFg/rkUme2P/dB6Uwfebq9jM7CzY4H/sZ45zrzAFv0oyvXK0ET/BhmcYs9K/9IBmmVo
	 KG0sI1Cv/D9axbptduh64SZkzhTz6gXigZmAWeCH6CXKmNCGiNSqMA9cv2PMyU/Tidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=EMe1K+2n;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=JasJ62WA;
	arc=none smtp.remote-ip=54.240.11.163
Received: from a11-163.smtp-out.amazonses.com (a11-163.smtp-out.amazonses.com [54.240.11.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD02606A31A;
	Fri, 11 Dec 2026 04:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=EMe1K+2n;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=JasJ62WA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796963505;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Ticu56Kdzpv1trLuqU/pyzG4Dl0E4JJOezONofwlfxI=;
	b=EMe1K+2n7hU98kg8Q6hOjPf35xxgAa/WWEp7RGwhe4xEzYoefQq9YXTTd8/DP5BY
	630Kdb2gZmf/4xW0nqyQz5KDRWsQ/j1cp67pNjNdZFOEdDg81WOzW3HKUDyHWshHUwy
	QbmSCewEZcJ1dItnVIhrKIHnw+YM2SitV7pJnhEM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796963505;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Ticu56Kdzpv1trLuqU/pyzG4Dl0E4JJOezONofwlfxI=;
	b=JasJ62WAU/x/TZ7Mx7YcOEr43p7kHE2UE7rze6rySdashMr1Tqg/mNmMVkC/TRFN
	jpra0M37Vei4ZVwsGKq2l4+evZgV4ABrPihosceXgfdIgRRHEZhHuEfqCCH2W4tCO3v
	9j5Loa7JpXv4C68DfSRsD6Vb8Fx8vYp9zBCFcHC8=
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2635f1257-8c41961d-106e-416b-ad92-44090471db29-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 11 Dec 2026 04:31:44 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.11.163

Add support for the NLnet XiGuaPi V3, a Rockchip RK3568 board with
eMMC, a microSD slot, two RTL8211F Gigabit Ethernet PHYs and a PWM fan.

The first two patches register the vendor prefix and board compatible.
The third adapts KCrO's earlier board support for mainline. The carrier
schematic shows that the PCIe reference-clock, Wi-Fi and WWAN supplies
share an enable on GPIO0_D4. The DTS describes those supplies and adds
four fan cooling maps alongside the SoC's CPU cooling map.

The bindings and compiled DTB passed schema validation. Using the
existing U-Boot, the board booted Linux v7.4-rc6 from microSD into an
initramfs in two runs with the same DTB. Each Ethernet port negotiated
1 Gbit/s full duplex and served an HTTP status page when tested in turn.
Linux registered the ADC keys, four fan cooling bindings and a CPU
frequency cooling binding.

In the second run, with the shared GPIO proxy built in, all three
regulators reported enabled. The MT7925 PCIe device bound to mt7925e
and registered wlan0. The USB modem bound to rndis_host. The eMMC
negotiated 8-bit HS200 at 200 MHz and 1.8 V. A 4 KiB read succeeded
with the block device set read-only.

In a separate test, the board owner reported that Linux v7.4-rc6
cold-booted from eMMC with this DTB and the microSD card removed.

Codex assisted with the binding entries, the DTS adaptation, drafting
the patch text and collecting the validation results.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
  arm64: dts: rockchip: Add NLnet XiGuaPi V3

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
