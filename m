Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633967;
	b=Qp8kBJGBj30/8ay9MRF/Q7WTVh3LNGagSUIRZzvQMWk5br/GDvtxUaNyprYorsvkIA+1
	 dEzBzjwUolqd8/tWrBY0gEc+qUz1hHN0zQfTZYm4nT/rN1nJrzHhYE2Ek730RinksQ4p7
	 S2MnGZdSQiTIqZXJxXeZSTSMgZi7+HHapefi4DFJOl/MwCSGwQp0qagoyghPRw9WmUugz
	 9U7pPBqj4gnzJnCdONNFu0pEWyPgy2ilEKBXpm1os6ZXW8KVxCCijgBuIV699gi7xkCSq
	 KCQ7i5s8K4GsxDdI5SSnCrSpCPdFuE69QiPryVQ36xHXHnnQ8y6uOk+KWF/QF/Aa7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
	b=xItar/i7aoSuspsFEkU1N84/+dTf7fES12pX36gdYfI/LsREyCu7Z8jiRfZnx8sq4b0k
	 L78xIUWnAEGIvU6pWcuUL57VLIqS+Mzu5FMLjQMJGasrgC7ZeipAJ78L2/+5nCBjoa4Bl
	 uSM9ooKNtx3397Z88mmafa75I5NfGr3JvVuB0aBNWJxOGF8VSZOS4eJu9hurrGADtgefP
	 y7ksN8I7zLXSo613fjRgM5iEq9tmkS6hQ9sRUC6fJnQPgweJkmw70iND19Qp6nqoFE0fe
	 IKvWT/A4b3tUCkqR58Qc4TTuReuXbQnmqh/7U4W8kDmAG13IDNRx0GqT82xVjTnQOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9FGosB;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118F8606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118F8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9FGosB
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so108828b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633966; x=1797238766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
        b=Ok9FGosBkHih3jg5x9YUuuABz+2CX7xpAK9pqse0tsPs/TK6fwdg3TceuxU0bDaeDf
         5suj95F5NbU/4rlQQui8UoMISK4LO0jXof4tCaowaqPZW1xn9IYD7bLuyyI8Kc0tWZgi
         RA4/bPZGjyzkKjozoOYFpV7/gH0NZNkLNFGRsPPk/QiEP43c77yBTFjxn4MRJGntRDU1
         SXZjyKk4GGJBlbN74sau5IXV1kBnBkzoRB5IjNKR2YKxsgcm3AJirIsw4ea0ucig8oqN
         lmNNe2Q/jf/gcnnUGpNpvuyiJgyZHUu4liAhIqYlLboWimrp3PNzRz9ZFClYuYe1Rf91
         eqtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633966; x=1797238766;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
        b=oo1NbNWodx7ACtKEkwPqxh5T0or9tyFtgfA/nxw3LKYY6HCuzBaFrO5IARb/yit5Uz
         x0HUAUJn37R0W0ZReiuN+Hi665IMn5RZyO6XsZ0Y3tlA+/NYgRfduxG/Z6bMyBGYm5rC
         uv5ug+rkHHLMi6Y4VW5kjFlCgB4w6UkzR02WN79O7yBsal7rJGd4ErID8mwbiXoLMq5l
         dWzyDeH0F+Rmw/ETuKuU82dKMDTExRuyde9XBAa4h5My+GBhhI03Scx2CQ9EfL2BB6JG
         dsgmMz7Fegy5AXZfSxIDZW5+2UbeL9Uq7r8/0pkMYp92+YoRu23Ucxn+1Z/10AxrlHg6
         KMhg==
X-Forwarded-Encrypted: i=1; AL+hErGt9lixPs7cGi1T1zxi4oIN4zGUtQics+sJnuSKdwEX4Bd7lanrVy+n/cuQgFmyBOl4VJijgIPpe7ox9Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvxyc9MJ+ynuEqxNPxbT9njrsfIYRL1OCtB+V2SWeaJH9o131C
	qHKbzJez+qk2VSBdadrGXXUzCh5DhT+13B18954/VCy0Sawegv8S5Hlp
X-Gm-Gg: AZFdTZe0o4mqgWorGmjW+LsmuTSW40+PoA3LSm+tXiLZAq9yUeurnVWudofN7hppERB
	CSYoE32ivJ2tSkeUsXe+H75IpsLx+H8QmFralfeSj+/6O+rUox3hFHD1M+rVsYzBWjXlM5tidG/
	C/fkWroRcFvJG5alRxN7L3i3gLIlQT5Iq0DqRpesBIdY01za/dxvAHaFvf7nbIN0f8OQFdQp1q9
	04GjcLjwzLv+jQZJxyLllIr8EUZvBDijL4B38wgzu4uLm9HCg7Distf+iD/7pjtsgRxg/Lv+dua
	q0jKINZhk6nE8isW80dTmDoi2AyDB9AP57MmqLkz44XkcdaMEahXJNckWOpTcPdqLtxu4Nx9fGE
	XbjXIgFMCTwQqC74n+px63gmGHNmKDosBAUqL+FifncwQZnExrp9MzhZUAqnzXV8LpKtOPc4kS2
	1U/4+yvCtDvw8B/7gtZmvSxp2A/iioShlsZZ38e1fpZOkrLc2zrBLjju0+UdSqTG7P7dPExeqw6
	BgzTC2CRNnVl3TfJB5l69NyBdNAOeji1a3MN0ikZecX5POlggnlanBQBh6GsgL50+uvuuudjTTF
	hfcr2IUfG3wuVc54id2AY5MeU6eUiuUnAuFZ0PYb5YmsTk24oc6Csjcp39yiraOGqG5syTPx2Q=
	=
X-Received: by 2002:a17:90b:3ec8:b0:3b3:b915:2c03 with SMTP id 98e67ed59e1d1-3b5e0680de6mr9197475a91.31.1796633966299;
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
Received: from loongson_v3_patch1_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm15771752a91.14.2026.12.07.00.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dmaengine: loongson1: reject zero-length transfer in prep_slave_sg
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.18267698097240982512@gmail.com>
In-Reply-To: <<179663395238.19732.4617208337571372786@gmail.com>>
References: <<179663395238.19732.4617208337571372786@gmail.com>>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

ls1x_dma_prep_slave_sg() returns a descriptor with an empty lli_list when
sg_len is 0, and ls1x_dma_issue_pending() later dereferences the first
entry of that empty list with list_first_entry().

Reject the zero-length request so no such descriptor is queued.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
 drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index 10a1920ff6c2..d24331292d49 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
 		sg_len, flags, dmaengine_get_direction_text(dir));
 
+	if (!sg_len)
+		return NULL;
+
 	desc = ls1x_dma_alloc_desc();
 	if (!desc)
 		return NULL;
