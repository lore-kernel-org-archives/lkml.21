Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324726;
	b=D4lnFKZB2FkhGxozY1Ba0JjsfsiDvZdQPieyefbJJthJCP8vmeSDbJxkmbkRKoN14mYB
	 2UoJYA0ASp4FD9StTD6ZF7RCfLLCZO7TCGJ4xw0131JEIowrIWh1tWDjd1xHeBS4OD5pl
	 bStzcGj0oX5dQ6ufChQITIZY3/togYgmdNvVNFbJLmCexX9CBSSO7VKb39/O2jQZgyjQk
	 tTpLp3CHSxmUx7JQlaomc6c6R6BBk/S9U/8nwshqQibqQQ2W9TTx0JVx8VBKTAzYHtcyW
	 D5ZkHQhkPSQ00mntUeR0SfkHFNgWq6IAAJLTVH7lKYLIG8qV/zMvk+Y6lB/lzUaocKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324726;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XPIbIFPyUimExsTVlChQi0PFyV6e3M1wekwVRM5ngYo=;
	b=BiXHFViXN9gFlPwbNzeyJAWWXmT8prf/gPLnqadtRa8LqJYJMVQKuY2TUsMk9jKTMg+M
	 Plmd8N/brAhwKx8NRU8byArBr1IgyUtYSxy8Cry8zQkimjdJkgEByEQVQCOYNj2m3E5gz
	 dCgL6nQtVe8fpr5unuRSd0JgfVIbWpl2nYCPqlq2+DLdeYFOUv+Y5b0KI50j4A3jlhciJ
	 XB2SvOUZI9J1Gz1A6jsORuEVWh8XIlLg6hOHWi01tMGwhIW6YahVDKiV0VYX1OBK17r/6
	 uKDJU81m0tpuNo+zWfkE7Z9ZW4SpfdUeY+KqDvRJSJPJksV7T7ghXyJ82fbOMMUzU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="YA/DIZ0i";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B78E0606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78E0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YA/DIZ0i
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EC5991477;
	Thu,  3 Dec 2026 11:05:20 -0800 (PST)
Received: from ewhatever.cambridge.arm.com (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D18F33F632;
	Thu,  3 Dec 2026 11:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796324723; bh=8sTTV+sY4idcEJXIHovMSiEYqJNZjdxrgOm918pRgHM=;
	h=From:To:Cc:Subject:Date:From;
	b=YA/DIZ0i5vq4ESzOEHhCDlCnsUlI3fUoGVZurplkuEcqzq+43pJ2QgS0XWGZt7jrF
	 lcIMS3HhpBnVm5C9205cZP5KKnmRfPbz8ZuU6Mg/HZWag+gIldNIqJcYYfOBZnMnBQ
	 GOKGfgh3E1gLFo5HRWfhtb+DC/k7AIQJ7V/3PGjU=
From: Suzuki K Poulose <suzuki.poulose@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	sudeep.holla@arm.com,
	maz@kernel.org,
	steven.price@arm.com,
	aneesh.kumar@kernel.org,
	gshan@redhat.com,
	jonathan.cameron@oss.qualcomm.com,
	kvmarm@lists.linux.dev,
	oupton@kernel.org,
	linux-coco@lists.linux.dev,
	alpergun@google.com,
	sdonthineni@nvidia.com,
	lpieralisi@kernel.org,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Subject: [PATCH 0/1] firmware: arm_rmm: Delay RMM activation
Date: Thu,  3 Dec 2026 19:04:59 +0000
Message-ID: <20261203190500.429721-1-suzuki.poulose@arm.com>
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

Right now, we configure and activate the RMM at boot. This is not ideal
if there are no users for it (e.g, KVM is not enabled in CCA mode with
kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
hibernation. Delay the RMM activation and leave it to a user (KVM or
PCI TSM which may use RMM as the TSM for IDE setup) as discussed in
[0]

A branch is made available at [0] which show cases how this will be
consumed by the KVM CCA driver support, based on cca-host-mm/v5 [1]

[0] https://lore.kernel.org/all/atj7A1CV4paW3htS@arm.com
[1] git@git.gitlab.arm.com:linux-arm/linux-cca.git cca/cca-host/fw_rmm/delayed-activation/integration
[2] https://lore.kernel.org/all/20261130142534.219108-1-steven.price@arm.com

Suzuki K Poulose (1):
  firmware: arm_rmm: Delay RMM activation

 drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
 include/linux/arm-rmi-cmds.h   |  1 +
 2 files changed, 54 insertions(+), 15 deletions(-)

-- 
2.43.0

