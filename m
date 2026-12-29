Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554070;
	b=j/YIfIp1bZUxj8cl9zUlO1kk92c+Q7Ls7MYnNMCHVK1SX33CxGlWyAYVRkwdS9YVUqt4
	 MBQfL7UpBAU09NvBSfDqp7zmifozMefBv4KTODCxbORkqr+AA8mWIdidqZ2GHHIb0Vg0T
	 cXXOz/du6WUj41NhiINAjOiaMO9hgqFNcBpc8x+O5OgTkGHGbNfdiNhCI6UnvOhqZvmUK
	 9DKKRrfblBg1K0nXro0FedcYqA1OtJ9/2EFWia/OQU0A+VhLw3apCbk79vM93UvQ3pnB6
	 sFTFtDm54FHy6TN0KKqahacLmM+oaCL6Q55RhxALBxS6l80+1IlnnRTAAIIU29p4axw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554070;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=e5BPWH7/TVVAYzDKImFZ8KlVLPjR23sMyOYVnP0kiGU=;
	b=CO4QsYv0kB3bR1AIbC43djg58Jk0mK0lnEq9jAKNFZ2BZEiiSNfZYzLKiQCR0KEA+mDv
	 hsgX7qoKRbTRoD671C9Hw5eaI3HMaGSCz3Tzk4ATADaILzmTuVSAjrNxo3y2vRfa/kN09
	 QGW/o3+uuwO2p+ayx1x2B6q4k6VhiSjnKx3PQ3KYJHqFa6bVZjbRFhYAuLDnNPn224hPw
	 M4vlnotje32DCKErs3fYJydHi5urWaBEZOCqq1MvVi/bItDuto901T073JIWwMP4fHE4q
	 meLpphZ1mLcDKnVN49vNFmrAAM6M4Xzk0gXICbgSeOFlMBsVqupKjEburJv/kuye1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3gjFha7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B845606A31F;
	Tue, 29 Dec 2026 14:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3gjFha7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3556A1F000D9;
	Tue, 29 Dec 2026 14:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554069;
	bh=e5BPWH7/TVVAYzDKImFZ8KlVLPjR23sMyOYVnP0kiGU=;
	h=Date:From:To:Cc:Subject;
	b=Y3gjFha7js/niwuBEWHb/ttHXWdHY+J8ki/+TCckkezHjstkSxr04i/0al8ClLUTg
	 9/D2mf9pw2YI3gMjdRJkFWp6Gte4HPBqNH4qTCiNZcGs1JWDRYDbjKtegDvQBXnyzG
	 q2SPXSr49zXLIV9hVKNBayn6A3qUkr1DzC3FQO5lUJ+c7ewD9kq6V6qB18UyAK6oVI
	 RrHF0bI0dt3EDeyLxTsZUkBt+hqGCjMsCjPvL20qrUwKGqfXhsLg2VW6emfAAUnlkg
	 sh4qnGcuLCHRoOGugMvnSPIlS4pfyzipWXYK1bf0+kkqkbt5S/fb2x0sxlMV1x2KqX
	 MJYiH95kNMZrg==
Date: Tue, 29 Dec 2026 14:21:04 +0000
From: Mark Brown <broonie@kernel.org>
To: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	DRM XE List <intel-xe@lists.freedesktop.org>
Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>,
	Brian Nguyen <brian3.nguyen@intel.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Piotr =?iso-8859-1?Q?Pi=F3rkowski?= <piotr.piorkowski@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Shuicheng Lin <shuicheng.lin@intel.com>,
	Soham Purkait <soham.purkait@intel.com>,
	Vinod Govindapillai <vinod.govindapillai@intel.com>
Subject: linux-next: manual merge of the drm-xe tree with the origin tree
Message-ID: <azPB0Pzxo1Gliqnk@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="OjitaEHRk5nVZCsG"
Content-Disposition: inline


--OjitaEHRk5nVZCsG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-xe tree got conflicts in:

  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
  drivers/gpu/drm/xe/xe_pci.c

between commits:

  705ecb07a5fa5 ("drm/xe/pm: update the platforms supported for PM PME")
  364c28ac3339f ("drm/xe/ras: Skip page offline processing if page offline =
policy is disabled")
  8eec608fd1f04 ("drm/xe: Expose retired VRAM pages via drm-ras")

=66rom the origin tree and commits:

  f4e6eefee38bc ("drm/xe: Add a device-wide TLB invalidation list")
  aafec03208f05 ("drm/xe/ras: Fail probe if page offline list is full")
  27a9f52d2a26f ("drm/xe/vram: Make VRAM pools the allocation handle")

=66rom the drm-xe tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/xe/xe_pci.c
index 74295da1537de,814270dab841f..0000000000000
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@@ -632,7 -632,8 +632,8 @@@ enum xe_gmdid_type=20
  	GMDID_MEDIA
  };
 =20
- static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 =
*ver, u32 *revid)
+ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type,
+ 		      u32 *ver, u32 *revid, u32 *raw)
  {
  	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
  	struct xe_reg gmdid_reg =3D GMD_ID;
@@@ -654,7 -655,7 +655,7 @@@
 =20
  		/* Don't try to read media ver if media GT is not allowed */
  		if (type =3D=3D GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev=
(xe->drm.dev))) {
- 			*ver =3D *revid =3D 0;
+ 			*ver =3D *revid =3D *raw =3D 0;
  			return 0;
  		}
 =20
@@@ -694,6 -695,7 +695,7 @@@
  		val =3D xe_mmio_read32(mmio, gmdid_reg);
  	}
 =20
+ 	*raw =3D val;
  	*ver =3D REG_FIELD_GET(GMD_ID_ARCH_MASK, val) * 100 + REG_FIELD_GET(GMD_=
ID_RELEASE_MASK, val);
  	*revid =3D REG_FIELD_GET(GMD_ID_REVID, val);
 =20
@@@ -728,7 -730,9 +730,9 @@@ static int handle_gmdid(struct xe_devic
  			const struct xe_ip **graphics_ip,
  			const struct xe_ip **media_ip,
  			u32 *graphics_revid,
- 			u32 *media_revid)
+ 			u32 *media_revid,
+ 			u32 *graphics_gmdid,
+ 			u32 *media_gmdid)
  {
  	u32 ver;
  	int ret;
@@@ -736,7 -740,7 +740,7 @@@
  	*graphics_ip =3D NULL;
  	*media_ip =3D NULL;
 =20
- 	ret =3D read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid);
+ 	ret =3D read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid, graphics_gm=
did);
  	if (ret)
  		return ret;
 =20
@@@ -747,7 -751,7 +751,7 @@@
  			   ver / 100, ver % 100);
  	}
 =20
