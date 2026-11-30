Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009117;
	b=RpocBPzdFOpcmq55k5u1FRzWzEcmAxAn/a7jqpmASiUI8u9Qw0NtQSKUrUZerjRIWF4F
	 OosE0GBn+xn/FRSMIsxqcL2yD+twEUlGpi0/WSlG+PrcPsPbQa6waLBG3R3g794jl2W9t
	 7oDlwvjGlKQGRPCWUVrovs4XvXjr61FWrOe8D9OMpEwNaPqLSi0BPMcSlmouXoFgVd70+
	 7bjDVZhf64TVlYuqocMvTwH3kI2ICZaUD+grRD0VgFYTC0O2NYEDqADeE5ejQnLHH6vIw
	 h66+uEGXVSphmkmHjJ/HPsJKc+l7GeV4Tg3ZVk3eArr5QJpY0iFzkTc3LLPyf7LbN0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009117;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=feFOj9vziAz15+JwZW1c4PebIZM6rnqzYDxpHmc0Ui4=;
	b=bTZ9l3nEeWgz8xs4oxfNRJtjpu7TapswbqKtrOPU7hn8w3+ricXmBSAgTtXhEriy92cQ
	 led4p4f+XHjdT10P2lCf9zCKjHwJiAd9b4euX7DZk4+sMY1T468q5Lv2QXxMgKe1/5pZ0
	 s+oKQfqkCW3vcLeU+GzkWmpW9CbhBck5GL6I6ZSLgte+n1l/Fk3Zfd2g73FaSfFYKDBk7
	 qI8lHK6X11xFFwYtUgIz1uOM1EHCKGxY9abUB0gs7tAwWw6lTOabVD+xxk1ff3gBJuIeB
	 bTQtObMCcdUOFyaGVD2KYjdhDZHRFO8z28OaYieT8MCOC7gpRHGily2U1pYj0k4noqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=v5bxhgqw;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BBF606A697;
	Mon, 30 Nov 2026 03:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BBF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=v5bxhgqw
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=feFOj9vziAz15+JwZW1c4PebIZM6rnqzYDxpHmc0Ui4=;
	b=v5bxhgqw8IzQWLZDGRCpkIDK+oA3wkjaJ3s4Cqcdl3NTfXTARS/QmJWURzwp5PuSoqXQOeSuf
	TrKlWOZTZfOS2FUECJBhM+VFSigpLM27RB0QNpxcLN2dEePYwfeecoF3Oqd/dIz2ISOYh0pjxuB
	e2LNFyhwyQTsgXwpXlmDXJk=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jd8XH36h2zRhSb;
	Mon, 30 Nov 2026 11:24:47 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id E80854058C;
	Mon, 30 Nov 2026 11:25:08 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:05 +0800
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
Subject: [PATCH 08/12] fs/resctrl: Reject mba_MBps when the maximum is only a soft limit
Date: Mon, 30 Nov 2026 11:24:43 +0800
Message-ID: <20261130032447.3400694-9-ruanjinjie@huawei.com>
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

The controller lowers the maximum bandwidth control when the measured
bandwidth exceeds the target, and relies on the hardware enforcing
that maximum. A hard limit does not service requests above the
maximum; a soft limit services them when no other request is waiting,
so a group without competing traffic keeps exceeding the target and
the controller never converges. MPAM reports the implemented behavior
in MPAMF_MBW_IDR.MAX_LIM.

Add resctrl_membw::max_is_soft_limit for architectures whose maximum
control implements only the soft limit, and refuse to mount with
mba_MBps when it is set. Architectures that leave the flag clear are
unchanged.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/rdtgroup.c   | 5 ++++-
 include/linux/resctrl.h | 3 +++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index b32831871f70..ac674f830c58 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -2614,6 +2614,8 @@ static void mba_sc_domain_destroy(struct rdt_resource *r,
  * assignable.  There is no guarantee that MBM counters are assigned to the
  * event backing the software controller in all monitoring domains of all
  * monitoring groups.
+ *
+ * The maximum control must also be a hard limit, see max_is_soft_limit.
  */
 static bool supports_mba_mbps(void)
 {
@@ -2623,6 +2625,7 @@ static bool supports_mba_mbps(void)
 	return (resctrl_is_mbm_enabled() &&
 		r->alloc_capable && is_mba_linear() &&
 		r->ctrl_scope == rmbm->mon_scope &&
+		!r->membw.max_is_soft_limit &&
 		!rmbm->mon.mbm_cntr_assignable);
 }
 
@@ -3352,7 +3355,7 @@ static int rdt_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		ctx->enable_cdpl2 = true;
 		return 0;
 	case Opt_mba_mbps:
-		msg = "mba_MBps requires MBM (mbm_event mode not supported) and linear scale MBA at L3 scope";
+		msg = "mba_MBps requires MBM, linear scale MBA at L3 scope and an enforced maximum";
 		if (!supports_mba_mbps())
 			return invalfc(fc, msg);
 		ctx->enable_mba_mbps = true;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 10dfdca7f4bf..21dee5703146 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -250,6 +250,8 @@ enum membw_throttle_mode {
  * @bw_gran:		Granularity at which the memory bandwidth is allocated
  * @delay_linear:	True if memory B/W delay is in linear scale
  * @arch_needs_linear:	True if we can't configure non-linear resources
+ * @max_is_soft_limit:	True if requests above the maximum are only serviced
+ *			when no other request is waiting
  * @throttle_mode:	Bandwidth throttling mode when threads request
  *			different memory bandwidths
  * @mba_sc:		True if MBA software controller(mba_sc) is enabled
@@ -261,6 +263,7 @@ struct resctrl_membw {
 	u32				bw_gran;
 	u32				delay_linear;
 	bool				arch_needs_linear;
+	bool				max_is_soft_limit;
 	enum membw_throttle_mode	throttle_mode;
 	bool				mba_sc;
 	u32				*mb_map;
-- 
2.34.1

