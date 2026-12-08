Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745327;
	b=fJgZqXl23GkmhzuO60JGlUi550gl8L9O+TE6WWDqszq9ea8vJryBr07rwNInyoBEB1Db
	 6vU0Wi5T+ZSrElONhjdEcjutGpYADJoO9T1fuonbNATZatgqtwO8SGa8iZYfFR5fsH1KA
	 3F+dK48FYDKzN2Fknj3cu5P4bmzsV9cLxfdPtvTX8YyDNzTsi2+jCMY++IZ19eWmpiEWA
	 3RBAo8Zzc6EKG1dsHCuYexHzLfbR5QzKEiXyK3zBoXg72CgCwqKtZZrM2ESv75SNnPs+D
	 Qaix32BXrS8CIcB8vFVwpIh9491ZluAJGOvVsnFfaWJZicFDZGYPxo7T9TtWApDUiyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745327;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=2ZN7Bm3B2nOPPk0nQNBcM0tN+mNNgvfUCgOzta0Nxqs=;
	b=zJJMy7HcMJmeqvS93eAqdM0kQK3upEDjtRqkC3aaPxOzusEolSo54rZ+9ZxE22KB4xcU
	 3rvq8Wg2/nLOQppFxeRXyg0XRa5rcTSvJm7I0p7Wyd6AjJGaTYVCQyEHlfzw7yBRHf+Ki
	 EgJ0LbsUFqpcOhmwTodBj4+ML+WrnkmeHNmkNEBQabWxWbfZ/C4wjxJmfTIx6MfzHIFUc
	 rcZeTM/5lj8pjLU3j0EZQQapAVqoXIcln0azkby1sZ0+BOKNeNtbuYrNS8UdfBXHpWduv
	 DDtUgcvp5rDZsJvpEGyR/aVkbE+K93Mt5TBnfJJ8NjIzzGJka30v1dyzJrFWefNjbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="tp3hoay/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5AB606A32F;
	Tue,  8 Dec 2026 15:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=tp3hoay/
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddef7b;
	Tue, 8 Dec 2026 23:55:19 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/3] wifi: ath11k: harden WMI_SERVICE_READY_EXT_EVENTID TLV parsing
Date: Tue,  8 Dec 2026 23:55:15 +0800
Message-ID: <20261208155518.34544-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa2565dd3b603a1kunm1e5642b07753
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHU0YVh1CQ09ITUpIT05IGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=tp3hoay/tfc4C4X3wzqb8TE0GJnR4BxXrbxmAptTUDdwiBnFw6hj3+UTEI/BGieauiSfwQBp6RrP13cFp6MN1C/gsauREst0pDYC4yaePohUFRyz9rio6GnA3ng8OIXn+f+TnWR5tPqkUIGZO7giwbAOLyXxIjSphbP3xQsVHEk=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=2ZN7Bm3B2nOPPk0nQNBcM0tN+mNNgvfUCgOzta0Nxqs=;
	h=date:mime-version:subject:message-id:from;

This series fixes three bounds and NULL-pointer validation bugs in
WMI_SERVICE_READY_EXT_EVENTID parsing in
drivers/net/wireless/ath/ath11k/wmi.c:

1. Validate hw_mode_id against WMI_HOST_HW_MODE_MAX before indexing
   ath11k_hw_mode_pri_map[] (and validate TLV payload length), skipping
   unsupported modes instead of reading out of bounds.
2. Validate that the number of WMI_TAG_HAL_REG_CAPABILITIES_EXT
   elements matches param.num_phy (and validate element length and
   widen phy_idx to u32) before indexing wmi_ext_reg_cap[].
3. Check wmi_mac_phy_caps for NULL and bound hw_idx and phy_idx against
   n_hw_mode_caps and n_mac_phy_caps in
   ath11k_pull_mac_phy_cap_svc_ready_ext(), preventing softirq NULL
   dereference and out-of-bounds reads on reordered or truncated TLVs.

All three patches are independent fixes suitable for stable backporting.

Juntao Hu (3):
  wifi: ath11k: validate hw_mode_id in ath11k_wmi_tlv_hw_mode_caps()
  wifi: ath11k: validate ext_hal_reg_caps count against num_phy
  wifi: ath11k: validate wmi_mac_phy_caps and bounds in service ready
    ext

 drivers/net/wireless/ath/ath11k/wmi.c | 50 ++++++++++++++++++---------
 1 file changed, 33 insertions(+), 17 deletions(-)

-- 
2.34.1

