Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019002;
	b=jsDwYlgOXXv2ujK4t8Ewa4OyvX0lWY7awpln64g3ufGAk9tK0joPpCgBloT2UMIMIQo5
	 x3i31HnVAISfsucxRi7k7vtN0G7bUGZ2CQQ+yfkAhaGjtl9eI91W7hQBu5KpT5VhplLJ+
	 3hy7HTE3eOKrFoFfH9AUAwk6z1YN6yDYD7qmy1GEtg6+RtEEq72keuEMKjY0JI6R6zCoo
	 zCijiu3ZNWmbOa8XAQGQOqcxLcq1mJp9RDFPmb5G7BV6R0K1RFKveimWbS71Y6m+oO77X
	 v8y6NuB0HXqLG5hzGZJ3KuvHq+tJTcE6d6HiiLqNlBlnudVgB86xfAObE4P0TntNRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019002;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=v0+DU7+JHGTdaVpRkJ9OfYhWrstHmpQf6VvdoyILPq8=;
	b=uDmzPj3/7/RsffhDdQK28f6zmSYiYMk9wYgImGEtzKnmRRZtivovtzd1Tn87eUhsJ1CM
	 mqR3KAuHfG9JcfHbL+dR6VTj8kw4fkFFPlmkGR2ppjHPZJg60fIdHRXsaV29VAk6ktiSK
	 mDkMrGOLKTsqgOOAlv//CFqJpRjF5G6KaBMPVavcMdbDCIAPB9l4RRnM8SokEkl3B8Nv8
	 50gbUgqAruIs1DS++wCzUJdjGth277M+oeuHzdWzkBDp1xlRUhsUubkmWMM2UpSMUfLrD
	 lSzi2S5ZrJyHnZUyE+k3cwWaoWoNEVMyEVPRSBjDAiILylS910+n9wgjaD4gUo8tcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0DD606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0DD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz20t1796018960tc9931ec4
X-QQ-Originating-IP: bvpXnkyWR9FqYOZZJaiTP/i1TWrXDyglo9Sq8vV3VTU=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 14:09:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12918350417168260941
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
Date: Mon, 30 Nov 2026 15:09:17 +0900
Message-ID: <2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn>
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
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: M5znx2hx04lbEfHspf4zqZ/1Xy2Y/60BXynqmQ46t82HPNIn/ERjT6OF
	TSMfh/OAQzfRxH1ORIG3NzMMucFKEZdXfSNbNhcNdwB7jwI9UFPYJgEHH1fjRAnAauWtda1
	VXLrohgs250q2NH8LltZwmH+3dn9blhbGpYpQsNLicb1S9CAfHiMCqdj2qdFaGKFGtJbHeF
	xJ+09JB8hav63+egGlHG5myoZHExiD+R1FFzmchBi2oNP7pJDWs5/xmybLyT8yjoq0M3aCt
	LY0RzanLpN4+hF77hahoHNYXYcAvkdxg8m1gIp33pVVcyEvKYyWKO4Eau18JLhxNRhH4/67
	yZmY7dOgUYPEQdjjrNsLHMWRiQlzo0bEBDdu0jGJqynzgxdR2/IsqMKVrgA+sk/AaHXwoid
	9XUeGm9nBWk8s1Odqy3LVPgLk3q0ElDJN66s2bmGBaZcB1mZIW0AC64E7OjfZldAmOjQ20C
	ntvH6gi7y+uNTw2LesS3gEoRIQ2BJu4MimoIFiI7W3dIiLaM84Xw1kuZOvY2tBeQsTEpEPU
	JfpCja+Yds4r4DqgIHIZnvcQsiWM+DKMwoVA72GYczB+qHXLjuqsvQcBCVy9F5LOYWgEcFa
	tH4eXoCFiCZefUllMx+U4fvTPkHXgIs0GpMqROSbSJ0G/XKWXFhd766rKBTonx8ditoJhRn
	B2k5TbV0SNrdSEvFw2eJpSOyksG2P5lHhGmDBbznDOgFmMtOQdzi9IoIejia7W1yotEsOEL
	M5zUypJNfHGDQIKbmDvee0EdftzHZ6D2qehXjVsJpAOqtMoms61f5jIdhKL8Ky564yIJJgJ
	hnIDLH8YzgI2VL+0lZORUKiY9i+OtusIq2rdxaTfUFhOjFv0O5LlFBmDE75OwGU4KvvMH3P
	DJkMXFkcm7337kJUMbHSNtwXNUJgLMjif+gW58vH/Gmyg/IAzmvKMrOoiATM7YJN28M5kxW
	QNfUVodD5FY6j15z1aK02XUJr1Aj5QCpVMLoDAlrf0W5F8/NynPQ7GHwPYgHJ3uZumqd6A2
	2v9HPvgDRTP1JACLxGCaphJlCPmjLhXZ7iqHusLkWcBr3o2pjo
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

When args->size is 0, rocket_ioctl_create_bo() passes it to
drm_gem_shmem_create(), which allocates the GEM object and shmem
backing file before failing in drm_gem_create_mmap_offset() ->
drm_vma_offset_add() -> drm_mm_insert_node_in_range() with -ENOSPC
and tearing the object back down.

Reject zero-sized buffer objects upfront with -EINVAL, matching other
DRM and accel drivers such as panfrost and qaic, and avoiding
unnecessary object allocation and cleanup.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
v2:
  - Fix commit message to describe the actual -ENOSPC failure path in
    drm_gem_shmem_create() rather than drm_gem_shmem_get_pages_sgt(),
    and drop Cc: stable as no kernel crash occurs. (Sashiko)
  - Found during a GLM-5.4-assisted code audit, verified manually
    against v7.3.6 and mainline, and compile-tested with -Werror.
  - v1: https://lore.kernel.org/r/89ABE9BE453F2F3D+1796007386.199131-1-huxinyao@kylinsec.com.cn

 drivers/accel/rocket/rocket_gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..be9c217 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -68,6 +68,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct sg_table *sgt;
 	int ret;
 
+	if (!args->size)
+		return -EINVAL;
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
-- 
2.43.0