- 	ret =3D read_gmdid(xe, GMDID_MEDIA, &ver, media_revid);
+ 	ret =3D read_gmdid(xe, GMDID_MEDIA, &ver, media_revid, media_gmdid);
  	if (ret)
  		return ret;
 =20
@@@ -772,6 -776,8 +776,8 @@@ struct xe_probed_info=20
  	struct xe_step_info step;
  	const struct xe_ip *graphics_ip;
  	const struct xe_ip *media_ip;
+ 	u32 graphics_gmdid;
+ 	u32 media_gmdid;
  };
 =20
  /*
@@@ -839,7 -845,9 +845,9 @@@ static int xe_info_init_early(struct xe
  	xe->info.has_i2c =3D desc->has_i2c;
  	xe->info.has_llc =3D desc->has_llc;
  	xe->info.has_mert =3D desc->has_mert;
- 	xe->info.has_page_reclaim_hw_assist =3D desc->has_page_reclaim_hw_assist;
+ 	xe->info.has_page_reclaim_hw_assist =3D
+ 		xe_configfs_primary_gt_allowed(to_pci_dev(xe->drm.dev)) &&
+ 		desc->has_page_reclaim_hw_assist;
  	xe->info.has_pm_pme =3D desc->has_pm_pme;
  	xe->info.has_pre_prod_wa =3D desc->has_pre_prod_wa;
  	xe->info.has_pt_mirror =3D desc->has_pt_mirror;
@@@ -909,7 -917,8 +917,8 @@@ static void xe_probe_tile_count(struct=20
 =20
  static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
  				      const struct xe_graphics_desc *graphics_desc,
- 				      const struct xe_media_desc *media_desc)
+ 				      const struct xe_media_desc *media_desc,
+ 				      u32 gmdid)
  {
  	struct xe_device *xe =3D tile_to_xe(tile);
  	struct xe_gt *gt;
@@@ -956,11 -965,14 +965,14 @@@
  	if (MEDIA_VER(xe) < 13 && media_desc)
  		gt->info.engine_mask |=3D media_desc->hw_engine_mask;
 =20
+ 	gt->info.gmdid =3D gmdid;
+=20
  	return gt;
  }
 =20
  static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
- 				    const struct xe_media_desc *media_desc)
+ 				    const struct xe_media_desc *media_desc,
+ 				    u32 gmdid)
  {
  	struct xe_device *xe =3D tile_to_xe(tile);
  	struct xe_gt *gt;
@@@ -985,6 -997,7 +997,7 @@@
  	gt->info.has_sem64 =3D media_desc->has_sem64 &&
  		!(MEDIA_VERx100(xe) =3D=3D 3500 && xe->info.step.media < STEP_B0);
  	gt->info.engine_mask =3D media_desc->hw_engine_mask;
+ 	gt->info.gmdid =3D gmdid;
 =20
  	return gt;
  }
@@@ -1012,7 -1025,9 +1025,9 @@@ static int xe_probe_ips(struct xe_devic
  		xe_assert(xe, !desc->pre_gmdid_media_ip);
 =20
  		err =3D handle_gmdid(xe, &probed_info->graphics_ip, &probed_info->media=
_ip,
- 				   &graphics_revid, &media_revid);
+ 				   &graphics_revid, &media_revid,
+ 				   &probed_info->graphics_gmdid,
+ 				   &probed_info->media_gmdid);
  		if (err)
  			return err;
 =20
@@@ -1119,7 -1134,8 +1134,8 @@@ static int xe_info_init(struct xe_devic
  		if (err)
  			return err;
 =20
- 		tile->primary_gt =3D alloc_primary_gt(tile, graphics_desc, media_desc);
+ 		tile->primary_gt =3D alloc_primary_gt(tile, graphics_desc, media_desc,
+ 						    probed_info->graphics_gmdid);
  		if (IS_ERR(tile->primary_gt))
  			return PTR_ERR(tile->primary_gt);
 =20
@@@ -1135,7 -1151,8 +1151,8 @@@
  			return -ENODEV;
  		}
 =20
- 		tile->media_gt =3D alloc_media_gt(tile, media_desc);
+ 		tile->media_gt =3D alloc_media_gt(tile, media_desc,
+ 						probed_info->media_gmdid);
  		if (IS_ERR(tile->media_gt))
  			return PTR_ERR(tile->media_gt);
 =20
diff --combined drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index fb552c60be9bb,5b2072485e315..0000000000000
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@@ -29,6 -29,7 +29,7 @@@
  #include "xe_res_cursor.h"
  #include "xe_ttm_stolen_mgr.h"
  #include "xe_ttm_vram_mgr.h"
+ #include "xe_vram.h"
  #include "xe_vram_types.h"
 =20
  static inline struct gpu_buddy_block *
@@@ -37,8 -38,9 +38,9 @@@ xe_ttm_vram_mgr_first_block(struct list
  	return list_first_entry_or_null(list, struct gpu_buddy_block, link);
  }
 =20
- static inline bool xe_is_vram_mgr_blocks_contiguous(struct gpu_buddy *mm,
- 						    struct list_head *head)
+ static inline bool
+ xe_is_vram_mgr_blocks_contiguous(struct xe_ttm_vram_mgr_zone *zone,
+ 				 struct list_head *head)
  {
  	struct gpu_buddy_block *block;
  	u64 start, size;
@@@ -48,28 -50,61 +50,61 @@@
  		return false;
 =20
  	while (head !=3D block->link.next) {
- 		start =3D gpu_buddy_block_offset(block);
- 		size =3D gpu_buddy_block_size(mm, block);
+ 		start =3D xe_ttm_vram_mgr_block_offset(zone, block);
+ 		size =3D xe_ttm_vram_mgr_block_size(zone, block);
 =20
  		block =3D list_entry(block->link.next, struct gpu_buddy_block,
  				   link);
- 		if (start + size !=3D gpu_buddy_block_offset(block))
+ 		if (start + size !=3D xe_ttm_vram_mgr_block_offset(zone, block))
  			return false;
  	}
 =20
  	return true;
  }
 =20
- static int xe_ttm_vram_buddy_alloc(struct xe_ttm_vram_mgr *mgr, u64 start,
+ /*
+  * Find the zone containing the [start, end) range of the VRAM region. Zo=
nes
+  * do not overlap, so at most one zone can contain the range. exact is se=
t if
+  * the range covers the whole zone, in which case the caller does not need
+  * GPU_BUDDY_RANGE_ALLOCATION.
+  */
+ static struct xe_ttm_vram_mgr_zone *
+ xe_ttm_vram_mgr_select_zone(struct xe_ttm_vram_mgr *mgr, u64 start, u64 e=
nd,
+ 			    bool *exact)
+ {
+ 	unsigned int i;
+=20
+ 	for (i =3D 0; i < mgr->num_zones; ++i) {
+ 		struct xe_ttm_vram_mgr_zone *zone =3D &mgr->zones[i];
+ 		u64 zone_end =3D zone->offset + zone->size;
+=20
+ 		if (start >=3D zone->offset && end <=3D zone_end) {
+ 			*exact =3D start =3D=3D zone->offset && end =3D=3D zone_end;
+ 			return zone;
+ 		}
+ 	}
+=20
+ 	return NULL;
+ }
+=20
+ /*
+  * Allocate from the [start, end) range of the VRAM region in zone. The r=
ange
+  * must be inside the zone and is converted to zone relative offsets for =
its
+  * buddy allocator.
+  */
+ static int xe_ttm_vram_buddy_alloc(struct xe_ttm_vram_mgr *mgr,
+ 				   struct xe_ttm_vram_mgr_zone *zone, u64 start,
  				   u64 end, u64 size, u64 min_page_size,
  				   struct list_head *blocks, unsigned long flags,
  				   struct ttm_resource *res, u64 *used_visible)
  {
- 	struct gpu_buddy *mm =3D &mgr->mm;
  	struct gpu_buddy_block *block;
  	int err;
 =20
- 	err =3D gpu_buddy_alloc_blocks(mm, start, end, size, min_page_size, bloc=
ks, flags);
+ 	err =3D gpu_buddy_alloc_blocks(&zone->mm,
+ 				     start - zone->offset,
+ 				     end - zone->offset,
+ 				     size, min_page_size, blocks, flags);
  	if (err)
  		return err;
 =20
@@@ -88,10 -123,11 +123,11 @@@
  		*used_visible =3D size;
  	} else {
  		list_for_each_entry(block, blocks, link) {
- 			u64 blk_start =3D gpu_buddy_block_offset(block);
+ 			u64 blk_start =3D xe_ttm_vram_mgr_block_offset(zone, block);
 =20
  			if (blk_start < mgr->visible_size) {
- 				u64 blk_end =3D blk_start + gpu_buddy_block_size(mm, block);
+ 				u64 blk_end =3D blk_start +
+ 					xe_ttm_vram_mgr_block_size(zone, block);
 =20
  				*used_visible +=3D min(blk_end, mgr->visible_size) - blk_start;
  			}
@@@ -99,9 -135,20 +135,20 @@@
  	}
 =20
  	mgr->visible_avail -=3D *used_visible;
+ 	zone->used_visible +=3D *used_visible;
  	return 0;
  }
 =20
