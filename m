Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759734;
	b=S2RKIIhmhRTYd7bKAQSCyWKrgTjBV5xUCyhPZBV6CHRHK/MqfXhfidzB8aN5gNqE6AEx
	 9zgHFioNItHvLU6iVftTkg/TfUtGvRBmRJhozoiwXZ1QJrYMRn7PzKR8CLO3eJjDAbr10
	 VLiH2dW1j9u9qGDJw0T9CQfd3wE9lpUpiOqMJAESF8pJUE7XKg+iy/GnIHKmrLA51U6wE
	 2jkBIObGfY0/tOijUdQ6z411SQ+ChhoxvnADBaYTUzJTAAm6Sgyz6TGhyGKfVhMge7K3F
	 +AghKmhPr40+o9T/gy5a8bpoIcDhfLTjfyy+i+U1ZntOKRg/eM8YM7rvO66jLCdSJvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759734;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1Fyt3JYR4a4pV/uEpOXHgZgyt59LgJq5z6/fdKTmIRE=;
	b=H7MqInlyv02LY39P1xqPk3JmmWG9sFhQpVvSiMq6OOZup2aYNrL6Ld7HYLHBUOsfLt/6
	 mCwvxfYNM2SFETx0DQHuTskUSeIg3i685sxYMnAo4/YbNWhchr+U98vZGhMpkqulYZ1ZP
	 uP1hXgpPn05WWOmm/UmmDMjgDX8LpHoH01335zS2R1GB7mhC1okpQy/UcxmVmQHuS8nzP
	 P2mGlk6IzCvDZ8OAJpSQtxAlaBFL98JKUIL6ZuKqz53auktsRiF+fDm4FDy5AcmViBQqG
	 O4BBS9yiYgs6Ba1C+Ak6WOZW1i23v+7I5sUEixaqFaYU7pGJDjNPnZ02wTHkgNdXGOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7ei9iIf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76236606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7ei9iIf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796759734;
	b=ZKOkZz/wBOKXzRLK/6zhHqZ/Gh4uRXBKYMuqTR+XLtbQIuqCYPOlIroglnNLqxTLCrQp
	 mHRl2jt26Q+JyGpik3fhpCJn1nIN222ypXEEGLpm017saJzORZ+VGNKRjAcCCQxlEwbJT
	 CKqrzc2ZXJqgr38vJyqaTXwFrTiQvbGg9tCzqpmnCXv8ORCTqMyJYGxi/1jpmf/mML5tt
	 PYNOJ6KSD1/NwxbS9KzOjo6wsoMxkPVrdpZhdZHwJKpnMC417hwhryq/rn7QKnOAGemeG
	 lFuBPTzIPfXCrRT91U7Q+D7r1XwG5ilbvTv0slc6nxkRbV5iqmQNjzvYFjUTomH57zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796759734;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1Fyt3JYR4a4pV/uEpOXHgZgyt59LgJq5z6/fdKTmIRE=;
	b=qg3B7XBuE2g7kVKYEKBcjS1z791ynOcETI1OkdeMOX3u4WVJx8Bn+Khxea2fbjkVwIJ7
	 RBpId6Apat1ZaaedhNc0MegUfMcFBmRZPv5+ygP+HF5YYu4+J4oAQxJpp7tNXJHJpPQb3
	 VUsmTxOXW7jNHfj/QZM/St8q0AmN3yQVSUvJq1czVOoy51w9MMwifS7tQF7zgGKqDbEjm
	 yHJa0GhYg8GP/ATVUURv+jIK5bADqOL9+Mt/Yx+WMaRYIY8qcGTWWyTMoGYOhw/XYzidI
	 KsS9ki1I7xmNmNHoKPDcNGWywyv/ZE12quDSoxjilWj+mhhIJOtt6PHbgAbOUIu/36g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E4971F00A04;
	Tue,  8 Dec 2026 19:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759734;
	bh=1Fyt3JYR4a4pV/uEpOXHgZgyt59LgJq5z6/fdKTmIRE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a7ei9iIfKVAEO3qnSHRoMTQkVOLZTMTT6brTI6PM1VfM18/XCsficTC+jw70A7DB8
	 va40cOCdtoDmgSFO8hClqOsN9Akc7m1CmOGG2KGmh0gVcALk7a7iOyNwlViffGlg5Y
	 lj5xwO5q+4u8qB5YU8ope02enXKRnrSYFdOG4YLxDSPtW18K57NZM462mXybZANqLg
	 n8J03H/T5596A0wQl5y3eRKJYYQX9Ewuv6NDgqnwfz3ZAQAM7N26aWZUhUr6JtZRKe
	 cwHb2JFQRtkeGkrxinOiEVpfhcIbV8w1dhHZkrY3Hv4oeARF+G85nOlJ1bWXV+baUr
	 VR5cmhrGAi6Zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A6C651525;
	Tue,  8 Dec 2026 19:55:33 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Date: Tue, 08 Dec 2026 19:55:25 +0000
Subject: [PATCH 2/2] drm/xe: Return the mapping error from xe_dma_buf_map()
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
Message-Id: <20261208-xe-dmabuf-segsize-v1-2-e2c3d54001b5@bagus.my.id>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
In-Reply-To: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796759732; l=1552;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=Cv9b7psIspTl9D2rarmp046pG+7yDyF8KBaAmLU1EMo=;
 b=DNwzcNrGDj16yBIQxKolHuhqGau1i0NtLbEiNj3OrrZv4vI3pRFkhaTeaEQJJ4F954wZ2v5g2
 HEHYkohQm+oDBxN1QuJfNLewH/tH4rHa10YA0mt6oOfPoIjekJ2ht+w
X-Developer-Key: i=hanindhito@bagus.my.id; a=ed25519;
 pk=0+Cz2ZVMrTO0M0BA4K5O3pTzRtODR/t9e15u1KX/sz4=
X-Endpoint-Received: by B4 Relay for hanindhito@bagus.my.id/20261208 with
 auth_id=1807
X-Original-From: Bagus Hanindhito <hanindhito@bagus.my.id>
Reply-To: hanindhito@bagus.my.id
Content-Transfer-Encoding: 7bit

From: Bagus Hanindhito <hanindhito@bagus.my.id>

xe_dma_buf_map() returns -EBUSY when dma_map_sgtable() fails. The error
reaches userspace from DRM_IOCTL_XE_VM_BIND when the BO being bound is
an imported dma-buf whose attachment gets mapped during validation.
For VM_BIND, -EBUSY means that a user fence is still busy, and
userspace drivers retry the ioctl on it: Intel's compute runtime
retries without limit, so a mapping that cannot succeed leaves the
process stuck in the retry loop.

Return the error from dma_map_sgtable() instead.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 1339b0b48..da40beb79 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -158,8 +158,9 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 			return ERR_PTR(r);
 		}
 
-		if (dma_map_sgtable(attach->dev, sgt, dir,
-				    DMA_ATTR_SKIP_CPU_SYNC))
+		r = dma_map_sgtable(attach->dev, sgt, dir,
+				    DMA_ATTR_SKIP_CPU_SYNC);
+		if (r)
 			goto error_free;
 		break;
 
@@ -181,7 +182,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 error_free:
 	sg_free_table(sgt);
 	kfree(sgt);
-	return ERR_PTR(-EBUSY);
+	return ERR_PTR(r);
 }
 
 static void xe_dma_buf_unmap(struct dma_buf_attachment *attach,

-- 
2.51.0


