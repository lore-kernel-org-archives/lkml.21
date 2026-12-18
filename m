Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595152;
	b=0hgl0pIeiWcCnSojhpFFSsCZ+1qkmbP6RayVBCrT3HXd9CTzhEEG2LTN/rbfOmXwZUvV
	 nn+W1lv1ASPmUbG8Qgzvz6STFuiQy0FV92yqPKPyCqc+gvhEyRV60DliHgU/D3DO2XwAj
	 vRN/SNJTGVq+T9eB+jmR7gXfWxBae9S4ZxcFAASsKWW/LR6zDDpHjfU71DjBilhdKk006
	 tXqR6Q6Qdpag2S9K+2GF++8Cp2i8IqDlT6cFb/F7HhjuK2MkjnuWnv06IvNxoFgHF9wHa
	 Cbksy76YlUKo/kJdFJAk6cf4RFqrHM8f34miaKbwqx70FSf6KyTBVo1v6AjbRzxAraw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595152;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AF64KLSDIC137Yd0bhzGoHovIpq7/aZv9drWuM7WqGA=;
	b=hCLSIhwKiFxWdQVGoBuOBe8FEr2A7sX4aLBwgIV/vNRVsw0iwgBogHFwLvd3NS84ZP6T
	 zJwkh64DoJHjFDA7lN9s8nt1xS6LSLqmy5lxcvrLwIaeiOFMuMSlO4QCAMk4ULubORg/6
	 7s0MKqfKczHeAxv0i+x9pfkT+gODSkDo3RnE8ZNL/ZdK+tyUmOZooECMyrERxCVOrYyrK
	 K9A0zSYyjDWZWdh3sw3UZaCBlgU+bZn7IDWoM3JaYFku4GL9jBOibMBHdxT7eCmsVj/J+
	 feALH10VthiU+82q8j4UNpIv0E7hzKRbzErw3xe4EXxIvf0FvOTWpUkQJjawTwlpH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VuU5ZA80;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE8B6606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8B6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VuU5ZA80
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C96E216F3;
	Fri, 18 Dec 2026 03:59:08 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id C6D6B3F99C;
	Fri, 18 Dec 2026 03:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595151; bh=3nXin9Znyz6HlZaU0+KdsdUjAjXouUvuWJW6aPt2ETY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VuU5ZA80ZuDaQCG0Ca0ydLFSsaaYBC/QSaedphmY90x0ts0PgiKejw0+aUr7HXEvp
	 /XAIzu1ZqayxO0xIQnLWAzJexqkw8Tg1wbEhqk8GgbxkxOuVheIkF5iXMIzWQoLeJ0
	 YKGidO0MFZNFCJvY3UGOruwqsIhtDdoi8BU1vG5Q=
From: Ben Horgan <ben.horgan@arm.com>
To: ben.horgan@arm.com
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	x86@kernel.org,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] arm_mpam: resctrl: Configure resctrl_mon::max_num_mbm_cntrs
Date: Fri, 18 Dec 2026 11:58:55 +0000
Message-ID: <20261218115855.2962497-3-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218115855.2962497-1-ben.horgan@arm.com>
References: <20261218115855.2962497-1-ben.horgan@arm.com>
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

resctrl now expects the architectural code to tell it the maximum number of
mbm counters that are supported independent of configuration in
resctrl::max_mbm_cntrs. When CDP is enabled for any resource the number of
mbm counters from the point of view of resctrl is half that of when CDP is
disabled everywhere as each monitor group requires two hardware counters.

Set resctrl_mon::max_num_mbm_cntrs to the number of hardware bandwidth
counters.

Fixes: 779cfd653168 ("arm_mpam: resctrl: Pre-allocate assignable monitors")
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_resctrl.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..57e960e44648 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -181,9 +181,11 @@ static void mpam_resctrl_monitor_sync_abmc_vals(struct rdt_resource *l3)
 	if (!mon->assigned_counters)
 		return;
 
-	l3->mon.num_mbm_cntrs = mon->class->props.num_mbwu_mon;
+	l3->mon.max_num_mbm_cntrs = mon->class->props.num_mbwu_mon;
 	if (cdp_enabled)
-		l3->mon.num_mbm_cntrs /= 2;
+		l3->mon.num_mbm_cntrs = l3->mon.max_num_mbm_cntrs / 2;
+	else
+		l3->mon.num_mbm_cntrs = l3->mon.max_num_mbm_cntrs;
 
 	/*
 	 * Continue as normal even if enabling cdp causes there to be
-- 
2.43.0