+ /* The CPU visible range starts at the beginning of the region */
+ static u64 zone_visible_size(const struct xe_ttm_vram_mgr *mgr,
+ 			     const struct xe_ttm_vram_mgr_zone *zone)
+ {
+ 	u64 end =3D zone->offset + zone->size;
+=20
+ 	return zone->offset < mgr->visible_size ?
+ 	       min(end, mgr->visible_size) - zone->offset : 0;
+ }
+=20
  static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
  			       struct ttm_buffer_object *tbo,
  			       const struct ttm_place *place,
@@@ -109,17 -156,45 +156,45 @@@
  {
  	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
  	struct xe_ttm_vram_mgr_resource *vres;
- 	struct gpu_buddy *mm =3D &mgr->mm;
+ 	struct xe_ttm_vram_mgr_zone *zone;
  	u64 size, min_page_size;
  	unsigned long lpfn;
+ 	bool exact;
  	int err;
 =20
  	lpfn =3D place->lpfn;
  	if (!lpfn || lpfn > man->size >> PAGE_SHIFT)
  		lpfn =3D man->size >> PAGE_SHIFT;
 =20
- 	if (tbo->base.size >> PAGE_SHIFT > (lpfn - place->fpfn))
- 		return -E2BIG; /* don't trigger eviction for the impossible */
+ 	/* don't trigger eviction for the impossible */
+ 	if (place->fpfn >=3D lpfn ||
+ 	    tbo->base.size >> PAGE_SHIFT > (lpfn - place->fpfn))
+ 		return -E2BIG;
+=20
+ 	/*
+ 	 * Zones are fixed, so neither the zone nor its alignment can change by
+ 	 * evicting. Check them before the usage check below, which would make
+ 	 * TTM evict for an allocation that can never succeed.
+ 	 */
+ 	zone =3D xe_ttm_vram_mgr_select_zone(mgr, (u64)place->fpfn << PAGE_SHIFT,
+ 					   (u64)lpfn << PAGE_SHIFT, &exact);
+ 	if (WARN_ON_ONCE(!zone))
+ 		return -E2BIG;
+=20
+ 	min_page_size =3D mgr->default_page_size;
+ 	if (tbo->page_alignment)
+ 		min_page_size =3D (u64)tbo->page_alignment << PAGE_SHIFT;
+=20
+ 	if (WARN_ON(min_page_size < zone->mm.chunk_size))
+ 		return -EINVAL;
+=20
+ 	/*
+ 	 * Buddy offsets are relative to the zone, so an allocation aligned
+ 	 * within the zone is only aligned in the region if the zone offset is
+ 	 * aligned too.
+ 	 */
+ 	if (!IS_ALIGNED(zone->offset, min_page_size))
+ 		return -E2BIG;
 =20
  	vres =3D kzalloc_obj(*vres);
  	if (!vres)
@@@ -134,6 -209,7 +209,7 @@@
  	}
 =20
  	INIT_LIST_HEAD(&vres->blocks);
+ 	vres->zone =3D zone;
 =20
  	if (place->flags & TTM_PL_FLAG_TOPDOWN)
  		vres->flags |=3D GPU_BUDDY_TOPDOWN_ALLOCATION;
@@@ -141,7 -217,7 +217,7 @@@
  	if (place->flags & TTM_PL_FLAG_CONTIGUOUS)
  		vres->flags |=3D GPU_BUDDY_CONTIGUOUS_ALLOCATION;
 =20
- 	if (place->fpfn || lpfn !=3D man->size >> PAGE_SHIFT)
+ 	if (!exact)
  		vres->flags |=3D GPU_BUDDY_RANGE_ALLOCATION;
 =20
  	if (WARN_ON(!vres->base.size)) {
@@@ -150,27 -226,20 +226,20 @@@
  	}
  	size =3D vres->base.size;
 =20
- 	min_page_size =3D mgr->default_page_size;
- 	if (tbo->page_alignment)
- 		min_page_size =3D (u64)tbo->page_alignment << PAGE_SHIFT;
-=20
- 	if (WARN_ON(min_page_size < mm->chunk_size)) {
- 		err =3D -EINVAL;
- 		goto error_fini;
- 	}
-=20
  	if (WARN_ON(!IS_ALIGNED(size, min_page_size))) {
  		err =3D -EINVAL;
  		goto error_fini;
  	}
 =20
  	mutex_lock(&mgr->lock);
