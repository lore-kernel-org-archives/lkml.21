Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691894;
	b=SxTvCO6JxsRE5D5MsRjKK3lqz30RP8fvOfMUatFXFNpE+UPfiIV6r1efyhceaAmQ1NXR
	 vwH9sx/TlpZkKW4qklQQAFAhNKFZYgJT8R2EMmcmlQUmvXDT1yGbw4/U3janbNPendEJb
	 d9l7VqgshbIaOpc4aZzopD0vbz+qoQVV00EzJUtHelamZiT8EzWrBcdzLar7rdPdOz10b
	 /+2ybSUhXg7Y8saitjUSc6RBXfzegPwOaVthuTJHoPRTgW5V1VKE4QpJaHKzpTuMekMXz
	 Ix9yDVNAMrJRVFoUm7PazLk5asyT/53E1WfA0B2exdp0w3UBpKMFFUA522o5l8A+Eww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xDYOJu5kZsbTKaEmVqKYZUQqdR1nbJVLVZnrzvtFi9w=;
	b=tZf2kiVRT9yNkTlX0N98KVLRqFTTe4Zf64ohWzEtjFBzi+mje8kBfwkWl9Nv61keHXKG
	 5vkHq9tOIfE4hTB/OhA2Qm6Wr/tRVY/xVO3CYMO00A+kS3nTREy9C3sc5po65DbpPwfGN
	 wrpTmMJ/gsn/6EMl8++1RwHwwEByqWXtWkjTRh+QRSr/ca0MdJ4oIoJeDHXjeEkdpTfFo
	 TRqbQ2VHzzxPPtdNz9mQH74/CbF6V9148neRTueLTmN6CzSs6fBAoSargeLifTcRaTNAn
	 6YRp25XmCZ2wOFaIpac+CYaCej2nTjfYlNt0Fmo76Zp5PL1wit84ZH5i6CzlsAxg+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IA5IO6Qp;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C115D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C115D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IA5IO6Qp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so486366eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691893; x=1797296693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xDYOJu5kZsbTKaEmVqKYZUQqdR1nbJVLVZnrzvtFi9w=;
        b=IA5IO6QpKLmIM1roEgOM9wx8e4P9CBy+5bsNppiQRz8ZWTTycisJcexuvHwt8eKRoy
         EpLYXpxfXWsA62TbmF+h9hh7EyOBmSzyQuz4uUmdcpXAjyUaSo2PJEvh89SL8tRe1Xiw
         TaWCl9qrYHzD2CkpbFJ1C2PyZA7s5W36HffZ+Fopm9k+HtQOYfGTQR+np7mURIsK0btQ
         RC+UkGgXzViIOheY+axwNM6Mr5uiIpyDwUeW3b3AWfuUPObhLWci5UkUlKrn2Ri0/1pU
         LCLfLkSJFyRDqSRkIv5u9skTFOhX9niDnLtroi7F19ajgaxc9OdLJc+5xcokmA4qu8yQ
         oiAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691893; x=1797296693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDYOJu5kZsbTKaEmVqKYZUQqdR1nbJVLVZnrzvtFi9w=;
        b=IGm+44D/VjXplQEdW+zO1Mxga2z8X8Yd24EC9dw2v4SFQLH6jeW+ldx5jRfKEdsQB1
         yArImepi04iXmpLl0z+wY9crxXh40ghVsoq4vHrgL5YSknfKDJoDhVKmmf4PFPm3jZPV
         gMvhgrLCD2lcWxutUIYi3M+MRKUuNUey58bmwwVWid41c5PHo7p3ufV0bLPsPadIkx2W
         0oPPRWqeP+SySoWxBhPF8VxgWGzZxIjK8ITcF+BXHk4UWnVB5yUlkyuzcYanS+wbl54/
         XJLXgpDN5HvpRHsV+Mju7LW9bOzmygxdeSK5UzJ1Pzt3feA051tXbWQtO6jFYJni8o27
         SXsw==
X-Forwarded-Encrypted: i=1; AL+hErGMwtVX+HUarY9IdT7d+lpWmvoTm1FKVjTxaRPCEZI5LhJmMoisY03HB+Ul216vIjT/un3Wbyp/b3FeXRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb2xQn8901v/1G97aW3kw6vxDYQ5AdfhxMpRvP0oTLjczduZgr
	zQDLuDrIi3h16YbG90okaEDl2YW1aGsSTK+Us2keBaG2EbjOfOoum5sT
