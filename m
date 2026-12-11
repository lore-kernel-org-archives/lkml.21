Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991777;
	b=4CZX/4Il1l7IT3KEPxo/vykv8tAdNW5vrLvhl4x+ZHltBZ+n6A1AfZH+pw9F3fKEz/i2
	 5OtPOqpz1ZOz4lc/5qyZPgdHxnA/+TV5sl8upuFyMLy+nmMFcNwdnl9lPnbko8olKJkCe
	 oEiNmIygOakFwwRBeO/57LPz5QQDh653jng4MyINvy2tMCLN0NE0FEq0bki/rt1rLJMML
	 zT8517ano3KZ02yzxnrRwDOSkkyZ7QKY37DjFJfWUFNdN5xP0breA+eBCfrmTllsmjL5l
	 wXaS5KpcTsBe8lhE3jRvswCE0ki1XR5oxlBmsXGU5GJdlOUC6kHxfBwWZgbssMc525Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991777;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=KOzPV0X18PLIh7OLktvQwehDv21aX3HihnS9wY/ljGc=;
	b=h2BlHQgae4GWVboEMkg/flY87fbxSabd/y9BSVl/ZFtIJFx9761EpsCjYRTgj0DKT4cU
	 9KLAP3IVg6mr5oZaXbKLji76yh4FaE5+N75XoNlQCLmbSFBMINNX9Sddlr5tk1vqab5MR
	 pfEqyFwTFZNEBb/XhrRkEBkMyzn3o9dbnolrUm9Wpww9YSx0AgN0yybb97x7HfO7H51C0
	 G2npNzfI/+1nj5OcTDNnp28LzXE6H0DjY+ox2by3VlztB0rVmhD4R60bFnThL4aphxY2J
	 fQNaQ2Kt06zGp2Mjt33vEM4vShOq53qJ829bVn9Oyg8V+/8UIPh/nF3/W5u7zu6urug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b="Es6PAc/a";
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A4B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=Es6PAc/a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1796991753;
	bh=KOzPV0X18PLIh7OLktvQwehDv21aX3HihnS9wY/ljGc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Es6PAc/ayfQ//rdAyRKdCEIt2EvunF0BPdKeZdGWGw+YeapWWpulXLcHUYR2YB7Zw
	 62L7laIjeeaYnwyrZasXYMyk0Bms8+jY2raMPcZBbbJENG4w7Ic8F1CnGfwwheug5i
	 1xsKcQfSh+wUyTrCkUMkPVM82cFuqmvYyGDp6i0c=
X-QQ-mid: zesmtpsz4t1796991740t1d19bce1
X-QQ-Originating-IP: jrE0NYnnU6g/F/NWFih2s1BFsFBWj7bK3/kDog4+gvU=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 20:22:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 6595846395876144666
EX-QQ-RecipientCnt: 14
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	James Jones <jajones@nvidia.com>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [RFC PATCH] drm/nouveau/uvmm: use valid_domains in select_page_shift
Date: Fri, 11 Dec 2026 20:22:01 +0800
Message-ID: <A12FB3660A114EBE+20261211122201.2892447-1-peiyang_he@smail.nju.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MeFNLUIt+GJ0Hqqmf+mruVXnqjFKWeqHbNEKNSq06V7Z9QZkvF1jwRiX
	tVubGoA2LhI/UoaHvlVGAUGDDa2dVTuvWBMHi0lJXQPZX/ZqgbUaPjjB2SW4hO7Fm/QfuZN
	nNYwVK18RPlirAzzI56aY4WMY4uded1hPNKFGFR8zdo8pfvUnHt9O2+NEJYHVnTU+PykD50
	m/21ykt6CbC4NpJEhIrYM8rx6MUS+c6DpX7V4sA9gdLxKmQeTx5tlzCrPWgc959/XKqSs6q
	uItTU3iXvgjYFTgUWK/DDYQlzbypp8TtMNv/+O/yJg+jI+zwFa1AKDhWxbep0SLQggvmsj6
	Na5uQp4BNFGbX0lbnFYwW10KAS4kBmI4ay0HUCB1V6WGUqdGbEgcRmAYHx9iyJhoESsGI+Z
	am7t8RGMHeLcT8sLvBz6ln9Ygyet3ZMLd4Cs54rdns79Yf0CnRMdBDmnndobpEJq+v/kmzF
	yhfKswZjFGavqlmE1i6ZnsPp9cbDaYnFB3uoFTbrHtTZngTfbNsrHeSeBTCNj/cBLul6wNm
	hGaoWtayM2801WLXxqwFUbIzCkF+qbCnzWFnQMCnfMNpN3TgIq8grRY+5DokmiXR5JcmYyO
	e44aZp6dDVzYaUA6Lb2sRgmzutAOuyB2kZWJncTAOgMNg1fuhZScfDlTJOlSuedo90LweAy
	YZnu31JVeGDk/CM/c7lsaM1yfLOGUpXrkuhB2Wf09KDGQeaJ4yJ88G509CpaFCP87yh5a8F
	r3mt0IT1nCnDafmy3B8bFI4Iu2X8RJj+tgkxEYkBLhvKAiFO2F7Rq9oSMU6o9OO8ps+1/4M
	H6uIbQ0q+fopihUk5CgE6wWCRbcXXwg+8u9IaQWaoJKBhNyVEDmZPCd0DkN6rLU/ZSM9SNn
	Ho/0YiKijiJqHRj3+VbMsC+TXvxTYYlN0LUD9J1piZ53qLRuWQEdMp5/Selgz76q2J0ZcUP
	sLZfZn5Wxnafx5PF+uFpLMeeNTFXKiwNmCMSWFudllMHHh4c6GW6dXF2jSOCrYNKX2t8j+X
	fkLg8tEysgqWlIkiSk2S+VH+HPXsjTEVgKsAMQp/+0I2jX8UdERId0PuFMy4w=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

