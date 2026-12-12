Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091189;
	b=j+cxioH134u8X57NqMRJcJh8LXjrKSt35JDj6l2TsBsITigjFqjqSv8umoTyg9VfBi9o
	 RQHEEJNDuH9GN8ADbZoMJwjxNHjV1C1ODEm9GW1Gu6dHKJjl65HoMb9nWy8/4IZYiq1Y2
	 GicWmQEynP8bteV3EsFRe1PLA1bguz2Q+ejoFq0qadaojK4SgB+FEIYG1lszIjPEZnWVl
	 5JaacrxZlDSssFWtAZWV4o9QCTqgOPV5ZcjbxLakJIjKbR3CcagMawh8vjdW0QuirTWnl
	 cSVvCCaqiDDPJOw3JBeND4vMW1dPfD2bQCaGtpaHVDVc3LOgKLcVs/43GAs5fuOl9Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cBsZ5FGyL2TNPgtVirhKVeKB25qF4T28F24Bnhbiyno=;
	b=wCmqsx9zE2C7axZzNTQaOzyw/x3LFvfMZATnR6mSkMXWuh5NzaLbmbqoyLuY1ZnYDoNk
	 KtFr+rQog0XczfIaccoIJvcM4LrYy7UEhh2pCMumll0AwAIn3ABhqNgSoT8ujCUi7SKFJ
	 jC+ze/GI4gkZj75xik2Lq3n1J131bVDb4+hQySnygnMctoXmkulu0f9pKK8YVJjtr/cwr
	 Kl9GrhIP0ZuR8pWdOH5ry6QO2ogA9iftLCqJWophVV72QjyWl7Y1jt1GrVFmzvqvsvYyl
	 Ie8E7eaSUXC2T8eErcZnxWQnDrC5Q3TFZIOOK1J2e1iEDx5ADEaNPYb0HmUuXE8hUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOx1IhCD;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643E0606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOx1IhCD
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70b875f6f13so2257768eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091188; x=1797695988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBsZ5FGyL2TNPgtVirhKVeKB25qF4T28F24Bnhbiyno=;
        b=YOx1IhCDV5MHIspGbbASGXsD/iY0cCE5sixAL8SQfOEyEvthtrxGURSo+TLxHOyoql
         1vTdN7jdpTH4J5i7vG1qQW6gohb+/pPJbjXsBk/khRWpIeuQa9bauwODEdfmCYWZ2Bir
         xUMQnMMLJ7SLb8fH8T5sWN4bjsdzsWr0joy6DodWL+PNAqYju+FXXkYEQbbfNDkCnPKh
         jMp6AgYCJyYnvcaI+1cSTfM5TqqZcVEfvahe57I/NhFX1S7FEeEND7FxbJxemMjsPhH2
         GmAG8dbWsuRtLxCHw9C5/uB1wOTC0JFxWSDM472mK/opStb+6O7QalI5fhj9UNQbDiAs
         U98A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091188; x=1797695988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBsZ5FGyL2TNPgtVirhKVeKB25qF4T28F24Bnhbiyno=;
        b=ZMXHsDM+ALlpPMNe4xftqh01ElQQYwwVKwyPBDCnwNTpWeHeUxXxrt5sKyzejW6w68
         HAPHyFeXMT5AQnxO7qIluvpszquejcg3oxLpazKJoThNFnl+qMWUI6zHxHcZqe2uXeTl
         aZmdc6+Y/IfkYFw3hEEV6hZLzDnTNG+xt0Tdm49lgbt1wInJBCFuODtgBxCZUPmX3HXD
         NqJpErUw411sgyl8keTb022r9ep0HicNLZLD5qMKPWva5/uKVA8IS/Q/cSqHVQ9YsN9b
         UyBX8g0JY1Wr0D7mpECynFGhWDSASFWgcMeTC6eM0iT3ChViSNuJJQZ2ULiWXogsnapc
         Pseg==
X-Forwarded-Encrypted: i=1; AL+hErGsnNajn0R6UXZ2gLFKy9cdROMKxBTokqdEy5/40RpAm12Pjsrk+W4eG3hg909LsM0hvMtjBMWATOdzLZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FF++73XOeVzfzPTvMsCHAeUrAL/lVTUcBlMFLujqfYgUo1uRq
	aQEypsD2hCYypJ5MYJdJ/Y0AqdkrOHTEZsQKjK09wuz7Z2IAGQEfTP86