- 	if (lpfn <=3D mgr->visible_size >> PAGE_SHIFT && size > mgr->visible_ava=
il) {
+ 	if (size > zone->mm.avail ||
+ 	    (lpfn <=3D mgr->visible_size >> PAGE_SHIFT &&
+ 	     size > zone_visible_size(mgr, zone) - zone->used_visible)) {
  		err =3D -ENOSPC;
  		goto error_unlock;
  	}
 =20
- 	err =3D xe_ttm_vram_buddy_alloc(mgr, (u64)place->fpfn << PAGE_SHIFT,
+ 	err =3D xe_ttm_vram_buddy_alloc(mgr, zone, (u64)place->fpfn << PAGE_SHIF=
T,
  				      (u64)lpfn << PAGE_SHIFT, size,
  				      min_page_size, &vres->blocks, vres->flags,
  				      &vres->base, &vres->used_visible_size);
@@@ -179,7 -248,7 +248,7 @@@
  	mutex_unlock(&mgr->lock);
 =20
  	if (!(vres->base.placement & TTM_PL_FLAG_CONTIGUOUS) &&
- 	    xe_is_vram_mgr_blocks_contiguous(mm, &vres->blocks))
+ 	    xe_is_vram_mgr_blocks_contiguous(zone, &vres->blocks))
  		vres->base.placement |=3D TTM_PL_FLAG_CONTIGUOUS;
 =20
  	/*
@@@ -191,7 -260,8 +260,8 @@@
  								 typeof(*block),
  								 link);
 =20
- 		vres->base.start =3D gpu_buddy_block_offset(block) >> PAGE_SHIFT;
+ 		vres->base.start =3D
+ 			xe_ttm_vram_mgr_block_offset(zone, block) >> PAGE_SHIFT;
  	} else {
  		vres->base.start =3D XE_BO_INVALID_OFFSET;
  	}
@@@ -208,6 -278,7 +278,7 @@@ error_fini
  }
 =20
  static void xe_ttm_vram_buddy_free(struct xe_ttm_vram_mgr *mgr,
+ 				   struct xe_ttm_vram_mgr_zone *zone,
  				   struct list_head *blocks,
  				   u64 used_visible)
  {
@@@ -215,8 -286,9 +286,9 @@@
 =20
  	list_for_each_entry(block, blocks, link)
  		block->private =3D NULL;
- 	gpu_buddy_free_list(&mgr->mm, blocks, 0);
+ 	gpu_buddy_free_list(&zone->mm, blocks, 0);
  	mgr->visible_avail +=3D used_visible;
+ 	zone->used_visible -=3D used_visible;
  }
 =20
  /*
@@@ -239,7 -311,8 +311,8 @@@ static void xe_ttm_vram_retry_queued_pa
  	lockdep_assert_held(&mgr->lock);
 =20
  	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
- 		if (xe_ttm_vram_buddy_alloc(mgr, pos->addr, pos->addr + PAGE_SIZE,
+ 		if (xe_ttm_vram_buddy_alloc(mgr, pos->zone, pos->addr,
+ 					    pos->addr + PAGE_SIZE,
  					    PAGE_SIZE, PAGE_SIZE, &pos->blocks,
  					    GPU_BUDDY_RANGE_ALLOCATION, NULL,
  					    &pos->used_visible_size)) {
@@@ -266,7 -339,8 +339,8 @@@ static void xe_ttm_vram_mgr_del(struct=20
  	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
 =20
  	mutex_lock(&mgr->lock);
- 	xe_ttm_vram_buddy_free(mgr, &vres->blocks, vres->used_visible_size);
+ 	xe_ttm_vram_buddy_free(mgr, vres->zone, &vres->blocks,
+ 			       vres->used_visible_size);
  	if (unlikely(!list_empty(&mgr->queued_pages)))
  		xe_ttm_vram_retry_queued_pages(mgr);
  	mutex_unlock(&mgr->lock);
@@@ -280,7 -354,7 +354,7 @@@ static void xe_ttm_vram_mgr_debug(struc
  				  struct drm_printer *printer)
  {
  	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
- 	struct gpu_buddy *mm =3D &mgr->mm;
+ 	unsigned int i;
 =20
  	mutex_lock(&mgr->lock);
  	drm_printf(printer, "default_page_size: %lluKiB\n",
@@@ -290,7 -364,13 +364,13 @@@
  	drm_printf(printer, "visible_size: %lluMiB\n",
  		   (u64)mgr->visible_size >> 20);
 =20
- 	drm_buddy_print(mm, printer);
+ 	for (i =3D 0; i < mgr->num_zones; ++i) {
+ 		struct xe_ttm_vram_mgr_zone *zone =3D &mgr->zones[i];
+=20
+ 		drm_printf(printer, "zone %u: offset %lluMiB size %lluMiB\n",
+ 			   i, zone->offset >> 20, zone->size >> 20);
+ 		drm_buddy_print(&zone->mm, printer);
+ 	}
  	mutex_unlock(&mgr->lock);
  	drm_printf(printer, "man size:%llu\n", man->size);
  }
@@@ -303,22 -383,34 +383,34 @@@ static bool xe_ttm_vram_mgr_intersects(
  	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
  	struct xe_ttm_vram_mgr_resource *vres =3D
  		to_xe_ttm_vram_mgr_resource(res);
- 	struct gpu_buddy *mm =3D &mgr->mm;
+ 	unsigned long zone_fpfn =3D vres->zone->offset >> PAGE_SHIFT;
+ 	unsigned long zone_lpfn =3D zone_fpfn + (vres->zone->size >> PAGE_SHIFT);
  	struct gpu_buddy_block *block;
+ 	unsigned long place_lpfn;
 =20
  	if (!place->fpfn && !place->lpfn)
  		return true;
 =20
- 	if (!place->fpfn && place->lpfn =3D=3D mgr->visible_size >> PAGE_SHIFT)
+ 	/* A zero lpfn means no upper limit */
+ 	place_lpfn =3D place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+=20
+ 	/* The blocks of a resource never leave its zone */
+ 	if (place->fpfn >=3D zone_lpfn || place_lpfn <=3D zone_fpfn)
+ 		return false;
+=20
+ 	if (place->fpfn <=3D zone_fpfn && place_lpfn >=3D zone_lpfn)
+ 		return true;
+=20
+ 	if (place->fpfn <=3D zone_fpfn && place->lpfn =3D=3D mgr->visible_size >=
> PAGE_SHIFT)
  		return vres->used_visible_size > 0;
 =20
  	list_for_each_entry(block, &vres->blocks, link) {
  		unsigned long fpfn =3D
- 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
+ 			xe_ttm_vram_mgr_block_offset(vres->zone, block) >> PAGE_SHIFT;
  		unsigned long lpfn =3D fpfn +
- 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
+ 			(xe_ttm_vram_mgr_block_size(vres->zone, block) >> PAGE_SHIFT);
 =20
- 		if (place->fpfn < lpfn && place->lpfn > fpfn)
+ 		if (place->fpfn < lpfn && place_lpfn > fpfn)
  			return true;
  	}
 =20
@@@ -333,22 -425,34 +425,34 @@@ static bool xe_ttm_vram_mgr_compatible(
  	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
  	struct xe_ttm_vram_mgr_resource *vres =3D
  		to_xe_ttm_vram_mgr_resource(res);
- 	struct gpu_buddy *mm =3D &mgr->mm;
+ 	unsigned long zone_fpfn =3D vres->zone->offset >> PAGE_SHIFT;
+ 	unsigned long zone_lpfn =3D zone_fpfn + (vres->zone->size >> PAGE_SHIFT);
  	struct gpu_buddy_block *block;
+ 	unsigned long place_lpfn;
 =20
  	if (!place->fpfn && !place->lpfn)
  		return true;
 =20
- 	if (!place->fpfn && place->lpfn =3D=3D mgr->visible_size >> PAGE_SHIFT)
+ 	/* A zero lpfn means no upper limit */
+ 	place_lpfn =3D place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+=20
+ 	/* The blocks of a resource never leave its zone */
+ 	if (place->fpfn >=3D zone_lpfn || place_lpfn <=3D zone_fpfn)
+ 		return false;
+=20
+ 	if (place->fpfn <=3D zone_fpfn && place_lpfn >=3D zone_lpfn)
+ 		return true;
+=20
+ 	if (place->fpfn <=3D zone_fpfn && place->lpfn =3D=3D mgr->visible_size >=
> PAGE_SHIFT)
  		return vres->used_visible_size =3D=3D size;
 =20
  	list_for_each_entry(block, &vres->blocks, link) {
  		unsigned long fpfn =3D
- 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
+ 			xe_ttm_vram_mgr_block_offset(vres->zone, block) >> PAGE_SHIFT;
  		unsigned long lpfn =3D fpfn +
- 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
+ 			(xe_ttm_vram_mgr_block_size(vres->zone, block) >> PAGE_SHIFT);
 =20
- 		if (fpfn < place->fpfn || lpfn > place->lpfn)
+ 		if (fpfn < place->fpfn || lpfn > place_lpfn)
  			return false;
  	}
 =20
@@@ -400,7 -504,7 +504,7 @@@ static void xe_ttm_vram_decay_gc_worker
  		}
 =20
  		list_del(&pos->offlined_link);
- 		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
+ 		xe_ttm_vram_buddy_free(mgr, pos->zone, &pos->blocks, pos->used_visible_=
size);
  		--mgr->n_offlined_pages;
  		drm_info(&xe->drm,
  			 "decay: reinstated soft-offlined page 0x%llx\n",
@@@ -457,19 -561,28 +561,28 @@@ static void xe_ttm_vram_free_bad_pages(
 =20
  	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
  		list_del(&pos->offlined_link);
- 		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
+ 		xe_ttm_vram_buddy_free(mgr, pos->zone, &pos->blocks,
+ 				       pos->used_visible_size);
  		--mgr->n_offlined_pages;
  		kfree(pos);
  	}
  	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
  		list_del(&pos->queued_link);
  		/* queued entries have no buddy reservation yet */
- 		xe_ttm_vram_buddy_free(mgr, &pos->blocks, 0);
+ 		xe_ttm_vram_buddy_free(mgr, pos->zone, &pos->blocks, 0);
  		--mgr->n_queued_pages;
  		kfree(pos);
  	}
  }
 =20
