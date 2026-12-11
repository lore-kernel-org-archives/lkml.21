Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967528;
	b=OK9kZf/2E3tVm8/8vidvPx14AdMhOul3dsJo05P9jYJcv1C4/cARiWJtfIxNyp0bd8PA
	 WbqzHxYSf0wUcvuZPXIumCLS+8PkSO1oGdB/PT5vV+lkusn3KXWyz98bSfqRY/mYJFpcq
	 yJUIqufb9DyqcGwObCRknRQm7PfNZq2cteFWO92es8K8tZ9MFT/jDfSFJ87Jesa+VK2NB
	 02ybFNfjYzdXt84DujOd1FWKqRcZszOJxrCdP/Z1py8jjaWg7aKpQwyaypfhkLkZfPjXi
	 75VT9Njd3vT2aBdHbHn7u3iVyWBkIbn9bSFBO7xDNj0BalxfxQND2+DnrRocqN5KjOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967528;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=JfVEII/U59/3WKcdDmuWT1Vhnth/F1O6gva5Xwrzom8=;
	b=K5ISQziYyk97baXiKySP71ge1DaDQJCR4lplYCo9VPgv3OWDEWtHw8uicQP5D2NLGQwP
	 X/BBZuFz9PvQhfDc3AaiVRJD3K9XeS4n3RjdxBf0mY9occJbHhsS/7fVAzFPjEffRZdFu
	 VJcW4FkGCB0aAyzrNDtxoX4QcY77yKU7F8MAVLvYNPvV3NEvv61dTPfQLQy5rb7ZCno4O
	 yaj6fzCvbN1iLXLNe/nf2Ic7SBvq7jSqtltXCYKXYnRxRn108q+1fQ9pns9yFXtZdY9s5
	 djjD6oogRB4SddD0m64np3g8JG2RJFGJWQ8PadNhh8qauY1SoujR6KNp2lESUI2uHKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=jtSZiZj8;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n0SC0rEm;
	arc=none smtp.remote-ip=54.240.11.147
Received: from a11-147.smtp-out.amazonses.com (a11-147.smtp-out.amazonses.com [54.240.11.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC34606A31D;
	Fri, 11 Dec 2026 05:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=jtSZiZj8;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n0SC0rEm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967527;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=NEadQoifJT7RE0fF+bPJGFonAU4ANp3gs5dTS6d47Q4=;
	b=jtSZiZj8sOex4wB/ln4hxrJTH5CvR4bB6plsj5vY2hDby+83uqSh7TucFWC1lICU
	hVo3wYHjKLwExXT94VNPnobYOuwzZkPIGhjF4TspNTru5wujcvT8G6cO3cx6XOzFRx9
	sdGYCg4btPYpt7VQDvo/43NS+oR6q56aoJ66eLiM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967527;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=NEadQoifJT7RE0fF+bPJGFonAU4ANp3gs5dTS6d47Q4=;
	b=n0SC0rEmLmLfMAJz6kISRUYVJX51vQiDW16yt04bbXfURM7bBTyiuiTEisoYkbCP
	qE/EJrcQj8zqnRqTMJpa6eyax1oX0CSnmbOdquQoFTyql6iiukEOU+5c3tEQBPLckF4
	N+9+RF//msabb5WpK+DKkyGqRrN7ozj9IqRNiAbM=
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 05:38:46 +0000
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
X-SES-Outgoing: 2026.12.11-54.240.11.147

Add support for the NLnet XiGuaPi V3, an RK3568 board with eMMC,
microSD, two RTL8211F Gigabit Ethernet PHYs, HDMI and a PWM fan.
The series registers the vendor prefix and board compatible, then
adapts KCrO's earlier board support for mainline.

Changes since v1, all in=
 patch 3, following review by Sashiko:

- Mark the PCIe reference-clock =
supply, vcc3v3_pi6c, as both
  regulator-boot-on and regulator-always-on. =
The three supplies
  sharing GPIO0_D4 now request the same initial enable =
state.
- Enable i2s0_8ch, the CPU DAI referenced by the HDMI sound card.
- Replace regulator-always-on with regulator-boot-on on vcc3v3_sd.
  This keeps card power on at probe and allows the MMC core to
  power-cycle the card during recovery.

The bindings and compiled DTB =
passed schema validation. The existing
U-Boot loaded Linux v7.4-rc6 and the=
 v2 DTB from microSD into an
initramfs. The card ran in 4-bit SD High Speed=
 mode at 50 MHz and
3.3 V. The DTB read from the read-only card matched the=
 build hash.
UHS-I voltage-switch recovery remains untested.

All three shared-enable regulators reported enabled, and the deferred
probe list was empty. The PCIe MT7925 bound to mt7925e and registered
wlan0. The USB modem bound to rndis_host. The Ethernet port used for
the retest negotiated 1 Gbit/s full duplex and served an HTTP status page.
The eMMC negotiated 8-bit HS200 at 200 MHz and 1.8 V, and a 4 KiB read
succeeded with the block device set read-only. In a separate test, the
board owner reported a successful cold boot of Linux v7.4-rc6 from
eMMC with this v2 DTB and the microSD card removed.

The RK3568 HDMI sound card registered with fe400000.i2s as its CPU
DAI. On a second run with the same kernel and DTB, aplay played
48 kHz, 16-bit stereo PCM. The hardware pointer advanced throughout
seven consecutive RUNNING samples. The listener heard all three
segments: a low tone, a higher tone and the two tones together.

Codex assisted with the bindings, DTS changes, patch text and test
data collection.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
  arm64: dts: rockchip: =
Add NLnet XiGuaPi V3

Link to v1: https://lists.infradead.=
org/pipermail/linux-rockchip/2026-December/082419.html
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
