Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181658;
	b=ZV33xW/1WNqzBZM29tVJRkfCrSCokP5U3hPpwsUn5Yo4iD+39Q83+MgMeb7J8I4dHctf
	 p/RI30sA24sWg3/XzNEnK/xdaIlwSaHp+YOuRLGSUneyUyNyhoZMuFw9Vlf3clLJR5ugq
	 mZ3/2F6pY93dWA9FsOLR5dXI+j4qjVNaUfeqk+/ivOfpFzpvPi1qJZuilNfUkKOS0+H9v
	 QbKWFMHXMHPeKI5Wdy7v7bOEm9rJK1nrV48KrLtogNbGL9WLLSq1mu1diFC5Gx/I5rvkt
	 pSI3vJ9b6FL4BME7CgZhWB/CvKoA6RVyaFKRlshu32FR1gzV2XgnchvtgOKUuSFMwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkoJyP8iZPadZE0+4ecJJ3ayyOWlLioqyM6hRG07Ktg=;
	b=DenWfIIpA/wYIV0zcwLzReOYK+uZmBWZaLU/i9k4h7KyRu4J21WlHZb2U+vSYmhjgSGd
	 S1QfRKDp0cEzNFtzkFQMfPa2Nh/0iFsd0Mm1FalYXbCZF4hpHmPLTpOkM/UyMDfPgy3jb
	 9VyfMyN4T/+MN4kaXDeIYlHE1huojOXWEoEAGM386YAts0Iqlc4EjueYj2kSyZcJByCoB
	 W5LRRRcZ/+h+mSDrT2aH+d6hRse+1vmOmAPmd+wkaRjgJAxHJ3b/Ur8Gkhe9Xgh/QTwGv
	 pQxn1yTrnbXf9to3KV+Po65OaCpSNoEsQa0xvRuTwhx59jeyEkD3bPudOFJABG1IJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4NfB+L6;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAFE606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAFE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4NfB+L6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so103266815e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181657; x=1796786457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkoJyP8iZPadZE0+4ecJJ3ayyOWlLioqyM6hRG07Ktg=;
        b=a4NfB+L69UWTirhliOBNvQgqHOctT5om6b3qK5KbhCc1jrveels5XrnIdMPWSfl5SI
         79F/SwKQbRBQp8CrlGtrIeRwo2QvGR7EFBHBeQQx0bvtKq3GKm/iVudvEwy+l+QPSdTf
         4dmASgUlg2YcAjxgbV+oEA+D6dYjeJntAKYDxnhgeH8qMkhytrVwcIKtS/6ZeFwJBRAJ
         il0xwVVgjh8/rwFIDZU+SWv06SS4ZAWHtIcNuiYbCoDTymM/WqGPbCBFEl3Q7MmUDsLP
         EK4MY/7dRKitPa9DfMviI0VtMHFHaDhQRzh06FjEuZFkzxMFMA9oKMKoknHoPVU27a9H
         7bBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181657; x=1796786457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkoJyP8iZPadZE0+4ecJJ3ayyOWlLioqyM6hRG07Ktg=;
        b=xQALC1kOToQhSa3I/wXqSY9fYgrmwTeaJQj6323KVrvtMU+G7XoXGTeT9RrDTFl2Z8
         WefRBijN4Fteb9dMnLr3nrjjAaQgDXIgWNv/pMCMreEDlKcc6JcaKCcgIyls9/Buirci
         tXVYgXf/mQLpz00UlwZCVMQOyI8zRv+vBAy/ihrsbaZosZ/NpEbzKjba2kUjbjqLHae6
         XMcbUJQMt2pItxgTVp82Cb7wzfqKfHTFGORCud1+39fsfpaoJGDxahOU72kepwYT+v8d
         xK7DpZZpTxLQeKOxCBJrEPM5Sjvgcrl+2vNPrsJohOALmjWnKEDyQ2vObi6Kho2GdVEx
         T1aA==
X-Gm-Message-State: APuU4Z9bqdJ9ppanzcwAGSHTNJSf5/5g3GX9qnGZRTY/ic2DBY/uoQkz
	56IpKWHI6edt7MXU9FShlgVfbf3GQIPfMuYI7TQ7YDhAUgbvQ81WrHiXpzeaEJOOwtJETtjb
