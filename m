Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811868;
	b=j1VWdq5JFJzdn1exKnoe/Odywx3RqRH/V5upein1JJpJLnz4yAp3v8yLSNsNMVmQVWOq
	 qELT/Dk6v6atbLHRfzjPV4yhSMXhwuuXWn6iboWEgAsDMTq06SeZOijwhjMZkWZa99Sbi
	 CioMUDDgj29wBUdnP2b+qQ6TIuLOdKoy/2orQkH3um4/8EqdN4eVAbU5tZWH0IWtIlXKA
	 SoAQBzavtcQ6UNZDqfS0qitiZ3De4R7sGCBQB3AGm1Lck2hXI9Gp4TQrq0qb6n/nUz4iP
	 eyCmu83y6yj7m+iOepSsEYdMK4vZpYUTICaGRDHw7gD6Ubzx0UBO5gANs8DLpvHUffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oX2TlADUQlgjWUeLGcoIg8iEqc045nmwEflrG+Y1wVM=;
	b=1Mbddf4QZrvfMfSz64Hynyoh8qLAesa/bbXPvRyaTHRNHwCDttRtMXoK8deFuMAgCdl0
	 WMmvTyml6DlmdBta4WxvfRU/SsoEIBIgXUYZMyyLoCSzHDqFN1TFMaezG62ktRJSoQjNt
	 zN9blBro6CQDTYsSeLmYvFjN/PRvb2BAwDF97sKuTQOKSctOuqjftT1qUWTSi98LdH6QU
	 n0/ChLOIJcCtg8uCHFBTxXcrrykPy4+FT26bx70oLSZ/v2yVJGHUzz1htAHOeCZrmpfhu
	 NYl2e63mpvoidH5Dap69EbRKKdQ56ttG1N/70UhpK6pnxrd84ntXom8MxlbK/k8E83Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrRMFeZ8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82EC606A6B6
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82EC606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrRMFeZ8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so4742385e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811866; x=1797416666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX2TlADUQlgjWUeLGcoIg8iEqc045nmwEflrG+Y1wVM=;
        b=HrRMFeZ8KW0fHal/n+ueCZPLp5QFNZJnn7R/kJbb3oaEuMVBrG0VvaQI13Y5bK4EAY
         8139kudrE+CGn7WcNK4HC98ccwuCCJGL/4kMfUdmKBfq7SZAqntmKbK+iGUXrz7/k3rY
         XhPu0jDvQLIBfeVZiN5DwbNe7ecGTZUYgZzy6skEEkb55F2NxypbT+dMR9DL+Huz5QOQ
         FhcuBzDbqUAWBxim6SbHMCjugT5xDdL64wuMWaTAPLpDkib/cR8rPXYSS/n9PImRzl1C
         XMUoGFJelIYNfikQ5bV9PUvxef6VH1uaxXT5OhlZzT/t1gxvm0xfLi1sFqFMisahxm4y
         oXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811866; x=1797416666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oX2TlADUQlgjWUeLGcoIg8iEqc045nmwEflrG+Y1wVM=;
        b=pF8rsC1svKrJiukvgTsZ1laxspq8DYTdgod7mbNiq/7eykrGLcazg67rAJf4+3LhU8
         06/VTpBDPM+qEe40TheZHUyHSdGzbnT88Pg65MiveFrJH+0EaUKAFTQLlc2vGXHus0Or
         WXPSP3BW0anW3Q3wJgvNPuUjBEEShR418felozzxY9I3BMvfNJA766fBYl+ofqv34P81
         NY8130S1Ezhfu1U8Iv1Nf6rolTSxWVk7tMxrR2262LGyAs/WQ7901kHlrO8sZRIfXtoq
         P8w3YOUEwD13vjcvy4qBwpp8nfm30HtlGFWR481Qwz4QjR+R9YhjgBPJQU1/hcC9lSjA
         XzLQ==
X-Forwarded-Encrypted: i=1; AL+hErGLeBWb4SbYOFpM5RC74v8fPSxb9droAUVtcB4PYTgQ+vAP76n7/WELE/iIE2Gb5GdN8rhpwTq9e6W2eSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sjR3A7tzT/3bsTAkK9DU0h4TMH/JWpnoaNVUEpLKUiqBPCkdD
	fBpMQYpjLoohzI82fOJTBJpOtLuOmy/+x+tNz7JUrTQwHxxoY2b0RhmP
