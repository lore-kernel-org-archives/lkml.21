Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174066;
	b=ydoCOI0ne3PB8EmjlscEcHHd7uiPkTSONvFgctv7ohGAlgz9CFrNI+mlxl+2uEP7sxPX
	 BTLquPN3aPRgqBghHd19l9iJUzyUKDaVenlR0yrlFi1f+Dv/gHNxgtOuMX1TLMZdzkS9o
	 84KSGbRbENA0hCW57YTBNXFx8FypxsBx1gC4wJWm5D3YuVBfrIQGqC+OR535Lph4MtfOC
	 u0w9JK/9H1Ia8/U4iwN89OY18YYR2crljTD4WDBgB2/44DmDGxtrt+8NxAPkzT3zGOrOt
	 O0QQcXZcWXRcIGCo5mIOXYfTFpB8c04n1H7WlRc3vgT4ywG9AJpInzg9ZBNyEJM+7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mxiC1pj4aLGaVAlozYoMabcc/Ke1xHrnSK0syoG5rfo=;
	b=iZJWn54Tvr5NVU40rw2wbnC4aghKKvayKbOzIj20UTSsyo+liiQXuwZDBhr6C+kD/4Ft
	 nBOcVFVHDYNF3mKk/8KYlrUTSuVsbjqSWOo4mK80iD2pFcJ9f2dCBZ+kOhd7S1QsDvsAA
	 D8jRB8XPkvU0rnATJExDd8GoeN0giTkLcZ/CNTVRG11kNK1y4cE7KhDodkQqSy3Z4mANG
	 UhPI1jRjhanIvP67VlKQqxLzQyLGqEI9Vq27yc8beQj6/LDnTAGCKpeeAXi0Ypi5chEji
	 UixNMwOh2WHbN96CJtaNCD8qrl22knFytyfKriRYTtJtrUmL+ttYiyMXvlKlV2QWTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+ccUBAf;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9806606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9806606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+ccUBAf
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1313983a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174065; x=1796778865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mxiC1pj4aLGaVAlozYoMabcc/Ke1xHrnSK0syoG5rfo=;
        b=w+ccUBAfk/QQ2y1fWi+M/VFns71DImK6exo0d3pkOA+Bs98c2/kXRCbajnsGRovA4X
         9OSWjsAoXQ3aMu3OVijFdxuc0dqSW46A0+8ZwEzUZICf+nnDxmLZkXT3GVn7TFbUGYKt
         eWIecJxOEEVx80kxpSK7EHupQRqPRsFRXg5h98KZTQhrQpM0jP75Abnzu5InSd7TZUMY
         s6+yaOWxRbE68D2A7GTraxJOD9YK500vLa+tTn4feubvsApQeDbJyUaUHgioL+2BTtLL
         z4bjGrlLfkgW9L3qkXwzWgiTkTe6jb1WY3NNfNOzp2HEZfeEnQ5CwRXElTvZ5FDg3p42
         bdxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174065; x=1796778865;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxiC1pj4aLGaVAlozYoMabcc/Ke1xHrnSK0syoG5rfo=;
        b=gjk8MA4DK0Z9YiNuUQwkAMg4PMRVnAsS3z+7QR2MaLioy1k9vwsZptBZKB4WaMA5Z5
         XZ4CKP1xxi+fYViFnNZ2yW2WZqNXvHdYLsI0e2yKohPyJy7ZIg9818hlwK4EOBbVZNSj
         KqWtHfmi2CAup36rWwAjP5pGRvAs3PWLTMRDLQsaRyzFOiLwK6rvN3WtJYIN/Wy0A3gv
         IKkxqffgIeQHc9KWC0OO50x4UK4we8h0Cgl6vhXFWMJw2RiM8VpzLo41nF8J4mNZsNwm
         oNVG3IG6fjFIrmVnfx1ooq+RT6Wbrh2TwzuFbp0j6iwSpO7S5Rk+QqYbyw7+SHFmdt8f
         UwBA==
