Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040446;
	b=0SW1Oy1Q6zcquszL71AKP9UE4osKazSg+MlUMVRzYMnuUUzAsG7Qa0ctJAJ+wOiUgD7g
	 0IlE7rg4TFbWWANmA+gAKzDPwU/AL2tLORNuzhtPuBVHwvuD3Z6qK5g5w5W6LqdvQoX7b
	 jwSu02/42XE7R3dKJhmpdeD8dhxm0qROICybshzCOpr7PKCQnBleCnnBXHvuKh2m3qYda
	 TUhXLnGiietJFfdu4rqP9D+aqrPNNWfVWPZxET7ZHov2LxTbxwIhtb+BUuIKiQr/WvXH7
	 aVY5dGsifY5JWsLpVD9Q6kyHmNziBHp+pSji8dGGBWql/7bUFKXycIne/lRWVXDCB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOjYn9/88sFk8ZUYplWdoOxWtTunm9NbXiNwTy+c41U=;
	b=EJA34low/1ztxs6QwfThpDovumvsi7lFKtcbcpfW8o3vnrzzuQVNFVIsSEvXAY+asMol
	 9mn44bGnwtpqzISWV19o97htGEadED7mOXY1jcKKR6uCnRBEKJ+4olQAt2K4N/szMgoQP
	 TG5z/kLJJwH7MPEX4+TfbY9XG4SB02FktJYu+Svw4eFxqc8ByTsiNUp50Lh7MaD2ZKAMb
	 qziHYBiByGLtIAGrGWWXPcnNnvO6G8opP5AOnYp7jgMflv8FA4uyov5wFBk/faRYBHIBh
	 XHnR0Zjo4tJhpnpdn/MoorBkyfJvNGj6orGwywLqud3ucS9kjsVgN6itbYav1Y2C/ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2eonUbT;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5F0606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2eonUbT
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8633b750a12so1151505a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040445; x=1798645245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOjYn9/88sFk8ZUYplWdoOxWtTunm9NbXiNwTy+c41U=;
        b=j2eonUbT+amw9n7xG8EExP9/4EastN2otoVsyph15M6MUPN5qQlMU7Q3wUi/I6Cfmf
         UQh4uPEYUrnDNY0eBV8WSuRHqyryhUvcbdTZj3FmtPpWgJhboRHdnIhgvYz/s8vieDRS
         +pWOqLXitjVBDYNN7jmO7UfSF0zcc53qpEw20/TF8SK7tRjeKLZiV8tiCMKQMFiqdVvY
         n///VLkd0nhoi/YNN5CID1503jcqe1qselkdju4DIg1PxUVxYP2Rb6P/n1sdltgLGDHV
         YdAedSCZBxbLpjQ7rNa7lRNRLjJ6GgZYjZOiIG5uZZTXyRCalGQFsIZivOVKGWLStGhe
         cUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040445; x=1798645245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOjYn9/88sFk8ZUYplWdoOxWtTunm9NbXiNwTy+c41U=;
        b=i6iW2ZGaTl4tkWGkFlpmCmOw10JcgcRXeOFzsaZRzreMfzUyKH1z/gC8bq0gA09ykD
         WGWD/3dOJTY9CfDr8BoAaeZxcPeR81lCWXnrt08AxqHH+5den0VwnAn6FFW76fp+2BGC
         QGE88fGRPVoSnDnW/k4RDHDE6Gj8+e9MJytTDI5ZLX1Kkgf9X92OzxhwtVlCEaI1noqY
         +PidpWG+sXjETZqYTLtSpVW0fpnyBQ2QvFr8GUYJP8X/7m0LEermwym78k3JN/ngn6+l
         BKAuDPoyi8vxmd13tUCrvA6ZVUJaeocOfux4cTYr3aCp/lcOop1NwjRYQTGwFsrZXfVA
         DOSA==