X-Gm-Gg: AZFdTZd9hb664Vvsx54wiq/JEAyJBmEKI/h6jM/0bUg3/d/4GrznfPPEvK6JJsM9xm2
	tw9yxSlGp9WQGZprtEHm9zRak/pj1+OmREqP9uXadC+K3Q5MwhTTREKbjIVxykaMBGSz7MRRqhi
	c38MVxGMtI8YzHpgkYLz+4MFNlGQtJkJ0X2I/nnLbQJWe8vmzj6F/OyFxspmBAs6Ekc+cxgYkBB
	csVDjE0j7XXppc1397LgoxyULeJr7nQs/r41Ydz0ISoGmfKUTl8s7zswUeIfnmgm3R8gpuzxp1E
	kQL3WukxBMqO3gI8SCVUaZTGl81G8CmchX8QaJFyYglWmnHKklCkBi+q6gv0L+QmQM3hBfbMo5q
	7KyciTwTMJJfIxFqNiDOzZP4GxQrX1jueHpdEYiFH4fokogoZ7t61Ue6+9ZNK50AIMZrN+MnXic
	14h6GwgYxqMSnM9pqHhVSF/KSRFBWlyF7L3BZdH2z5WyuimjIeBrPpH7MalKyXSefNkUKRTXuWI
	Gs5iiG2IRy1oObFbOUqpfZemJDeV7zAf0nV5BqB6nX1UEAqAMsSHAiNAhSbYfMjEszk6C7GXNmf
	Zb9Zus3cstRsvjSrdsWLWsZ4TSz7IbfG8qkskq24bpXJD476CuHPRhALGrBEvsxYfHpmlOzUmT5
	9apxqRnNfu6QPE5a/M/LQVxxWvYGt
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr43551855e9.30.1796811866053;
        Wed, 09 Dec 2026 02:24:26 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:25 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:19 +0100
Subject: [PATCH v4 4/8] of: unittest: Test fw_devlink with GPIO nexus maps
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-4-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Add OF unit tests that call the fw_devlink add_links operation for GPIOs
routed through nexus maps. Verify that each mapped consumer has exactly
one link to the final GPIO provider rather than to the nexus.

Also cover direct references and all GPIO property spellings recognized
by fw_devlink, including the deprecated singular and unprefixed forms.

The gpio-map routes its entries to different providers so that selecting
the wrong entry is caught as well.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Drop the fwnode_links_purge() before add_links: the test nodes
    have no fwnode links at that point (Saravana)
v3: Route gpio-map entries to two providers, use a middle entry (Herve)
v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-3-17ac82dbe226@toradex.com
---
 drivers/of/unittest-data/tests-phandle.dtsi | 39 +++++++++++++++
 drivers/of/unittest.c                       | 74 +++++++++++++++++++++++++++++
 2 files changed, 113 insertions(+)

diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
index 554a996b2ef1..f5d7ee072c90 100644
--- a/drivers/of/unittest-data/tests-phandle.dtsi
+++ b/drivers/of/unittest-data/tests-phandle.dtsi
@@ -79,6 +79,45 @@ consumer-b {
 				phandle-list-bad-args = <&provider2 1 0>,
 							<&provider4 0>;
 			};
+
+			fw-devlink-tests {
+				gpio_provider_a: gpio-controller-a {
+					#gpio-cells = <2>;
+				};
+
+				gpio_provider_b: gpio-controller-b {
+					#gpio-cells = <2>;
+				};
+
+				fwdevlink_nexus: nexus {
+					#gpio-cells = <2>;
+					gpio-map = <1 0 &gpio_provider_a 3 0>,
+						   <2 0 &gpio_provider_b 5 0>,
+						   <3 0 &gpio_provider_a 7 0>;
+					gpio-map-mask = <0xffffffff 0>;
+					gpio-map-pass-thru = <0 0xffffffff>;
+				};
+
+				gpio-compat-consumer {
+					gpios = <&fwdevlink_nexus 2 1>;
+				};
+
+				gpio-compat-singular-consumer {
+					gpio = <&fwdevlink_nexus 2 1>;
+				};
+
+				gpio-consumer {
+					test-gpios = <&fwdevlink_nexus 2 1>;
+				};
+
+				gpio-direct-consumer {
+					test-gpios = <&gpio_provider_a 1 0>;
+				};
+
+				gpio-singular-consumer {
+					test-gpio = <&fwdevlink_nexus 2 1>;
+				};
+			};
 		};
 	};
 };
diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index 3d570c032e3d..efabf7e2baca 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -10,6 +10,7 @@
 #include <linux/dma-direct.h> /* to test phys_to_dma/dma_to_phys */
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/fwnode.h>
 #include <linux/hashtable.h>
 #include <linux/libfdt.h>
 #include <linux/of.h>
@@ -710,6 +711,78 @@ static void __init of_unittest_parse_phandle_with_args_map(void)
 	}
 }
 
+static void __init of_unittest_fw_devlink_supplier(struct device_node *tests,
+						   const char *consumer_name,
+						   const char *supplier_name)
+{
+	struct device_node *consumer, *supplier;
+	struct fwnode_handle *consumer_fwnode;
+	struct fwnode_link *link;
+	unsigned int link_count = 0;
+	bool found = false;
+	int rc;
+
+	consumer = of_get_child_by_name(tests, consumer_name);
+	supplier = of_get_child_by_name(tests, supplier_name);
+	if (unittest(consumer && supplier, "missing consumer %s or supplier %s\n",
+		     consumer_name, supplier_name))
+		goto put_nodes;
+
+	consumer_fwnode = of_fwnode_handle(consumer);
+	rc = fwnode_call_int_op(consumer_fwnode, add_links);
+	if (rc == -EOPNOTSUPP) {
+		pr_info_once("fw_devlink tests skipped: OF supplier links are not supported\n");
+		goto purge_links;
+	}
+	if (unittest(!rc, "failed to add links for %pOF: %d\n", consumer, rc))
+		goto purge_links;
+
+	/*
+	 * The suppliers list should normally be accessed with fwnode_link_lock
+	 * held, but that lock is private to the driver core. These test nodes
+	 * are isolated and have no concurrent link updates.
+	 */
+	list_for_each_entry(link, &consumer_fwnode->suppliers, c_hook) {
+		link_count++;
+		if (link->supplier == of_fwnode_handle(supplier))
+			found = true;
+	}
+
+	unittest(link_count == 1, "%pOF has %u suppliers, expected 1\n", consumer, link_count);
+	unittest(found, "%pOF is not linked to supplier %pOF\n", consumer, supplier);
+
+purge_links:
+	fwnode_links_purge(consumer_fwnode);
+put_nodes:
+	of_node_put(consumer);
+	of_node_put(supplier);
+}
+
+static void __init of_unittest_fw_devlink(void)
+{
+	static const struct {
+		const char *consumer;
+		const char *supplier;
+	} cases[] = {
+		{ "gpio-compat-consumer", "gpio-controller-b" },
+		{ "gpio-compat-singular-consumer", "gpio-controller-b" },
+		{ "gpio-consumer", "gpio-controller-b" },
+		{ "gpio-direct-consumer", "gpio-controller-a" },
+		{ "gpio-singular-consumer", "gpio-controller-b" },
+	};
+	struct device_node *tests;
+	int i;
+
+	tests = of_find_node_by_path("/testcase-data/phandle-tests/fw-devlink-tests");
+	if (unittest(tests, "missing fw_devlink test data\n"))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++)
+		of_unittest_fw_devlink_supplier(tests, cases[i].consumer, cases[i].supplier);
+
+	of_node_put(tests);
+}
+
 static void __init of_unittest_property_string(void)
 {
 	const char *strings[4];
@@ -4490,6 +4563,7 @@ static int __init of_unittest(void)
 	of_unittest_dynamic();
 	of_unittest_parse_phandle_with_args();
 	of_unittest_parse_phandle_with_args_map();
+	of_unittest_fw_devlink();
 	of_unittest_printf();
 	of_unittest_property_string();
 	of_unittest_property_copy();

-- 
2.43.0

