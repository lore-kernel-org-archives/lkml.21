Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914694;
	b=MwnnqhN9VAbSkHowT2gZmb5+ngYC05Ful/Z23yFF2YhkQsDc/fooUoyoIa5e+rXJ4Guy
	 5xy09qI0w/FsQesf4KCdTG4cAQquJ6EaKxsg2tvI031j4SYDbNInFE8mQoOLl4wN8DP38
	 QGV26l75HEJsGVT6MCQZVss5dfhI5M44uYn5ay/hF9nqbUMqGsqUGh42OYEmxzXIolWUd
	 IgENym86cSKH5dEpouf/FAmlJHJ2P5HVbKbzVc9dOUcXI/ZKp8x7htMWM1DaVEVsiJ+ZM
	 c1trRFQlDmpKpJs8C19j8YE0BBbZmK+ymf26EwPuwJp07nt75dGf1fOQgaLv1mPE6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgPb0GBPpwtLSiu+T124wswvQ/933allOEIz9GruOkQ=;
	b=PZ6ienDgMxme5+8w7pgOf0g0Mot6TohWUo9mX0TDryvgbrBavn6lQkrJLVQUPU6rpdeO
	 eNmWwoXr6XHPE9vX8GnWGMZn0nX56rC61unNK71zz+c3fWCiaVds/0JMpl7P3iGA13pAJ
	 hHTOm+UuHhH0kXUnHoUcCSTk5MamYoKwZKn0s17lVJE45OIOYCndvoJkAZifrfJ9iDvVe
	 iYCpbMdRwlP8FQilp848k8GA9jfIUwg43dF/YhRFGW7NjQMUIy6OaNZkBBbuXQBcqHCht
	 iaNThzc8NC6Ln8uZMdCSLJD3z0elAcsljS1+6PqLH193eXqr/r6mbiILuh5XcdBV1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wl5UrBPC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B86606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B86606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wl5UrBPC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so8620935e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914692; x=1797519492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgPb0GBPpwtLSiu+T124wswvQ/933allOEIz9GruOkQ=;
        b=Wl5UrBPC2dTq048fxxq71p1ieb0oNQB7IZGGxN6N1WAHdb+HRFjRTA4ct3OS2+BxDF
         oKA8pGrDlor2Ex4f0jJaCpjlcuKAZ+WgRaMiBZHG8CfhZshPtlxSdtHe9ymtfeyg6OPE
         bH+Wn+f4KQBMbb4B8wOoJcU9wWTHNVb7YfIOzFxDkW2Gnup2NHtVxOTPfNjWgw9mY3vO
         3FidbfF2T4LqAIMbqxt28EEPXiI0ozUWrW+OvKrkXOl7utIbnceyAcX+OrOCJEzONzFU
         cP3ADvK2BglAdPhkmRp6UNU/QVr35xhTDaFC/DmWWG+A7DlV7bbS6rc1REWEGnup5jYz
         WcEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914692; x=1797519492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgPb0GBPpwtLSiu+T124wswvQ/933allOEIz9GruOkQ=;
        b=osuCzG23q43mW/s6jtBYjDw7OZjDqOG2QH4mYEkTL+Mg7EnjdwclSpF2xF4yHDfDDu
         6zExG2tpltupEGkN89Nt8acb30Ue7sMsUHXKLwfMGQqiQIInHNjflwKwgCXWsVBBUa7v
         98JQDUKf76aRJ/ho5Ilk5eUXFY08YdHUdxVpkmTbvc7sPpP9l4pza9s2lEWWXpjOrP/k
         mEN3H4pBJAoi18dE8eMxkmjruThSDnv0qoLthMJZWiVEmdj7jdKJzOb2VMTzRLCYE8tY
         fden76XEEJkq7Mx4WfLSWEXboZ9serDp5yvCBaEUKr5yu8eev8ovK9hbg1B9f6jpjFY/
         o+hA==
X-Forwarded-Encrypted: i=1; AL+hErHjPmJQRpLqfacH2JXayIGlMMVaZpGs45hTeMXYQr3MKvrPuB482l9fHXm/6yUX1uAAU8Vo/y6ixMq4zoI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l8goh5ktDHycELi+XD2SEvJGUqWT7hTrrfM5tz+mZZHGjA1fQ
	rrwKcuUtn+Qc+KP9YDtO1zJra6fb5rMhgumOBybgrbqEbP9luVcUObIwDNV6UARt
