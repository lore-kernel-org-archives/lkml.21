Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190128;
	b=zucFnp68WKtYPK9dGW4mkKZDpkef9cTwbaUstJV8UZlPuNL/sl8Kb7334lT/inLenEIP
	 TGq4qjdxpAmVgxyp0WC82lVdJtZq/DtA4FbDzG7a3OkuMu2WsEme1yu7X1DixptIKBSEo
	 EogDMLVoPjI0nUuRRJzvDWZJDs6ma9xVj7sIAAxWTHjUmd2nagYim3uQFC+VO63DqmZpb
	 9Ps297td1wqUgLs7KRVCknRLuc98Jjwm6kEgnTtQrCCU6RArEZt/GGGUOfDpy3vJiDgTj
	 u1rsP7umStOxRBHuq7a+NJwNZL82gSjfgq5HXTpBgVs32f5MN6+PK4x8Kok1MzsPrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190128;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=SmPMw6J6Ic/PakbSme6glok9bbgOAZKX4Ac3NZNImP0=;
	b=1D953BBiwcPFvG4sFOd16YupVGWp+zJUs9fVcTrnamE2oxEwVzFtPtvfSqwmUQqfcpi3
	 jY7AaH2HkWltD00MEIX8YP2d1jV3MSdmatezFnn00ePJN1Q3guo+CrzXpTueu2/G8/iZj
	 qzzJO7FVseUMuehykxL7UzooIKeyxOkKJsYdMNxI9vjXNOt+cfJXydkiodknIYRkBcP73
	 5LpiWmWt3KjbeylFmHjikkGzLIM6ipUMbNKQcZyblCKVtrig//acfcN16MDOv9ggne9XF
	 hhq+xy+Xchs+D0vvip9tMHkCat6JzV4x4/wxq7FYRxbeyelfo5aLkyZ1JKeFUzvi/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lrm9rEY0;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C83606A321;
	Fri, 25 Dec 2026 09:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lrm9rEY0
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=SmPMw6J6Ic/PakbSme6glok9bbgOAZKX4Ac3NZNImP0=;
	b=Lrm9rEY0Qp05I9GdBMiX+ltGzZdWXKOsUYQlkIkWH/PNdEDdgr6ClifkwZ/uFM77jSwVDlo5r
	wTumIJ/OYgCAumF1oLTZ5F/Ji6mFY22P7DziVHyJZM4ddiqgHYQgv3pv0i2GiO89pyHlNfdAI+/
	8p6gUG3FbJ6iWDPaJMMwqFk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jwg591QjFzmV7y;
	Fri, 25 Dec 2026 17:13:33 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 077D540578;
	Fri, 25 Dec 2026 17:15:18 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:17 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <tan.shaopeng@jp.fujitsu.com>,
	<jic23@kernel.org>, <x86@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH v2 3/6] arm_mpam: Allow configuring monitors without reading the counter
Date: Fri, 25 Dec 2026 17:15:31 +0800
Message-ID: <20261225091534.2823633-4-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225091534.2823633-1-ruanjinjie@huawei.com>
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

__ris_msmon_read_locked() compares the desired CTL/FLT values with the
hardware and writes them on mismatch or reset_on_next_read before it
reads the counter value.

Allow mpam_msmon_read() to be called with a NULL @val to stop after
programming the monitor and resetting the counter. Existing callers pass
a valid pointer, so their behavior is unchanged.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 6b63424152fb..b5199190e77e 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1536,6 +1536,10 @@ static void __ris_msmon_read_locked(struct mon_read *m)
 			return;
 	}
 
+	/* Configuration-only operations do not read the counter. */
+	if (!m->val)
+		return;
+
 	switch (m->type) {
 	case mpam_feat_msmon_csu:
 		m->err = mpam_read_monsel_reg(msc, CSU, &now32);
@@ -1665,6 +1669,10 @@ static enum mpam_device_features mpam_msmon_choose_counter(struct mpam_class *cl
 	return mpam_feat_msmon_mbwu_31counter;
 }
 
+/*
+ * A NULL @val configures the monitor and resets the counter without reading
+ * the counter value.
+ */
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features type, u64 *val)
 {
@@ -1690,9 +1698,13 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		.type = type,
 		.val = val,
 	};
-	*val = 0;
+	if (val)
+		*val = 0;
 
 	err = _msmon_read(comp, &arg);
+	if (!val)
+		return err;
+
 	if (err == -EBUSY && class->nrdy_usec)
 		wait_jiffies = usecs_to_jiffies(class->nrdy_usec);
 
-- 
2.34.1

