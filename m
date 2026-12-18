Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618270;
	b=uw7lVdksaANJUPGwzV2PhDtlmhYRTsal4oFtt9N7i+3LwtlGd+JGaBlIUwUZv6a9yyuc
	 DDmWc7NdnVg51sVemZrUD8Ld93Xg7lc0AmHO1yuBidvBrIp/xJfFfgFXB7S0xAFk+ykjM
	 DtXmhXkCrGt+ZTvxn21d5EfbHmm59AQoQt4r9NijOWXyPAtQmRq4kVgTmaJHEqtdhRYm2
	 ZLJi9lh3iwXROQq0kHY8IqOOMdXnPp4O4JiHXagMxjwnmNRgn9kliDDbqBruMcAIEklKN
	 A9tZEGF05TYTx1/r0GUUljL9Ccjv6v/goQ6sWU7jsw5yfOcHgEPVtPzuCnW2Vzjl7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
	b=0uMIQvuIJ18dtVaZotwMOLeNNYULMaHDpW8kTcKarRpOFow0RsZ9qSuxXm2iykHJT36G
	 7l4+3f98gdIhfWlDZ052xe0mDFi7BPXxZqOeLqauySPPs63Zb417KYL9Gf++i4MLh2sO1
	 xGx9cO1VQW+AmtiQy8C2xriIv7U5f+jYfVIHLWB14xnWVX0nPJoGrIAZdcq9g51csfHqA
	 c2qnWg0+twbfLY9ZkIvTmZX4ZBiC6bSTJHBD42yU3uNn0KcjjImCPHhyP/pQd1EHPyd+x
	 HznZoViMJQCcmhEJJjRKD7oQ03W/yh/cESxHOEG2pdav6jpeJtMdSwmiLOSJ4R55xUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=Ff0KZ+R8;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12827606A696
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12827606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=Ff0KZ+R8
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso1714326f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618268; x=1798223068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
        b=Ff0KZ+R8eHjEP1SASU0FSUsp3GsswtNDi5YNlh6TUn/pCT7ZzSnXt31dRGJBLJRjWg
         aTmgdf4Afi0hSk4DoWiQumzTo/xJPSDfvFWtepNjQx4ueUDocLRcJfyvvXU3nid/biiS
         T6Vi2HkeDOwaJpnwJ/M5i0yNCJFyU+0Bs5Shk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618268; x=1798223068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
        b=bFOUDpnnmQP/HD67cjDKksy28flcMMoPdNTLRTFmtlAQJYoYDSpe+GDjY6+e7+J5nN
         CaXM2M9Al+D6i/grB3Iu1WO381ecTv7keUjooKpbuUC3JscXYQSUVeRW9y6vz6gPPgB+
         wH3wkOIX5zTwmZ/UDbUAI4xLDXhbhN3KH/r7bJFajFvksZinTfbFnW4jkzYh+S5ZK6XS
         3/I5vL/7yRET2x6cFRFTBtGikuTdPhQy4A6eAGDbF43hfpOA3bBqAStVc8cTa6niRBD1
         akYHot9PnNraU+tGZzGHlG3WW6AoubAbnFm4oIQToZ3V/t5oCiEH33ztTLz6rxn1usXk
         N+Pw==
X-Forwarded-Encrypted: i=1; AL+hErFJPDa5eQmIORYOYrEAQ974goxbr9C+IgciMe6Oqtg6woM7ZHQ8IoINCCKNwtaNVrZHk7LoImZif2T1Gsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Ot/iq/nvXlVnsxuQSLQbsxIreSCkv5kdHGYNStmSUSqxZb9C
	wEl0eFHgXrJ5Gm24QmHVE/exc/KVYWK0GsrooR54ZqYlpsPW9nFYH+iDDV+ViOo1eAE=
X-Gm-Gg: AZFdTZfx3+nwHtx+VSGzT/BsNj0lm9uGLCH63ZgZJvv7dsh6FD9320a6a7cVOe8bGY3
	zkrnWmTg1moQlj9U2jkJPKU6JmCwHs2bkaijRaV/lpWo5aFsB+MYBiFpx0U1VIMZy98pj6Bm6wg
	vly+mXpNFnlDpVdE6U57XDKKqlWFbVo0y7jNNG0K2nzKx3njtjMdvpgQy64QNfmyl3bb6JEbJ6Y
	G0GYtBdX/T+omuHt5YsdJKNPnrvzPrlbVoTUBcv+1FHcPkcsvjwSPb37cGg3YEL658GDJi03FZI
	yfNK4VlsFEug1S4E6+tl8Wxm3dTvHywaNhthHjduo9UF7LRJXqaVcqrRHSOfeA9ooEwMsNwxJ2f
	PoNugfWr0EwAlyfmQ9cPnPL9MpL9qq1fZ5i1iPMv6IwUM3ySOTwaEjPe/unWxns5YxyDm5BgfjZ
	EArxROt2R/Zu4MlIQwbg6ITFWqeOp+i4N1H7BfSKvuZkaMMl2NTdLBSZ9i7kUNd2IFfFNOx5nNl
	W2DtyDWW2bT1tUQLPeNKkIiaRVzCYnL5F3SIvO4qDvc7ZtJxAIa8v4OCAaO/waViYGrqlOF6vVJ
	46XN1wMJp0je02mRDM9xqmEi5d/j0W/bswjWrmfEyYOW936zOfGJo8ntZ5j2notmNiZxr5QZe2+
	ZdqOjg0BZFLg+2z4aCnWEjN5MpbxXybRl//VVKMB1J6R4IoMHRr91osWyhkIfE+aDdbsWh8anQk
	1nwkpu18WbVrfr0YBt01Y4mBd4xbayRCWVpw+hY6u7G18=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr123800525e9.9.1797618268528;
        Fri, 18 Dec 2026 10:24:28 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:28 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 3/5] usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
Date: Fri, 18 Dec 2026 20:24:19 +0200
Message-ID: <20261218182422.49650-4-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

dwc2_gadget_complete_isoc_request_ddma() walks the ring from
compl_desc while descriptors read DMA done, and leaves them that way.
A descriptor is written again only when a request is queued into it, so
after a lap of the ring the loop can reach a descriptor still marked
done from the previous lap. Today that happens when the queue has run
empty, and the loop stops with "ISOC EP queue empty". Once a request
can be queued while the chain is stopped, as the next patch does for a
BNA restart, the loop would give that request back with the status of
an old packet.

Mark an OUT descriptor host busy before its request is given back.
Isochronous IN is left as it is.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 4440dc4542f6..970e98e0865d 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2253,6 +2253,16 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 				DEV_DMA_ISOC_FRNUM_SHIFT;
 		}
 
+		/*
+		 * Left as DMA done, an OUT descriptor would be taken for a
+		 * completion once more when the loop reaches it on the next
+		 * lap of the ring before it is filled again.
+		 */
+		if (!hs_ep->dir_in)
+			WRITE_ONCE(hs_ep->desc_list[hs_ep->compl_desc].status,
+				   DEV_DMA_BUFF_STS_HBUSY <<
+				   DEV_DMA_BUFF_STS_SHIFT);
+
 		dwc2_hsotg_complete_request(hsotg, hs_ep, hs_req, 0);
 
 		hs_ep->compl_desc++;
-- 
2.56.1.windows.1

