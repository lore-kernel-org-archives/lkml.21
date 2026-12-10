Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910685;
	b=4gWpEzW2+Roh6yJqI4aZdujYBA5gOtwgVZ5pxq2KprOgwGoWazdjywnnSre+LiuXVjOp
	 10D0vUNNxZIagixpSfrzNKIkMA0+oxXyVY9rgJDR2T6hnZ0+Iw3uuYo1yNBrUO67lezK3
	 sIJypMMczUhcuPgAffzV217FAjfReAqwoXv1W95S2DgbrT8G1QJwuOsGjG6+HJKsRNrPC
	 sypcV0j1R19sLu37F3ApJGQtvATckZyqz05zty1+aPwTmQrQ/y1fxxviSpEMxoUjts7v2
	 6MOD7TRzmCu5od0ngPtLdJ1I2ZgQu24rbDDUQ0ypQgSgh5qEHQRuvb0l/hbldeSzvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910685;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=epjD2oyASITcTo4UAtmeSothUvvvIPeLRFwO3FEc1K8=;
	b=HwpRCffHUk27aNvj6J91nnl96pOG9uEGRKrHtNAbuzaTmbralxFRp4m6O24ItvYlbgtz
	 DtxHeHi7M7D3BpxiRH+2gehwavD6GvJqy/QO8tfI97JZwC6O1uOZDXzIjwg84l4Tkxt8r
	 lm9SqVkDOq0QoMi7Jzs0zts9P1kgjLOwhJmEX0kj/oIPb7swFM9sdSu6xnTDKxXRjxxvc
	 PiE2arX47gz4ree+CO1x/z3n6u5ZDGuLQFG78GG0woFRPtZbHuXhomTfIfuCqgNbZpCRZ
	 3ggeAPgr9XfMaREroxAPUyp6i/I5JZcSol846bOMkE5Xl6BmyT3W4O+uf2/SJ3sByYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KwyoYBF7;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50ADB606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50ADB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KwyoYBF7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796910681; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=epjD2oyASITcTo4UAtmeSothUvvvIPeLRFwO3FEc1K8=;
	b=KwyoYBF76EYAP7KVMycLY88sGvyQJtdHQKPLBzt4Bjk7CXFks1CtBo20z+OwhmnEQnRSM/cHuIPMXGmBDUQZea0d3uzrott3qFmLScTVX7U9Tqakwreb6LVJNFfe/OHkWceadLL16Sx9PV2EJ6zrmQf4YO+Lr/Y3BWRsbi61D5w=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XGwpMpL_1796910676;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XGwpMpL_1796910676 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 21:51:17 +0800
From: fangyu.yu@linux.alibaba.com
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	baolu.lu@linux.intel.com,
	jroedel@suse.de,
	zong.li@sifive.com,
	andrew.jones@linux.dev,
	anup@brainfault.org,
	jgg@nvidia.com,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	atish.patra@linux.dev,
	skhawaja@google.com,
	vasant.hegde@amd.com,
	joerg.roedel@amd.com,
	tanchi25@mails.ucas.ac.cn,
	gong.shuai@sanechips.com.cn
Cc: fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	kvm-riscv@lists.infradead.org,
	Tomasz Jeznach <tjeznach@rivosinc.com>,
	Andrew Jones <ajones@ventanamicro.com>
Subject: [PATCH v8 06/10] RISC-V: KVM: Enable KVM_VFIO interfaces on RISC-V arch
Date: Thu, 10 Dec 2026 21:50:55 +0800
Message-Id: <20261210135059.47699-7-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
References: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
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

From: Tomasz Jeznach <tjeznach@rivosinc.com>

Enable KVM/VFIO support on RISC-V architecture.

Signed-off-by: Tomasz Jeznach <tjeznach@rivosinc.com>
Signed-off-by: Andrew Jones <ajones@ventanamicro.com>
Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/kvm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/kvm/Kconfig b/arch/riscv/kvm/Kconfig
index f7e4d0f9b156..869d0db6b9f8 100644
--- a/arch/riscv/kvm/Kconfig
+++ b/arch/riscv/kvm/Kconfig
@@ -28,6 +28,7 @@ config KVM
 	select KVM_GENERIC_HARDWARE_ENABLING
 	select KVM_GENERIC_PRE_FAULT_MEMORY
 	select VIRT_XFER_TO_GUEST_WORK
+	select KVM_VFIO
 	select SCHED_INFO
 	select GUEST_PERF_EVENTS if PERF_EVENTS
 	help
-- 
2.50.1

