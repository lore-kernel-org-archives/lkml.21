Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829665;
	b=PMyU7y3rhW68Vu8BUJXlcgh84uj+OMjLdQ/fX32nlH2pLwAiWy3ASRzwwnpaIWL3IuIk
	 B7kbP5WY62n9OWwsGJRSwbEWd/2x0w0Bd10ZqHM1M6JTfbILbg2ahnkVxi45jzu9gXENO
	 fgNcGIsJcRIh7eZBsc3XacDXmWbjwtnffwnaMngUNkQ5qv7q9eSrvNXRICf1A/g2jHftK
	 NLgRGg9XmxOeAGJ+ehOINyv6p6/cZcVi89iOPbG6vn958mh88uNFi7PDYZ6m8Ey693hmO
	 WBCzn054FoMj9e4UQbU/Nf/hfvddoI2vobTHLUaoDduWO9lAc/QmHkTKgvwykYPmc6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=M8UbVfgLJtlrybj4zJ8DvkgcYWsjmq2srGjCUTrD47U=;
	b=lT5Vhmj6fYm441REmkji5MSjVMpZetozbwWsH7LLL17WWRmmRKrbINt2PjaJUxWOrtQS
	 xP/Ko0XHGPDFcag7ZQQHYa2c/uIYvDwDeXPveiFQj3gDj75nNSxw9IaPFehEkmUO5tPVi
	 DkTw2LXNQcY9y+yUG2mx1+qa3vCiTjnukKY3bO2cOuPjHwNgbw6C9+mBfzA0/+EeNsQN2
	 PZlcWa4+WK4Nn19DRoZzNFKsB0wgzcU1Jk8t+joYfcAJgiWL1bh9YRPl76mBTIIBt+feH
	 tXUfUs2+1elv/2HSYnbRxeudRY9+RR4bXAMkgpGnNLfHIlixplspCDMdgtPVkuk2wLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc8trz8O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D078606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc8trz8O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796829664;
	b=Jhm/k39qWKGgbtojSuaksho07McbftuuClzjc5lBon+8piTTtAmYBJn42fdlmPceP18R
	 PuJPP2V98SpPBTUPspqIX80piXKSMmp0yKOnESlUewoMUtnpGBNTMPnqY//W2iTAHgFI4
	 rfrrBp676LJineFJpIl2O9OkoIs2YD5xMmpIz0FYYkvfetoH9ttyEpH4rJfIlj7qQfVN5
	 7316l5Yaa64SPj9rxfDDtNRxC8B95IQIIoO1xOerVqrji8BdDfQ7bw/Q81y3FJc5ZMAj4
	 pYF71S5Rdo8lM/xXGyiSWRJPlAp5L+lcUrxSDNaSrDSGQCLdUITm/nBYaVGIxwpKI3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=M8UbVfgLJtlrybj4zJ8DvkgcYWsjmq2srGjCUTrD47U=;
	b=QIaW3TbC1KNSuWD/7ZNaaMoG5HezL7mH3gkDLGp1pycvi4ayI7X953lFKNGQq3g/W9Hx
	 MzY9KKud1cZcZZJjmZXVoH83biiutLh/LVojlthEZOfBqKiwZOiGZkneTwOaeWzBPfsll
	 lmItKY/7p0bXzwtaLyCxjCQFV7S8D3Au9UY6BcBPV8dyrry5b4TTDMVXRJ9Z2edQLaZuD
	 +gbtBBlguufCYlSSMgcfAGTUfqBCib/seH6wRIWtplfzLrQLOSQWOqw3oK+tV0F4FyWNL
	 sHx4lWJXzskcdEVMThc0ZQY2rCxSI9zxD+FWbLCVBYs3vQQ45HGiNwrO1Eu0ZQYHVqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54BD01F00936;
	Wed,  9 Dec 2026 15:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829664;
	bh=M8UbVfgLJtlrybj4zJ8DvkgcYWsjmq2srGjCUTrD47U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nc8trz8OaeB4Dws6iG6yOtui5b+B1UD8GagxW2KB8gQil6gy5pBX5rkwQul9Op6hR
	 nsC2O0dwCpct+A5zYODDui6/FJeH6fnvTgUm3+p7ymQIjbHSgm9LK5cPO+QV7x1dC/
	 /vwfF+QxkT+gicf0HgKIANURO1NSz7QMN596iJHs+wB1s3+4fDvFJ5o1OiQZMS2E+B
	 jGOEPzx7gWIOCQ61Kc/aA4j641YEutCsD0+RTRVr7a+orjnnmcBVQm7JJGbS7S7mMO
	 J9fTahXSq20PeAwxXo5ulTXNQJ8vuD1QwX+GjR+le7ssrSXmFGA2ea4KArxrqsViN+
	 +mj6HSWrtytsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC3FA519F5;
	Wed,  9 Dec 2026 15:21:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:21:02 +0000
