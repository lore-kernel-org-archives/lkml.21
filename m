Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957296;
	b=moFNaohECwfYn7Jw9XDEwnzd71h3NgNTqy0OVU0SkZDSsTCCskWntI09f9WhlIcWTg7Y
	 kj9L+xpGThET7ESfLVDC9EXswxzwDMrYIb/uYCcQmhIU/yLlWLSTdNccQRMUBfGI4kG+B
	 IILsJ1mrX8TO+EQjuUle+BZqZgRPe96FmK+J0zhb6wtQkKSiTWRJrzWZ2wEtYsD9Dv/tw
	 STcXGTKTxa84yYtH26RuytQY9lZvThr1Rl54SWDe5+sv6yCTgGVLE21ksnD7d6joEtpZr
	 nSVxkUU+AaxlTqb5R8YzmyJlYNrfAxtLlmpxH+IyR8VdI03BpUIZIH6yIMAR2M2XcOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957296;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=t0Qv30AJiMvQuc8lrCPFen2xt1GWZd8xixULUGi01wo=;
	b=k+H6zv4zWCKw73HzWKa4oYDS8FiCcjIge4Dt62+zyeLfLlZyz+PB3gSVNYliWnCaM/bJ
	 xogNAJI7fjvp5fcE8fIEGISO9y5UpQaH6HGJJOdam8EWENVHD06KZyZgTMf1VmpInoyyn
	 XCuO09Qu+GhakuWYEjFi2Cj4LyrYG0C2/KnkoRUpNGjLdHzIh9+tiOrwqSvGK2VkwtnaY
	 FsBO3fJarSlC9X6V0NVGc7GqEb8VSES8W0GrS3MXIzklSh9FyactOZVjVgoktupEE7q4t
	 sVAiojGPK+ZzIaUvDFb8DWHgaIgO6HlKNcmIq2d4mY7ljCMRrqon/oPrMfb4Sb28l8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=1Rmgtbl+;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6945F606A6BA;
	Fri, 11 Dec 2026 02:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6945F606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=1Rmgtbl+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957295; x=1828493295;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AUfPHpgkGz8hW/6aOMNL0SDO7OlGO+x/N0QShK8+NzE=;
  b=1Rmgtbl+OuebRLFtFhvuE2TR9wrGZrWca+j4I/RallyTg/y9Qb5XW5+u
   U0nsVGU511fszjscEiX3b23M1LYqhW8lNJHr59zQ8Q1nYZvd652ppa45/
   3DqRu5gh0CbQbEqnGLtORZ2slPwA1y0bSez3dHdgAo6cH/zDgOu6w0KLq
   CqDcN7wKR/mEh8BcwC1hiuGHDfYMnlz87MF+VhSAVTFqV7XdTouhFDhg2
   yk063FiLFRyFcQLKOqzKNvOW6yrWIZgcz4CROa2QiuKrqK1JeA6E+fPEo
   /7Bfa0AlGE/G3E66wbSzb+eIiIbybxlNE3lsp2xuKG7KOjYL+EsP/EHwv
   Q==;
X-CSE-ConnectionGUID: kTtnOD7LR829qbwDq2VpEg==
X-CSE-MsgGUID: BZoDGy3XRE+1bs0pwZsK/g==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="66755959"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:48:12 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:48:11 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:11 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Dipinder Chhabra
	<dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net-next 11/11] net: dsa: microchip: add KUnit tests for KSZ IBA
Date: Thu, 10 Dec 2026 18:49:28 -0800
Message-ID: <20261211024928.12686-12-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211024928.12686-1-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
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
Content-Type: text/plain

From: Tristram Ha <tristram.ha@microchip.com>

Exercise register value encoding and decoding, retry policy, tail-tag
state transitions, strict response validation, and per-instance response
isolation.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/Kconfig        |  11 +
 drivers/net/dsa/microchip/Makefile       |   1 +
 drivers/net/dsa/microchip/ksz_iba_test.c | 265 +++++++++++++++++++++++
 3 files changed, 277 insertions(+)
 create mode 100644 drivers/net/dsa/microchip/ksz_iba_test.c

