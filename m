Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383124;
	b=gZ9YSqiGwqNKNy0Dgeb6uAVz5Q+RYnUmj2x0fuC93z+EOQccturGqxi4hkE//mLYdNUI
	 VKRYqqB3QO0koUsCdmiNIPT88G56USUuhuutMpSv4K7QbxPtpwrpSjjMoXdi3yrQoYVfQ
	 japcZN4ZawL2xFQg/VhsPAKqHputZmV3PlggGF3/4SFyLPnmhMLOmEMXL1ovAZG//mnS7
	 6x3OVPEotixaM9wCCZuhnKhGDsrZoMHaUX49kW/PkFshMU9X1yyXzmGjhdT8EVY3aGzEs
	 P2qNBFJEILzBJiVwvxmNBqht6wmF6agXmX8SpQYsw799UMhvl8S2839333+MBQ67ugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=md1filhjgApYpc2A8WwBCo+eMJx7yRDlNuR0Q0EHpiY=;
	b=HPRYvqF7V7YwWeofrq8yzhm52K8o/JKnJg0nRqBR5fC9RZNo908K79AJJ6tlrFjFSnIc
	 HLDQk/MWFZPXl6MF908uBeUWs0HY+T/WykyvjtRw0dfJi1IwG9ULkaJDWE+FISa23Wi5+
	 1FEfR6ozsfqgKHBGMqNvuhP8VANO6up1YzBw2rAMF1gsrQ2f65LNLSu9lM5f2DeHrNMo8
	 w+oE5z7xBS+B0gusWEw4fqypdSVEdzWzw3S8rS+8ppvkNKQSzP86Q2uKX3cO2AarQTCYN
	 27droKrhQM8MVddpUI9t/a/QO4PQ2uhr2StXli05TPJS7DdxztZT3+pF3DaXjq5LMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQt8dCVf;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7622606A681
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7622606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQt8dCVf
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92110499585so51267016d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383123; x=1798987923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=md1filhjgApYpc2A8WwBCo+eMJx7yRDlNuR0Q0EHpiY=;
        b=EQt8dCVfEdRwQAoVS1xmok4NZ8qXTjTCCB/GOKrat4Lu0bAhdgPtBDEtlKM8lKK0aL
         4uV9M1LSmgvlkMMx56zf/1nGPrgzE3MCW2X/2BpyUhGjalFG5qxK8P/JSyfDCLnxjB60
         xEgNwgg2ImXIM7k51EZ9YOZ0egI1SYMlOMOco9K5RZOMGQH2e8xmjTzlQAnJ2XBLQD1M
         TaODZV9zeIm+bmsKY8WYQW82lSVmp080PkGYKuW/PjdQh35Tl7WYp8npW8e83W8vpayQ
         ciaXVdkFPyiy6+aVPccV+PZrb2jTfQpe8DuK3xToXaHnF7Yi3lDOlbNrEpCcGGMcJe7i
         oTyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383123; x=1798987923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=md1filhjgApYpc2A8WwBCo+eMJx7yRDlNuR0Q0EHpiY=;
        b=OoPcbjnyipQi2drbtDSd01/4m/GzhU74i7zJO5MGI4gkDSbGpA9zsIjyw7KKNzfuFq
         DKLcDWn0ZVyyO6M6EOs9fLE+8cxlRnVgspMfOU82RgjAVQ+r++YcImAlkFIspQhZi1K7
         PISCbtg3x7OcRt5caK0NosebCGulFnGVueJOqWkJALS0jsCSRcuCgC4SiS5Q734QhNBd
         uWq5y1DWr2wN9ouEC+Q4to7dLBBq8F5vYp2bUJve6ZatwmgIMMRVKS5Oz/U5oUswaDjw
         nGXKntcu8buXmmd2H9NQsu2zvXqxh+kmj9gl1piNWX8Xp8iCUKTnwutc912eM0lnc5ub
         jG+g==
X-Forwarded-Encrypted: i=1; AL+hErEseVNK44REyjcvuX+3lzX5wk+Bp5PGAVjMY1aJLmbQ4h3Gno5oO7ucKwYNtBDlj643fOgUnB0NMZy0BjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3fQJwnxxtxBTjbnz2sxB3aLVpKn8y+85tLwe9MOHIwQf1zNk8
	R20lFXjPicPf2sdXW29oiFncBUjAor4aOSyKIxtL0Mc3TkRRpnOIIJBL