+ /* Tear down the buddy allocators of the first @count zones */
+ static void xe_ttm_vram_mgr_fini_zones(struct xe_ttm_vram_mgr *mgr,
+ 				       unsigned int count)
+ {
+ 	while (count--)
+ 		gpu_buddy_fini(&mgr->zones[count].mm);
+ }
+=20
  static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
  {
  	struct xe_device *xe =3D to_xe_device(dev);
@@@ -488,25 -601,166 +601,166 @@@
 =20
  	WARN_ON_ONCE(mgr->visible_avail !=3D mgr->visible_size);
 =20
- 	gpu_buddy_fini(&mgr->mm);
+ 	xe_ttm_vram_mgr_fini_zones(mgr, mgr->num_zones);
 =20
  	ttm_resource_manager_cleanup(&mgr->manager);
 =20
  	ttm_set_driver_manager(&xe->ttm, mgr->mem_type, NULL);
  }
 =20
- int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *=
mgr,
- 			   u32 mem_type, u64 size, u64 io_size,
- 			   u64 default_page_size)
+ /**
+  * xe_ttm_vram_mgr_setup_zones - Set up the default zone layout of a mana=
ger
+  * @mgr: the VRAM manager, not initialized yet
+  * @size: usable size of the VRAM region
+  *
+  * Describe a single zone spanning the whole usable range of the region. =
The
+  * region can be split later, as long as the manager is not initialized.
+  */
+ void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size)
  {
+ 	mgr->zones[0] =3D (struct xe_ttm_vram_mgr_zone) {
+ 		.offset =3D 0,
+ 		.size =3D size,
+ 	};
+ 	mgr->num_zones =3D 1;
+ }
+=20
+ /**
+  * xe_ttm_vram_mgr_add_zone - Carve a new zone out of a region
+  * @mgr: the VRAM manager, not initialized yet
+  * @size: size of the new zone
+  * @top: carve the new zone out of the top of zones[0], not the bottom
+  *
+  * Carve the new zone out of zones[0] and shrink zones[0] by the same siz=
e.
+  * With @top, the new zone is carved out of the top of zones[0], so zones=
[0]
+  * keeps its offset, see %XE_TTM_VRAM_MGR_ZONE_ALIGN. As the zone offset =
has to
+  * be aligned, a new zone at the top extends up to the end of zones[0] if=
 that
+  * end is not aligned. Without @top, the new zone is carved out of the bo=
ttom
+  * of zones[0].
+  *
+  * Return: the new zone, or NULL if it cannot be added, e.g. because the
+  * manager is already initialized, all zones are in use, @size is not ali=
gned
+  * to %XE_TTM_VRAM_MGR_ZONE_ALIGN or zone 0 is not larger than @size.
+  */
+ struct xe_ttm_vram_mgr_zone *
+ xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top)
+ {
+ 	struct xe_ttm_vram_mgr_zone *zone0 =3D &mgr->zones[0];
+ 	struct xe_ttm_vram_mgr_zone *zone;
+ 	u64 offset, end;
+=20
+ 	/* The zones can only change while nothing can be allocated from them */
+ 	if (ttm_resource_manager_used(&mgr->manager))
+ 		return NULL;
+=20
+ 	/* A manager without zones, e.g. of the device aggregate, cannot split */
+ 	if (!mgr->num_zones || mgr->num_zones >=3D XE_TTM_VRAM_MGR_MAX_ZONES)
+ 		return NULL;
+=20
+ 	if (!size || !IS_ALIGNED(size, XE_TTM_VRAM_MGR_ZONE_ALIGN) ||
+ 	    size >=3D zone0->size)
+ 		return NULL;
+=20
+ 	end =3D zone0->offset + zone0->size;
+ 	if (top) {
+ 		offset =3D ALIGN_DOWN(end - size, XE_TTM_VRAM_MGR_ZONE_ALIGN);
+ 		/* zones[0] can't be left empty */
+ 		if (offset <=3D zone0->offset)
+ 			return NULL;
+ 		size =3D end - offset;
+ 	} else {
+ 		offset =3D zone0->offset;
+ 	}
+=20
+ 	zone =3D &mgr->zones[mgr->num_zones++];
+ 	*zone =3D (struct xe_ttm_vram_mgr_zone) {
+ 		.offset =3D offset,
+ 		.size =3D size,
+ 	};
+ 	if (!top)
+ 		zone0->offset +=3D size;
+ 	zone0->size -=3D size;
+=20
+ 	return zone;
+ }
+=20
+ /**
+  * xe_ttm_vram_mgr_addr_to_zone - Find the zone containing an address
+  * @mgr: the VRAM manager
+  * @addr: the offset from the start of the VRAM region
+  *
+  * Return: the zone containing @addr, or NULL if no zone contains it.
+  */
+ struct xe_ttm_vram_mgr_zone *
+ xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr)
+ {
+ 	unsigned int i;
+=20
+ 	for (i =3D 0; i < mgr->num_zones; ++i) {
+ 		struct xe_ttm_vram_mgr_zone *zone =3D &mgr->zones[i];
+=20
+ 		if (addr >=3D zone->offset && addr < zone->offset + zone->size)
+ 			return zone;
+ 	}
+=20
+ 	return NULL;
+ }
+=20
+ /*
+  * Create a buddy allocator for every zone of the region.
+  *
+  * Buddy offsets are zone relative, so zone offsets must be aligned to
+  * XE_TTM_VRAM_MGR_ZONE_ALIGN for aligned buddy blocks to stay aligned in=
 the
+  * region. xe_ttm_vram_mgr_new() rejects allocations that need a larger
+  * alignment than the zone offset provides.
+  */
+ static int xe_ttm_vram_mgr_init_zones(struct xe_device *xe, struct xe_ttm=
_vram_mgr *mgr,
+ 				      struct xe_vram_region *vram)
+ {
+ 	unsigned int i;
+ 	int err;
+=20
+ 	xe_assert(xe, mgr->num_zones);
+=20
+ 	for (i =3D 0; i < mgr->num_zones; ++i) {
+ 		struct xe_ttm_vram_mgr_zone *zone =3D &mgr->zones[i];
+=20
+ 		xe_assert(xe, IS_ALIGNED(zone->offset, XE_TTM_VRAM_MGR_ZONE_ALIGN));
+ 		xe_assert(xe, zone->offset + zone->size <=3D vram->usable_size);
+=20
+ 		err =3D gpu_buddy_init(&zone->mm, zone->size, mgr->default_page_size);
+ 		if (err) {
+ 			xe_ttm_vram_mgr_fini_zones(mgr, i);
+ 			return err;
+ 		}
+=20
+ 		gpu_buddy_driver_set_lock(&zone->mm, &mgr->lock);
+ 	}
+=20
+ 	return 0;
+ }
+=20
+ /**
+  * xe_ttm_vram_mgr_init - initialize TTM VRAM region
+  * @xe: pointer to Xe device
+  * @vram: pointer to xe_vram_region that contains the memory region attri=
butes
+  *
+  * Initialize the Xe TTM manager of @vram, with one buddy allocator per z=
one
+  * of the region.
+  *
+  * Returns 0 for success, negative error code otherwise.
+  */
+ int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vra=
m)
+ {
+ 	struct xe_ttm_vram_mgr *mgr =3D &vram->ttm;
  	struct ttm_resource_manager *man =3D &mgr->manager;
+ 	u64 io_size =3D xe_vram_region_io_size(vram);
  	struct dmem_cgroup_region *cg;
- 	const char *name;
  	u32 decay_secs;
  	int err;
 =20
  	man->func =3D &xe_ttm_vram_mgr_func;
- 	mgr->mem_type =3D mem_type;
+ 	mgr->mem_type =3D vram->placement;
  	err =3D drmm_mutex_init(&xe->drm, &mgr->lock);
  	if (err)
  		return err;
@@@ -516,17 -770,17 +770,17 @@@
  	decay_secs =3D xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.de=
v));
  	/* secs_to_jiffies() multiplies in u32 and would overflow */
  	mgr->decay_interval_jiffies =3D (unsigned long)decay_secs * HZ;