X-Gm-Gg: AZFdTZf3wHgxZZC8lsF3S1FplVQVdDsqOUYxfaief5rB3/vJTcnEiskpHddSiuEiaOL
	EDQ7wTx1njq588HXucea4knQHQ0HhCm1shQJTV5L5qj8wJnEdOf+468vMx8OPR7AO3UBnxag+mX
	dyN933lQdoh76lLaKcaTASCmwgzaOclfTZwdo36zGyyW8f5OKbpfVJE15XtUd2MmI3lPfdoJLJK
	EKAo84UKxEzGYCJ9+MMxHmO6/8eXky0LdhMHVNMG2HQHl0cPBrFTXVJFnq1YdKG5CcjhsI+UcPH
	vEopGgeE4gfcRiD/tj+aTmXt+adLaaD0ICflkbCTF/r+1ySaStZLJ9iFhZoAQJ0ofYBPEn0O4S9
	tMTd7LpmYwrwcqX9Y/ml6JwkPgQReljTg9USUUOM5MJ7rMAkaDdHNGvTtVuwqkt5NN/oqVnHUI4
	czn/P6ZYaL7PhNNwdLVZL4TXqg78OvVdXF/IJknqO5aadwcMpHRF4h34UJacRI/dsfMPCx9K1Dw
	Hzm0oLEtpp/Eh6RrsPSN3UXgtclyX3rjfioM8XGpz9d9i21LLSmt7Mf88Rh0IeG7J+Kk5fmGPkW
	7ZdgyY/UAhgsXiPVwEzTqZ5bRXYk/lyJsi2Vvzhmq05HYK1ziamtfCtWbdPZp8G0fRoAIGU4av4
	oE6y9cNBecZ44byFdMDPVxXfVEEg=
X-Received: by 2002:a05:600c:348f:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc0ed3be9fmr107085035e9.34.1796914691338;
        Thu, 10 Dec 2026 06:58:11 -0800 (PST)