X-Gm-Gg: AZFdTZfhUBxUHHJNJZUUWm5m8T3Vtz4Qa3FuyFn8CtR1qipt2pDVn7iNJTIl1uDI1ed
	ZQv++XACFbwp1zAcFNAAKou+KN+jbjCG1dVkyPTbXKpvp1vRnjaFiESCQTxjVPf+df+ICUF2/Rl
	wAPHZ+egodhNbq+XA3TjM3lJzPvHGvqricpALuTSHPZXPsY3otPPXcIkjtjJOxlQGLmQekpbjfd
	olr3UB/D4k+zu6791hMJWLC5UUYveOuznvrAbBnanUbMPJmlUkZYWm/6Yx8IityTBoTCyziXEL8
	HBCAAd/xwbUTiVimYXdrLZOBnemCbHfSyO01QP6AtmX03UHq3Uib+njeKnazi3PYFdHROSOADL4
	gbBMBWVafO0SgnCfgbmXJT00Qa3Sasta45N5N5OJMtOsasNExeUf3zFaj+6jFS/b6af27xSUcAf
	p/MRRC6VYmCbEBMONt86eQbBdA7YRZwFEz7QrZ+7xt6r6P9Y4F8dMo5KWi21T884M2cmhD4uJoL
	Ca3XiPZDM0l7ABF0CG8hSndt7IedKnJXWNnKq5YZfvx5v20IDKpuIyIfQ24wrhDEMk1CErQwQLY
	rrq7OqSaAc4OaS7sP1FqngCQaIFWzfgg9Yavukz7kWG+0pBPbeTq7rZghjGLGL9J1SJ4Bn3lH12
	I/ouMe+humPWEWuAUGednSHBq0gKy3Sj68J29aZapaEJm2bD3inW0j5IJfzC54rvD+nPSWp14
X-Received: by 2002:ad4:5745:0:b0:924:7532:3667 with SMTP id 6a1803df08f44-9249fe0bbfdmr327107536d6.58.1798383122812;
        Sun, 27 Dec 2026 06:52:02 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.52.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:52:02 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 6/6] of: unittest: Test of_update_property() on detached node
Date: Sun, 27 Dec 2026 09:51:55 -0500
Message-ID: <20261227145155.70808-7-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

No test case updates a property of a node that is not attached.

Add one: attach a node, add a property to it, detach the node and
update the property. The test checks that the update succeeds and that
the node has the new value.

It also exercises the sysfs side of the update. If
__of_update_property_sysfs() does not check that the node is attached,
kernfs warns and the name of the property's sysfs file is freed twice,
which a KASAN or slub_debug build reports when this test runs.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/unittest.c | 54 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index b552a95fd..ab1a17ca9 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -1036,6 +1036,59 @@ static void __init of_unittest_changeset(void)
 #endif
 }
 
+static void __init of_unittest_update_detached(void)
+{
+#ifdef CONFIG_OF_DYNAMIC
+	struct property padd = { .name = "prop", .length = 4, .value = "old" };
+	struct property pupdate = { .name = "prop", .length = 4, .value = "new" };
+	struct property *ppadd, *ppupdate;
+	struct device_node *parent, *np;
+	const char *propstr = NULL;
+	int ret;
+
+	parent = of_find_node_by_path("/testcase-data/changeset");
+	np = __of_node_dup(NULL, "update-detached");
+	ppadd = __of_prop_dup(&padd, GFP_KERNEL);
+	ppupdate = __of_prop_dup(&pupdate, GFP_KERNEL);
+	if (!parent || !np || !ppadd || !ppupdate) {
+		unittest(0, "testcase setup failure\n");
+		goto out;
+	}
+
+	np->parent = parent;
+	ret = of_attach_node(np);
+	if (unittest(!ret, "fail attach node\n"))
+		goto out;
+
+	ret = of_add_property(np, ppadd);
+	unittest(!ret, "fail add prop\n");
+	if (ret)
+		__of_prop_free(ppadd);
+	ppadd = NULL;
+
+	ret = of_detach_node(np);
+	unittest(!ret, "fail detach node\n");
+
+	ret = of_update_property(np, ppupdate);
+	unittest(!ret, "fail update prop of detached node\n");
+	if (ret)
+		__of_prop_free(ppupdate);
+	ppupdate = NULL;
+
+	ret = of_property_read_string(np, "prop", &propstr);
+	unittest(!ret && !strcmp(propstr, "new"),
+		 "detached node does not have the updated prop\n");
+
+out:
+	if (ppadd)
+		__of_prop_free(ppadd);
+	if (ppupdate)
+		__of_prop_free(ppupdate);
+	of_node_put(np);
+	of_node_put(parent);
+#endif
+}
+
 static void __init __maybe_unused changeset_check_string(struct device_node *np,
 							 const char *prop_name,
 							 const char *expected_str)
@@ -4565,6 +4618,7 @@ static int __init of_unittest(void)
 	of_unittest_property_string();
 	of_unittest_property_copy();
 	of_unittest_changeset();
+	of_unittest_update_detached();
 	of_unittest_changeset_prop();
 	of_unittest_parse_interrupts();
 	of_unittest_parse_interrupts_extended();
-- 
2.47.3

