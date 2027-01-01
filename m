Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.65.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762209;
	b=RW2Aqn0eVikEvKIvySgyeg/kqWFXlRlQVVi/RgRk47JlnCiDla/X/B84hVyfKCjCh6Nd
	 DV6xHF/jxbH0LpVmHQs1FbIKJPulKDa6a5MeydWYtK7JDvuke5eB3/tdbkWUz7WVhv4Ra
	 1i45T4xyj8Y7CgaICDbDWYoPToMapkQN0H3vq2NeVH41kCBe2eCQygJyB9g8fopkVcmgj
	 WF9yANrgXtBytSrmFWYF1uErHfp0ZwaIEy/z9OhsYwnPeK2jMYZST4O0gK9niR6NadtoR
	 CpWsS0efLI5ojvnpDsrSTeE/NTNM/hAGNrEYWfdpVasyeDvsd5ADeRMTgxcaFy3UvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762209;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=PuQVe8Zo5Dpb0bR+N9Y4DCjLFwYETqSsLOFeFQg5oog=;
	b=gBV66KCrRuZN/mHlAP/IARDajPBAzf0HcOwS+Ya0S/XdgFhHc5lRGHyJrJHF1u4j2tZX
	 DfZEcEfOcMbIlgsVB4C0hh69ItgbpJvT7ugyXJ6LJub6XSWX5xtebvUGhGJAW7YemT8oo
	 Vm64tUggIzxAZ2UszAcThYpwfBCB98cdbHimITxE0CX6iJ8orJSQb1mOhDGOAtZX5Zo4G
	 qYwh/5F59+bpKZHTb6eMbEAIyG5LSo+cfyNGTpnIk4PpJ0T+sdQ1Tox/j51iV4AC7UYUD
	 zdA1RtdpH0o5Pc7JgOxh1u8na8WTynQFVBqm1P4NZ0m+vDA6FXG+06jLrYrVhUznWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b="UI1prIS/";
	arc=none smtp.remote-ip=57.103.65.233
