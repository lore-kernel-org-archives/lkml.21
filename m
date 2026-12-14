Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252949;
	b=yXA1f0OGu7XaJA1bx2nXeilZQqSCBdxxwouyoU4NYyZmw2QKg55dFFYqO4pg6poisu+2
	 Pr0gqJ8QKgax4QO03uvLQTl3hoqO/uelaG+Apa/vfmmAKAW4RTZiAmrKmPA8TdGR+ar0Q
	 GyZIBukmogOzj3rvHGRIM+tKsiwcYawKvqFjrsjJ96AXVYxe/FdAo9QiylxTOUiVkoWrs
	 9TqqmgTryfuoVoISd/03hbENX2EUkZ2jj9kWDY+TrA5MQF65ry1UfDu2AepqcRm+UYxpR
	 R7xw2GMe06J5+5r7us4Gxo9EoNXk5Fm4h8dF7NRiB4jF4x6KV/tAw+TIVEu4yAhLQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252949;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=fc/JILF7nDrsq37a7VlQdov43ne1y15Lxv/CEz9fsPs=;
	b=hgb4HD/c0NA8x2fUsIxy5jTFlkrisZomG96aVJmmwfDUIlRCD/wrhOjW/wNhvqnBnHq5
	 Y82RihS0imVBk7K/PdVA8TSantsELKvI/CGVYgWZ3t5GwaL9nM08PPZiUOhPo082P2+v9
	 0szyi5sV51ofHXL5KFH2gnPGi/FXwjBGBEFVEqZ/Ggux5jY07AngJCqvPRC/y5D0Wkx/N
	 Bc7gmm/ff4vvYLJNen0wD80YEZOc9OUqO9f5Qdr4ilzwx04Fs5GtytbxTT686xebb4t8I
	 hpIzOZziE9uKnJPtlm9EtS2hQF4jFQSO42/UiWCkJmRm+gmIO3pRYrBcy8k6b1PRCwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5qEY6ESo;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F77D60A261D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F77D60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5qEY6ESo
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=fc/JILF7nDrsq37a7VlQdov43ne1y15Lxv/CEz9fsPs=;
	b=5qEY6ESoTwenUyQNrr/qhUxbDcbtalcFL2sFH9BXhGS+i2I2eJGSiegBxUVY9ce5IuDKO60Uy
	6+DwZdpTZEwOPINSGbvNbSSsFQfG8pYFzigMJ4ItLfnhFBviBUAw+fMHhCAhJF67HhiB6766ngy
	pts8+klNy8cBAGqr2+Zxrt8=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vm35j4zpSt6;
	Mon, 14 Dec 2026 20:54:08 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id DAEAB4058C;
	Mon, 14 Dec 2026 20:55:44 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:44 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 9/9] arm_mpam: resctrl: Add kunit tests for narrow PARTID helpers
Date: Mon, 14 Dec 2026 20:55:48 +0800
Message-ID: <20261214125548.532139-11-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214125548.532139-1-ruanjinjie@huawei.com>
References: <20261214125548.532139-1-ruanjinjie@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Add kunit tests covering:
- The RMID to monitoring group/PMG encoding
- The request PARTID to intPARTID modulo mapping
- CLOSID membership across legacy, CDP and narrowing modes
- The (CLOSID, RMID) translation helper, including the decode of the
  upper half of the CDP index range, which must never be allocated.

The tests use the setup-time constants, and call
resctrl_update_partid_translation() so the arithmetic is exercised
rather than duplicated. Each test saves the state it changes and
restores it before returning.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Save and restore the live PARTID map instead of resetting it to
  (0, 0): the tests can run where MPAM is already enabled.
- Cover the CDP + extra request PARTID index decode.
- Use the setup-time constants of the previous patch.
- Enable the MPAM driver in .kunitconfig, without it the suites cannot
  build.
---
 drivers/resctrl/.kunitconfig        |   5 +
 drivers/resctrl/mpam_devices.c      |   9 +
 drivers/resctrl/mpam_internal.h     |   3 +
 drivers/resctrl/test_mpam_resctrl.c | 560 ++++++++++++++++++++++++++++
 4 files changed, 577 insertions(+)
 create mode 100644 drivers/resctrl/.kunitconfig

