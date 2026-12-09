Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844418;
	b=fnUvybdIYVH7AUBCMUgLvPpCtuiYEf8OMJaKa98Rw16rpm1lpDdXZmFa/ecFLYfIV0NQ
	 kYBzervT5DREUT8r1nEwWue+La7hG0Fq26+E1c0fsnxgNRgncQwgMRWyG4FiHebcUs3ZD
	 065fo8RYxHGor8PkzZrrkk25XIsGvDgfb23iTBjtujmTQyYcVvlS4j0c0Qb2dHGJu+HNx
	 bUSnofb7aFePtW9plr7ElDZpYAGqQPj2Fa+IIjL/N9hfc5VTdwbhaurtLGm4T93Uq8AI3
	 PgQnbkpV7fTpMEkz0Xdpz0D6yDw7RnqzO3w1jsoHXdTzCmIybhwB50hVJhJM/cIHcHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3rP8Zaly68pfeaTMoyPFtqEKB9Bu41FieUoXzgCfvsA=;
	b=jUfl/7iiqHqXPd9yWdvkIQ9rhxrBV6pjTstobxGPzc0s5e1rZ4HC09IOBOWd1A9DJ+Ur
	 o4nwqZTDUS/6ADq/Q/qr3PB5yUPNGy5fLtxwYKeQRvXEz86hPK5TcwSVevTtk8nxizPwH
	 +7CBZf2V6RPbi32CIh8mknqeKRd4lBwRfoPy70DUpxjJwmT2AoVlwvjDV2YgApH7Oed23
	 KEWmpc+2uTEu/4wGcHAe+eDjT3EEIYofJuCyzGcQZxvqk0YFbQec9vbeTlOn4tbr3WP1Q
	 UnBx7H398IGHio5Gi1sdOky4gVy0sbTHb9uKjP2SzGTFMwwxKMwLIFW2txykU7U5k6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AG9EE9PG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A8A606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A8A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AG9EE9PG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso921314f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844416; x=1797449216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rP8Zaly68pfeaTMoyPFtqEKB9Bu41FieUoXzgCfvsA=;
        b=AG9EE9PG3/HkFaBtkzzwlvB29e/X8yb9su1G4dGjvJTpyBYnXZEGeXRTQwisTWSnHb
         6mDNrsnDjVbTGinPpL1BFp0YiNIomgN4KH04f6j86SWPgEgIT+hsYa9VIXV8RjqOTGFi
         tgl1iuBr00q8/hHe9rJ+Zalodbr6UQtFoBBsQHU0tt4wmq7wwYaEzpSfwE3+KtPKPsB5
         cFj516iEnzzFtb/SdBj+iLF6gdegEi4/Y53CX5J/Tv/vE7198aT+CtRTrp8jZeMSS3M3
         jH0s2tb3KbSHTQBTbqRgyM4X8f8eAucyTuKHYeOGCNAY37wBdHQbTUIezjzGAxSeCxT4
         Q9MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844416; x=1797449216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3rP8Zaly68pfeaTMoyPFtqEKB9Bu41FieUoXzgCfvsA=;
        b=Uv0PL82Jw9bdPE8n+NWJN+vTE5ovdP59xksxSd+Pn1axV8Jwvg90tc/MVJeHMiJEAC
         syxUSajGMdnLZ7I98BiqHcytwsKZgIJfziqyFZ9GeZUdRbkc7TaXggLJminNdwbU9DsS
         PzeFU/KN/DRnpcjfElSxRWwWbmJvUtgHBKtqwE4W5eH3TJ4lL1DorWwxZ7ri85ZpeGAu
         rySleZtemRNjbBDOiNf3tMj97x7BSmfcCXBn1iWgouLM5/ENHFw8jGE28SCCiqGn5X8V
         //309JA3RtcmyKENP1VkaRcqqF8lLp0uXghPkXvwkuYyco3iCAxxEh39QCw1VLosdQ3x
         3mSQ==