Received: from outbound.pv.icloud.com (pv-2004e-snip4-2.eps.apple.com [57.103.65.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1F4606A698
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1F4606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=UI1prIS/
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-20-percent-2 (Postfix) with ESMTPS id E67BD1803F42;
	Fri, 01 Jan 2027 00:10:05 +0000 (UTC)
X-ICL-RepId: 01a2ce95-12c0-759e-b608-cbf32af44bd8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798762208; x=1830298208; bh=PuQVe8Zo5Dpb0bR+N9Y4DCjLFwYETqSsLOFeFQg5oog=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=UI1prIS/8/AEe1udUZ7CisWytBcDxzChqvsUUQmQAn6Z809FWypTr2JPHNbCeExQdXq49v9IHDJ2eLXxF/c2ZejD66yY9016TFrOzSg94FmY74JUIFPklovZKBVUIuW3787I9+kLdmG8HV7n6K97MTQrmT5RSUdxYuosiWrmZNwhGLGVAhYPqTvWvjV6OpiPHcrdco3M7K7ExAlsDBRumNL0Q7rq5afIlIZKVhSQrKs9jiHqaF9bYEhhx/i6LmiGOK9jhkNjkmXnod7m0G1SeRIReLhkn5WQVNVV6w8nZ3gDZHM7Y4Nj1EIh8d3a9/Qj+t7YHsEke5cODSKSS4VyeA==
mail-alias-created-date: 1440949576000
Received: from localhost.localdomain (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-20-percent-2 (Postfix) with ESMTPSA id 98502180244A;
	Fri, 01 Jan 2027 00:10:03 +0000 (UTC)
From: Aleksei Riapolov <tsbol@icloud.com>
To: Melissa Wen <mwen@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: Roy <rongh7426@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/v3d: Fix double free of the sg_table when a PRIME import fails
Date: Fri,  1 Jan 2027 04:09:59 +0400
Message-ID: <20270101000959.1380-1-tsbol@icloud.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAwMCBTYWx0ZWRfXxyNuahqGyDbE
 vvxG65jBfrbjIWjGT1D2oGOi4IfsQC+eJLnVQ0zrQzcQeSI4r1r70VNjBHlKoijjbWBzNGmeXxR
 cQTLmP4BRP/tK3dtI0SfabmrhN222Zg=
X-Proofpoint-GUID: 9cfA9aW5gp0oXXKMNdwvJCYjQ-LPIOIG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAwMCBTYWx0ZWRfX8lHqnDA+BdA+
 dRhUNewSAEmfHyfctYfFLCraaoNEexYT2iRBLlt+n3m4vnPYinlXESDS2rcxu0yaWptqiHskzIg
 DAYB+JHcude7oobUF8bPNDoigAWvuRIrYROl7rzR1nHHNoo/9C9Ovy/xv3WZxdnpBoa3GA6eWFo
 6SBbun0D7yBacOjSLcNCyRHRdf0I7HTseqiN5+3aZTFyk4HXfGKypGRYtjZm0irHZODGDNevxxF
 /mQ3pab4Tn4dB5wHyQIEHKW6cs4pa4DnVGKnguAHfEuObY8Gqj6Pqtpj+DVlyq5K+sTKEekNgGs
 cVBcN1moyWPiOixr2Ay3RpVxYCLJDWZVXyx9v5MgbFWjMIiWlLXR1iL575TQ/k=
X-Authority-Info-Out: v=2.4 cv=CaOdd7rl c=1 sm=1 tr=0 ts=6b36eede
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10
 a=x7bEGLp0ZPQA:10 a=RjkQatE54OUA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=UEsLJONF-oFf6QCCyjuw:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8 a=V2sgnzSHAAAA:8
 a=pGLkceISAAAA:8 a=-uAHn2yTiJs972FmFsUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Z31ocT7rh6aUJxSkT1EX:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: 9cfA9aW5gp0oXXKMNdwvJCYjQ-LPIOIG
X-JNJ: AAAAAAAB8eMa5cQtIgqs4cDqyCBaYe7V+EvEUZ7GYC8gN9cd5DjYahXoRgHXP5O/oRqmiP
 qUnZcuxE6brdFYSKJjF9l9AQqljqJNjeCEAGeBGBcZJnZBk1Ar7q4VhAGPbnaD+xNms9ru
 dGZwWXUzKpPwXzt+orXc3OobpFJa9exedpEIScayWwEIykp0p2jOsB7Gyc+52vxBCCJvGY
 vHg1Rvlg5d+5PVmn5zseQjIVsd+jBUNgAWYCuhE278vfw2rSK67x95Gsb8KRCsVOy2jFim
 ZcPK2yzY9MpnNSjVVgtIAGOkyFZ6fNvMeONx+9pq9hlO3tSpB76oRCelhHO8KxZWxbGpUV
 ZhwzDiKUKya5g4SbcNZO9CWNFF637jKKuo3n8+3LjLDJuRD8Cly7WGCFcvQbtiMtPA66Pk
 eE4w9a7ZtajA8dCWYYq2kUaDOzpoM4HnSSmULK8fVADRbJGEBjgwoCf6qyir7NJbXtTmbC
 JM0Pb5JMFg4dZ/1agFVca9N9AsfUjOWHyGnt2lYpk1QyZ0Sdoe26X6c/5stiBba6cmQJ9o
 504IMPL4D9BFPxPE4+RMxf893F2t+7SXdl5qGevCoxSKeYLzXLRQVn4zu4bnpGRWqnnDXE
 yk+6dcsNXszXOcSJ8il819/e/U7bH/DB0xZU2EcyWnIosz0xDTim6kHSN7iEp3+o3RbMIp
 xFY1Z2YqgC5QGCaFf1o11YGv65dGPw/NjZwel9KJNe0Qy437YAbgxtf9D2HmsFGWjGsCkQ
 2qIg4sIrWlOD05b3CwFov3eTnNuD0occWkEwrzO84wazlh7HLbe+BOQbjfdtV/Ua9Q991h
 6jo6U3JvHjayMYclB1ma43k3xmSfe2BAD5Fb+vidLEcrzICULNlPjGuWd5v8EVhkGR1SK/
 Eq9iNs1BkV+KQ8MxSvztrOuXlrgGvKyqDWQf4w8OW/5QqqrMJTfsZc7DJk2aTUUbSx9w08
 bVfLEMoIoKpm40kuOCgh/ZdYKJ2jNIc4SIjNZ7S3ETrmJGtGsNFhhJo2kOBDvL09EGnIzu
 1vBiEThjb1XHH2vM2+vCZCg9CRPkf4ikFglxlc3u5piTyVHPpbl3xUcvEQMYXUt6avslUC
 y+Cip6UKRLmp2VPnqgHp4GFRagXtHu6UGp0h258UzHV4iFhAUwZ/xmSjx43GiNnu6Z19BF
 WfkQ4sDuIivyw1lKbxs0OClY2DhXqFfn12Uz98ua9KVNwZ1PtM1sLdbhkw4BKKb1OWT3pu
 sUAWJrtDGFNjf62P1AVMxw==

When the V3D address space is full, a PRIME import fails and v3d frees
the object before the DRM core has set obj->import_attach. The shmem
helper takes it for a native object and frees the sg_table of the
attachment. The core then unmaps and frees the same sg_table again, and
the kernel oopses in dma_direct_unmap_sg() or sg_free_table().

Allocate the GPU address in .gem_prime_import instead, after
drm_gem_prime_import() has returned. The object is marked as imported by
then, so on failure the sg_table is unmapped once and the attachment is
released.

Fixes: 40609d4820b2 ("drm/v3d: Use the new shmem helpers to reduce driver boilerplate.")
Cc: stable@vger.kernel.org
Closes: https://github.com/raspberrypi/linux/issues/7504
Suggested-by: Maíra Canal <mcanal@igalia.com>
Tested-by: Roy <rongh7426@gmail.com>
Signed-off-by: Aleksei Riapolov <tsbol@icloud.com>
---
v3: Shorten the commit message and the comments (Maíra). No functional
    change.
v2: https://lore.kernel.org/all/20261119144339.43896-1-tsbol@icloud.com/
v1: https://lore.kernel.org/all/20261114164451.9222-1-tsbol@icloud.com/

Tested v3 on a Raspberry Pi 5 with drm-misc-next (73e21dbb0e09) and
with rpi-7.4.y (7.4.0), both with slub_debug=FZPU, by importing 256 MiB
udmabufs until the V3D address space is full. Without the patch the
16th import oopses. With the patch it returns -ENOSPC and leaves no
attachment behind (50 runs). Self-import (1000 runs) and import of a
vc4 buffer work.

 drivers/gpu/drm/v3d/v3d_bo.c  | 10 ++++++----
 drivers/gpu/drm/v3d/v3d_drv.c |  3 ++-
 drivers/gpu/drm/v3d/v3d_drv.h |  5 ++---
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_bo.c b/drivers/gpu/drm/v3d/v3d_bo.c
index db95a2f..20ada8e 100644
--- a/drivers/gpu/drm/v3d/v3d_bo.c
+++ b/drivers/gpu/drm/v3d/v3d_bo.c
@@ -172,17 +172,19 @@ struct v3d_bo *v3d_bo_create(struct drm_device *dev, struct drm_file *file_priv,
 }
 
 struct drm_gem_object *
-v3d_prime_import_sg_table(struct drm_device *dev,
-			  struct dma_buf_attachment *attach,
-			  struct sg_table *sgt)
+v3d_prime_import(struct drm_device *dev, struct dma_buf *dma_buf)
 {
 	struct drm_gem_object *obj;
 	int ret;
 
-	obj = drm_gem_shmem_prime_import_sg_table(dev, attach, sgt);
+	obj = drm_gem_prime_import(dev, dma_buf);
 	if (IS_ERR(obj))
 		return obj;
 
+	/* Self-import returns the native BO, already mapped. */
+	if (!drm_gem_is_imported(obj))
+		return obj;
+
 	ret = v3d_bo_create_finish(obj);
 	if (ret) {
 		drm_gem_shmem_free(&to_v3d_bo(obj)->base);
diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
index d0dffc6..970bc74 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.c
+++ b/drivers/gpu/drm/v3d/v3d_drv.c
@@ -266,7 +266,8 @@ static const struct drm_driver v3d_drm_driver = {
 #endif
 
 	.gem_create_object = v3d_create_object,
-	.gem_prime_import_sg_table = v3d_prime_import_sg_table,
+	.gem_prime_import = v3d_prime_import,
+	.gem_prime_import_sg_table = drm_gem_shmem_prime_import_sg_table,
 
 	.ioctls = v3d_drm_ioctls,
 	.num_ioctls = ARRAY_SIZE(v3d_drm_ioctls),
diff --git a/drivers/gpu/drm/v3d/v3d_drv.h b/drivers/gpu/drm/v3d/v3d_drv.h
index 522b43c..2e558ce 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.h
+++ b/drivers/gpu/drm/v3d/v3d_drv.h
@@ -587,9 +587,8 @@ int v3d_get_bo_offset_ioctl(struct drm_device *dev, void *data,
 			    struct drm_file *file_priv);
 int v3d_wait_bo_ioctl(struct drm_device *dev, void *data,
 		      struct drm_file *file_priv);
-struct drm_gem_object *v3d_prime_import_sg_table(struct drm_device *dev,
-						 struct dma_buf_attachment *attach,
-						 struct sg_table *sgt);
+struct drm_gem_object *v3d_prime_import(struct drm_device *dev,
+					struct dma_buf *dma_buf);
 
 /* v3d_debugfs.c */
 void v3d_debugfs_init(struct drm_minor *minor);
-- 
2.54.0 (Apple Git-157)