X-Gm-Gg: AZFdTZeH5EdXrdFzF+tfKS58oEkpCzu/P/1xtg4ShZQRdRkcTD/BJok/kAwET2fXdbT
	4WqOVWtJ8DjhDMD15HoTFodCbKDzwAeH8QtWK04oGQvE+KWtRo2naISTy3vOXFqpPJDN46S5Ph+
	+q5T5MDaeFvwGmuDoYzNE1GSimMEj23jX/zM/8mcpPaIC1Aqx5hYGb/eS4q72SjQGyq1WaM00eD
	XJvlR+SP3kztk+L2JPd0/RSXK4zAqGp9hpDjnLukj9AJLSZFQGzuRlO/shIRr8kTo3qbGs7chH0
	xBobZ2wnlryTMSBIXqfFkfQVTcisOHXj17Im9aufiwef+5+/oom6zo9TMre1b1yGL8FGScGMmMT
	bu3CdL2Kw8rYiCxy4zg6eJKgwTaqHLNXN+ThMeL5ne7F65eEiDeh9pHZhD1JNzUSNjzXCbAhSna
	yiyAO/VObA07zTZcQMHtD0g6HZHVzJTCf3o2iXg0Li5YoeP2Wu8zleHpFufAohKhCx97ohfKRRS
	x6FlF83g6GLuSJR6UcErbAlDgDZ0py0B+OOaO8KzsxxihkuJhGNPLeBnnHbagFCL156+KSwjEeh
	860BrGrs/A==
X-Received: by 2002:a05:693c:87d2:20b0:385:8aea:11bf with SMTP id 5a478bee46e88-38752191203mr11911693eec.41.1796691892419;
        Mon, 07 Dec 2026 17:04:52 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:51 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 00/10] net: au1000: Bug fixes
Date: Mon,  7 Dec 2026 17:04:38 -0800
Message-ID: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

This series fixes RX descriptor recycling, receive filtering, MDIO error
reporting, TX ring synchronization, MAC/PHY lifecycle ordering, and TX
bounce-buffer bounds in the Au1xxx Ethernet driver. It also adds the
LAN83C183 PHY resume delay needed for MII clock recovery on the MTX-1.

Changes in v6:
- Clarify patch 5's AI attribution and move its earlier harness results
  below the patch separator. Identify the locked-copy comparison and
  the oversized-frame test's dependency on patch 10.
- Keep an administratively down PHY suspended across system resume in
  patch 9. Restore PHY configuration and power on the next ifup.
- Attempt PHY power-down after failed initialization or resume before
  gating the MAC. Preserve the original error.
- Record the MTX-1 reopen hang and distinguish the hardware tests from
  the PM and alias cases found by inspection and review. Repeat the
  hardware and sanitizer campaigns, including a direct BMCR check.

Changes in v5:
- Add Simon Horman's Reviewed-by to patches 1-8 and 10. Patch 9 has
  changed and does not carry his tag.
- Mark every PHY registered on the MAC's MDIO bus as MAC-managed for
  system sleep, including unattached aliases. Prevent independent bus
  PM from powering down the physical PHY before the MAC stops or
  accessing MDIO after its clock is gated. Manage the attached PHY once
  rather than issuing duplicate power/reset operations through aliases.
- Reinitialize and resume the attached PHY after system sleep even when
  the interface is down, then reset and clock-gate the MAC again. Leave
  the IRQ and PHY state machine stopped for an inactive interface.
- Allow ifdown/ifup recovery after a failed system resume: skip
  phy_stop() for an already halted PHY and restore netdev presence after
  freeing the IRQ. Initialize the PHY on open so the next ifup retries
  both initialization and resume without requiring driver rebind.
- Extend the PM reproducer with alias ordering, lost PHY configuration,
  and initialization/resume error recovery. Rebuild and repeat MTX-1
  boot, Ethernet lifecycle and device-PM regression testing.

Changes in v4:
- Correct the PHY-disconnect commit message: the attachment path uses
  polling, so describe device/module reference leaks and the stale
  netdev attachment instead of surviving PHY interrupts. Document the
  existing repeated-reset hazard after register_netdev() failure.
- Narrow the TX critical sections to descriptor reservation and final
  publication. Copy and pad the packet outside the IRQ-disabled lock.
  Clear TX_T_DONE and advance tx_tail before dropping the lock when
  submission reclaims a completed descriptor, preventing double reclaim
  by a completion interrupt during the unlocked copy.
- Document that the SMSC PHY driver must bind before MAC attachment.
  The tested early-boot configuration uses CONFIG_SMSC_PHY=y; loading
  smsc.ko after genphy has attached does not replace that binding.
- Add the LSI/SEEQ OUI/model comment and document that the LAN83C183 PHY
  ID is shared with the L80227, which receives the same conservative
  resume delay. L80227 hardware remains untested.
- Add MAC-managed system-sleep callbacks. Explicitly stop and quiesce
  MAC RX/TX before stopping the PHY, including PHY states without a
  link-down callback. Restore the PHY before MAC initialization on
  resume. Handle inactive interfaces and keep failed resumes detached
  with the MAC reset; prevent IRQ-disable nesting on a subsequent retry.
- Move the link-down quiesce wait outside the device lock and use a
  sleepable wait with local interrupts restored. Retain existing atomic
  waits in the duplex-change and reset paths.
- Extend validation with TX/PM sanitizer harnesses, simultaneous TX/RX
  traffic, RX-stop descriptor observations, and device suspend/resume
  tests on MTX-1.

Changes in v3:
- Drop the no-platform-data MAC-address patch: in-tree platform devices
  always supply platform data, so this is defensive hardening rather
  than a fix for an in-tree configuration.