X-Gm-Gg: AZFdTZfKpA/NG2KAOFUTRImwYANLGFXUXmyM77baWKHm+Eosb+PbuRT1jtaKJwWHZld
	XWzd7ZX8geobGgfYicph3C8qprEiR7Q5zMepilXV3rhtNvO66NzK+HRBAN2dZkRbXttWsWmfA6c
	nHMGXxf3ko1Eli1tKvBKOu6+R0H9hLXoPs9/VU8zIaNAI3WGo+WJZB7n+hrKBE3vpON05gwKy/Z
	LhiMuV6DzCdI2HGqoL2KAuPyVS2/zU2i4bRS8bm36IDS+xeor5lpKi9gfjCLQ1+XysbTZTgLEbB
	qAqQCFru80111OIT23Ok7ZbWy6uZrTzaGQZ8nkxvh/EoeIU83C2zUG50fNFX4DdH1kRjrjr7IUQ
	OdueLb20EOP1/GnUvjETChgfxH4zUKdcgRMMGgaZ8Q78CeBd3KcjEw/R2TEFNmzDjqofnQ0/HTy
	FafuYPbxEjAiN8BOiRHASy1BPPV/89kA0zMwBlSh33A/F4kMOomlbK2n09InN80QfCo5dH87v4I
	xIs69W2WQmO6Fx46IaN6rtz9uLbLfjZRdYYriNBFELwvh1Pv4f7BR3NFafahxTo3jrkLQcDkZFi
	iodRlEe/gJANEJ8eYg1tZIw+056t4WgbYJhQQw==
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr808508395e9.13.1796181656697;
        Tue, 01 Dec 2026 19:20:56 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:56 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Leon Romanovsky <leon@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 2/5] RDMA/mlx5: Use PAGE_SIZE_MIN/MAX in build-time page size checks
Date: Wed,  2 Dec 2026 03:17:38 +0000
Message-ID: <20261202032044.1705331-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot be used in BUILD_BUG_ON() or
static_assert().

In calc_total_bfregs(), check that MAX_BFREGS is a multiple of
MLX5_NON_FP_BFREGS_IN_PAGE_MAX and not smaller than
MLX5_NON_FP_BFREGS_IN_PAGE_MIN. In mlx5r_umr_alloc_xlt(), check that
PAGE_SIZE_MIN is a multiple of MLX5_UMR_FLEX_ALIGNMENT.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/mlx5/main.c | 4 ++--
 drivers/infiniband/hw/mlx5/umr.c  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 2ab38068db83..6e7bbd1317a4 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -1910,8 +1910,8 @@ static int calc_total_bfregs(struct mlx5_ib_dev *dev, bool lib_uar_4k,
 	if (req->total_num_bfregs == 0)
 		return -EINVAL;
 
-	BUILD_BUG_ON(MLX5_MAX_BFREGS % MLX5_NON_FP_BFREGS_IN_PAGE);
-	BUILD_BUG_ON(MLX5_MAX_BFREGS < MLX5_NON_FP_BFREGS_IN_PAGE);
+	BUILD_BUG_ON(MLX5_MAX_BFREGS % MLX5_NON_FP_BFREGS_IN_PAGE_MAX);
+	BUILD_BUG_ON(MLX5_MAX_BFREGS < MLX5_NON_FP_BFREGS_IN_PAGE_MIN);
 
 	if (req->total_num_bfregs > MLX5_MAX_BFREGS)
 		return -ENOMEM;
diff --git a/drivers/infiniband/hw/mlx5/umr.c b/drivers/infiniband/hw/mlx5/umr.c
index 711075e3d9ea..1401040526c8 100644
--- a/drivers/infiniband/hw/mlx5/umr.c
+++ b/drivers/infiniband/hw/mlx5/umr.c
@@ -500,7 +500,7 @@ static void *mlx5r_umr_alloc_xlt(size_t *nents, size_t ent_size, gfp_t gfp_mask)
 	size_t size;
 	void *res = NULL;
 
-	static_assert(PAGE_SIZE % MLX5_UMR_FLEX_ALIGNMENT == 0);
+	static_assert(PAGE_SIZE_MIN % MLX5_UMR_FLEX_ALIGNMENT == 0);
 
 	/*
 	 * MLX5_IB_UPD_XLT_ATOMIC doesn't signal an atomic context just that the