- 	mgr->default_page_size =3D default_page_size;
+ 	mgr->default_page_size =3D PAGE_SIZE;
  	mgr->visible_size =3D io_size;
  	mgr->visible_avail =3D io_size;
 =20
- 	ttm_resource_manager_init(man, &xe->ttm, size);
- 	err =3D gpu_buddy_init(&mgr->mm, man->size, default_page_size);
+ 	ttm_resource_manager_init(man, &xe->ttm, xe_vram_region_usable_size(vram=
));
+=20
+ 	err =3D xe_ttm_vram_mgr_init_zones(xe, mgr, vram);
  	if (err)
  		return err;
 =20
- 	gpu_buddy_driver_set_lock(&mgr->mm, &mgr->lock);
- 	ttm_set_driver_manager(&xe->ttm, mem_type, &mgr->manager);
+ 	ttm_set_driver_manager(&xe->ttm, mgr->mem_type, man);
 =20
  	/*
  	 * Register the fini action before the cgroup region so that devres
@@@ -537,10 -791,9 +791,9 @@@
  	if (err)
  		return err;
 =20
- 	name =3D mem_type =3D=3D XE_PL_VRAM0 ? "vram0" : "vram1";
- 	cg =3D drmm_cgroup_register_region(&xe->drm, name,
+ 	cg =3D drmm_cgroup_register_region(&xe->drm, xe_mem_type_to_name[mgr->me=
m_type],
  					 &(struct dmem_cgroup_init){
- 						.size =3D size,
+ 						.size =3D man->size,
  						.ops =3D &xe_ttm_vram_mgr_dmem_ops,
  						.reclaim_priv =3D man,
  					 });
@@@ -553,23 -806,6 +806,6 @@@
  	return drmm_add_action_or_reset(&xe->drm, xe_ttm_vram_mgr_set_unused, ma=
n);
  }
 =20
- /**
-  * xe_ttm_vram_mgr_init - initialize TTM VRAM region
-  * @xe: pointer to Xe device
-  * @vram: pointer to xe_vram_region that contains the memory region attri=
butes
-  *
-  * Initialize the Xe TTM for given @vram region using the given parameter=
s.
-  *
-  * Returns 0 for success, negative error code otherwise.
-  */
- int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vra=
m)
- {
- 	return __xe_ttm_vram_mgr_init(xe, &vram->ttm, vram->placement,
- 				      xe_vram_region_usable_size(vram),
- 				      xe_vram_region_io_size(vram),
- 				      PAGE_SIZE);
- }
-=20
  int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
  			      struct ttm_resource *res,
  			      u64 offset, u64 length,
