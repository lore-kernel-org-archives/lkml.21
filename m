Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536784;
	b=zIFs6ReWQhoPDVe8j5Ktp9Yp7DlQ956GS7VY77kEcD1/YY1WKQ2uRAPrKe6vtmRxi9Fq
	 +OaGhv45LhBsngMGqKvbdd79jRAF2RTKYsDF+SI65f1rRs66hBS0zhxhCvjjim5/ii+JD
	 BwhkmGgRBKIr+GFnuDuL6a/zcljIRxBWus00nWLlu0z45YcLjA79eLVYs3Z3gY/ehaBo4
	 3svvb64e8tQqbEi2AFo6OPcBp6IVzwYOW1wBmlGEFCu9Ci5f78S4zCV80ZSDgNJCT3UjS
	 xkL6WNPL5Q0J8LjfucJJ/F0xJPPVPdwxZZLqgsaR7PlPK/qjUUf1hugILkeaXBI19Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536784;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VYa3SJuahDIniDTerSMxte9rbr52xmZY5G4iABZ3uTc=;
	b=rJ8hRrYm22FVrw3BZ1C7hWUR4pctXKqd/7SMa4C2Wa2tYOBA0RZjviG2fWlkPIz0EXTX
	 npuk6PTVu1TkI5Sn5z3nuNDSgNN3IwQrewwlAHPe57i5wSh9W99DnfSFlJmZMmcE0d+OP
	 ugvto1KXs2sBCBDkm7+tT8Hpg7Ic9Q594yYYjMKtTSnUBhHZqMgrTTuWiSl2qIMaqPTh+
	 /J3DkuxnjtvXn0hHD4tUOVuOkVeT5jc2fVPzSoG6ZcsSqsSiq/vZJ3HtuDc7qs8rjMqk2
	 RSSFEDvtG3OZDwV/MCSXnnesjxdRL6+9LtOzCJuH1n6lYCLXKYM0OmKIm30WOfsZ5LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CC0j5MnO;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E825E606A691
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E825E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CC0j5MnO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536776; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=VYa3SJuahDIniDTerSMxte9rbr52xmZY5G4iABZ3uTc=;
	b=CC0j5MnOohnWtCh/MMjfAhrW6UTTnq5GISGbQR3wn3N6g4J+Hec3vDcHv6XGYX7dtSzmOTGa+c5/Pph8CxTmoxEyg3lstGL1VDIJRqLvYfIhix91TofKoqFjXZjJR9SH9FWCzokh/yXV1KC80E8QsSV0QV5i5d2AQUbiCcgndvA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fio_1798536773;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fio_1798536773 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:54 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf kernel PTEs
Date: Tue, 29 Dec 2026 17:32:47 +0800
Message-Id: <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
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

Setting the G bit in a non-leaf PTE makes all mappings below it
global. A page table walker that caches intermediate entries can
then reuse the pointer across address space identifiers (ASIDs)
without first walking down to a global leaf.

Add CONFIG_RISCV_NONLEAF_G for RV64 kernels with an MMU. Leave it
disabled by default since the benefit depends on how the hardware
caches intermediate entries.

This patch only introduces the option. The following patches use it
for the linear map and the kernel image, where the mappings below
the selected pointers are shared by all address spaces.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/Kconfig | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..c5fad28076ae 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -1145,6 +1145,17 @@ config PARAVIRT_TIME_ACCOUNTING
 
 	  If in doubt, say N here.
 
+config RISCV_NONLEAF_G
+	bool "Set the global bit in shared kernel page table pointers"
+	depends on 64BIT && MMU
+	help
+	  Set the G bit in selected non-leaf entries for the linear map
+	  and the kernel image. This allows page table walkers to reuse
+	  cached pointers across address space identifiers (ASIDs).
+	  The benefit depends on the page table walker's implementation.
+
+	  If unsure, say N.
+
 config RELOCATABLE
 	bool "Build a relocatable kernel"
 	select MODULE_SECTIONS if MODULES
-- 
2.50.1

