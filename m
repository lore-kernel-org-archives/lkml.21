Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224675;
	b=UEkzXx5DHJ0J3QcsJJTBr/mwF2lkapIZFiwm2uBS/FYbMItSCReXuEw9EzzwLdn4TW2c
	 FLuomO9B2PrtD2iiofXfVai2lYYf1vP9NPpFT9RlNl4MAsrUixxghb4bwd6w42oPNvHO/
	 k4EdIoY7OKMrXbeKE8vakDuxJi2NmDXzhEv1OKLAIBudiFyGXXzVKfyxtQbD5DIWvbyDu
	 SvbWc0rXm57T/nQkhixpdXGZitpq2NB3fpwknyOxf5lFP2LG5xNjeDY/0LGL9LD5gOaxZ
	 XKevbDGa9RXru7RTMn9ZRl+cn6vJ3VxcrpSJwXzNE+U/lxFuIGlaAjcpwZXcR9vVltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
	b=31TrCDXDCgccUEO4xtKfbkb2pA0YlyY0xWmembkMBlrOmM1vHulyjXX3/ZRJ2wRrB2tI
	 5lRccrjWnsAhAZbXjw8zz03LRzaDILRkeCmGFQ2wYWaY15XxOPTbV2xcDhhrcCqU0dZ5K
	 5PSsS3DCAv0s1Jpw5wAbdkU3rcNt2rvYmCRdClH2mynro/yTtS5ZrwHBxQwrN8Wab+L0g
	 /GRZmGMfKe3DAO1u2ylkKGNXii9hTy7i3LXZUwoRf4HvPFmEW7W8ucpR52ODQwQuzd0ZG
	 lRAuvEq62hbS5CHo/MgJCZC+ErJVGm8OC4Z9P+PqcKHumuDElfoAjc//dfGZ20HMJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079E6606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so24453232eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224674; x=1796829474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=SekmYhy4mexnBquSLGB6Eh7PaJTa9XEffoezU29gG/S8gxHwBKKcOBXzCBhOMC4bp5
         BO/XakO1gWb/fjpREaytN4dTfN/NuHMR6MRDfphwyiU5rTnpgoXmPo1PJ3NyyuyK5jHc
         rWz0VQbEoiIMuc5lakTcENeVPMUwkr3ywCz75yiC8Z+S5OASI/Ckd/z9+odImnLpDmX6
         gEvjgDVyB/1r4sVfk8zcm1/3/uTxMLR0QreT4/BcINqfIDVZngHdguX2f1doSOGUEwn8
         316ZvTHAVxBbkMfAPHY/SCuj+wu6B9NL+sJ1tMuY6K/UjvTrwrrH1NhtDFUejTHTbBzX
         i9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224674; x=1796829474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=e93SOnlYGoFcXQxFo6DSYkipsLfrgre5os5Esee0UIALJXjchp+IY5eaYlZwyjShTf
         77nukaJ/eCf/25y2ZECtDCJUIFxWu8rIh1WQuAWUQEY+rzMnMjEGgkQMpm30nTQ0WSjj
         0qBY15gMf0mQRr9R+oxRJYfCRMoBZmAILBtvQcS45qddXGgmE1dX6fHHuJLfhDnlLEOo
         maFeHRc/iWwp2xbqHeG27En2TNxPJZHKRtx1pZvYNs3hKpBs3cVcNkVG5xOmDgGxH6m2
         qICFpreEHdqm8KQbr+l05b7QcLoNNFMXla/aDBjdXUf89NiCSJ7xjG/lV9oiAMl4k/Zh
         kNEw==
X-Forwarded-Encrypted: i=1; AL+hErHfJOqH3eRQYVm0bQWLOl/jT+1hS13A19WFozHzqu231+ielG1adf6aAVJSACqkRSipMsVZEXGi4+LdLxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iJRNxkeOotCbaUdcwqFE3bM7V7OvMNy8Jg6p/l9QHcP7M4Hge
	iABN+UhDUpHwsnwAB4jHdFQY5/r/oL6eV5rQ7cAtXJptqKhnyXwYsWqB
X-Gm-Gg: AZFdTZefHMdCQtNWRjFdTwoExiKHk+CE5jHrixp1v/BJeIIdBsJk0kn/bFaYalNXq0y
	e9zZf/9KRN2vlr+FC1L+7vcMpuWNLZ54eif9J6h6COhypVSl/Unu/p9GtB0FIGlt03ZopoQ1ss0
	eO7j++9tlVlxyc1i/xdJmy8LxLQ5fWHvAYMoxhX8wmbmORfXdL7LJthFwpWmcDVw4XtvL47JSWN
	95hmZ1chSOesOhg0aFXrhki57W6H5XkBzyv1qbJ8+A8HfkNQb3Qp5wyF01c+OHAhkoD8OBmLJvN
	L00oDnWQTApfTNQFulIpyg4UvzcaJM9G/HXtPpm/xahYdKB36pztvE9qrCvACETklRa3wmET2cm
	1Cc/LTPzBp8ERPrmK5337LA58USwi88CIfbbfS0NybLs1jKfp6+mVuVELZZ0dUWB0AKgc5ZpV7W
	/Q+Viyi8c2y/Ysha8Sf9J+0G0xm5MpKP+VcYY5+wJJgNFMdpcovdhYotAFiNoXk569y2co9riBu
	/7ATZC5yuOrx84AHCpSAwLbumlrfjtTF63puz9rAfb6NWGKIOUtbaIq0ApW0YdKUHmMw25xPaI5
	7F9n2X93/Zf7rny7BDIwOySn+miRy51OzD1B/iJSbc1m01wdmjVq/AlZ8VrhjG7jBI00w28kvxL
	4oj+JVy6Itmf4NQ==
X-Received: by 2002:a05:7301:4298:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-3873b28275dmr319006eec.9.1796224673976;
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 00:17:18 +0900
Message-Id: <20261202151718.694973-3-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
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

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but the rppx1 block handlers that call it do not check the result
of the write callback. rppx1_params() then returns 0, the remaining
register writes are dropped without notice and the truncated
configuration is queued.

Record the condition in the write descriptor and fail
risp_io_params_buffer_prepare() if it was hit, instead of adding error
handling to every write in the rppx1 block handlers.

Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 5c6018491160..a5f18aeb1f28 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -501,6 +501,7 @@ struct risp_conf_dma_write_desc {
 	u32 *buf;
 	u32 base;
 	unsigned int count;
+	bool overflow;
 };
 
 static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
@@ -508,8 +509,10 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 	struct risp_conf_dma_write_desc *desc = priv;
 
 	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
-	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE) {
+		desc->overflow = true;
 		return -ENOMEM;
+	}
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
@@ -534,6 +537,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	desc.buf = cpu_addr + 2;
 	desc.base = io->core->rppaddr;
 	desc.count = 0;
+	desc.overflow = false;
 
 	/* Fill params body. */
 	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
@@ -541,6 +545,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The block handlers do not check the result of the write callback. */
+	if (desc.overflow)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
-- 
2.34.1