@@@ -577,7 -813,7 +813,7 @@@
  			      enum dma_data_direction dir,
  			      struct sg_table **sgt)
  {
- 	struct xe_tile *tile =3D &xe->tiles[res->mem_type - XE_PL_VRAM0];
+ 	struct xe_vram_region *vram =3D xe_map_resource_to_region(res);
  	struct xe_ttm_vram_mgr_resource *vres =3D to_xe_ttm_vram_mgr_resource(re=
s);
  	struct xe_res_cursor cursor;
  	struct scatterlist *sg;
@@@ -615,7 -851,7 +851,7 @@@
  	 */
  	xe_res_first(res, offset, length, &cursor);
  	for_each_sgtable_sg((*sgt), sg, i) {
- 		phys_addr_t phys =3D cursor.start + xe_vram_region_io_start(tile->mem.v=
ram);
+ 		phys_addr_t phys =3D cursor.start + xe_vram_region_io_start(vram);
  		size_t size =3D min_t(u64, cursor.size, SZ_2G);
  		dma_addr_t addr;
 =20
@@@ -664,31 -900,59 +900,59 @@@ void xe_ttm_vram_mgr_free_sgt(struct de
  	kfree(sgt);
  }
 =20
- u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man)
+ /**
+  * xe_ttm_vram_get_pool_sizes - Size of a VRAM pool
+  * @pool: the VRAM pool
+  * @size: returns the size of @pool
+  * @cpu_visible_size: returns the CPU visible part of @size
+  *
+  * The CPU visible range starts at the beginning of the region, so only t=
he
+  * part of the zone of @pool below the end of that range is CPU visible.
+  */
+ void xe_ttm_vram_get_pool_sizes(const struct xe_vram_pool *pool,
+ 				u64 *size, u64 *cpu_visible_size)
  {
- 	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
+ 	const struct xe_ttm_vram_mgr *mgr =3D &pool->region->ttm;
+ 	const struct xe_ttm_vram_mgr_zone *zone =3D pool->zone;
 =20
- 	return mgr->visible_size;
+ 	*size =3D zone->size;
+ 	*cpu_visible_size =3D zone_visible_size(mgr, zone);
  }
 =20
- void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
- 			  u64 *used, u64 *used_visible)
+ /**
+  * xe_ttm_vram_get_pool_used - VRAM allocated from a pool
+  * @pool: the VRAM pool, its region manager must be initialized
+  * @used: returns the number of bytes allocated from @pool
+  * @used_visible: returns the CPU visible part of @used
+  *
+  * Only the zone of @pool is counted, e.g. VRAM allocated from a zone kept
+  * for the kernel is not counted for the general pool.
+  */
+ void xe_ttm_vram_get_pool_used(const struct xe_vram_pool *pool,
+ 			       u64 *used, u64 *used_visible)
  {
- 	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
+ 	struct xe_ttm_vram_mgr *mgr =3D &pool->region->ttm;
+ 	struct xe_ttm_vram_mgr_zone *zone =3D pool->zone;
 =20
  	mutex_lock(&mgr->lock);
- 	*used =3D mgr->mm.size - mgr->mm.avail;
- 	*used_visible =3D mgr->visible_size - mgr->visible_avail;
+ 	*used =3D zone->mm.size - zone->mm.avail;
+ 	*used_visible =3D zone->used_visible;
  	mutex_unlock(&mgr->lock);
  }
 =20