diff --git a/drivers/resctrl/.kunitconfig b/drivers/resctrl/.kunitconfig
new file mode 100644
index 000000000000..cc71879a9ea5
--- /dev/null
+++ b/drivers/resctrl/.kunitconfig
@@ -0,0 +1,5 @@
+CONFIG_KUNIT=y
+CONFIG_ARM64_MPAM=y
+CONFIG_ARM64_MPAM_DRIVER=y
+CONFIG_RESCTRL_FS=y
+CONFIG_MPAM_KUNIT_TEST=y
diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 0b47d3e0d475..5995651c5014 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -173,6 +173,15 @@ void mpam_partid_map_exit(void)
 	mpam_num_closid = 0;
 }
 
+#ifdef CONFIG_MPAM_KUNIT_TEST
+/* Used by the KUnit tests to restore the live mapping after poking it. */
+void mpam_partid_map_get(u32 *num_partid, u32 *num_closid)
+{
+	*num_partid = mpam_num_partid;
+	*num_closid = mpam_num_closid;
+}
+#endif
+
 /*
  * Map a request PARTID onto its owning control group using modulo
  * interleaving, which keeps the request PARTIDs below the control group
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1bbc5b3e7091..5a31fc68813f 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -546,6 +546,9 @@ extern u8 mpam_pmg_max;
 u16 mpam_partid_to_intpartid(u16 partid);
 void mpam_partid_map_init(u32 num_partid, u32 num_closid);
 void mpam_partid_map_exit(void);
+#ifdef CONFIG_MPAM_KUNIT_TEST
+void mpam_partid_map_get(u32 *num_partid, u32 *num_closid);
+#endif
 
 /* Scheduled work callback to enable mpam once all MSC have been probed */
 void mpam_enable(struct work_struct *work);
diff --git a/drivers/resctrl/test_mpam_resctrl.c b/drivers/resctrl/test_mpam_resctrl.c
index b93d6ad87e43..c5fc76742e3d 100644
--- a/drivers/resctrl/test_mpam_resctrl.c
+++ b/drivers/resctrl/test_mpam_resctrl.c
@@ -296,6 +296,555 @@ static void test_percent_to_max_rounding(struct kunit *test)
 	KUNIT_EXPECT_LE(test, 4 * num_rounded_up, 3 * total);
 }
 