X-Forwarded-Encrypted: i=1; AL+hErHJsI2VOmZmKs0t9eV2ubalHNuhWxlnOuUMpsAndzeb5yxOYoKB78jYH+w1+TinQ3yxuH0dN0UBca+zvqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uExHPfomNEpbjIUTb/8AkhXKnpE/df95lOXjd9cOlT/d6BPBVyk
	1pnynr66Sik3vJdPUvUx2Yq8ehLsdl9QaS0zfPc0mPXw9K9dp4a29fNh
X-Gm-Gg: AZFdTZf9iyI/PD8cPgp2i0kmAxi+XQtrwuCEf6T6e4TUe3Lp9UDsQA9EZY8BX3HM60m
	4j1LBZAfbLin2MaX+ETXocMl7egEf7yiO5JpUsxUUIi0VW4uMwCnwRExhbQPbkNLSs+pA23uLZB
	j8yY7QU/LeMebakGauNj6hZMJut7JBSSdKM60RNCme0GqeCyqHEn07E6Y3E6CHmd/6MvD/uqlW9
	xrhcMsQyQCr3+bjKxE7ePW4+bvgWrH1hyTcNLNboLlen+gar1I81serbmU8PLAZqVqQm87XrNn3
	wUu6PTUKDVfx5Sb2u4idnS0jTwlc6hnbD1NI5azHeP4I6/0loi39IBJVhxPm/JRdRN7BvJYEklR
	vXD/L28CPwKcMuIs4PUy8aa4njIZ4CVjoPVEOVWjUFBrSSKmA7XOI4R/Uq4fqIvo8e2nu2wvr7H
	l3VYVuq3gbzQQXWUi3sDMLZOZIUSwGfdzDe0bWE3tzgYxNX1NQNKCrVyfmV8I7/o1XgiTxqvfjB
	Ye+2Qn7JgXwQzpofZuV+Kg1zsa7fuykVjomOv7hL7GgEUKU7WoM/EzFbuDGQKYYxOVTzgCJqncu
	sj+eIPkPGfy6kYRyiBD9RGomvPBH3AheiFolgpMVBCivUJobLNCTwekbk+QBEU03+tIS8Zt4LKM
	48sSgREAa0UOcK5xK9Fdr0FTDfrHqJcZiSg==
X-Received: by 2002:a05:6000:200f:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4e048b6e64emr6234597f8f.9.1796844415703;
        Wed, 09 Dec 2026 11:26:55 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:55 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v25 00/15] net: pcs: Introduce support for fwnode PCS
Date: Wed,  9 Dec 2026 20:26:24 +0100
Message-ID: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This series introduce a most awaited feature that is correctly
provide PCS with fwnode without having to use specific export symbol
and additional handling of PCS in phylink.

At times there were 2 different implementation (this and the one
from Sean) but Sean agreed that this can be picked and used in favor
of his implementation as long as his case with race condition is
correctly handled.

---
First the PCS fwnode:

The concept is to implement a producer-consumer API similar to other
subsystem like clock or PHY.

That seems to be the best solution to the problem as PCS driver needs
to be detached from phylink and implement a simple way to provide a
PCS while maintaining support for probe defer or driver removal.

To keep the implementation simple, the PCS driver devs needs some
collaboration to correctly implement this. This is O.K. as helper
to correctly implement this are provided hence it's really a matter
of following a pattern to correct follow removal of a PCS driver.

