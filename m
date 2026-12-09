Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817861;
	b=ZmI2rJm6nJBVq/B1AR79xSstM2eOm77D5ARs6yGrrdc/2sT2Ww4WBde4+yWVervcRqQP
	 Emq+ZaWHrMCP+JFSSK+drPVFLOAbwzfWJkChgcYm6FCXdb3rv4HFIUVL4C6cnaMYVIyx0
	 UkHYqrumX76mHQSms4VPtV1M3tAVXU87M6TTR2WxMqdAC4eRJ9OOrzlqQ0ODiheaUafE3
	 ICKF8O3d9Xzn9MIfc1vfSY2G9pvlsrKezQtjOV760dXhmNygMpt51XPER9Qx1L8RPAX7z
	 bbhqHjRGUTCq3cBIIsOHH8DXvi2KPlpxlWzqXNVS7xJHZ4mPuENnLmukzH5P+Zok7Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817861;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KXxTPY4eM0qQvCMwdS1tyusJn8CSCdOIwEouwWENox4=;
	b=igNivYS05ycDXPtPVVnlOsHqSN4c/TINwDE9d/21OjG/O4OekdiIaoddZJmamy2KFYgr
	 P0BwDnU5Km0ES/EPIj7c4ZqsjFKcx3rx5raqWRciyrWNhhO4d9gIGWeCvwxhWkcTLC/8q
	 BkMui856LO0krRth43gPt7Jw/ShQnZqW9cQCnyE0utkaE1CZATNDYeIz5T69Fb9CzVLSt
	 dq8dj+4l7A4i+GGxCvCBRtAqucXyUjw3vUqI4h7RADgBAEHYA9jbS1S/bL5c4+FOLnlET
	 Lt+yIgNrlz2GfQvhEEtLBm9iIBqml/6VIB9I6Pbbe6AI3hYFFRKqv9ryhHpm2+kvw/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHdpbd0l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70AC606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHdpbd0l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796817861;
	b=yqLbmNFR7WA0QtujLVKQTwyT2NXDH5X5yhu1JlxdgPIOoN7McpxrUQvtyiqgrUtcfpV7
	 wMfgc9B3dCiqAreoZLZtpjoOfqoNOxP5CSlSDuyNuamNcJqxKLhrS8M8LARp/vbiaPKl3
	 ngnAeaHtsyc56GWbBec6TV2U9D62K4qoNVZHHgwfcLwaKblUiWPXe0a1uZuHbWr4aQhpt
	 vwQbTlwszQ5eBm/UheJVmkDnXgaqnotWhhh7XqZu/dhyMatEo92jEsNf8ZWiAadYyqv7K
	 hOSisIvDB+XFgStExSuZInPHSbYN3gnW8DBQYIsbapp78J9sXSY8VI1CFMdaHRe44nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796817861;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KXxTPY4eM0qQvCMwdS1tyusJn8CSCdOIwEouwWENox4=;
	b=y7UFtrQpK09EBNMdKlzBl/bq4dGTJQfWv10ARdNE4YyDNOqAHC/6B0pD5OCrbZwDmzZt
	 VL6SPdz1FNKWYJVvELn/BsbZtm2LFXAnJEsqdJbQolESV++bT6GK5oz5Ve0H3XkxE4fiI
	 q9zGQcnWI8V2p7+LhCejIaInG2AB7rzdTXWrpmTFBp5JMr4TOZB/ICbCLy7g17nuJMyZh
	 JLMAzcgkBZtct+u++MdbcJz3gkTPlnZiDM7pvMCSgOYUj2n5OhnqUYBpl9H0b40xhxDNB
	 iC1/ehqxVsWlUzsgumyiAy6IQmu+PglgXtToXbtcw24KHak6SUxh2XsFKxk6Jlyve8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0768D1F0092B;
	Wed,  9 Dec 2026 12:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817861;
	bh=KXxTPY4eM0qQvCMwdS1tyusJn8CSCdOIwEouwWENox4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YHdpbd0lEac0SwGXHHKxKSvCQbuH/kQPoweDukDGUkwYnoZtHOwOq08ykZEL29JBk
	 T47HkdH/ZVPDVbTDyG8cNP+HjpCdnR9UVHf4kHvKioqSpVRyWvfmbQT7IoKAvSEh8l
	 Xz3dTKW94bAHDocOgIjbpsj7kBMp9M6HhytvANp+DpvLmwLjRo/6HJe4+lM/ObJGYe
	 FnlSHpdoCUOkhDqbQm/rI7iF250MVAsIcF7SzXnnGG9KcdJjCSFWhrrtYBNMalMDZV
	 0m1qyfeMok+4IcDxcCvRiIovUzS9Nt5kMdE8nQwwYJtlycPPYiVTB8HgGFOIFndTxF
	 sqcPAjrMI6j6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76AE7518B4;
	Wed,  9 Dec 2026 12:04:20 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:04:19 +0000
Subject: [PATCH] drm/amdgpu: Unreserve the GART BO before freeing it on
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-amdgpu-gart-v1-1-873601df54d7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMJDGWsC/yXMQQqAIBBA0avIrBNKyrCrRAutySaoRC2C6O5ZL
 d/i/wsCesIADbvA40GBtjWhyBj0k14tchqSQeRCFiJXXC+DdTu32kdeyrrSZW2URAOpcB5HOr9
 b2/0Ou5mxj+8C7vsB3HFjU28AAAA=
X-Change-ID: 20261209-amdgpu-gart-4675a47b96eb
To: christian.koenig@amd.com, alexander.deucher@amd.com
Cc: amd-gfx@lists.freedesktop.org, airlied@gmail.com, 
 Harish.Kasiviswanathan@amd.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, simona@ffwll.ch, Felix.Kuehling@amd.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796817859; l=2029;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=k1YAMmyUbZHvleF8DRj+I521mGDZw3Kn0kPqkKa+3Gk=;
 b=yAWLfRflFvDOvD7sEqxAewmaGraj1m85xh3+1GjcTSokp3iKjbrQb6ThzvqcdXtEJLAdDN2Hv
 IWrVmiLb2SZD9IbDZSgaOT3i/PzpV59yqBF4jyPTlwxbDqk9rLG15UG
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
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). This path is only
used when gmc_v9_0 puts the GART table in system memory
(adev->gmc.real_vram_size == 0), and I don't have such a system to test
it.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
index c4c21dbbbdbf..b808e935cab3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
@@ -200,9 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device *adev)
 	adev->gart.ptr = page_to_virt(p);
 	/* Make GART table accessible in VMID0 */
 	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
-	if (ret)
-		amdgpu_gart_table_ram_free(adev);
 	amdgpu_bo_unreserve(bo);
+	if (ret) {
+		amdgpu_gart_table_ram_free(adev);
+		return ret;
+	}
 
 	return 0;
 