X-Gm-Gg: AZFdTZdp5NbWAep6Enr1MNihfE8oJjY+IEtDrgYy2GeJYhh9IudMpXT8flmAOCJzPPi
	Et1ciVinVcWyO1OVICYuu9iVc5z0egwnGU26VAC89vLYmbxMSwSVY4Ce/YZ40acLUG/E9mzG4Gz
	egYEtyTeTo0kI/15nUgQk9wrUu/+83NOrMUcnq7i78rzxam0BBjYPD5ABhqGzwSPUVk/R1ADYjq
	UVeyS9iKB6vr0iB5Cnuf3Q3BLNHdaYugfH0EGofvErwydzsvdzskdNApP/hzrMtc/aaW+nkrP5g
	Np9NqMl3TOc/hmCzrKQ3+pvyqMzNSgbNJDxOE3YeFb3iO+S/pCHmdZ3KXIvYNoSC7hd8kAI1h/O
	ijyuAHOrI0dpk1yV8whjRFA1WlVvraHQ1edA+M8ou/M1avdiA6N7kqGoVIDhrIT16Y0M6m/O+Ln
	WL57VTr12o8crkwbzRrlMEzi3zByalf52JXTwaN8s9TVRqSu07UxlFX9hRAogAazo2kn9QX0Jio
	sUs0G0oxb7zt2UowrubrhaPsEftGgGZ1BIipbEFIBFd1eOEEWdupia7d9GFXSMo/Rfbb0hub2SX
	fvWTPLcowO43fvcumD6zoI4tYsDyGKNjEHS751wWxy+w0CTbwO+Yv6Y7YifPPaWqqPVBdYaRfwM
	f4hiVUJL06UYZQ4OebpaoZynVDTifRtE+vn85mAWZgpw0aL+h+vPcZh73GsTimtpI66U=
X-Received: by 2002:a05:6820:2016:b0:716:c04a:4771 with SMTP id 006d021491bc7-71c5fb9c06cmr1876233eaf.24.1797091188016;
        Sat, 12 Dec 2026 07:59:48 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff50423ce4sm644951fac.0.2026.12.12.07.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:59:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pvcalls: don't trust data grant refs and ring order from the backend
Date: Sat, 12 Dec 2026 15:59:37 +0000
Message-ID: <20261212155943.905304-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The data interface page of an active socket is granted to the backend
writable, and the frontend keeps the data grant refs and the ring order
only in that page. On release and remove it reads them back to end the
data grants and to free the data ring. A malicious backend can rewrite
them, so the frontend ends other grants, frees the still-granted data
pages for reuse, or frees a wrongly sized range. Keep a private copy of
the data grant refs, and free the ring with the order the frontend
allocated it with.

Fixes: 235a71c53903 ("xen/pvcalls: implement release command")
Fixes: 9f51c05dc41a ("pvcalls-front: Avoid get_free_pages(GFP_KERNEL) under spinlock")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write this patch and run this reproduction test.

Tested on xen/tip for-linus-7.4a 2b66f2cc7532, as an HVM guest under
QEMU's KVM Xen emulation. A local, test-only pvcalls backend rewrote the
data interface page before answering RELEASE, and a test module opened,
connected and released one socket (nothing in the tree calls this API).
Without this patch, with ref[] rewritten, all 16 data grants could still
be mapped after the release, and page_poison=1 caught the backend's
writes to the freed pages (3/3). With ring_order + 1 and DEBUG_VM (4/4):

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1990!
  free_pages_exact+0xd8/0x150
  pvcalls_front_destroy_active+0x229/0x300

With it, no grant could be mapped and nothing was reported (3/3 each).
As with d33846c8dcc0, this only matters if the backend is not trusted.

 drivers/xen/pvcalls-front.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
index 3e7aa807c317..f9ca96a1c107 100644
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -63,6 +63,8 @@ struct sock_mapping {
 		struct {
 			int irq;
 			grant_ref_t ref;
+			/* The backend can write ring->ref[], so keep a copy */
+			grant_ref_t data_refs[1 << PVCALLS_RING_ORDER];
 			struct pvcalls_data_intf *ring;
 			struct pvcalls_data data;
 			struct mutex in_mutex;
@@ -277,7 +279,7 @@ static void pvcalls_front_destroy_active(struct pvcalls_bedata *bedata,
 	}
 
 	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
-		gnttab_end_foreign_access(map->active.ring->ref[i], NULL);
+		gnttab_end_foreign_access(map->active.data_refs[i], NULL);
 	gnttab_end_foreign_access(map->active.ref, NULL);
 	free_active_ring(map);
 }
@@ -387,7 +389,7 @@ static void free_active_ring(struct sock_mapping *map)
 		return;
 
 	free_pages_exact(map->active.data.in,
-			 PAGE_SIZE << map->active.ring->ring_order);
+			 PAGE_SIZE << PVCALLS_RING_ORDER);
 	free_page((unsigned long)map->active.ring);
 }
 
@@ -426,10 +428,12 @@ static int create_active(struct sock_mapping *map, evtchn_port_t *evtchn)
 	init_waitqueue_head(&map->active.inflight_conn_req);
 
 	bytes = map->active.data.in;
-	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
-		map->active.ring->ref[i] = gnttab_grant_foreign_access(
+	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++) {
+		map->active.data_refs[i] = gnttab_grant_foreign_access(
 			pvcalls_front_dev->otherend_id,
 			pfn_to_gfn(virt_to_pfn(bytes) + i), 0);
+		map->active.ring->ref[i] = map->active.data_refs[i];
+	}
 
 	map->active.ref = gnttab_grant_foreign_access(
 		pvcalls_front_dev->otherend_id,

base-commit: 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9
-- 
2.56.1

