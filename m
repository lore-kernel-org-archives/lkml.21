Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009113;
	b=Feu7u1eTPW0NSbOU+cy4vGFqAL5X5glCUE2He6jkgEPUbc9JexyH5aIAGuTlYIj/Jvnt
	 B4MlURR0hmIX68lUril9rA/1oPyu6G4KTuikUJPuCbZD8KxZL/RKH/dmt9IG7Cch18eLH
	 GWWd+g4ktoAihz5Pq3Rh1uX48x+Es6+OV0x72yCkriMpBby3Dszi2E5Bmi46AypX81qUn
	 CXraXUZe4tft/Z4u5Yk8klLLX2ElwNpSN4f/ZrM+opR+K1nRZ9Cfc7J6O5iVv0hNzM7xf
	 xMMd44sPP1Y7I/Bz4lWi2PKn+yO0u7LnPPBL3qwflWnPTtSHgK3QrUcvZBZbCjq4vdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009113;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=SVRdIN3i5d3hFGKbaeWmGJhaPxGeiwHbTi+xHE8/HD4=;
	b=b0poAZ4xipOtPgiqWdW7/N304VoAQ1hGhw5/XT/GWLGFupLAX6SkV6SJCi1xIG1bUtai
	 KIHTHA89xNk5RRBlJ8JftcWXskbxWCVcsCmGzZ3QpFDvMtmV4Zbv+6Z8AXMCrtW88+rOp
	 XcIW5robSXHlJ06aS821pk5n1JnOfwjnh1P06LdSUkhZR8UsLhTt1RGISxCzorbFv7A0x
	 YWlSVTtXm9/n0quYLy0KWffiQhbo1Xt9DnSJngmk4pufB9Y/yOrpL7LB8eFGYI0KRJgU8
	 C/qsdOWZWPy+Fzyl+xpzJrEFSmUuUk+FlNxy4laWyyImy+6MZl07jGAbWyiaybxJ6aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="W/144bN4";
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625E4606A33B;
	Mon, 30 Nov 2026 03:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625E4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=W/144bN4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=SVRdIN3i5d3hFGKbaeWmGJhaPxGeiwHbTi+xHE8/HD4=;
	b=W/144bN4/grHw0QuvETPVYsxF+wH1NaIp5KGBWeeBgce9zS+vnCuxOdyvT8HHdFeehLSNHbp0
	dNWnqcGvKW8eeFIxkNUcD7w0wqA9MfDvS2eKBxCgwg72xLV8CiT7sp9w+0r5EUboX6Q6N/YcFGd
	+Qq86CITRwnVPciVXbsV9+M=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jd8XB2flVzRhVC;
	Mon, 30 Nov 2026 11:24:42 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D56B340561;
	Mon, 30 Nov 2026 11:25:03 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:02 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 05/12] arm_mpam: Treat adopting a config feature as a change
Date: Mon, 30 Nov 2026 11:24:40 +0800
Message-ID: <20261130032447.3400694-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

maybe_update_config() only reprogrammed a register when the new value
differed from the old one. Zero is a valid value, so adopting a feature
with the reset value looked unchanged and was never written to hardware.

The stored config is also cleared before the MSC reset, so a failed reset
leaves hardware holding values the config no longer records. Those must
be reprogrammed even when the value matches.

Reprogram when the old config does not have the feature, or when the
value differs, as before.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..24f9cb45766a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3388,7 +3388,10 @@ void mpam_enable(struct work_struct *work)
 }
 
 #define maybe_update_config(cfg, feature, newcfg, member, changes) do { \
-	if (mpam_has_feature(feature, newcfg) &&			\
+	if (!mpam_has_feature(feature, newcfg))				\
+		break;							\
+									\
+	if (!mpam_has_feature(feature, cfg) ||				\
 	    (newcfg)->member != (cfg)->member) {			\
 		(cfg)->member = (newcfg)->member;			\
 		mpam_set_feature(feature, cfg);				\
-- 
2.34.1