X-Forwarded-Encrypted: i=1; AL+hErFBWoFfYyyz7aUb2Txb1Xc/Pz3sZvMJxSU/MFdFdM/hIglCskH85wOPeF1SJqo02gxNTtY+GhPl6A4RGrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1agGzGXBkN++U9jiC68Rr6B02ntW4n36ll3FO4M0NHdWB0S+Y
	q0SpCvgcihW2Nc3SBbCXK7cZLt8FU2PyYaZQROqfwrTBaYpnG0CxGWGy
X-Gm-Gg: AZFdTZckHfRa6Nk4Xc19PkFpRrpI8LHzlNHDj5jMOkBYyYe2teFM9XnMioQRHP8A4UC
	5KUkbHQtaGZD6oVMklAlMGgeMFWIQ6xaMKrAc2Nn16gw3+K4g01CuNzEnUjqzqaFAd9w6ipmCwW
	szLPibN0mkPqlEEis1ONfpNNJUkzszbms981oB4SReuCHGhGy4z4+p0mHivm4aZh1eIsucUymna
	q3qKkQeHZocWz29iufrLRom1J6BlrSJbm7/ezpnlpGAIwNmZ1y64S2KumGEWaVbLVjBwkMCM8EU
	VfiGhaTPigxPtiJXVVarPnDdQNgyHjUgOMAsgi9AQIbbPZlUODP9Q3Ygclnh+tRIZY6TAYMuy2g
	d0zoaesKH3nV90Bfhuh6FOU+GlVkpkNcBbxT9kMlWEp+Gf+S/sbrXGpeNQRl/9zfkSql/pfjZDE
	ILCWDdAuCUnY6Qa0zBC+SgB28Gr27nC8ewPK3sBlS/X7BDBv/4hMipYngqOmWYFHHWvtA8jU31t
	TeWAe9RwADlFkFUDM7wTmM00pMNRtn1dcHw/uLtpDfrnBE5vmVZPPBEfeFEcjAAQePGoZoFwcf2
	cLNFRFju0FXIauZVUjkyYiT8BsCKW4EnCJltc0s7IQM8u5M2Rabyle2rZWqwC/G8aY2Cr5a0lSr
	SfS3V1UKqj27Y0kriyx6Zdw==
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr37471902a91.56.1796174065040;
        Tue, 01 Dec 2026 17:14:25 -0800 (PST)
Received: from O1PCCC03033100.cn.corp.seagroup.com ([143.92.127.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm64249991a91.5.2026.12.01.17.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:14:24 -0800 (PST)
From: chenglong ma <longpareto@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] vduse: reject imports backed by VDUSE domain files
Date: Wed,  2 Dec 2026 09:14:16 +0800
Message-ID: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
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

vduse_domain_set_map() rejects the target domain's own file by comparing
file pointers. Sashiko pointed out that once VDUSE domain mappings can
be imported through vhost-vdpa, this check would allow one domain to
take a reference to another domain's file. Two domains could then keep
each other's files alive.

All VDUSE domain files use the same file operations. Compare the file
operations at import time to reject any VDUSE domain file before taking
a reference.

Link: https://lore.kernel.org/r/sashiko-outbox-234880@kernel.org
Signed-off-by: chenglong ma <longpareto@gmail.com>
---
Changes since v3:
- Split the import check into its own patch as Lorenzo requested.
  Apply it before removing VM_IO in patch 2/2.
v3: https://lore.kernel.org/r/20261130095135.862-1-longpareto@gmail.com

QEMU testing of v3 on v7.4-rc2 rejected imports of both the target
domain's file and another domain's file. An ordinary memfd mapping
imported and shared data successfully.

Codex helped split v3 and draft the commit messages for this series.

 drivers/vdpa/vdpa_user/iova_domain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 28a977248a0d..9955d66d9e83 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -76,7 +76,7 @@ int vduse_domain_set_map(struct vduse_iova_domain *domain,
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
 	     map = vhost_iotlb_itree_next(map, start, last)) {
 		map_file = (struct vdpa_map_file *)map->opaque;
-		if (!map_file || map_file->file == domain->file) {
+		if (!map_file || map_file->file->f_op == domain->file->f_op) {
 			ret = -EINVAL;
 			goto err;
 		}

base-commit: 44293796526f4343639f87b2acc53811c78b5d54
-- 
2.45.2.windows.1

