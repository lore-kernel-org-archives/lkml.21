Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595148;
	b=rXqbETlHZ10wT2HTltW1P6Cb6P/tM+IMWGEATNpi2cinPMLhew+Iu91t3X6wTZtUmyi5
	 /V6KVcESVERcNEnIzWyHwbeJ8FKZYcZ/4forjrQVOn+OWECHSWQs2eMwK9vpwLQMKH6ge
	 YjMlsX0SfUOxK8AV8FzpnJjqWDrWhE9lEytHPnphP3rD0w1lbAByoYyrgZRbXP1z116Ye
	 fCkmv4QWeThmgCXx1PHWVruiYC889oHEqcTT2W/hSwQlqycBwnv9YUauscg4dbPG1h26L
	 gpQnv3Eu9h4eUKEWshfYLUUn4ZV8viT84TfQ1rXl9LKlvW0mtdC+2Sr3lJv+eaJj/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595148;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2JecxgIMROBb0XkNYMvFTvfEePcycJpAzSEpbw+73eI=;
	b=OC6XDMhPQCEVBR8/fkVCVsSqQFFStBsfktHJDLeF796i6yJZSw7cvc6eh5t4VSHfgWV3
	 kVXldqY0LLO51VRUiMwIssASgGfphOjJfRhvkGv+qZgaIh4itbuRGKeQQdxzZD//2J7K2
	 FEXud8JzL/GHOZrVfKIyuANO+s5q2x9s3qU3E5Lk3EdUr+5UJOotZuNNqnBwTsjef7oW2
	 AriXUXbb/p5xlCupCJzRZD66m10Cutks0GLPDfgRO5AbCO4LlmDFu1VovXg7xtlStBFW0
	 6O8Jy14jHef/y3dxOUjfC7RZy6Ipf7UOCaf6DR59hFxCBiMfA3Ak2TVuj9m3yoyqMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="cdc6c5s/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CB58606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cdc6c5s/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B6468143D;
	Fri, 18 Dec 2026 03:59:04 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id AB7D23F632;
	Fri, 18 Dec 2026 03:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595147; bh=L293haUQywL65znIyTiX5bhVWHCOCVqPwOQU7qFgPIM=;
	h=From:To:Cc:Subject:Date:From;
	b=cdc6c5s/WSPGjod3sfwWRw4WSVwREY5aok/gMqsVFmdIdyOLOXa69/gqJSpW54mp6
	 MiIkzR7URISBx8d4NimgOTeVXJXBG7xpkVaHc2s6ynuJyskpJDAmy6M4hqFYZFrAJq
	 J2Xm/P4nZ1lhCOhRl2W97fpfIoQy3GVJfXwNi2t8=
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
Subject: [PATCH 0/2] arm,x86,fs/resctrl: Fix out of bounds access when using MPAM, CDP and mbm cntrs
Date: Fri, 18 Dec 2026 11:58:53 +0000
Message-ID: <20261218115855.2962497-1-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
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

Yet another problem caused by MPAM's emulation of CDP.  This time
related to the number of mbm cntrs allocated. This is in a similar
spirit to Jinjie's fs/resctrl: Fix some resctl bugs related to mpam [1].

The two patches belong together so I expect that it would be best for
this to go via tip.

The related sashiko bug[2] can't be hit as mbm_cntr_free_all() is not
reachable from MPAM code.

[1] https://lore.kernel.org/lkml/20261217080816.1253135-1-ruanjinjie@huawei.com/
[2] https://sashiko.dev/#/bug/linux-c1dec21e-e8c9-4f9f-9d5c-8ce1a68cf9ee

Ben Horgan (2):
  x86,fs/resctrl: Introduce resctrl_mon::max_num_mbm_cntrs
  arm_mpam: resctrl: Configure resctrl_mon::max_num_mbm_cntrs

 arch/x86/kernel/cpu/resctrl/monitor.c | 1 +
 drivers/resctrl/mpam_resctrl.c        | 6 ++++--
 fs/resctrl/monitor.c                  | 2 +-
 fs/resctrl/rdtgroup.c                 | 2 +-
 include/linux/resctrl.h               | 2 ++
 5 files changed, 9 insertions(+), 4 deletions(-)

-- 
2.43.0