select_page_shift() runs during VM_BIND prepare/unwind before
bind_lock_validate() locks the BO's dma_resv or validates its placement.
When the mapping alignment does not fit nvbo->page, it casts
nvbo->bo.resource via nouveau_mem() and reads mem->mem.type. This
exposes two UAF paths (see the Link tag for logs):

1. Type confusion on TTM_PL_SYSTEM resources: a BO currently in
   TTM_PL_SYSTEM (e.g. created without VRAM/GART domains or evicted to
   system memory) is backed by a plain struct ttm_resource rather than
   struct nouveau_mem. Reading mem->mem.type reads past the end of the
   ttm_resource allocation and can hit an adjacent freed slab object.
   This path shares the same root cause as CVE-2026-98517. But that fix
   covers only the asynchronous op_map() path, not this earlier
   prepare/unwind path.

2. Race with concurrent migration: since dma_resv is not held here, a
   concurrent nouveau_bo_move() can replace and free the struct
   nouveau_mem behind bo.resource while select_page_shift() reads it.

Using bo.resource here may be semantically wrong. uvma->page_shift is
chosen once during prepare to pre-allocate page tables via
nouveau_uvmm_vmm_get() and persists across later migrations. bo.resource
only reflects the BO's transient current placement (which may not be a
nouveau_mem and may change before dma_resv is held), not the domains the
BO may reside in over its lifetime. For a BO allowed in both VRAM and
GART, inspecting only the current resource can pick a page shift
incompatible with the other domain after migration, and can even differ
between prepare and unwind if the BO moves in between.

Checking nvbo->valid_domains instead may be better. It is set once
at BO creation (in nouveau_gem_new() or
nouveau_gem_prime_import_sg_table()) to the *immutable* bitmask of
permitted GPU-mappable domains (VRAM and/or GART). This matches how
nouveau_bo_alloc() selects nvbo->page up front, ensuring the downgraded
page shift remains compatible with all allowed domains across migrations
and deterministic between prepare and unwind.

Replacing bo.resource with nvbo->valid_domains fixes both UAF paths at
once. select_page_shift() no longer touches bo.resource or
nouveau_mem(), and only reads an immutable field inside struct
nouveau_bo (pinned by the op's GEM reference). Thus a TTM_PL_SYSTEM BO
cannot cause a ttm_resource-to-nouveau_mem OOB read (while
bind_lock_validate() still rejects non-VRAM/GART BOs with -EINVAL), and
concurrent nouveau_bo_move() can no longer cause a UAF in
select_page_shift().

Fixes: c488a94e7e14 ("drm/nouveau/uvmm: Allow larger pages")
Link: https://lore.kernel.org/all/B4383D47831D6091+9872b3fc-abcd-427f-a6b4-665fcc52bef6@smail.nju.edu.cn/
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---

 drivers/gpu/drm/nouveau/nouveau_uvmm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
index 2026fe6b48c6..9b1138c9d130 100644
--- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
@@ -480,7 +480,6 @@ select_page_shift(struct nouveau_uvmm *uvmm, struct drm_gpuva_op_map *op)
 	if (op_map_aligned_to_page_shift(op, nvbo->page))
 		return nvbo->page;
 
-	struct nouveau_mem *mem = nouveau_mem(nvbo->bo.resource);
 	struct nvif_vmm *vmm = &uvmm->vmm.vmm;
 	int i;
 
@@ -491,9 +490,10 @@ select_page_shift(struct nouveau_uvmm *uvmm, struct drm_gpuva_op_map *op)
 			continue;
 
 		/* Skip incompatible domains. */
-		if ((mem->mem.type & NVIF_MEM_VRAM) && !vmm->page[i].vram)
+		if ((nvbo->valid_domains & NOUVEAU_GEM_DOMAIN_VRAM) &&
+		    !vmm->page[i].vram)
 			continue;
-		if ((mem->mem.type & NVIF_MEM_HOST) &&
+		if ((nvbo->valid_domains & NOUVEAU_GEM_DOMAIN_GART) &&
 		    (!vmm->page[i].host || vmm->page[i].shift > PAGE_SHIFT))
 			continue;
 
-- 
2.43.0