X-Forwarded-Encrypted: i=1; AL+hErEItgfIBjilW8Vox02ZlcO/R3o2zsO7/Yc0/QVhj5Lk12fE6u1xTIPcagG61TtTFeQ/Nk/QjVCONXU4110=@vger.kernel.org
X-Gm-Message-State: AB4q+uETiaqRC7prD7z1NR5yH8atSuJ3w5qwZ0yvH9Ny3k0bCE7udrSL
	hN5tR/wnad5kRIiqcVUjYz/Ff2ftCYmh10PwOtKIhWC9D0SVbIJOTM04
X-Gm-Gg: AZFdTZdTkvBMqQjyeLaszhVc4iKNRbe6RZTqBS0F02lzWDjXDvY9HndS/ZgQLg2gJnk
	wchrgeiBXSccfLITpROcfYEvCO3OLfGpRZUwE+nngTGIJlTzqLFJH96yxfpxUCuLmFjOloBs7Mm
	NFzaRwO2NtWBphp1C9cuUzK92UELoSCKki1dnbNUXIscsi7Ebbo6hmmyPbOGVv7ucXCHey6IkEb
	fg7lWs6ujIgOwOplJxSZbo5BC0B3djVsF2JoiSJGfKGw6+l+d9emvJVjrzZslTk2m+XscmrZh9u
	nTU0jM0AsXzsmvANmyBNkET6wdpinPAn/D1m57tgBFoEiMnBziBqiJWPfr+e62YmWznfEioZbU2
	baJMwmqNdZm+nHUGUOlN+qtncxrcohCCCei3usZ7WlXM7d3sgp3viwDfmVS9ZEHRbh++yxHCMxb
	QXX5LrijfoRJBoAJkFFwi+hhBwKwq6NK4NjYQs7x2wGaeJNHR3NMS290b76s/hUA/FXkza5eTcN
	WdcA2Ddha33ejayl1JvvkPAmgqjlLrJtYc6ySIDOq9umPNYdNO6DYXfiFd9hSa/CrDvpNua0B7F
	JKUsqyeO8WPd6TFqrdQ/kgQxHpkps6+YehcWq16R3fPQlL3KqNDazzBnBYgjRPNoXDaTmiWlFiw
	UYTatcJLhsMJdlWOiP3xIgCbz6w362AY1i5cPDpo=
X-Received: by 2002:a05:6820:c3d5:b0:738:1f7b:1ab0 with SMTP id 006d021491bc7-73ac6d3580fmr3662476eaf.56.1798040444923;
        Wed, 23 Dec 2026 07:40:44 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm10318807eaf.6.2026.12.23.07.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:40:44 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] RDMA/irdma: Also close the failed HMC object type on create error
Date: Wed, 23 Dec 2026 15:40:40 +0000
Message-ID: <20261223154040.3411031-1-bailuyao1997@gmail.com>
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

If irdma_sc_create_hmc_obj() fails while it programs the new SDs through
the CQP, it returns with the backing pages allocated and the SDs marked
valid. irdma_create_hmc_objs() then closes only the object types before
the failing one, and irdma_ctrl_deinit_hw() skips
irdma_del_hmc_objects() because the init state never reached
HMC_OBJS_CREATED, so those pages are never freed.

Close the failed type as well.

irdma_sc_del_hmc_obj() can then be called for a type that
irdma_sc_create_hmc_obj() rejected at its SD range check. Its PD loop
indexes sd_table.sd_entry[] before that range is checked, so move the
check in front of the loop.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that makes one "update SDs" command
fail: 12 failed initialisations leave 39 backing pages of 2 MiB
allocated without this patch and none with it. The range check case was
not run.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/infiniband/hw/irdma/hmc.c | 26 +++++++++++++-------------
 drivers/infiniband/hw/irdma/hw.c  |  7 +++----
 2 files changed, 16 insertions(+), 17 deletions(-)

Changes in v2:
- irdma_sc_del_hmc_obj(): check the SD range before the PD loop, as the
  automated review of v1 pointed out.
- Shorter changelog.

The review also suggested rolling back inside
irdma_sc_create_hmc_obj(). Its -ENOMEM exit leaks without this patch as
well; I left that for a separate patch.