Subject: [PATCH v2] drm/amdgpu: Unreserve the GART BO before freeing it on
 bind failure
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAN5xGWsC/yXMSQqAMAxA0atI1hZscL6KuKhtrBEcaFUE8e5WX
 b7F/xd4ckwe6ugCRwd7XuYAjCPQg5otCTbBgAnmEpNKqMnYdRdWuU1II1H3ZaqKrINQrI56Pr9
 b0/72ezeS3t4F3PcDzr/+v28AAAA=
X-Change-ID: 20261209-amdgpu-gart-1d12cf84a75b
To: alexander.deucher@amd.com, christian.koenig@amd.com
Cc: simona@ffwll.ch, Felix.Kuehling@amd.com, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 airlied@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796829662; l=2324;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=L8kesouyyIJHWrStBGZzVZKKMuCwpDS9UlQKqiCC9Dg=;
 b=sNWnIWllLYHjGtI+24u4V15p0xWCOlmoWrNODEk4iR6B5PubX1JgiJPO795A769rcvX5c7ULa
 BB4X4wT6F4pCCJHpeHxsYV32qQFD/qGJNLa4FHcKE5BL7cmn0uhi08z
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

When amdgpu_ttm_alloc_gart() fails in amdgpu_gart_table_ram_alloc(),
the code calls amdgpu_gart_table_ram_free() while the BO is still
reserved:

	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
	if (ret)
		amdgpu_gart_table_ram_free(adev);
	amdgpu_bo_unreserve(bo);

	return 0;

amdgpu_gart_table_ram_free() reserves the same BO again, so it waits
for a reservation that the current task already holds. If the wait is
interrupted and the cleanup returns, amdgpu_gart_table_ram_alloc()
still returns success although adev->gart.bo has been cleared, and
gmc_v9_0_sw_init() goes on without the GART table.

Unreserve the BO before calling amdgpu_gart_table_ram_free(), and return
the error from amdgpu_ttm_alloc_gart() instead of reporting success.

Found with a static analysis tool and checked by hand.

Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU")
Cc: stable@vger.kernel.org
Reviewed-by: Christian König <christian.koenig@amd.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v2:
- Return ret at the end instead of a separate return in the error
  branch, and add Christian's Reviewed-by (Christian).

v1: https://lore.kernel.org/all/20261209-amdgpu-gart-v1-1-873601df54d7@gmail.com/

Compile tested on x86_64 (W=1, no new warnings). This path is only
used when gmc_v9_0 puts the GART table in system memory
(adev->gmc.real_vram_size == 0), and I don't have such a system to test
it.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
index c4c21dbbbdbf..614c112062e8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
@@ -200,11 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device *adev)
 	adev->gart.ptr = page_to_virt(p);
 	/* Make GART table accessible in VMID0 */
 	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
+	amdgpu_bo_unreserve(bo);
 	if (ret)
 		amdgpu_gart_table_ram_free(adev);
-	amdgpu_bo_unreserve(bo);
 
-	return 0;
+	return ret;
 
 error_resv:
 	amdgpu_bo_unreserve(bo);




