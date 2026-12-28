Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463353;
	b=3Eqb6DiryDPIa6YRmemXzna/ycg3trDh/LO4Q6O+SM4PGkWEHNYMJRRO5A1gEcWYH5EC
	 y8jMATn7uYJbglaBA+yAgKdiw9Zvko+5Jg6xSzaeZDB3Sk/dOaTYXEwxJ0myRtU3eTzrC
	 qHB4gBrq+rHZNXO0EOKoZZ/gDivTt7100UgUM3KuLdZ4lZjizWSDrFMo7IzPRBrk1qe+p
	 26cKYSC4Uza7jryGYQ9jOZGFEoaK9pd/y3zWy2hZVCEZ2qyf+AcMe64KLhFw9rE8fJs5D
	 flDOvw3jH8A3G4qKGgghuMlxSn01q6Lf+hKhpj6qK/RwLccmvy5GG976NsD4Y7/JT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463353;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7hZxDD/2jJyHUOMhUDbLN81fnLivAIKdrC08c730JhA=;
	b=3ZmjRv1VUjbinnHMOxOiO2ocp2T3Gz64JfIt+WR77R+0dWbEeBB82rW+hvcY96CMjA/b
	 PQFLpJGGeDFX8dZveaD2oyymFhMpTvJumNTlV5FevajwgwgW1K3aR25hcdPLAHWhdQP2F
	 cZqdosHUlugPmSsU1Uj22BJcsPJkpfISdC9O3SBEjhvtGAQC5Ik4Ua31imZLTp04pIERP
	 eNA9NGv+Jv7kXc5NuIQ+gyH3vjyi0/i9xBeYo/BkL2wV4TK8I6bK5pkjHkBRfNFb0mzFD
	 9b21vxVvw902E7vFK+puKzEpX8k+HXgFYurE91fnD9PTCbGF1/FD4jvDX01xyoJSmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K77AxxI+;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C377606A689
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C377606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K77AxxI+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7hZxDD/2jJyHUOMhUDbLN81fnLivAIKdrC08c730JhA=;
	b=K77AxxI+Xdr9IhNr+iNjP9fUjIaamAIgK3jOBG3mnXTIqWVGiZZI/SkmgNMG8R/4ygJGkQv2J
	jeq2NLjqh7NbODzrgFC3Ez7jMr680JrTl2gDZncDFCsiLxgkPiJt8VK9NGU4t/NtXZuMTzR/MGO
	UuyO+SZ4QmKpaleGq1PAuSY=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jyc7d36MVzKmSq;
	Mon, 28 Dec 2026 21:07:25 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id AB84D40563;
	Mon, 28 Dec 2026 21:09:06 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 21:09:05 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<linusw@kernel.org>, <ada.coupriediaz@arm.com>, <kevin.brodsky@arm.com>,
	<jonathan.cameron@oss.qualcomm.com>, <ardb@kernel.org>, <hppiscas@163.com>,
	<aneesh.kumar@kernel.org>, <kmehltretter@gmail.com>, <james.morse@arm.com>,
	<maz@kernel.org>, <yeoreum.yun@arm.com>, <ryan.roberts@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 2/3] arm64: syscall: Drop array_index_nospec() from syscall dispatch
Date: Mon, 28 Dec 2026 21:09:30 +0800
Message-ID: <20261228130931.3205272-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228130931.3205272-1-ruanjinjie@huawei.com>
References: <20261228130931.3205272-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

The syscall number is no longer used as an array index now that dispatch
is a binary decision tree of direct calls, so the speculation barrier
serves no purpose.

The x86 counterpart is in [1], which removes the same barrier now that
-fno-jump-table is unconditional there.

[1] "x86: Harden syscall dispatch"
    https://lore.kernel.org/all/20261102112549.714541309@infradead.org/

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/syscall.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/kernel/syscall.c b/arch/arm64/kernel/syscall.c
index 0806445b6df5..325625dd5f17 100644
--- a/arch/arm64/kernel/syscall.c
+++ b/arch/arm64/kernel/syscall.c
@@ -4,7 +4,6 @@
 #include <linux/context_tracking.h>
 #include <linux/entry-common.h>
 #include <linux/errno.h>
-#include <linux/nospec.h>
 #include <linux/ptrace.h>
 #include <linux/randomize_kstack.h>
 #include <linux/syscalls.h>
@@ -81,7 +80,6 @@ static void invoke_syscall(struct pt_regs *regs, unsigned int scno,
 	add_random_kstack_offset();
 
 	if (likely(scno < sc_nr)) {
-		scno = array_index_nospec(scno, sc_nr);
 		ret = syscall_call(regs, scno);
 	} else {
 		ret = do_ni_syscall(regs, scno);
-- 
2.34.1