v1: https://lore.kernel.org/r/20261222215145.2691323-1-bailuyao1997@gmail.com

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/infiniband/hw/irdma/hmc.c b/drivers/infiniband/hw/irdma/hmc.c
index da18add141da..52a866ac1e6c 100644
--- a/drivers/infiniband/hw/irdma/hmc.c
+++ b/drivers/infiniband/hw/irdma/hmc.c
@@ -401,22 +401,31 @@ int irdma_sc_del_hmc_obj(struct irdma_sc_dev *dev,
 		return -EINVAL;
 	}
 
+	irdma_find_sd_index_limit(info->hmc_info, info->rsrc_type,
+				  info->start_idx, info->count, &sd_idx,
+				  &sd_lmt);
+	if (sd_idx >= info->hmc_info->sd_table.sd_cnt ||
+	    sd_lmt > info->hmc_info->sd_table.sd_cnt) {
+		ibdev_dbg(to_ibdev(dev), "HMC: invalid sd_idx\n");
+		return -EINVAL;
+	}
+
 	irdma_find_pd_index_limit(info->hmc_info, info->rsrc_type,
 				  info->start_idx, info->count, &pd_idx,
 				  &pd_lmt);
 
 	for (j = pd_idx; j < pd_lmt; j++) {
-		sd_idx = j / IRDMA_HMC_PD_CNT_IN_SD;
+		i = j / IRDMA_HMC_PD_CNT_IN_SD;
 
-		if (!info->hmc_info->sd_table.sd_entry[sd_idx].valid)
+		if (!info->hmc_info->sd_table.sd_entry[i].valid)
 			continue;
 
-		if (info->hmc_info->sd_table.sd_entry[sd_idx].entry_type !=
+		if (info->hmc_info->sd_table.sd_entry[i].entry_type !=
 		    IRDMA_SD_TYPE_PAGED)
 			continue;
 
 		rel_pd_idx = j % IRDMA_HMC_PD_CNT_IN_SD;
-		pd_table = &info->hmc_info->sd_table.sd_entry[sd_idx].u.pd_table;
+		pd_table = &info->hmc_info->sd_table.sd_entry[i].u.pd_table;
 		if (pd_table->pd_entry &&
 		    pd_table->pd_entry[rel_pd_idx].valid) {
 			ret_code = irdma_remove_pd_bp(dev, info->hmc_info, j);
@@ -428,15 +437,6 @@ int irdma_sc_del_hmc_obj(struct irdma_sc_dev *dev,
 		}
 	}
 
-	irdma_find_sd_index_limit(info->hmc_info, info->rsrc_type,
-				  info->start_idx, info->count, &sd_idx,
-				  &sd_lmt);
-	if (sd_idx >= info->hmc_info->sd_table.sd_cnt ||
-	    sd_lmt > info->hmc_info->sd_table.sd_cnt) {
-		ibdev_dbg(to_ibdev(dev), "HMC: invalid sd_idx\n");
-		return -EINVAL;
-	}
-
 	for (i = sd_idx; i < sd_lmt; i++) {
 		pd_table = &info->hmc_info->sd_table.sd_entry[i].u.pd_table;
 		if (!info->hmc_info->sd_table.sd_entry[i].valid)
diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..13ec7ac3676b 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -965,14 +965,13 @@ static int irdma_create_hmc_objs(struct irdma_pci_f *rf, bool privileged,
 		return irdma_sc_static_hmc_pages_allocated(dev->cqp, 0, dev->hmc_fn_id,
 							   true, true);
 
-	while (i) {
-		i--;
-		/* destroy the hmc objects of a given type */
+	/* destroy the hmc objects of the failed type and all earlier ones */
+	do {
 		if (dev->hmc_info->hmc_obj[iw_hmc_obj_types[i]].cnt)
 			irdma_close_hmc_objects_type(dev, iw_hmc_obj_types[i],
 						     dev->hmc_info, privileged,
 						     false);
-	}
+	} while (i--);
 
 	return status;
 }

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