+/*
+ * Test cases for CDP and PARTID narrowing compatibility
+ */
+
+struct cdp_narrowing_test_case {
+	bool cdp_enabled;
+	bool narrowing_enabled;
+	u32 closid;
+	u32 rmid;
+	u8 pmg_max;
+	u32 expected_partid_d;
+	u32 expected_partid_i;
+	u8 expected_pmg_d;
+	u8 expected_pmg_i;
+	const char *desc;
+};
+
+static const struct cdp_narrowing_test_case cdp_narrowing_cases[] = {
+	{
+		.cdp_enabled = false,
+		.narrowing_enabled = false,
+		.closid = 5,
+		.rmid = 3,
+		.pmg_max = 127,
+		.expected_partid_d = 5,
+		.expected_partid_i = 5,
+		.expected_pmg_d = 3,
+		.expected_pmg_i = 3,
+		.desc = "CDP=0, narrow=0: basic mapping"
+	},
+	{
+		.cdp_enabled = false,
+		.narrowing_enabled = true,
+		.closid = 5,
+		.rmid = 258,
+		.pmg_max = 127,
+		.expected_partid_d = 2,
+		.expected_partid_i = 2,
+		.expected_pmg_d = 2,
+		.expected_pmg_i = 2,
+		.desc = "CDP=0, narrow=1: extract reqPARTID from rmid"
+	},
+	{
+		.cdp_enabled = true,
+		.narrowing_enabled = false,
+		.closid = 5,
+		.rmid = 3,
+		.pmg_max = 127,
+		.expected_partid_d = 10,
+		.expected_partid_i = 11,
+		.expected_pmg_d = 3,
+		.expected_pmg_i = 3,
+		.desc = "CDP=1, narrow=0: CDP DATA/CODE split"
+	},
+	{
+		.cdp_enabled = true,
+		.narrowing_enabled = true,
+		.closid = 5,
+		.rmid = 258,
+		.pmg_max = 127,
+		.expected_partid_d = 4,
+		.expected_partid_i = 5,
+		.expected_pmg_d = 2,
+		.expected_pmg_i = 2,
+		.desc = "CDP=1, narrow=1: both features combined"
+	},
+	{
+		.cdp_enabled = false,
+		.narrowing_enabled = false,
+		.closid = 65535,
+		.rmid = 0,
+		.pmg_max = 127,
+		.expected_partid_d = 65535,
+		.expected_partid_i = 65535,
+		.expected_pmg_d = 0,
+		.expected_pmg_i = 0,
+		.desc = "Boundary: max closid"
+	},
+	{
+		.cdp_enabled = false,
+		.narrowing_enabled = false,
+		.closid = 0,
+		.rmid = 127,
+		.pmg_max = 127,
+		.expected_partid_d = 0,
+		.expected_partid_i = 0,
+		.expected_pmg_d = 127,
+		.expected_pmg_i = 127,
+		.desc = "Boundary: max pmg"
+	},
+	{
+		.cdp_enabled = false,
+		.narrowing_enabled = true,
+		.closid = 0,
+		.rmid = 639,
+		.pmg_max = 159,
+		.expected_partid_d = 3,
+		.expected_partid_i = 3,
+		.expected_pmg_d = 159,
+		.expected_pmg_i = 159,
+		.desc = "Narrowing with pmg_max=159"
+	},
+	{
+		.cdp_enabled = true,
+		.narrowing_enabled = true,
+		.closid = 10,
+		.rmid = 1280,
+		.pmg_max = 127,
+		.expected_partid_d = 20,
+		.expected_partid_i = 21,
+		.expected_pmg_d = 0,
+		.expected_pmg_i = 0,
+		.desc = "CDP + narrowing with reqPARTID=10"
+	},
+};
+
+static void cdp_narrowing_test_desc(const struct cdp_narrowing_test_case *param,
+				    char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->desc);
+}
+
+KUNIT_ARRAY_PARAM(cdp_narrowing, cdp_narrowing_cases, cdp_narrowing_test_desc);
+
+static void test_cdp_narrowing_mapping(struct kunit *test)
+{
+	const struct cdp_narrowing_test_case *param = test->param_value;
+	bool saved_cdp, saved_narrowing;
+	u32 partid_d, partid_i;
+	u8 saved_pmg_max;
+	u8 pmg_d, pmg_i;
+
+	saved_pmg_max = mpam_pmg_max;
+	saved_cdp = cdp_enabled;
+	saved_narrowing = resctrl_using_extra_partids;
+
+	mpam_pmg_max = param->pmg_max;
+	cdp_enabled = param->cdp_enabled;
+	resctrl_using_extra_partids = param->narrowing_enabled;
+
+	resctrl_closid_rmid_to_partid_pmg(param->closid, param->rmid,
+					  &partid_d, &partid_i,
+					  &pmg_d, &pmg_i);
+
+	KUNIT_EXPECT_EQ(test, partid_d, param->expected_partid_d);
+	KUNIT_EXPECT_EQ(test, partid_i, param->expected_partid_i);
+	KUNIT_EXPECT_EQ(test, pmg_d, param->expected_pmg_d);
+	KUNIT_EXPECT_EQ(test, pmg_i, param->expected_pmg_i);
+
+	mpam_pmg_max = saved_pmg_max;
+	cdp_enabled = saved_cdp;
+	resctrl_using_extra_partids = saved_narrowing;
+}
+
+static void test_cdp_narrowing_consistency(struct kunit *test)
+{
+	u32 partid_d1, partid_i1, partid_d2, partid_i2;
+	u8 pmg_d1, pmg_i1, pmg_d2, pmg_i2;
+	bool saved_cdp, saved_narrowing;
+	u8 saved_pmg_max;
+
+	saved_pmg_max = mpam_pmg_max;
+	saved_cdp = cdp_enabled;
+	saved_narrowing = resctrl_using_extra_partids;
+
+	mpam_pmg_max = 127;
+
+	cdp_enabled = true;
+	resctrl_using_extra_partids = false;
+	resctrl_closid_rmid_to_partid_pmg(10, 5, &partid_d1, &partid_i1,
+					  &pmg_d1, &pmg_i1);
+
+	cdp_enabled = true;
+	resctrl_using_extra_partids = false;
+	resctrl_closid_rmid_to_partid_pmg(10, 7, &partid_d2, &partid_i2,
+					  &pmg_d2, &pmg_i2);
+
+	KUNIT_EXPECT_EQ(test, partid_d1, partid_d2);
+	KUNIT_EXPECT_EQ(test, partid_i1, partid_i2);
+	KUNIT_EXPECT_EQ(test, partid_i1, partid_d1 + 1);
+
+	mpam_pmg_max = saved_pmg_max;
+	cdp_enabled = saved_cdp;
+	resctrl_using_extra_partids = saved_narrowing;
+}
+
+static void test_narrowing_rmid_encode_decode(struct kunit *test)
+{
+	bool saved_narrowing;
+	u8 pmg, decoded_pmg;
+	u8 saved_pmg_max;
+	u16 partid;
+	u32 rmid;
+
+	saved_pmg_max = mpam_pmg_max;
+	saved_narrowing = resctrl_using_extra_partids;
+
+	mpam_pmg_max = 127;
+	resctrl_using_extra_partids = true;
+
+	for (partid = 0; partid < 100; partid++) {
+		for (pmg = 0; pmg <= mpam_pmg_max; pmg += 10) {
+			rmid = partid * (mpam_pmg_max + 1) + pmg;
+
+			KUNIT_EXPECT_EQ(test, resctrl_rmid_to_grp(rmid), partid);
+			decoded_pmg = resctrl_rmid_to_pmg(rmid);
+			KUNIT_EXPECT_EQ(test, decoded_pmg, pmg);
+		}
+	}
+
+	mpam_pmg_max = saved_pmg_max;
+	resctrl_using_extra_partids = saved_narrowing;
+}
+
+static void test_narrowing_rmid_idx_encode(struct kunit *test)
+{
+	u32 closid, rmid, idx;
+	bool saved_narrowing;
+	u8 saved_pmg_max;
+
+	saved_pmg_max = mpam_pmg_max;
+	saved_narrowing = resctrl_using_extra_partids;
+
+	mpam_pmg_max = 127;
+
+	resctrl_using_extra_partids = false;
+	for (closid = 0; closid < 10; closid++) {
+		for (rmid = 0; rmid < 10; rmid++) {
+			idx = resctrl_arch_rmid_idx_encode(closid, rmid);
+			KUNIT_EXPECT_EQ(test, idx, closid * 128 + rmid);
+		}
+	}
+
+	resctrl_using_extra_partids = true;
+	for (closid = 0; closid < 10; closid++) {
+		for (rmid = 0; rmid < 1000; rmid += 100) {
+			idx = resctrl_arch_rmid_idx_encode(closid, rmid);
+			KUNIT_EXPECT_EQ(test, idx, rmid);
+		}
+	}
+
+	mpam_pmg_max = saved_pmg_max;
+	resctrl_using_extra_partids = saved_narrowing;
+}
+
+struct partid_translation_state {
+	struct resctrl_partid_translation translation;
+	u32 num_closid;
+	u32 num_partid;
+	u32 map_num_partid;
+	u32 map_num_closid;
+	u16 mpam_partid_max;
+	bool cdp_enabled;
+	bool using_extra_partids;
+};
+
+static void
+save_partid_translation_state(struct partid_translation_state *s)
+{
+	s->translation = partid_translation;
+	s->num_closid = resctrl_num_closid;
+	s->num_partid = resctrl_num_partid;
+	s->mpam_partid_max = mpam_partid_max;
+	s->cdp_enabled = cdp_enabled;
+	s->using_extra_partids = resctrl_using_extra_partids;
+	mpam_partid_map_get(&s->map_num_partid, &s->map_num_closid);
+}
+
+static void
+restore_partid_translation_state(const struct partid_translation_state *s)
+{
+	partid_translation = s->translation;
+	resctrl_num_closid = s->num_closid;
+	resctrl_num_partid = s->num_partid;
+	mpam_partid_max = s->mpam_partid_max;
+	cdp_enabled = s->cdp_enabled;
+	resctrl_using_extra_partids = s->using_extra_partids;
+	mpam_partid_map_init(s->map_num_partid, s->map_num_closid);
+}
+
+static void test_narrowing_rmid_idx_decode(struct kunit *test)
+{
+	struct partid_translation_state saved;
+	u32 decoded_closid, decoded_rmid;
+	u32 idx, closid, rmid;
+	u8 saved_pmg_max;
+
+	save_partid_translation_state(&saved);
+	saved_pmg_max = mpam_pmg_max;
+
+	mpam_pmg_max = 127;
+	cdp_enabled = false;
+	resctrl_num_closid = 32;
+	resctrl_num_partid = 32;
+
+	resctrl_using_extra_partids = false;
+	resctrl_update_partid_translation();
+
+	for (closid = 0; closid < 10; closid++) {
+		for (rmid = 0; rmid < 10; rmid++) {
+			idx = closid * 128 + rmid;
+			resctrl_arch_rmid_idx_decode(idx, &decoded_closid, &decoded_rmid);
+			KUNIT_EXPECT_EQ(test, decoded_closid, closid);
+			KUNIT_EXPECT_EQ(test, decoded_rmid, rmid);
+		}
+	}
+
+	/* 64 request PARTIDs, 32 internal PARTIDs. */
+	mpam_partid_max = 63;
+	resctrl_num_partid = 64;
+	resctrl_using_extra_partids = true;
+	resctrl_update_partid_translation();
+
+	for (idx = 0; idx < 5000; idx += 500) {
+		u16 partid = resctrl_rmid_to_grp(idx);
+		u16 intpartid = mpam_partid_to_intpartid(partid);
+
+		resctrl_arch_rmid_idx_decode(idx, &decoded_closid, &decoded_rmid);
+		KUNIT_EXPECT_EQ(test, decoded_closid, intpartid);
+		KUNIT_EXPECT_EQ(test, decoded_rmid, idx);
+	}
+
+	mpam_pmg_max = saved_pmg_max;
+	restore_partid_translation_state(&saved);
+}
+
+static void test_narrowing_rmid_idx_decode_cdp(struct kunit *test)
+{
+	struct partid_translation_state saved;
+	u32 decoded_closid, decoded_rmid;
+	u32 idx;
+	u8 saved_pmg_max;
+
+	save_partid_translation_state(&saved);
+	saved_pmg_max = mpam_pmg_max;
+
+	/* 256 request PARTIDs, 32 internal PARTIDs, 128 CDP pairs. */
+	mpam_pmg_max = 127;
+	mpam_partid_max = 255;
+	resctrl_num_partid = 256;
+	resctrl_num_closid = 32;
+	cdp_enabled = true;
+	resctrl_using_extra_partids = true;
+	resctrl_update_partid_translation();
+
+	/* Group 0 uses request PARTIDs 0/1 and internal PARTIDs 0/1. */
+	resctrl_arch_rmid_idx_decode(0, &decoded_closid, &decoded_rmid);
+	KUNIT_EXPECT_EQ(test, decoded_closid, 0);
+	KUNIT_EXPECT_EQ(test, decoded_rmid, 0);
+
+	/*
+	 * Group 5 uses request PARTIDs 10/11, internal PARTIDs 10/11,
+	 * which is control group 5.
+	 */
+	idx = 5 * 128 + 3;
+	resctrl_arch_rmid_idx_decode(idx, &decoded_closid, &decoded_rmid);
+	KUNIT_EXPECT_EQ(test, decoded_closid, 5);
+	KUNIT_EXPECT_EQ(test, decoded_rmid, idx);
+
+	/* Group 127 is the last one with a (data, code) pair. */
+	resctrl_arch_rmid_idx_decode(127 * 128, &decoded_closid, &decoded_rmid);
+	KUNIT_EXPECT_EQ(test, decoded_closid, 15);
+
+	/*
+	 * Group 128 has no pair of request PARTIDs within the range, so its
+	 * CLOSID never matches and can't be allocated.
+	 */
+	resctrl_arch_rmid_idx_decode(128 * 128, &decoded_closid, &decoded_rmid);
+	KUNIT_EXPECT_EQ(test, decoded_closid, 31);
+
+	mpam_pmg_max = saved_pmg_max;
+	restore_partid_translation_state(&saved);
+}
+
+struct partid_mapping_case {
+	u16 partid;
+	u16 num_partid;
+	u16 num_closid;
+	u16 expected_intpartid;
+	const char *desc;
+};
+
+static const struct partid_mapping_case partid_mapping_cases[] = {
+	{ 0, 128, 32, 0, "First PARTID maps to first intPARTID" },
+	{ 31, 128, 32, 31, "Last intPARTID maps 1:1" },
+	{ 32, 128, 32, 0, "First extra PARTID wraps to intPARTID 0" },
+	{ 33, 128, 32, 1, "Second extra PARTID wraps to intPARTID 1" },
+	{ 63, 128, 32, 31, "PARTID 63 wraps to intPARTID 31" },
+	{ 64, 128, 32, 0, "PARTID 64 wraps to intPARTID 0" },
+	{ 127, 128, 32, 31, "Max PARTID wraps to intPARTID 31" },
+	{ 15, 64, 16, 15, "Small config: PARTID 15 → intPARTID 15" },
+	{ 16, 64, 16, 0, "Small config: PARTID 16 wraps to 0" },
+	{ 63, 64, 16, 15, "Small config: max PARTID wraps to 15" },
+};
+
+static void partid_mapping_desc(const struct partid_mapping_case *param,
+				char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->desc);
+}
+
+KUNIT_ARRAY_PARAM(partid_mapping, partid_mapping_cases, partid_mapping_desc);
+
+static void test_narrowing_partid_mapping(struct kunit *test)
+{
+	const struct partid_mapping_case *param = test->param_value;
+	u32 saved_num_partid, saved_num_closid;
+	u16 result;
+
+	mpam_partid_map_get(&saved_num_partid, &saved_num_closid);
+	mpam_partid_map_init(param->num_partid, param->num_closid);
+
+	result = mpam_partid_to_intpartid(param->partid);
+	KUNIT_EXPECT_EQ(test, result, param->expected_intpartid);
+
+	mpam_partid_map_init(saved_num_partid, saved_num_closid);
+}
+
+struct partid_in_closid_case {
+	u16 partid;
+	u32 closid;
+	bool cdp_enabled;
+	u16 num_closid;
+	bool expected;
+	const char *desc;
+};
+
+static const struct partid_in_closid_case partid_in_closid_cases[] = {
+	{ 10, 10, false, 32, true, "Legacy: exact match" },
+	{ 10, 11, false, 32, false, "Legacy: no match" },
+	{ 20, 10, true, 32, true, "CDP: even PARTID for closid 10" },
+	{ 21, 10, true, 32, true, "CDP: odd PARTID for closid 10" },
+	{ 22, 10, true, 32, false, "CDP: PARTID 22 not in closid 10" },
+	{ 10, 10, false, 32, true, "Narrowing: PARTID 10 -> intPARTID 10" },
+	{ 42, 10, false, 32, true, "Narrowing: PARTID 42 wraps to intPARTID 10" },
+	{ 74, 10, false, 32, true, "Narrowing: PARTID 74 wraps to intPARTID 10" },
+	{ 43, 10, false, 32, false, "Narrowing: PARTID 43 -> intPARTID 11" },
+	{ 20, 10, true, 32, true, "CDP+narrow: even PARTID 20 -> intPARTID 10" },
+	{ 21, 10, true, 32, true, "CDP+narrow: odd PARTID 21 -> intPARTID 10" },
+	{ 84, 10, true, 32, true, "CDP+narrow: PARTID 84 wraps to intPARTID 10" },
+	{ 86, 10, true, 32, false, "CDP+narrow: PARTID 86 -> intPARTID 11" },
+};
+
+static void partid_in_closid_desc(const struct partid_in_closid_case *param,
+				  char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", param->desc);
+}
+
+KUNIT_ARRAY_PARAM(partid_in_closid, partid_in_closid_cases,
+		  partid_in_closid_desc);
+
+static void test_narrowing_partid_in_closid(struct kunit *test)
+{
+	const struct partid_in_closid_case *param = test->param_value;
+	struct partid_translation_state saved;
+	bool result;
+
+	save_partid_translation_state(&saved);
+
+	cdp_enabled = param->cdp_enabled;
+	resctrl_num_closid = param->num_closid;
+	resctrl_num_partid = param->num_closid;
+	resctrl_using_extra_partids = false;
+	resctrl_update_partid_translation();
+
+	result = resctrl_partid_in_closid(param->partid, param->closid);
+	KUNIT_EXPECT_EQ(test, result, param->expected);
+
+	restore_partid_translation_state(&saved);
+}
+
+static void test_narrowing_boundary_conditions(struct kunit *test)
+{
+	bool saved_narrowing;
+	u8 saved_pmg_max;
+	u32 rmid, idx;
+	u16 partid;
+	u8 pmg;
+
+	saved_pmg_max = mpam_pmg_max;
+	saved_narrowing = resctrl_using_extra_partids;
+
+	resctrl_using_extra_partids = true;
+
+	mpam_pmg_max = 255;
+	rmid = 255 * 256 + 255;
+	partid = resctrl_rmid_to_grp(rmid);
+	pmg = resctrl_rmid_to_pmg(rmid);
+	KUNIT_EXPECT_EQ(test, partid, 255);
+	KUNIT_EXPECT_EQ(test, pmg, 255);
+
+	mpam_pmg_max = 127;
+	rmid = 100 * 128 + 127;
+	partid = resctrl_rmid_to_grp(rmid);
+	pmg = resctrl_rmid_to_pmg(rmid);
+	KUNIT_EXPECT_EQ(test, partid, 100);
+	KUNIT_EXPECT_EQ(test, pmg, 127);
+
+	mpam_pmg_max = 0;
+	rmid = 50;
+	partid = resctrl_rmid_to_grp(rmid);
+	pmg = resctrl_rmid_to_pmg(rmid);
+	KUNIT_EXPECT_EQ(test, partid, 50);
+	KUNIT_EXPECT_EQ(test, pmg, 0);
+
+	mpam_pmg_max = 15;
+	idx = resctrl_arch_rmid_idx_encode(0, 1000);
+	KUNIT_EXPECT_EQ(test, idx, 1000);
+
+	mpam_pmg_max = saved_pmg_max;
+	resctrl_using_extra_partids = saved_narrowing;
+}
+
+static void test_narrowing_full_range_mapping(struct kunit *test)
+{
+	u32 saved_num_partid, saved_num_closid;
+	u16 partid, intpartid;
+	bool saved_narrowing;
+	u8 saved_pmg_max;
+	int count = 0;
+	u32 rmid;
+
+	saved_pmg_max = mpam_pmg_max;
+	saved_narrowing = resctrl_using_extra_partids;
+	mpam_partid_map_get(&saved_num_partid, &saved_num_closid);
+
+	mpam_pmg_max = 31;
+	resctrl_using_extra_partids = true;
+	mpam_partid_map_init(64, 16);
+
+	for (rmid = 0; rmid < 2048; rmid += 32) {
+		partid = resctrl_rmid_to_grp(rmid);
+		intpartid = mpam_partid_to_intpartid(partid);
+
+		KUNIT_EXPECT_LT(test, partid, 64);
+		KUNIT_EXPECT_LT(test, intpartid, 16);
+		KUNIT_EXPECT_EQ(test, intpartid, partid % 16);
+
+		count++;
+	}
+
+	KUNIT_EXPECT_GT(test, count, 0);
+
+	mpam_partid_map_init(saved_num_partid, saved_num_closid);
+	mpam_pmg_max = saved_pmg_max;
+	resctrl_using_extra_partids = saved_narrowing;
+}
+
 static struct kunit_case mpam_resctrl_test_cases[] = {
 	KUNIT_CASE(test_get_mba_granularity),
 	KUNIT_CASE_PARAM(test_mbw_max_to_percent, test_percent_value_gen_params),
@@ -304,6 +853,17 @@ static struct kunit_case mpam_resctrl_test_cases[] = {
 	KUNIT_CASE(test_percent_to_max_rounding),
 	KUNIT_CASE_PARAM(test_percent_max_roundtrip_stability,
 			 test_all_bwa_wd_gen_params),
+	KUNIT_CASE_PARAM(test_cdp_narrowing_mapping, cdp_narrowing_gen_params),
+	KUNIT_CASE(test_cdp_narrowing_consistency),
+	KUNIT_CASE(test_narrowing_rmid_encode_decode),
+	KUNIT_CASE(test_narrowing_rmid_idx_encode),
+	KUNIT_CASE(test_narrowing_rmid_idx_decode),
+	KUNIT_CASE(test_narrowing_rmid_idx_decode_cdp),
+	KUNIT_CASE_PARAM(test_narrowing_partid_mapping, partid_mapping_gen_params),
+	KUNIT_CASE_PARAM(test_narrowing_partid_in_closid,
+			 partid_in_closid_gen_params),
+	KUNIT_CASE(test_narrowing_boundary_conditions),
+	KUNIT_CASE(test_narrowing_full_range_mapping),
 	{}
 };
 
-- 
2.34.1

