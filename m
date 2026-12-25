Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168704;
	b=3OrA91Uj64GsHHSW3JJBXAlHSd6pBMvIMYPFfqzWBDXs3PO8v81pPY63gFBL2L1M2WtW
	 LPYYosfysNsVfzUMxSiLWUzPl7xG8c4k2Q+ZPmajpq6/TKxVFv8Z9zkede9JHVh4NusbT
	 eEtN1p2rWfRy9SSxBuhl8dSgTlhGR3M3KUFN28DLGw1ZD3fYBzyi5pUHSzJBdRegnJYw6
	 B778iZTfsiIkG0fBWRB+BV0aeJZH3em7uVkPGowdXpTVQSq5UNv0QxCloUnnKJQh1uq+a
	 t90m8eWJ1j82bYGYUVTNa5vOzsMl36D8tHSlrp1FoDLmygmIN5QqgohKS5/M2Y4K4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNHBZXKqU57OosEbVBtiKTRQ9uzmNKv6azcukzg9/zQ=;
	b=TIrK/CPVZpnH6nggB4U1zquYkkMCdnb0kxSu8pYp3fITRbfitYZfPrO1vAjepssOd6RH
	 2Bw9QFdZS5dfBA4TIdrVxmvDOddZXgohnWhT4y2DXLi12Qvyn4fzWDg+JyU+N43BmuOWC
	 dBPF2yRrlMJcgIr/sQzuMHmrY/kZc4g6zdoNn/O7yvypLmbMTrmyKBcC+qrEoW3dNB0tR
	 TuIySsaqJgXUXmUWa8QII+1kzbI1ndqxgcZKO7QDCnqdYGJaL5Y6Lxt+1MkiubVFk4624
	 KQKIhqDCf1XL1WWE6b/F6+2GJpZaOuvEvCEdLbLczusd6D1QBxewmzrIejmsxfggChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdzFeQLk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178EB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdzFeQLk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9B91F000D9;
	Fri, 25 Dec 2026 03:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168703;
	bh=aNHBZXKqU57OosEbVBtiKTRQ9uzmNKv6azcukzg9/zQ=;
	h=From:To:Cc:Subject:Date;
	b=WdzFeQLkmSxp4dfq/G6duNZWDaJfpVcHjnCVRfn2VJpQl6hNjc0oH87ZaqWHWpbXK
	 VI7acGZH17y5OxPojIUHUyvmmGwzMOpfjEH1aN2IYu9ryrrK4KrkB7laE23z4t32q+
	 59HcN/K6s6nDtwtBy6lwyJkkGbFFcwjy2Lxx6J/OLPoaaU9qDDFcXzM/eAMacEhjbq
	 8A/Z1YS4M2ofCN7L4EaIoix3O/oAg8ToWZ9964j19g4lRQGB8wybwMjKG4W0QYCyfe
	 nHVMnxgnQjzK/6gj/yc2VfeKqztB3XdINolfm9h4murLaDCwKRGzwV6EJAndafn+8G
	 aIi2cxj02pVyg==
From: Sasha Levin <sashal@kernel.org>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com,
	simona@ffwll.ch,
	superm1@kernel.org,
	aurabindo.pillai@amd.com,
	airlied@redhat.com,
	Jack.Xiao@amd.com,
	Likun.Gao@amd.com,
	xiang.liu@amd.com,
	nat@pixelcluster.dev,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amdgpu: map the CSA with VM page flags again
Date: Thu, 24 Dec 2026 22:18:21 -0500
Message-ID: <20261225031821.2043543-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

amdgpu_map_static_csa() passes AMDGPU_PTE_* flags to amdgpu_vm_bo_map(),
which takes AMDGPU_VM_PAGE_* flags. With amdgpu.mcbp=1 or on an SR-IOV
virtual function, every open file thus maps the CSA as PRT, without read
or write access for the GPU. On GMC v6 to v8 the driver then also turns
off CB and TC faults on unmapped accesses, for every process.

Commit c350d9e2684f ("Reapply "drm/amdgpu: fix incorrect vm flags to map
bo"") fixed this, but the v6.17-rc6 back-merge took the 6.17 version of
the file, where PTE flags are right. Pass the VM flags again.

Fixes: 0d9f0083f7a5 ("Merge tag 'v6.17-rc6' into drm-next")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Compile tested only. There is no reproducer, and the effect on a GPU was
not observed.

 drivers/gpu/drm/amd/amdgpu/amdgpu_csa.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_csa.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_csa.c
index 11d70fe4f75a9..a25ad16a31985 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_csa.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_csa.c
@@ -89,8 +89,8 @@ int amdgpu_map_static_csa(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	}
 
 	r = amdgpu_vm_bo_map(adev, *bo_va, csa_addr, 0, size,
-			     AMDGPU_PTE_READABLE | AMDGPU_PTE_WRITEABLE |
-			     AMDGPU_PTE_EXECUTABLE);
+			     AMDGPU_VM_PAGE_READABLE | AMDGPU_VM_PAGE_WRITEABLE |
+			     AMDGPU_VM_PAGE_EXECUTABLE);
 
 	if (r) {
 		drm_err(adev_to_drm(adev),
-- 
2.53.0