diff --git a/drivers/net/dsa/microchip/Kconfig b/drivers/net/dsa/microchip/Kconfig
index 083304b5bdf4..5e2864f41bae 100644
--- a/drivers/net/dsa/microchip/Kconfig
+++ b/drivers/net/dsa/microchip/Kconfig
@@ -37,6 +37,17 @@ config NET_DSA_MICROCHIP_KSZ_IBA
 	  To compile this driver as a module, choose M here. The module will be
 	  called ksz_iba.
 
+config NET_DSA_MICROCHIP_KSZ_IBA_KUNIT_TEST
+	bool "KUnit tests for the KSZ IBA transport" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	depends on NET_DSA_MICROCHIP_KSZ_IBA=y
+	default KUNIT_ALL_TESTS
+	help
+	  This builds unit tests for KSZ in-band management register encoding,
+	  retry policy, tail-tag transitions, per-instance isolation, and
+	  response validation. Enable this option only for kernel development
+	  and testing.
+
 config NET_DSA_MICROCHIP_KSZ_SPI
 	tristate "KSZ series SPI connected switch driver"
 	depends on NET_DSA_MICROCHIP_KSZ_COMMON && SPI
diff --git a/drivers/net/dsa/microchip/Makefile b/drivers/net/dsa/microchip/Makefile
index 4d9aad2e1838..53dc8e337cbe 100644
--- a/drivers/net/dsa/microchip/Makefile
+++ b/drivers/net/dsa/microchip/Makefile
@@ -11,6 +11,7 @@ endif
 
 obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ9477_I2C)	+= ksz9477_i2c.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ_IBA)		+= ksz_iba.o
+obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ_IBA_KUNIT_TEST) += ksz_iba_test.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ_SPI)		+= ksz_spi.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_KSZ8863_SMI)	+= ksz8863_smi.o
 obj-$(CONFIG_NET_DSA_MICROCHIP_LAN9645X)	+= lan9645x/