A PCS provider have to implement and call fwnode_pcs_add_provider() in
probe function and define an xlate function to define how the PCS
should be provided based on the requested interface and phandle spec
defined in fwnode (based on the #pcs-cells)

fwnode_pcs_get() is provided to provide a specific PCS declared in
fwnode at index.

A simple xlate function is provided for simple single PCS
implementation, fwnode_pcs_simple_xlate.

A PCS provider on driver removal must call fwnode_pcs_del_provider()
to delete itself as a provider.

---
Second PCS handling in phylink:

We have the PCS problem for the only reason that in initial
implementation, we permitted way too much flexibility to MAC driver
and things started to deviate. At times we couldn't think SoC
would start to put PCS outside the MAC hence it was OK to assume
they would live in the same driver. With the introduction of
10g in more consumer devices, we are observing a rapid growth
of this pattern with multiple PCS external to MAC.

To put a stop on this, the only solution is to give back to phylink
control on PCS handling and enforce more robust supported interface
definition from both MAC and PCS side.

This series introduce handling of PCS in phylink and try to deprecate
.mac_select_pcs.

Phylink now might contain a linked list of available PCS and
those will be used for PCS selection on phylink_major_config.

MAC driver needs to define pcs_interfaces mask in phylink_config
for every interface that needs a dedicated PCS.

These PCS needs to be provided to phylink at phylink_create time
by setting the .fill_available_pcs and .num_possible_pcs in phylink_config.
Helpers to parse PCS from fwnode are provided
fwnode_phylink_pcs_count() that will return the count of PCS entries
described in the firmware node and fwnode_phylink_pcs_parse() that will
fill a preallocated array of PCS pointer with the actual available PCS
(ignoring the one that still needs to be probed).

phylink_create() will fill the internal PCS list with the passed
array of PCS. phylink_major_config and other user of .mac_select_pcs
are adapted to make use of this new PCS list.

The supported interface value is also moved internally to phylink
struct. This is to handle late removal and addition of PCS.
(the bonus effect to this is giving phylink a clear idea of what
is actually supported by the MAC and his constraint with PCS)

Phylink starts with the MAC interface modes that do not require a
dedicated PCS. It then adds the modes listed in pcs_interfaces that
are supported by an attached PCS.

PCS removal is supported by forcing a mac_config, refresh the
supported interfaces and run a phy_resolve().

PCS late addition is supported by introducing a global notifier
for PCS provider. If a phylink have the pcs_interfaces mask not
zero, it's registered to this notifier.

PCS provider will emit a global PCS add event to signal any
interface that a new PCS might be available.

The function will then check if the PCS is related to the MAC
fwnode and add it accordingly.

A user for this new implementation is provided as an Airoha PCS
driver. This was also tested downstream with the IPQ95xx QCOM SoC
and with the help of Daniel also on the various Mediatek MT7988
SoC with both SFP cage implementation and DSA attached.

Lots of tests were done with driver unbind/bind and with interface
up/down also by adding print to make sure major_config_fail gets
correctly triggered and reset once the PCS comes back.

The dedicated commits have longer description on the implementation
so it's suggested to also check there for additional info.

It's worth to mention that OpenWrt is currently using this on
Mediatek SoC and QCOM ipq807x/ipq60xx/ipq50xx and Airoha are
already ported in staging tree for testing.

Also realtek is using this and proved to correctly work.

---
Due to the introduction of Sashiko and the introduction of
the notifier, a major reorg of the different scenario and capabilities
parsing was needed. This is to make the bot happy (in theory, but
it never is) and try to improve the state of the code by
moving the capabilitis parsing to a centralized place trying to
address all the scenario in one place.

---

Changes v25:
- Better handle RCU sync for no PCS implementation
- Improve error message validation on create
- Add details for fill_available_pcs
- Return error for fwnode_phylink_pcs_count
- Better handle AUTONEG tracking and disable advertise
- Better handle SFP on PCS remove/add
- Protect access to pcs_state
- Improve example for fwnode_phylink_pcs_count
Changes v24:
- Rebase onto net-next
- Share PCS selection between validation, in-band capability queries
  and major configuration. Exclude modes that require a PCS from the
  supported interface mask until a matching PCS is attached, while
  allowing in-band ports to be created before their PCS is available.
- Use the common capability update path during creation and refresh.
  Preserve existing Base-T reporting for fixed links where possible,
  and fall back to other validated modes with the exact speed and duplex.
  Clear stale capabilities when validation fails.
- Refresh SFP cage capabilities on PCS list changes. Publish optical
  module capabilities only after successful configuration, preserve
  alternate usable interfaces when the active one disappears, and
  defer insertion only while a required PCS may still become available.
- Preserve explicit ethtool requests to re-enable advertisements for
  temporarily unavailable modes. Apply interface changes and retry
  failed configurations through resolve, and use the PHY's current
  interface during forced reconfiguration even while its link is down.
- Make the PCS provider header self-contained and clarify the consumer
  setup, PCS ownership and teardown rules in the documentation.
- On AN7581, run SerDes bring-up only when the interface changes and
  cache the new interface after successful bring-up. Force writes to
  clear pending USXGMII interrupt status, report link down for unknown
  10GBASE-R speed encodings, and correct the TXPLL SSC delta fields
  and the two-lane JCPLL LDO field mask.
v23: https://lore.kernel.org/r/20261129230558.612526-1-ansuelsmth@gmail.com/

Changes v23:
- Rebase onto net-next at 8b5aba6d328e.
- Wait for RCU readers on teardown even if the active PCS
  was already cleared. Share PCS attachment and teardown helpers and
  serialize ownership changes across phylink instances.
- Validate pcs_interfaces, num_possible_pcs and fill_available_pcs
  together in phylink_create(). Limit PCS additions to the supported
  interface mask to modes selected by pcs_interfaces.
- Track provider ownership on first lookup, require stable PCS instances
  from the xlate callback, use unsigned reference indexes and document
  lookup errors, RTNL requirements and provider resource lifetime.
- Drop the saved phylink firmware node and fwnode_pcs_get_from_provider().
  Rescan with fill_available_pcs() on provider add and remove. Serialize
  list updates with initialization and teardown, and detach departing
  PCS synchronously even when a rescan fails.
- Move PCS list and interface helpers into the initial PCS patch. Put
  in-band capability queries and initial major configuration under the
  state mutex, and validate an attached PHY with its mutex taken first.
- Add deferred SFP insertion and retry optical module insertion when a
  PCS becomes available.
- Retain raw SFP capabilities and EEPROM limits during recalculation.
  Clear cached capabilities after failed insertion, invalidate stale
  modes after PCS removal and check a replacement PCS's in-band
  autonegotiation mode. Reconfigure when the SFP signal returns after
  losing the PCS while the signal was down.
- Track user pause restrictions on links without a PHY. With a PHY,
  revalidate phylib's current advertisement, retain pause changes across
  PHY speed down and speed up, and complete EEE clock setup before
  publishing PHY-derived state.
- Update the PCS documentation for rescans, deferred insertion and
  advertisement ownership. Update commit descriptions, local variable
  ordering and networking comment formatting.
v22: https://lore.kernel.org/r/20261117123956.11981-1-ansuelsmth@gmail.com/

Changes v22:
- Rebase on top of net-next (no idea why patchwork reported failed to apply...)
Changes v21:
- Add fixes tag for the RCU patch
- Preserve user-disabled ethtool advertising during capability
  updates and SFP interface selection.
- Add additional kconfig select for Airoha PCS and Airoha Ethernet
- Fix wrong rcu_assign_pointer NULL in RCU patch
- Use "pcs-handle-names" as already defined (instead of "pcs-names")
- Skip phylink_pcs_disable if already disabled
- Skip phylink_major_config if phylink disabled
- Better handle capabilites from phylink_parse_mode and phylink_parse_fixedlink
- Set link_failed on late attach so that resolve is triggered 2 times
- Improve description of fwnode_pcs_get_from_provider()
- Improve capabilities tracking for PHY and SFP scenario
- Add variant for __phy_get_rate_matching
Changes v20:
- Fix double declaration error in Documentation
- Drop mutex from patch 8 for validate_mac_and_pcs
- Correctly use non lock version in __phylink_validate
Changes v19:
- Rebase on top of net-next
- RCU protect phylink from pcs struct
- Fix dead-lock on phylink_validate
- Handle possible PCS provider returning NULL (protective coding)
- Improve capabilities handling refresh
Changes v18:
- Improve handling on late PCS addition
- Fix wrong comment on airoha PCS driver
- Rebase on top of net-next
Changes v17:
- Rebase on top of net-next
- Add Review tag for DT patch
- Recalculate capabilities on late removal/attach
Changes v16:
- Rebase on top of net-next
- Add Tested-by tag
- Add ACK for airoha ethernet patch + nit fix
Changes v15:
- Rebase on top of net-next
- Fix Coccicheck  warning
Changes v14:
- Fix deadlock when fill_available_pcs fails
- Move notifier and fill down after resolve disable bit is set
- Fix kconfig description
Changes v13:
- Fix regression in fwnode_pcs_get_from_pcsspec from v12
- Fix reverse lock for phy_lock and state_mutex
- Better handle lock in phylink_validate_mac_and_pcs and inband
- Fix wrong pointer to fwnode_pcs_add_provider notifier
- Fix compilation error for new C type in pcs_provider_notify
Changes v12:
- Fix kdoc for function
- Rework PCS provider add and delete to be provider driven (instead of
  relaying on scan of fwnode every time) (this also handle
  multi PCS scenario)
- Even further rework state mutex locking for concurrent pcs list
- Restore MAC supported_interfaces validation in phylink_create()
  wrongly dropped.
- Use get/put for fwnode reference
- Fix possible unment depndency for FWNODE_PCS
- Fix almost impossible problem for PCS calibration
- Hold rtnl with PCS deletion
Changes v11:
- Rework PCS release to notifier way (fix race as pointed out by bot)
- Add Ack from Lorenzo for Airoha Ethernet driver
- Introduce devm variant for pcs_provider_add
- Better support firmware node reference for PCS late attach
- Better protect list iteration with state mutex
- Minor fixup to airoha pcs driver (flow control fixup)
- Rebase on top of net-next
Changes v10:
- Minor code cleanup and fixes as suggested by bot
- Drop devlink patch
- Add reviewed by tag
- Configure old_link_state on PCS release
- Unlink PCS on error in phylink_create()
- Use list_add_tail
- Fix typo in Airoha PCS driver
- Update phylink migration guide
- Better handle late PCS attach (idempotent function and
  add unser state_mutex)
- Use dedicated lock in Airoha ethernet driver
Changes v9:
- Rebase on top of net-next/main
- Drop early verification of supported_interface
  (it can also be provided by get_capabilites MAC OP)
Changes v8:
- Back to RFC (net-next closed)
- Address additional bug reported by Sashiko bot
  - Better handle priv interface for Airoha PCS driver
  - Better handle locking for modifying the PCS list in
    phylink code
  - Improve fwnode_phylink_pcs_parse() parsing on -ENOENT
  - Better handle error condition in phylink_create()
  - Turn down the link when current PCS is released
- Fix compilation warning caused by copy paste error
Changes v7:
- Address all the bug from the Sashiko bot
- Rename .num_available_pcs to .num_possible_pcs
- Link PCS in phylink_create()
- Correctly unregister the notifier on phylink_destroy()
- Introduce fwnode_phylink_pcs_count()
- Better handle locking in phylink for PCS handling
- Better handle unavailable PCS at phylink_create() time
- Improve Documentation file
- Other minor fixes to address suggestion from bot
- Rebase on top of net-next
Changes v6:
- Rebase on top of net-next
- Add Documentation files
- Add fw_devlink patch
- Fix some comments typo
- Rework the airoha_eth.c implementation with new multi serdes code
- Extend PCS code with PCIe and USB support
- Align schema to new property
Changes v5:
- Rebase on top of net-next
- Use the new force_major_config
- Reword some comments and commit description
- Return -ENODEV instead of -EPROBE_DEFER to perevent race condition
- Drop phy_interface_copy patch (Russell pushed an equivalent version)
Changes v4:
- Move patch 0002 phy_interface_copy to 0002 (fix bisectability
  problem)
- Address review from Lorenzo for Airoha ethernet driver
- Fix kdoc error with missing Return (actually missing : before Return)
- Fix UNMET dependency reported error for CONFIG_FWNODE_PCS
- Revert to pcs.c instead of core.c (due to name conflict with other kmod)
- Fix clang compilation error for Airoha PCS driver
- Add missing inline function to pcs.h function
Changes v3:
- Out of RFC
- Fix various spelling mistake
- Drop circular dependency patch
- Complete Airoha Ethernet phylink integration
- Introduce .pcs_link_down PCS OP
Changes v2:
- Switch to fwnode
- Implement PCS provider notifier
- Better split changes
- Move supported_interfaces to phylink
- Add circular dependency patch
- Rework handling with indirect addition/removal and
  trigger of phylink_resolve()

Christian Marangi (15):
  net: phylink: make PCS phylink instance access RCU protected
  net: phylink: keep and use MAC supported_interfaces in phylink struct
  net: phylink: introduce internal phylink PCS handling
  net: pcs: implement Firmware node support for PCS driver
  net: phylink: make phylink_validate state locked
  net: phylink: add capabilities helpers and track modified advertising
  net: sfp: support deferred module insertion
  net: phylink: support PCS provider release
  net: phylink: support late PCS provider attach
  net: Document PCS subsystem
  MAINTAINERS: add myself as PCS subsystem maintainer
  net: phylink: add .pcs_link_down PCS OP
  dt-bindings: net: pcs: Document support for Airoha Ethernet PCS
  net: pcs: airoha: add PCS driver for Airoha AN7581 SoC
  net: airoha: add phylink support

 .../bindings/net/pcs/airoha,pcs.yaml          |  261 ++
 Documentation/networking/index.rst            |    1 +
 Documentation/networking/pcs.rst              |  265 +++
 Documentation/networking/sfp-phylink.rst      |   44 +-
 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/airoha/Kconfig           |    2 +
 drivers/net/ethernet/airoha/airoha_eth.c      |  203 +-
 drivers/net/ethernet/airoha/airoha_eth.h      |    5 +
 drivers/net/ethernet/airoha/airoha_regs.h     |   12 +
 drivers/net/pcs/Kconfig                       |    8 +
 drivers/net/pcs/Makefile                      |    3 +
 drivers/net/pcs/airoha/Kconfig                |   17 +
 drivers/net/pcs/airoha/Makefile               |    7 +
 drivers/net/pcs/airoha/pcs-airoha-common.c    | 1323 +++++++++++
 drivers/net/pcs/airoha/pcs-airoha.h           | 1311 ++++++++++
 drivers/net/pcs/airoha/pcs-an7581.c           | 2115 +++++++++++++++++
 drivers/net/pcs/pcs.c                         |  317 +++
 drivers/net/phy/phy-internal.h                |   22 +
 drivers/net/phy/phy.c                         |   11 +-
 drivers/net/phy/phy_device.c                  |    8 +-
 drivers/net/phy/phylink.c                     | 2037 ++++++++++++----
 drivers/net/phy/sfp-bus.c                     |   16 +
 drivers/net/phy/sfp.c                         |   17 +
 drivers/net/phy/sfp.h                         |    1 +
 include/linux/pcs/pcs-provider.h              |   92 +
 include/linux/pcs/pcs.h                       |  144 ++
 include/linux/phylink.h                       |   37 +-
 include/linux/sfp.h                           |   10 +-
 28 files changed, 7745 insertions(+), 553 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
 create mode 100644 Documentation/networking/pcs.rst
 create mode 100644 drivers/net/pcs/airoha/Kconfig
 create mode 100644 drivers/net/pcs/airoha/Makefile
 create mode 100644 drivers/net/pcs/airoha/pcs-airoha-common.c
 create mode 100644 drivers/net/pcs/airoha/pcs-airoha.h
 create mode 100644 drivers/net/pcs/airoha/pcs-an7581.c
 create mode 100644 drivers/net/pcs/pcs.c
 create mode 100644 drivers/net/phy/phy-internal.h
 create mode 100644 include/linux/pcs/pcs-provider.h
 create mode 100644 include/linux/pcs/pcs.h

-- 
2.55.0

