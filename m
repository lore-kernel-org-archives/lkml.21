Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181439;
	b=Ebd+8A+Cb6mEXoFcHpCAvA8tLDJUQ0W26++YGiCRQzufpRRKQ6+ud+bXldxk15S13zIt
	 3+Ai+JhuGQk/nigQjE7+QKE6oBGq5a6Zzh8Wle2HsF7BWQJBEOS/nScKkTXIAi4glwQC6
	 ZOz1eM23JaBIIhSGra1N9kuYA+XDhcvTLsQ1BgMewiyGVfIipiUYDXKNRM++d2GJmdvmG
	 UkBi5ehRc+MEep5LrE0MG0Vq2MFzrt33HKlGQVCdyf2vfd81gly1N5WQL5NSCvp2T53o+
	 XPhhIjVkIcgnfhYhyYemyMgiuNlR5O9cuGIl2loIRZyPykI/yndaYadjd+DgtqE3o6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d1neiWmDE35up+j8dmPW+BNTury3qRiyC/vb9/heNSI=;
	b=DIV6V9sNH4wnGAuHDYxl86yb/TdJjD3EfAs1c2a83zvyW9hJy9bRET60RFrDsxsgpuq5
	 44UisfnHUZUo9kqzzuRBZ6uvkq+FitEjaJQ5ZqI21TSYQ65QvJrFPL1/NUmcydzdaw428
	 LKOzAc3T1JywwgZXcX15fuG+VKgI9/ufS/2yzuqnr6pbKlOCx7Ls5fiO2nXUVqDgMcqjm
	 Lg0gXL4u2twHbPpmLN5Oz0pjyVEABtBqPoHnsBR5+GaEQ/V2kDPWLy8hzWaotPW8KWQlb
	 Pox2IZsQJouNhNkcV3uOf/TuocrVa1p+77jY0WkqHt62C2Z+mhWP3eK/OTMKjLckV/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvuw6bbF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D20960A263A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D20960A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvuw6bbF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so8402531f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181438; x=1796786238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1neiWmDE35up+j8dmPW+BNTury3qRiyC/vb9/heNSI=;
        b=lvuw6bbFT5ZD5P28Xm8o/+3VtW0BqHBfq12hq6C4oDsCcNp6ugHLwpC4wYpWD3gM1Q
         ytIpVkCr1BRhmDgyoDjd4UwinfGxEwxL3rt3mAMDLOTvZQGuOvKoc+cszWdQ8l2XwgUN
         tjvUxpOHYx6tVIyqn4gTZ8/WUVkQo4WMAO0PYrB4pEFz5Sa0pG/b1CfAOvPs+Q85wE7L
         Yw+QTThf9zEE9ujhR+etufZ5szOkdOjTbMK83LzVoe+Ma+2DFd0hEVU46cB3cB5Cqags
         EzoazJGU7ctmqdQbzoYQlk8dK+feP8SJ+2PJZmy27VRD3sC45dsXcRsiE29l/7Fnycek
         oZ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181438; x=1796786238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1neiWmDE35up+j8dmPW+BNTury3qRiyC/vb9/heNSI=;
        b=PI9xyu9UzGhrhNrGBjTUnr7KuKtFLPTFgFwTmSdsvo5UYZ3cfdbA04sb99VRqRJJev
         1Bzukdx6LgOf1SM4vgwHfrb5STXyCGBAaL2mJwip6WooR3OSGzr0tg/Q029nMgWmGVMd
         lJA8BiKrW9temRhRsAhSzqTdcgn5fmI3yJWS8j3KsJBnrsbhI6CIkm2VPnxmgNs4Kp3r
         ZseOc86CT8/m/Z4IhXBpti/qPE27QuWlvvgiNwxCTYSB9SDAWkFRJYlK1n8EmKlCfpP4
         ALghhD4umjaamTvTbNI/j6+korgVLXT8PTAd8l1BtNIZWcYiNIpwIdL1gZalz33HASii
         eaMQ==
X-Gm-Message-State: APuU4Z+TixEQR0y4GkRag/3u/DndUzSzytIcoNHnhv8za6RiFoYXsME1
	Pi8nRsrJFJ/AOFlsxQG34KRx4xtBqFYPMFZ6nZH27JJPwk19X5icLLUIiCXL6PtLk0kkJUeJ
X-Gm-Gg: AZFdTZez/f5fcafzuDrKx8kdscdkT5JweB08kVnxrmz/TdxMJ8cHdpmR3YCfVM1spDN
	zxf/T/qgPHE4iT1mrOHQ0i6R/MBPXEz6SqpQboIkhlqg4cKP7rTf3YKLrBEx9UmRq5A3/dJacxT
	ME8LgKCb4P13WzAh6DsOqve6F/4/x0CNckaXaeHyEMy+08dby1N13Ya8xmCf+1e+vIcQ6M7EZJJ
	HVlQXWMaXD/MP47XYt+drDjcwUU9g8fn7JDWE0RxjNUPYNxMYV19JBcBGSO66uBZkJeETFC9Bb9
	eQto4bA/sIxA0Yl0pKPIs/A5af08noCQuK2ecGnc2mUpzGJ1QPkjfd60XzbE5Jq81phiwikv0mF
	caufvCexGdqXTDtdxQOxn/rfV4ofXj7zTo5GRFC63G//z+xiFgSfgosUWmob3C/4L4rRqboCrqs
	945uU5h1lc1+KLzfrqn0/M30lwpa7cIdElQ/CZWJ5KwXnjQojRZ/ut+tnD7GHPZ7qs+Iw+YindK
	QWEBEktRr7Vz+eJZ0QDt7IBp0xT0CdfZQPY9+NhCQqJ6geoodVW7on5WXxqeEwzFaDgf1kC2XtY
	KIGq8wvvE3g79/SFk62HcwFUHXzyVqDNCY3jlJmDME9eTo4qhTuPGOO8pKI=
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr75505531f8f.24.1796181437874;
        Tue, 01 Dec 2026 19:17:17 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:16 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org
Subject: [RFC PATCH v2 09/13] nvme: Check the DSM range buffer against PAGE_SIZE_MIN
Date: Wed,  2 Dec 2026 03:16:30 +0000
Message-ID: <20261202031647.1690622-10-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

The BUILD_BUG_ON() in nvme_init_ctrl() verifies that the discard page
can hold NVME_DSM_MAX_RANGES DSM ranges. PAGE_SIZE is not a compile-time
constant with arm64 boot-time page size selection, so compare against
PAGE_SIZE_MIN, the smallest page size that can be in use.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/nvme/host/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..8cf78eff9cff 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -5295,7 +5295,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	ctrl->io_timeout = NVME_IO_TIMEOUT;
 
 	BUILD_BUG_ON(NVME_DSM_MAX_RANGES * sizeof(struct nvme_dsm_range) >
-			PAGE_SIZE);
+			PAGE_SIZE_MIN);
 	ctrl->discard_page = alloc_page(GFP_KERNEL | __GFP_ZERO);
 	if (!ctrl->discard_page) {
 		ret = -ENOMEM;