- u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
+ /**
+  * xe_ttm_vram_get_pool_avail - Free VRAM of a pool
+  * @pool: the VRAM pool, its region manager must be initialized
+  *
+  * Return: the number of bytes that can still be allocated from @pool.
+  */
+ u64 xe_ttm_vram_get_pool_avail(const struct xe_vram_pool *pool)
  {
- 	struct xe_ttm_vram_mgr *mgr =3D to_xe_ttm_vram_mgr(man);
+ 	struct xe_ttm_vram_mgr *mgr =3D &pool->region->ttm;
  	u64 avail;
 =20
  	mutex_lock(&mgr->lock);
- 	avail =3D  mgr->mm.avail;
+ 	avail =3D pool->zone->mm.avail;
  	mutex_unlock(&mgr->lock);
 =20
  	return avail;
@@@ -710,13 -974,14 +974,14 @@@ int xe_ttm_vram_get_retired_pages(struc
  	int ret;
 =20
  	for_each_tile(tile, xe, id) {
- 		struct xe_vram_region *vr =3D tile->mem.vram;
  		struct ttm_resource_manager *man;
  		struct xe_ttm_vram_mgr *mgr;
+ 		struct xe_vram_region *vr;
 =20
  		man =3D ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
- 		if (!man || !vr)
+ 		if (!man || !tile->mem.vram)
  			continue;
+ 		vr =3D tile->mem.vram->region;
  		mgr =3D to_xe_ttm_vram_mgr(man);
 =20
  		guard(mutex)(&mgr->lock);
@@@ -916,10 -1181,10 +1181,10 @@@ static struct xe_bo *xe_ttm_vram_block_
  }
 =20
  static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 add=
r,
- 					    struct xe_ttm_vram_mgr *vram_mgr, struct gpu_buddy *mm,
- 					    bool permanent)
+ 					    struct xe_ttm_vram_mgr *vram_mgr, bool permanent)
  {
  	struct xe_ttm_vram_offline_resource *nentry;
+ 	struct xe_ttm_vram_mgr_zone *zone;
  	struct xe_bo *pbo_to_put =3D NULL;
  	struct xe_bo *pbo =3D NULL;
  	struct gpu_buddy_block *block;
@@@ -929,7 -1194,11 +1194,11 @@@
  	scoped_guard(mutex, &vram_mgr->lock) {
  		if (xe_ttm_vram_page_already_processed(vram_mgr, addr))
  			return -EEXIST;
- 		block =3D gpu_buddy_allocated_addr_to_block(mm, addr);
+ 		zone =3D xe_ttm_vram_mgr_addr_to_zone(vram_mgr, addr);
+ 		if (WARN_ON(!zone))
+ 			return -ENXIO;
+ 		block =3D gpu_buddy_allocated_addr_to_block(&zone->mm,
+ 							  addr - zone->offset);
  		if (WARN_ON(IS_ERR(block)))
  			return PTR_ERR(block);
 =20
@@@ -939,6 -1208,7 +1208,7 @@@
  		INIT_LIST_HEAD(&nentry->blocks);
  		nentry->status =3D XE_PAGE_RESERVE_PENDING;
  		nentry->addr =3D addr;
+ 		nentry->zone =3D zone;
  		/*
  		 * Pages reloaded from firmware's non-volatile permanent list are
  		 * already confirmed bad by a prior boot; never let them decay back in.
@@@ -969,7 -1239,8 +1239,8 @@@
  		} else {
  			/* Immediately offline unoccupied pages */
  			/* Queue free(to-be-reserved) pages */
- 			ret =3D xe_ttm_vram_buddy_alloc(vram_mgr, addr, addr + size,
+ 			ret =3D xe_ttm_vram_buddy_alloc(vram_mgr, zone, addr,
+ 						      addr + size,
  						      size, size, &nentry->blocks,
  						      GPU_BUDDY_RANGE_ALLOCATION,
  						      NULL, &nentry->used_visible_size);
@@@ -1031,11 -1302,13 +1302,13 @@@ static struct xe_vram_region *xe_ttm_vr
  	u8 id;
 =20
  	for_each_tile(tile, xe, id) {
- 		struct xe_vram_region *vr =3D tile->mem.vram;
+ 		struct xe_vram_region *vr;
 =20
- 		if (!vr)
+ 		if (!tile->mem.vram)
  			continue;
 =20
+ 		vr =3D tile->mem.vram->region;
+=20
  		if (addr >=3D vr->dpa_base && addr < (vr->dpa_base + vr->usable_size))
  			return vr;
 =20
@@@ -1077,7 -1350,6 +1350,6 @@@ int xe_ttm_vram_handle_addr_fault(struc
  {
  	struct xe_ttm_vram_mgr *vram_mgr;
  	struct xe_vram_region *vr;
- 	struct gpu_buddy *mm;
 =20
  	/* Assert that the address is PAGE_SIZE aligned */
  	if (WARN_ON_ONCE(!IS_ALIGNED(addr, PAGE_SIZE))) {
@@@ -1101,7 -1373,6 +1373,6 @@@
  		return -EIO;
  	}
  	vram_mgr =3D &vr->ttm;
- 	mm =3D &vram_mgr->mm;
 =20
  	if (!xe_ras_get_enable_vram_page_offline(xe)) {
  		xe_err(xe, "0x%llx is reported as corrupted address by HW\n",
@@@ -1110,7 -1381,7 +1381,7 @@@
  	}
 =20
  	/* Reserve page at address */
- 	return xe_ttm_vram_reserve_page_at_addr(xe, addr - vr->dpa_base, vram_mg=
r, mm, permanent);
+ 	return xe_ttm_vram_reserve_page_at_addr(xe, addr - vr->dpa_base, vram_mg=
r, permanent);
  }
  EXPORT_SYMBOL(xe_ttm_vram_handle_addr_fault);
 =20
@@@ -1133,9 -1404,8 +1404,8 @@@
  int xe_ttm_vram_inject_fault(struct xe_device *xe)
  {
  	struct xe_tile *tile =3D xe_device_get_root_tile(xe);
- 	struct xe_vram_region *vr =3D tile->mem.vram;
+ 	struct xe_vram_region *vr =3D tile->mem.vram->region;
  	struct xe_ttm_vram_mgr *vram_mgr =3D &vr->ttm;
- 	struct gpu_buddy *mm =3D &vram_mgr->mm;
  	u64 addr;
 =20
  	/* Stay within the buddy-managed range; CCS/GSM/DSM sit beyond usable_si=
ze */
@@@ -1144,13 -1414,19 +1414,19 @@@
 =20
  	addr =3D ALIGN_DOWN(vr->usable_size - PAGE_SIZE, PAGE_SIZE);
  	while (addr < vr->usable_size) {
+ 		struct xe_ttm_vram_mgr_zone *zone;
  		struct gpu_buddy_block *block;
  		bool found =3D false;
 =20
  		scoped_guard(mutex, &vram_mgr->lock) {
- 			block =3D gpu_buddy_allocated_addr_to_block(mm, addr);
- 			if (!block)
- 				found =3D true;
+ 			zone =3D xe_ttm_vram_mgr_addr_to_zone(vram_mgr, addr);
+ 			if (zone) {
+ 				u64 offset =3D addr - zone->offset;
+=20
+ 				block =3D gpu_buddy_allocated_addr_to_block(&zone->mm, offset);
+ 				if (!block)
+ 					found =3D true;
+ 			}
  		}
 =20
  		/*
@@@ -1185,11 -1461,13 +1461,13 @@@ static int vram_bad_pages_show(struct s
  	seq_printf(m, "max_pages: %u\n", xe_ras_get_max_pages(xe));
 =20
  	for_each_tile(tile, xe, id) {
- 		struct xe_vram_region *vr =3D tile->mem.vram;
+ 		struct xe_vram_region *vr;
 =20
  		man =3D ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
- 		if (!man || !vr)
+ 		if (!man || !tile->mem.vram)
  			continue;
+=20
+ 		vr =3D tile->mem.vram->region;
  		mgr =3D to_xe_ttm_vram_mgr(man);
 =20
  		mutex_lock(&mgr->lock);
@@@ -1238,3 -1516,7 +1516,7 @@@ void xe_ttm_vram_debugfs_init(struct xe
  		return;
  	debugfs_create_file("vram_bad_pages", 0444, root, xe, &vram_bad_pages_fo=
ps);
  }
+=20
+ #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+ #include "tests/xe_ttm_vram_mgr_kunit.c"
+ #endif

--OjitaEHRk5nVZCsG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszwc8ACgkQJNaLcl1U
h9C0wAf/ec6Y/VJy9dXxkk7Q8XJCrVmPSdMYVgy/6Jfr0j9o5boO6TmG+AsI4DAV
JsLa28UoAVjCIe03OkCs3bZP/29bNc2ptCv+KcN94RLAtItHq13uIhVnM21olRl7
DE91QeqadHPrSyYcWxTK6Lw/CvtdPqouKI0zQuCkIOsxlfAih0Skp3+aClQzjdyR
JeX5l0Yk5DwWhYPuzfEHAB0it/nYR868YogvMGGf4F8AbdVoUAqAst+GNieGzChK
8fgN6b+ZC0vaf1TOflyk7SPtUjQjVuO4xEt82t9AqxvDveFVLp1qc6OAcWCFFzTO
09lThqjKVx26nowCX6UX8IHUIAM5Hg==
=11t7
-----END PGP SIGNATURE-----

--OjitaEHRk5nVZCsG--