diff --git a/drivers/net/dsa/microchip/ksz_iba_test.c b/drivers/net/dsa/microchip/ksz_iba_test.c
new file mode 100644
index 000000000000..e53b00d5f0c8
--- /dev/null
+++ b/drivers/net/dsa/microchip/ksz_iba_test.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <kunit/test.h>
+#include <linux/etherdevice.h>
+#include <linux/unaligned.h>
+
+#include "ksz_iba.h"
+#include "ksz9477_reg.h"
+
+#define KSZ_IBA_TEST_UNTAGGED_FRAME_LEN	60
+#define KSZ_IBA_TEST_TAGGED_FRAME_LEN	61
+
+static const u8 ksz_iba_test_host[ETH_ALEN] = {
+	0x02, 0x00, 0x00, 0x00, 0x00, 0x01
+};
+
+static const u8 ksz_iba_test_switch[ETH_ALEN] = {
+	0x00, 0x10, 0xa1, 0xff, 0xff, 0xff
+};
+
+static void ksz_iba_test_response(u8 *frame, u8 sequence, u32 command)
+{
+	memset(frame, 0, KSZ_IBA_TEST_TAGGED_FRAME_LEN);
+	ether_addr_copy(frame, ksz_iba_test_host);
+	ether_addr_copy(frame + ETH_ALEN, ksz_iba_test_switch);
+	put_unaligned_be16(0x40fe, frame + 12);
+	frame[14] = 1;
+	frame[15] = sequence;
+	put_unaligned_be16(36, frame + 16);
+	put_unaligned_be16(0x9800, frame + 18);
+	put_unaligned_be16(1, frame + 22);
+	put_unaligned_be32(command, frame + 24);
+	put_unaligned_be32(0x12345678, frame + 28);
+	frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN - 1] = 0;
+}
+
+static void ksz_iba_response_validation_test(struct kunit *test)
+{
+	const u32 command = 0x28001000;
+	struct ksz_iba_response_match match = {
+		.destination = ksz_iba_test_host,
+		.source = ksz_iba_test_switch,
+		.sequence = 7,
+		.command = command,
+		.tail_tagging = true,
+	};
+	u8 frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN + 1];
+	bool init_req = false;
+
+	ksz_iba_test_response(frame, match.sequence, command);
+	frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN] = 0;
+	KUNIT_EXPECT_TRUE(test, ksz_iba_response_matches(frame,
+							 KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							 &init_req, &match));
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  sizeof(frame),
+							  &init_req, &match));
+	match.tail_tagging = false;
+	KUNIT_EXPECT_TRUE(test, ksz_iba_response_matches(frame,
+							 KSZ_IBA_TEST_UNTAGGED_FRAME_LEN,
+							 &init_req, &match));
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	match.tail_tagging = true;
+
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame, 32, &init_req,
+							  &match));
+
+	frame[5] ^= 1;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[5] ^= 1;
+
+	frame[ETH_ALEN + 5] ^= 1;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[ETH_ALEN + 5] ^= 1;
+
+	frame[15]++;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[15]--;
+
+	frame[27] ^= 1;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[27] ^= 1;
+
+	frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN - 1] = 1;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN - 1] = 0;
+
+	frame[12] ^= 1;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[12] ^= 1;
+
+	frame[14]++;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[14]--;
+
+	frame[16]++;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[16]--;
+
+	frame[18]++;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+	frame[18]--;
+
+	frame[22]++;
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame,
+							  KSZ_IBA_TEST_TAGGED_FRAME_LEN,
+							  &init_req, &match));
+}
+
+static void ksz_iba_codec_test(struct kunit *test)
+{
+	static const struct {
+		unsigned int width;
+		u32 reg;
+		u32 value;
+		u32 encoded;
+	} cases[] = {
+		{ 8, 0x1000, 0x12, 0x12000000 },
+		{ 8, 0x1003, 0x34, 0x00000034 },
+		{ 16, 0x1000, 0x1234, 0x12340000 },
+		{ 16, 0x1001, 0x5678, 0x00567800 },
+		{ 16, 0x1002, 0x9abc, 0x00009abc },
+		{ 32, 0x1000, 0x12345678, 0x12345678 },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		KUNIT_EXPECT_EQ(test, cases[i].encoded,
+				ksz_iba_encode(cases[i].width, cases[i].reg,
+					       cases[i].value));
+		KUNIT_EXPECT_EQ(test, cases[i].value,
+				ksz_iba_decode(cases[i].width, cases[i].reg,
+					       cases[i].encoded));
+	}
+}
+
+static void ksz_iba_retry_policy_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, 3U, ksz_iba_attempts(KSZ_IBA_CMD_READ));
+	KUNIT_EXPECT_EQ(test, 1U, ksz_iba_attempts(KSZ_IBA_CMD_WRITE));
+	KUNIT_EXPECT_EQ(test, 3U,
+			ksz_iba_transfer_attempts(KSZ_IBA_CMD_READ, false));
+	KUNIT_EXPECT_EQ(test, 1U,
+			ksz_iba_transfer_attempts(KSZ_IBA_CMD_WRITE, false));
+	KUNIT_EXPECT_EQ(test, 2U,
+			ksz_iba_transfer_attempts(KSZ_IBA_CMD_WRITE, true));
+}
+
+static void ksz_iba_control_validation_test(struct kunit *test)
+{
+	const u32 port6_control = SW_IBA_ENABLE |
+				  (6 << SW_IBA_PORT_S) | KSZ_IBA_ETHERTYPE;
+
+	KUNIT_EXPECT_EQ(test, 0, ksz_iba_validate_control(port6_control, 6));
+	KUNIT_EXPECT_EQ(test, -ENODEV,
+			ksz_iba_validate_control(port6_control & ~SW_IBA_ENABLE,
+						 6));
+	KUNIT_EXPECT_EQ(test, -EINVAL,
+			ksz_iba_validate_control(port6_control, 5));
+}
+
+static void ksz_iba_tail_tag_transition_test(struct kunit *test)
+{
+	const unsigned int write = KSZ_IBA_CMD_WRITE;
+	const unsigned int read = KSZ_IBA_CMD_READ;
+	const u32 cpu_port_ctrl = 0x7000;
+	const u32 tail_enable = PORT_TAIL_TAG_ENABLE;
+	bool enabled = false;
+	bool transition;
+
+	transition = ksz_iba_tail_tag_transition(read, 8, cpu_port_ctrl,
+						 tail_enable, cpu_port_ctrl, &enabled);
+	KUNIT_EXPECT_FALSE(test, transition);
+	transition = ksz_iba_tail_tag_transition(write, 16, cpu_port_ctrl,
+						 tail_enable, cpu_port_ctrl, &enabled);
+	KUNIT_EXPECT_FALSE(test, transition);
+	transition = ksz_iba_tail_tag_transition(write, 8, cpu_port_ctrl + 1,
+						 tail_enable, cpu_port_ctrl, &enabled);
+	KUNIT_EXPECT_FALSE(test, transition);
+	transition = ksz_iba_tail_tag_transition(write, 8, cpu_port_ctrl,
+						 tail_enable, cpu_port_ctrl, &enabled);
+	KUNIT_EXPECT_TRUE(test, transition);
+	KUNIT_EXPECT_TRUE(test, enabled);
+	transition = ksz_iba_tail_tag_transition(write, 8, cpu_port_ctrl, 0,
+						 cpu_port_ctrl, &enabled);
+	KUNIT_EXPECT_TRUE(test, transition);
+	KUNIT_EXPECT_FALSE(test, enabled);
+}
+
+static void ksz_iba_instance_isolation_test(struct kunit *test)
+{
+	static const u8 other_host[ETH_ALEN] = {
+		0x02, 0x00, 0x00, 0x00, 0x00, 0x02
+	};
+	const u32 command = ksz_iba_command(KSZ_IBA_CMD_READ, 32, 0x1000);
+	struct ksz_iba_response_match first = {
+		.destination = ksz_iba_test_host,
+		.source = ksz_iba_test_switch,
+		.sequence = 7,
+		.command = command,
+		.tail_tagging = true,
+	};
+	struct ksz_iba_response_match second = first;
+	u8 frame[KSZ_IBA_TEST_TAGGED_FRAME_LEN];
+	bool init_req = false;
+
+	second.destination = other_host;
+	ksz_iba_test_response(frame, first.sequence, command);
+	KUNIT_EXPECT_TRUE(test, ksz_iba_response_matches(frame, sizeof(frame),
+							 &init_req, &first));
+	KUNIT_EXPECT_FALSE(test, ksz_iba_response_matches(frame, sizeof(frame),
+							  &init_req, &second));
+}
+
+static void ksz_iba_supplier_unbinding_test(struct kunit *test)
+{
+	KUNIT_EXPECT_FALSE(test,
+			   ksz_iba_supplier_unbinding(DL_DEV_NO_DRIVER));
+	KUNIT_EXPECT_FALSE(test,
+			   ksz_iba_supplier_unbinding(DL_DEV_PROBING));
+	KUNIT_EXPECT_FALSE(test,
+			   ksz_iba_supplier_unbinding(DL_DEV_DRIVER_BOUND));
+	KUNIT_EXPECT_TRUE(test,
+			  ksz_iba_supplier_unbinding(DL_DEV_UNBINDING));
+}
+
+static struct kunit_case ksz_iba_test_cases[] = {
+	KUNIT_CASE(ksz_iba_response_validation_test),
+	KUNIT_CASE(ksz_iba_codec_test),
+	KUNIT_CASE(ksz_iba_retry_policy_test),
+	KUNIT_CASE(ksz_iba_control_validation_test),
+	KUNIT_CASE(ksz_iba_tail_tag_transition_test),
+	KUNIT_CASE(ksz_iba_instance_isolation_test),
+	KUNIT_CASE(ksz_iba_supplier_unbinding_test),
+	{ }
+};
+
+static struct kunit_suite ksz_iba_test_suite = {
+	.name = "ksz-iba-response",
+	.test_cases = ksz_iba_test_cases,
+};
+
+kunit_test_suite(ksz_iba_test_suite);
+
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
-- 
2.34.1

