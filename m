Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009106;
	b=CNHxxzJgyXB3cZZZluB04Czmputmibv/Cgp0rgXs3A7HHE61rfTWgoeN2tpdCy7Ulh3C
	 olGwgOcYRt2ZUXDThG7DSg/fSoq6+kV6SHV6i3MK43ddtBrxtDZ/htUFOdw5hxoT3E+qa
	 vEgHw4Lzo8jmuNLMBp1SBqoet5php+5cW4e+sQuE+9UVf0pnk4mi1fSW/zqzZoERlDvGM
	 e9oyr6Nm2VNWYTVYpih+AmzLDhKpBs0HqBqE3Yweln3AjG9KmSpkqY8FZl1smXhlrZFrO
	 rCSnZGGHw6ZOgMOB2XnS9XiYgV59tsjn3pm2FL9+MOJDnpNU1XsgTNyZ7m1UKOTlogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009106;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=h9KPr84501hfS4Ra1+5jeL0TyPjq4oT9lMqOprhU7w0=;
	b=LvUL1QBgmaqY7NINCDQi8HqnlUXUW4Mwl1u4D6rsQVyuH5PtBvevnYIQu1GDgN1Ltb8H
	 7l2BC5au7Rqwx/S8sPffdPiTF9KO51VTKTP5Bbf9QDBY10/YK5oJWWmYlFwCfVK0ksroN
	 LYBwbIWeKk5V/eK6ea5yNLw1sTV7Zkps152cc3FhtpTWTYRF7EgI4NdQvU79tmJqGtSdp
	 BP3DWWZmfM7fEj+OML+MD+FVuJsAWiav6cV9VR9sK8VRG9zV9Ln23lj7spD4E+vY+b6CN
	 B8wiK93anXa/tmD36NzyrQU9SEo5PpGBovK6ERXaGzWLIn2RcdYvyLqSxsCfsoRDvXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nXsvkps0;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD3F606A327;
	Mon, 30 Nov 2026 03:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD3F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nXsvkps0
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=h9KPr84501hfS4Ra1+5jeL0TyPjq4oT9lMqOprhU7w0=;
	b=nXsvkps0Edr2t7yraGYeLWPU9SvdJMawFBESkFv6YP6/Ywoe2nSOWA5vYrm2+X3+kwn9Dkubn
	0zv5aMoIn+g0q4B8qWYR7sX5HcDIxCQPDWhDLLjG9qfcsu6jaWLkPZ5DjsksgfoBDxdywIvjB2C
	IjB6aEifLkd2wteqtkZhCjo=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jd8W80vLyzcZxm;
	Mon, 30 Nov 2026 11:23:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 554024056E;
	Mon, 30 Nov 2026 11:25:02 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:01 +0800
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
Subject: [PATCH 03/12] fs/resctrl: Fix the step-up estimate of the MBA software controller
Date: Mon, 30 Nov 2026 11:24:38 +0800
Message-ID: <20261130032447.3400694-4-ruanjinjie@huawei.com>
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

The controller steps up while the target is above the bandwidth expected
after the next step, estimated as:
	cur_bw * (control + bw_gran) / control,

but uses min_bw in place of bw_gran.

Intel sets the two equal, and AMD refuses the controller as its MBA is
not linear, so neither is affected. MPAM can be: with a maximum control
of 8 or more bits, min_bw rounds to 0% while bw_gran is 1%. The estimate
then falls back to cur_bw, so the control steps up for any target above
it and oscillates. A zero min_bw also lets the control reach zero, where
the estimate divides by zero in the MBM overflow worker.

Use bw_gran, take the step up directly when the control is zero, and
only step up when the target is above the measured bandwidth.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/monitor.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index ee8e9095f674..4becfe684587 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -673,6 +673,11 @@ static struct rdt_ctrl_domain *get_sc_ctrl_domain_from_cpu(int cpu,
  * with 10% granularity steps, check whether moving to 40% would go past
  * the limit by multiplying current bandwidth by "(30 + 10) / 30".
  *
+ * A zero min_bw lets the control reach zero, where the ratio is
+ * undefined. Take the step up without evaluating it, but only when the
+ * target is above the measured bandwidth: a zero control would otherwise
+ * be raised for a zero target.
+ *
  * Return: true when the control value changes, false otherwise.
  */
 static bool mba_sc_next_ctrl_val(struct rdt_resource *r_mba, u32 cur_msr_val,
@@ -683,8 +688,8 @@ static bool mba_sc_next_ctrl_val(struct rdt_resource *r_mba, u32 cur_msr_val,
 		return true;
 	}
 
-	if (cur_msr_val < MAX_MBA_BW &&
-	    user_bw > (cur_bw * (cur_msr_val + r_mba->membw.min_bw) / cur_msr_val)) {
+	if (cur_msr_val < MAX_MBA_BW && user_bw > cur_bw && (cur_msr_val == 0 ||
+	    user_bw > (cur_bw * (cur_msr_val + r_mba->membw.bw_gran) / cur_msr_val))) {
 		*new_msr_val = cur_msr_val + r_mba->membw.bw_gran;
 		return true;
 	}
-- 
2.34.1