Received: from fedora-tap.advaoptical.com ([82.166.23.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b1db1fesm75300355e9.0.2026.12.10.06.58.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:11 -0800 (PST)
From: Sagi Maimon <maimon.sagi@gmail.com>
To: netdev@vger.kernel.org
Cc: vadim.fedorenko@linux.dev,
	richardcochran@gmail.com,
	jiri@resnulli.us,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sagi Maimon <maimon.sagi@gmail.com>
Subject: [PATCH net-next v3] ptp: ocp: add support for the ADVA TimeCard X2
Date: Thu, 10 Dec 2026 16:58:04 +0200
Message-ID: <20261210145804.58126-1-maimon.sagi@gmail.com>
X-Mailer: git-send-email 2.47.0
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

The ADVA TimeCard X2 (PCI ID ad5a:0420) keeps the PPS timestamper, the
I2C controller with the board EEPROMs and the TAP CPLD of the X1, and
adds an NMEA serial port.  It has no signal generators or frequency
counters, its firmware rather than the host keeps the clock's time of
day on GNSS, its FPGA image is not updated from the host, and its two
SMA connectors are internal to the card, out of the user's reach.

Add a resource table for it on top of ptp_ocp_adva_board_init(), with:

 - no TOD block, since the firmware sets the time of day;
 - no SMA op, since there are no connectors to configure;
 - no SPI flash, since there is no FPGA image to write;
 - a reduced attribute group: serial number, GNSS sync and CPLD status;
 - has_cpld set, so the CPLD is identified and can be flashed through
   devlink as on the X1.
 - osa_version set: the image version register follows the layout of
   the card's OSA software instead of the X1's - bit 31 marks the
   loader and bits 15:0 hold the build - and devlink reports it as
   4.<build>, the fixed tag 4 marking the new board.

The X2 is the first board whose init path calls ptp_ocp_tod_init()
without a TOD block, and the first without SMA ops or an SPI flash, so
allow all three to be absent.  ptp_ocp_tod_init() dereferenced bp->tod
unconditionally; it now returns early when there is no TOD block.  When
sma_op is unset, ptp_ocp_adva_board_init() sets up no PTP pins and no
SMA state, probe registers the dpll device without pins, and the
debugfs summary neither prints SMA lines nor decodes the PPS1 source:
the X2 maps the gpio_reg window only for the CPLD I2C bus handshake.

ptp_ocp_adva_board_init() also derives the signal and frequency
capabilities from signals_nr and freq_in_nr instead of setting them
unconditionally, and a board without signal generators registers its
PTP clock with no periodic outputs, so the X2 advertises neither.

When there is no SPI flash, a devlink flash update without a component
fails with -EOPNOTSUPP, rather than letting ptp_ocp_find_flash() walk
the children of an invalid pointer derived from the NULL spi_flash.
The same check covers existing boards whose probe was granted too few
interrupt vectors to register the SPI controller, which crashed the
same way.  The CPLD component is unaffected.  Boards that have a TOD
block, SMA ops and an SPI flash behave as before.

Update the documentation to match: the CPLD versions, the fw.cpld
component and the cpld_status attribute now apply to the X2 as well, a
flash update without a component is not supported there, and the fw
version is 4.<build>.

The card also carries an AXI Ethernet MAC, which is added separately.

Tested on an ADVA TimeCard X2 with FPGA image 136.1089: the card
probes, devlink reports the board, firmware and CPLD versions, read
from the EEPROMs and the CPLD, and phc2sys tracks its PTP clock.

Assisted-by: LLM sparse
Signed-off-by: Sagi Maimon <maimon.sagi@gmail.com>
---

Notes:
    The hardware test in the commit message was run on v1; the v2 and v3
    changes are build-tested only (W=1). A retest on the X2 will follow.
    
    v3:
     - Commit message: the NMEA port is new on the X2 (the X1 has none);
       the X2 is the first board to reach ptp_ocp_tod_init() without a TOD
       block (ART has none but never calls it); the missing-SPI-flash check
       also covers existing boards whose SPI controller was skipped for
       lack of interrupt vectors. (Sashiko)
     - Use a neutral extack, "No FPGA flash to update", since it also
       applies to boards that have a flash but did not register it.
       (Sashiko)
     - Register the PTP clock with no periodic outputs on boards without
       signal generators. (Sashiko)
     - Decode the PPS1 source in the debugfs summary only on boards with
       SMA ops; the X2 maps the gpio_reg window only for the CPLD bus
       handshake. (Sashiko)
     - Update the stale X1-only CPLD comments and the cpld_status ABI
       entry to cover the X2. (Sashiko)
     - Rebased on net-next.
    
    v2: https://lore.kernel.org/netdev/20261203122416.425770-1-maimon.sagi@gmail.com/
     - Keep fw_tag static: 4 for the X2, so devlink reports 4.<build>.
       (Vadim)
     - Advertise OCP_CAP_SIGNAL and OCP_CAP_FREQ only when the board has
       signal generators and frequency inputs. (Vadim)
     - Check sma_op once before the SMA loops, and move the dpll pin
       registration into ptp_ocp_dpll_pins_register(). (Vadim)
    
    v1: https://lore.kernel.org/netdev/20261130143150.326311-1-maimon.sagi@gmail.com/

 Documentation/ABI/testing/sysfs-timecard     |   4 +-
 Documentation/networking/devlink/ptp_ocp.rst |  30 ++-
 drivers/ptp/ptp_ocp.c                        | 264 +++++++++++++++----
 3 files changed, 232 insertions(+), 66 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-timecard b/Documentation/ABI/testing/sysfs-timecard
index a0b7172851d4..e33413f94c74 100644
--- a/Documentation/ABI/testing/sysfs-timecard
+++ b/Documentation/ABI/testing/sysfs-timecard
@@ -16,8 +16,8 @@ Date:		July 2026
 Contact:	Sagi Maimon <maimon.sagi@gmail.com>
 Description:	(RO, root only) The flags set in the status register of the
 		TAP CPLD, space separated, or an empty line when none is
-		set.  Only present on ADVA x1 TAP boards (PCI ID
-		0xad5a:0x0410).
+		set.  Only present on ADVA x1 and x2 TAP boards (PCI IDs
+		0xad5a:0x0410 and 0xad5a:0x0420).
 
 		==========  ================================================
 		done        the configuration flash holds a valid image and
diff --git a/Documentation/networking/devlink/ptp_ocp.rst b/Documentation/networking/devlink/ptp_ocp.rst
index f94b759d9cd6..d49740e30c90 100644
--- a/Documentation/networking/devlink/ptp_ocp.rst
+++ b/Documentation/networking/devlink/ptp_ocp.rst
@@ -21,15 +21,17 @@ The ``ptp_ocp`` driver reports the following versions
    * - ``fw``
      - running
      - Version of the firmware running on the card.  Reported as ``loader``
-       instead when the card is running the firmware loader.
+       instead when the card is running the firmware loader.  On ADVA
+       TimeCard X2 boards it is ``4.<build>``, where ``<build>`` is the
+       build number of the card's OSA software.
    * - ``board.id``
      - fixed
      - Board identifier, read from the on-card EEPROM.
    * - ``cpld.id``
      - fixed
      - Lattice device ID (IDCODE) of the TAP CPLD, formatted as ``0x%08x``.
-       Only present on ADVA TimeCard X1 boards, which are the only ones
-       carrying that CPLD.  Reading it claims the shared I2C bus and
+       Only present on ADVA TimeCard X1 and X2 boards, which are the only
+       ones carrying that CPLD.  Reading it claims the shared I2C bus and
        reprograms the on-card mux, so the driver does that from its own
        worker and reports the cached value here; the version is omitted
        until that read has succeeded.  The read is made once per binding
@@ -54,17 +56,19 @@ selected with the component name.
      - Description
    * - (none)
      - The card's own flash, written through the SPI controller the driver
-       exposes.  The card runs the new image after its next reset.
+       exposes.  The card runs the new image after its next reset.  Not
+       supported on ADVA TimeCard X2 boards, whose FPGA image is not
+       updated from the host; the request fails with ``EOPNOTSUPP``.
    * - ``fw.cpld``
-     - The configuration flash of the TAP CPLD on ADVA TimeCard X1 boards,
-       programmed over I2C with the MachXO3 in-system programming commands
-       and activated with a REFRESH, so the new image runs immediately.
-       The image is the raw configuration bitstream.  The only check the
-       driver makes is that its length is a non-zero multiple of the
-       16-byte page size, so a container such as ``.jed`` has to be
-       converted first rather than passed through - one whose length
-       happens to be a multiple of 16 would be programmed as if it were
-       a bitstream.
+     - The configuration flash of the TAP CPLD on ADVA TimeCard X1 and X2
+       boards, programmed over I2C with the MachXO3 in-system programming
+       commands and activated with a REFRESH, so the new image runs
+       immediately.  The image is the raw configuration bitstream.  The
+       only check the driver makes is that its length is a non-zero
+       multiple of the 16-byte page size, so a container such as ``.jed``
+       has to be converted first rather than passed through - one whose
+       length happens to be a multiple of 16 would be programmed as if it
+       were a bitstream.
 
 Programming the CPLD claims the shared I2C bus for the whole cycle, so
 reads of the card's EEPROM block until it completes.  Progress is reported
diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index decc56892059..cd27be1c3a11 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -41,6 +41,7 @@
 #define PCI_VENDOR_ID_ADVA			0xad5a
 #define PCI_DEVICE_ID_ADVA_TIMECARD		0x0400
 #define PCI_DEVICE_ID_ADVA_TIMECARD_X1		0x0410
+#define PCI_DEVICE_ID_ADVA_TIMECARD_X2		0x0420
 
 static struct class timecard_class = {
 	.name		= "timecard",
@@ -81,7 +82,7 @@ struct ptp_ocp_servo_conf {
 /*
  * Combined servo + board-variant parameters for ADVA boards.
  * Embedded in the resource table .extra so a single ptp_ocp_adva_board_init()
- * can handle both ADVA and ADVA-X1 without per-variant init functions.
+ * can handle ADVA, ADVA-X1 and ADVA-X2 without per-variant init functions.
  */
 struct ptp_ocp_adva_info {
 	struct ptp_ocp_servo_conf	servo;
@@ -90,8 +91,10 @@ struct ptp_ocp_adva_info {
 	u8				signals_nr;
 	u8				freq_in_nr;
 	const struct ocp_attr_group	*attr_groups;
-	/* x1: TAP CPLD present */
+	/* x1/x2: TAP CPLD present */
 	bool				has_cpld;
+	/* x2: image version in the OSA software format */
+	bool				osa_version;
 };
 
 #define OCP_CTRL_ENABLE		BIT(0)
@@ -170,7 +173,7 @@ struct gpio_reg {
 	u32	gpio1;
 	u32	__pad0;
 	u32	gpio2;
-	/* adva_x1: I2C bus ownership register; reserved on other variants */
+	/* adva_x1/x2: I2C bus ownership register; reserved on other variants */
 	u32	i2c_bus_ctrl;
 };
 
@@ -424,7 +427,7 @@ struct ptp_ocp {
 	dpll_tracker tracker;
 	int signals_nr;
 	int freq_in_nr;
-	/* adva_x1 CPLD I2C (internal use only) */
+	/* adva_x1/x2 CPLD I2C (internal use only) */
 	/* serialises CPLD operations */
 	struct mutex		cpld_lock;
 	/* guards cpld_i2c_adap_nr against the bus notifier */
@@ -445,7 +448,7 @@ struct ptp_ocp {
 	bool			cpld_id_tried;
 	/* failed ID read attempts so far; under cpld_lock */
 	unsigned int		cpld_id_attempts;
-	/* x1 TAP CPLD present */
+	/* x1/x2 TAP CPLD present */
 	bool			has_cpld;
 	/* EN_CFG_TP issued but not yet REFRESH'd */
 	bool			cpld_in_config_mode;
@@ -499,6 +502,7 @@ static const struct ocp_attr_group art_timecard_groups[];
 static const struct ocp_attr_group adva_timecard_groups[];
 
 static const struct ocp_attr_group adva_timecard_x1_groups[];
+static const struct ocp_attr_group adva_timecard_x2_groups[];
 
 struct ptp_ocp_eeprom_map {
 	u16	off;
@@ -1319,12 +1323,91 @@ static struct ocp_resource ocp_adva_x1_resource[] = {
 	{ }
 };
 
+static struct ocp_resource ocp_adva_x2_resource[] = {
+	{
+		OCP_MEM_RESOURCE(reg),
+		.offset = 0x01000000, .size = 0x10000,
+	},
+	{
+		OCP_MEM_RESOURCE(pps_to_clk),
+		.offset = 0x01040000, .size = 0x10000,
+	},
+	{
+		/*
+		 * PPS timestamper.  X2 exposes no external timestampers, but
+		 * this block is what raises the per-second interrupt behind
+		 * PTP_ENABLE_PPS, so /dev/ppsN stays silent without it.
+		 */
+		OCP_EXT_RESOURCE(pps),
+		.offset = 0x010C0000, .size = 0x10000, .irq_vec = 0,
+		.extra = &(struct ptp_ocp_ext_info) {
+			.index = 5,
+			.irq_fcn = ptp_ocp_ts_irq,
+			.enable = ptp_ocp_ts_enable,
+		},
+	},
+	{
+		OCP_MEM_RESOURCE(image),
+		.offset = 0x00020000, .size = 0x1000,
+	},
+	{
+		/*
+		 * The gpio_reg block.  X2 has no SMA routing to configure, but
+		 * the window's i2c_bus_ctrl word carries the MicroBlaze I2C
+		 * bus-ownership handshake that CPLD access needs; see
+		 * adva_x1_bus_claim().  The X2 FPGA places it at 0x70000
+		 * rather than at 0x130000 as on the other ADVA boards.
+		 */
+		OCP_MEM_RESOURCE(pps_select),
+		.offset = 0x00070000, .size = 0x1000,
+	},
+	{
+		OCP_SERIAL_RESOURCE(port[PORT_NMEA]),
+		.offset = 0x00190000 + 0x1000, .irq_vec = 10,
+	},
+	{
+		OCP_I2C_RESOURCE(i2c_ctrl),
+		.offset = 0x00150000, .size = 0x10000, .irq_vec = 7,
+		.extra = &(struct ptp_ocp_i2c_info) {
+			.name = "xiic-i2c",
+			.fixed_rate = 50000000,
+			.data_size = sizeof(struct xiic_i2c_platform_data),
+			.data = &(struct xiic_i2c_platform_data) {
+				.num_devices = 2,
+				.devices = (struct i2c_board_info[]) {
+					{ I2C_BOARD_INFO("24c02", 0x50) },
+					{ I2C_BOARD_INFO("24mac402", 0x58),
+					  .platform_data = "mac" },
+				},
+			},
+		},
+	},
+	{
+		.setup = ptp_ocp_adva_board_init,
+		.extra = &(struct ptp_ocp_adva_info) {
+			.servo = {
+				.servo_offset_p = 0xc000,
+				.servo_offset_i = 0x1000,
+				.servo_drift_p = 0,
+				.servo_drift_i = 0,
+			},
+			.signals_nr   = 0,
+			.freq_in_nr   = 0,
+			.attr_groups  = adva_timecard_x2_groups,
+			.has_cpld     = true,
+			.osa_version  = true,
+		},
+	},
+	{ }
+};
+
 static const struct pci_device_id ptp_ocp_pcidev_id[] = {
 	{ PCI_DEVICE_DATA(META, TIMECARD, &ocp_fb_resource) },
 	{ PCI_DEVICE_DATA(CELESTICA, TIMECARD, &ocp_fb_resource) },
 	{ PCI_DEVICE_DATA(OROLIA, ARTCARD, &ocp_art_resource) },
 	{ PCI_DEVICE_DATA(ADVA, TIMECARD, &ocp_adva_resource) },
 	{ PCI_DEVICE_DATA(ADVA, TIMECARD_X1, &ocp_adva_x1_resource) },
+	{ PCI_DEVICE_DATA(ADVA, TIMECARD_X2, &ocp_adva_x2_resource) },
 	{ }
 };
 MODULE_DEVICE_TABLE(pci, ptp_ocp_pcidev_id);
@@ -1933,6 +2016,12 @@ ptp_ocp_tod_init(struct ptp_ocp *bp)
 {
 	u32 ctrl, reg;
 
+	/* The X2 maps no TOD block: its firmware keeps the clock's time of
+	 * day on GNSS.
+	 */
+	if (!bp->tod)
+		return;
+
 	ctrl = ioread32(&bp->tod->ctrl);
 	ctrl |= TOD_CTRL_PROTOCOL | TOD_CTRL_ENABLE;
 	ctrl &= ~(TOD_CTRL_DISABLE_FMT_A | TOD_CTRL_DISABLE_FMT_B);
@@ -2189,6 +2278,11 @@ ptp_ocp_devlink_flash_update(struct devlink *devlink,
 		return err;
 	}
 
+	if (!bp->spi_flash) {
+		NL_SET_ERR_MSG_MOD(extack, "No FPGA flash to update");
+		return -EOPNOTSUPP;
+	}
+
 	dev = ptp_ocp_find_flash(bp);
 	if (!dev) {
 		dev_err(&bp->pdev->dev, "Can't find Flash SPI adapter\n");
@@ -3271,14 +3365,27 @@ ptp_ocp_adva_board_init(struct ptp_ocp *bp, struct ocp_resource *r)
 	bp->freq_in_nr  = info->freq_in_nr;
 
 	version = ioread32(&bp->image->version);
-	/* if lower 16 bits are empty, this is the fw loader. */
-	if ((version & 0xffff) == 0) {
-		version = version >> 16;
-		bp->fw_loader = true;
+	if (info->osa_version) {
+		/* OSA: bit 31 loader, bits 23:16 release, bits 15:0 build */
+		bp->fw_loader  = !!(version & BIT(31));
+		bp->fw_tag     = 4;
+		bp->fw_version = version & 0xffff;
+	} else {
+		/* if lower 16 bits are empty, this is the fw loader. */
+		if ((version & 0xffff) == 0) {
+			version = version >> 16;
+			bp->fw_loader = true;
+		}
+		bp->fw_tag     = 3;
+		bp->fw_version = version & 0xffff;
 	}
-	bp->fw_tag     = 3;
-	bp->fw_version = version & 0xffff;
-	bp->fw_cap     = OCP_CAP_BASIC | OCP_CAP_SIGNAL | OCP_CAP_FREQ;
+	bp->fw_cap     = OCP_CAP_BASIC;
+	if (info->signals_nr)
+		bp->fw_cap |= OCP_CAP_SIGNAL;
+	else
+		bp->ptp_info.n_per_out = 0;
+	if (info->freq_in_nr)
+		bp->fw_cap |= OCP_CAP_FREQ;
 
 	ptp_ocp_tod_init(bp);
 	ptp_ocp_nmea_out_init(bp);
@@ -3288,10 +3395,13 @@ ptp_ocp_adva_board_init(struct ptp_ocp *bp, struct ocp_resource *r)
 	if (err)
 		return err;
 
-	err = ptp_ocp_set_pins(bp);
-	if (err)
-		return err;
-	ptp_ocp_sma_init(bp);
+	/* boards without user-accessible SMA connectors have no sma_op */
+	if (bp->sma_op) {
+		err = ptp_ocp_set_pins(bp);
+		if (err)
+			return err;
+		ptp_ocp_sma_init(bp);
+	}
 
 	bp->has_cpld = info->has_cpld;
 
@@ -5180,12 +5290,37 @@ static const struct ocp_attr_group adva_timecard_x1_groups[] = {
 	{ },
 };
 
+/*
+ * X2 exposes the basic identity attributes plus the TAP CPLD status.  It
+ * has no user-accessible SMA connectors, signal generators or frequency
+ * inputs, so none of the SMA, signal or freq groups apply.
+ */
+static struct attribute *adva_timecard_x2_attrs[] = {
+	&dev_attr_serialnum.attr,
+	&dev_attr_gnss_sync.attr,
+	&dev_attr_cpld_status.attr,
+	NULL,
+};
+
+static const struct attribute_group adva_timecard_x2_group = {
+	.attrs = adva_timecard_x2_attrs,
+};
+
+static const struct ocp_attr_group adva_timecard_x2_groups[] = {
+	{ .cap = OCP_CAP_BASIC,	    .group = &adva_timecard_x2_group },
+	{ .cap = OCP_CAP_BASIC,	    .group = &ptp_ocp_timecard_tty_group },
+	{ },
+};
+
 static void
 gpio_input_map(char *buf, struct ptp_ocp *bp, u16 map[][2], u16 bit,
 	       const char *def)
 {
 	int i;
 
+	if (!bp->sma_op)
+		goto out;
+
 	for (i = 0; i < 4; i++) {
 		if (bp->sma[i].mode != SMA_MODE_IN)
 			continue;
@@ -5194,6 +5329,7 @@ gpio_input_map(char *buf, struct ptp_ocp *bp, u16 map[][2], u16 bit,
 			return;
 		}
 	}
+out:
 	if (!def)
 		def = "----";
 	strcpy(buf, def);
@@ -5206,6 +5342,9 @@ gpio_output_map(char *buf, struct ptp_ocp *bp, u16 map[][2], u16 bit)
 	int i;
 
 	strcpy(ans, "----");
+	if (!bp->sma_op)
+		return;
+
 	for (i = 0; i < 4; i++) {
 		if (bp->sma[i].mode != SMA_MODE_OUT)
 			continue;
@@ -5316,21 +5455,23 @@ ptp_ocp_summary_show(struct seq_file *s, void *data)
 		sma_val[1][1] = reg >> 16;
 	}
 
-	sma1_show(dev, NULL, buf);
-	seq_printf(s, "   sma1: %04x,%04x %s",
-		   sma_val[0][0], sma_val[0][1], buf);
+	if (bp->sma_op) {
+		sma1_show(dev, NULL, buf);
+		seq_printf(s, "   sma1: %04x,%04x %s",
+			   sma_val[0][0], sma_val[0][1], buf);
 
-	sma2_show(dev, NULL, buf);
-	seq_printf(s, "   sma2: %04x,%04x %s",
-		   sma_val[1][0], sma_val[1][1], buf);
+		sma2_show(dev, NULL, buf);
+		seq_printf(s, "   sma2: %04x,%04x %s",
+			   sma_val[1][0], sma_val[1][1], buf);
 
-	sma3_show(dev, NULL, buf);
-	seq_printf(s, "   sma3: %04x,%04x %s",
-		   sma_val[2][0], sma_val[2][1], buf);
+		sma3_show(dev, NULL, buf);
+		seq_printf(s, "   sma3: %04x,%04x %s",
+			   sma_val[2][0], sma_val[2][1], buf);
 
-	sma4_show(dev, NULL, buf);
-	seq_printf(s, "   sma4: %04x,%04x %s",
-		   sma_val[3][0], sma_val[3][1], buf);
+		sma4_show(dev, NULL, buf);
+		seq_printf(s, "   sma4: %04x,%04x %s",
+			   sma_val[3][0], sma_val[3][1], buf);
+	}
 
 	if (bp->ts0) {
 		ts_reg = bp->ts0->mem;
@@ -5433,8 +5574,10 @@ ptp_ocp_summary_show(struct seq_file *s, void *data)
 			   on ? " ON" : "OFF", val);
 	}
 
-	/* compute src for PPS1, used below. */
-	if (bp->pps_select) {
+	/* compute src for PPS1, used below.  Boards without SMA ops (X2) map
+	 * the gpio_reg window only for the CPLD I2C bus handshake.
+	 */
+	if (bp->pps_select && bp->sma_op) {
 		val = ioread32(&bp->pps_select->gpio1);
 		src = &buf[80];
 		mac_src = "GNSS1";
@@ -5952,12 +6095,48 @@ ptp_ocp_sync_work(struct work_struct *work)
 	queue_delayed_work(system_power_efficient_wq, &bp->sync_work, HZ);
 }
 
+static int
+ptp_ocp_dpll_pins_register(struct ptp_ocp *bp, u64 clkid)
+{
+	int err, i;
+
+	/* boards without user-accessible SMA connectors have no SMA pins */
+	if (!bp->sma_op)
+		return 0;
+
+	for (i = 0; i < OCP_SMA_NUM; i++) {
+		bp->sma[i].dpll_pin = dpll_pin_get(clkid, i, THIS_MODULE,
+						   &bp->sma[i].dpll_prop,
+						   &bp->sma[i].tracker);
+		if (IS_ERR(bp->sma[i].dpll_pin)) {
+			err = PTR_ERR(bp->sma[i].dpll_pin);
+			goto out;
+		}
+
+		err = dpll_pin_register(bp->dpll, bp->sma[i].dpll_pin,
+					&dpll_pins_ops, &bp->sma[i]);
+		if (err) {
+			dpll_pin_put(bp->sma[i].dpll_pin, &bp->sma[i].tracker);
+			goto out;
+		}
+	}
+
+	return 0;
+out:
+	while (i--) {
+		dpll_pin_unregister(bp->dpll, bp->sma[i].dpll_pin,
+				    &dpll_pins_ops, &bp->sma[i]);
+		dpll_pin_put(bp->sma[i].dpll_pin, &bp->sma[i].tracker);
+	}
+	return err;
+}
+
 static int
 ptp_ocp_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	struct devlink *devlink;
 	struct ptp_ocp *bp;
-	int err, i;
+	int err;
 	u64 clkid;
 
 	devlink = devlink_alloc(&ptp_ocp_devlink_ops, sizeof(*bp), &pdev->dev);
@@ -6032,30 +6211,13 @@ ptp_ocp_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (err)
 		goto out_dpll_put;
 
-	for (i = 0; i < OCP_SMA_NUM; i++) {
-		bp->sma[i].dpll_pin = dpll_pin_get(clkid, i, THIS_MODULE,
-						   &bp->sma[i].dpll_prop,
-						   &bp->sma[i].tracker);
-		if (IS_ERR(bp->sma[i].dpll_pin)) {
-			err = PTR_ERR(bp->sma[i].dpll_pin);
-			goto out_dpll;
-		}
-
-		err = dpll_pin_register(bp->dpll, bp->sma[i].dpll_pin, &dpll_pins_ops,
-					&bp->sma[i]);
-		if (err) {
-			dpll_pin_put(bp->sma[i].dpll_pin, &bp->sma[i].tracker);
-			goto out_dpll;
-		}
-	}
+	err = ptp_ocp_dpll_pins_register(bp, clkid);
+	if (err)
+		goto out_dpll;
 	queue_delayed_work(system_power_efficient_wq, &bp->sync_work, HZ);
 
 	return 0;
 out_dpll:
-	while (i--) {
-		dpll_pin_unregister(bp->dpll, bp->sma[i].dpll_pin, &dpll_pins_ops, &bp->sma[i]);
-		dpll_pin_put(bp->sma[i].dpll_pin, &bp->sma[i].tracker);
-	}
 	/* dpll_device_register() takes a second reference and stores bp; only
 	 * dpll_device_unregister() drops it.  Without this the device stays
 	 * visible with a priv pointer into storage devlink_free() will release.

base-commit: cfb957f319843eee290c167877e5ea7213de0680
-- 
2.47.0