- Drop the buffer descriptor free-list insertion patch: the affected
  list is only rebuilt during teardown and is never consumed again.
  The series now contains 10 patches instead of 12.
- Distinguish MDIO write-completion timeouts from pre-write busy
  timeouts in the diagnostic message.
- Clarify that the LAN83C183 recovery-delay patch and the following
  au1000 MAC/PHY sequencing patch are both required to fix MTX-1 reopen.
  Keep the PHY patch first so its delay is available to the MAC fix.
- Remove the unreachable initialization-error branch and PHY rollback
  from au1000_open(). Correct the commit message to distinguish the new
  synchronous PHY resume from the existing initialization-before-
  phy_start() ordering, and reconcile the reset comments.
- Expand the TX bounds-check commit message to cover plain AF_PACKET
  sendmsg(), PACKET_TX_RING, and oversized software-GSO segments.
- Rebuild the kernel and root filesystem and repeat MTX-1 regression
  testing after the review changes.

Changes in v2:
- Rebase onto net.
- Reset the MAC after PHY/MDIO teardown, and avoid MAC control accesses
  when its clock is already disabled.
- Use sleepable polling for MDIO write completion.
- Advance tx_tail when submission reclaims a completed TX descriptor,
  and consume transmitted skbs outside the lock with an IRQ-safe helper.
- Restore receive filtering before enabling RX, with the address-list
  and device locks held to keep the programmed filter consistent.
- Resume the PHY synchronously before MAC initialization, clear cached
  link state on open, and use acknowledged link/duplex state under the
  device lock. Place the LAN83C183 recovery-delay patch before this fix.
- Add a TX length check to prevent overflowing the DMA bounce buffer.

Testing:
The MIPS kernel was rebuilt with the existing MTX-1 Buildroot initramfs
and the separate Alchemy PROM Ethernet-address fix. The boot
configuration used CONFIG_MIPS_AU1X00_ENET=y, CONFIG_SMSC_PHY=y and
CONFIG_PM_DEBUG=y.

MTX-1 passed all 11 smoke checks, including 15 down/up cycles across
normal, promiscuous and all-multicast modes, opened/closed and
never-opened removal and rebind, and five device-PM cycles. The MAC
clock stayed gated after the down and never-opened cycles. The final
ping received 10 replies and the kernel-log scan reported no findings.
A sixth device-PM cycle checked the LAN83C183 BMCR directly with the
interface down. BMCR was 0x3800 before and after freeze, with
BMCR_PDOWN set both times. Ifup restored connectivity. The tests used
pm_test=devices with freeze. Platform suspend-to-RAM was not tested.

The host PM harness passed nine ASan/UBSan test groups. The v5 baseline
failed the down-interface resume check and the four injected PHY
initialization and resume cleanup cases. Only address 31 bound to the
SMSC driver on the MTX-1. The bound-alias case and transient PHY errors
were exercised in the host harness.

The TX harness passed 432 ring, copy, padding, IRQ-state and completion
cases under ASan/UBSan, plus the descriptor-busy case and the oversized
frame case for patch 10. A 20-second bidirectional iperf3 run delivered
14.5 Mbit/s TX and 42.5 Mbit/s RX. RX missed-frame errors increased by
two. TX and RX FIFO errors stayed at zero.

A logging-only kernel captured 44 RX descriptor snapshots across 11
stops during duplex changes under incoming traffic. Nine descriptors
had advanced addresses with EN set and DN clear before stopping; all
nine had DN set after the existing 10 ms wait. The reported state with
an advanced address and DN clear after stopping was not reproduced.
This finite MTX-1 test does not establish behavior for every silicon
revision or link-loss timing; no RX reload change was made for that path.

Full AF_PACKET overflow triggers and hardware fault injection were not
exercised.

Sashiko AI review identified issues addressed in the revisions. OpenAI
Codex assisted source and datasheet analysis, code and changelog
revisions, patch consolidation, test harnesses and regression testing.

Florian Fainelli (10):
  net: au1000: recycle RX descriptors on allocation failure
  net: au1000: clear all-multicast mode when restoring hash filtering
  net: au1000: disconnect the PHY before freeing the MDIO bus
  net: au1000: report MDIO transaction timeouts
  net: au1000: serialize TX completion with packet submission
  net: au1000: restore receive filtering before enabling RX
  net: au1000: restore RX buffer addresses when restarting the MAC
  net: phy: smsc: wait for LAN83C183 power-down recovery
  net: au1000: keep the MAC stopped until the PHY link is ready
  net: au1000: reject frames larger than the TX bounce buffer

 drivers/net/ethernet/amd/au1000_eth.c | 280 ++++++++++++++++++++++----
 drivers/net/phy/Kconfig               |   2 +-
 drivers/net/phy/smsc.c                |  27 +++
 3 files changed, 264 insertions(+), 45 deletions(-)


base-commit: 145480b28ca82e9fae789427cc4569e596515a32
-- 
2.53.0

