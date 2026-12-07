Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633962;
	b=hrGzL56D22vRTASXOY8tnPahRzWRSASWfY6xMGuzLXRZdjXgqFZS6VYUj3Nikyu2umSg
	 J86eEAOPTi5Ytg3FTuwDgJ6kxJHsVMWmwYK4aS8nHDb6gBw3kGJGAXocwQa0g2WuGmdxR
	 xOvgD5IcLYim7b85G+Tb34OBFBt3qlpw7RfIQ6TM+wf4lVRO2itKDQXL0TbqPief1lLul
	 ZAN6dbU8r6Rej+R8kyyLQCu0EHWG13zff2QKcr+cT8HLOWnPSsANXCFjU/6hAQ7Nq3uPb
	 yfjZ3O7kQXSmcFQHWpkfjuN6A4oBU6dxePwrNmmFeiriYihLVDv0V5mrfMZUpJMLH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
	b=izdaoNIZ4Lju1yYo1xJGNV2BnvajjgI+hSrhJzq1tTZGL9CUZaARdGDrBMXdxdFYoTBl
	 hXVT/T97aFwFrPOlja33HsG9bHyqeieXmHIbcOSdK4zMyEwLEPs1iZfBB4QI4xbqlBo33
	 BcOepetEOeiKed9dlWrrs7hjWZPMlFC4JzKo2frI7hI7zm8cxKip8l2Ad3KJnZkaKTR5h
	 Y6uY48pkT3WDd2FQ6SBJSr6ae4V424xnPpsV5ua+dL965OEXxVdjqHCIwxI+hY2hw8KG5
	 0HFutAFGPi5wQFtpY0UpMq15RKJgcuH/Jjw0DeEtR9qeT4roLcyTcBW5IfUqJXOdR9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFe9S4X;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E310606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFe9S4X
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1674288a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633962; x=1797238762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
        b=jIFe9S4XxwtHT/5egkUoMxFBfVhm9nQOtoKNTwAj3h1HjN+Rt0AogGai+si+HmowVN
         vuxq+SqhXpb8EW+8ljFZnzgbJbxxryS/afoKygugQcslxlecXQRRAL4AsW3VQ1noPGJr
         IIKyEiQhFnf8/cqHoZOVdxi5mfTwZrf39ITuRKzV0d6Z+EYwG/qbCit2ymItubfS0LlM
         FQEeQ6DCEiV65dU6JIzNsAlaTvk4L8y8SBYzMazbAgzQRrI9HKilwzwSX1mylOP0rR3d
         rieGPv3tU3EREp3w5iwHi0ZKWzzMdH7JulOy+GAlKSGhNpFsPjDDdZFfTKN8fBh2xSs9
         /snA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633962; x=1797238762;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cc7TVKlKgI0Pz2Qq9Qb4PgpCjfPmiDHScemiABMHr8Y=;
        b=tXAKrik/iuiFw23dngB9kMMSEZ4yczDwMowZUDdQeHyMlI4DviOKE+JcAi14SjWAO/
         uVSF/qE/rSMRZGTjJN+6FdqOkej4c4+s/D8bISP03sIpvWLJcmOPBcOluztpI4S+DZ0L
         r0uhJKgoV57tPE6xo+h4vmNXDmZ5fJfPytQy5tz7d2m6fA5vhZRiT5YrmtunDU9q3S1R
         o4zmChvpYwQviruAy5Y1H6m8jEHOdTM+lVeszVB5mF0Ukdz4lYgXUmarOH8RozIphQ6i
         Ky/sV2Z36fOnEwnK7J1ZmGNXW+raxT2G0HXQvQ3eDUGrDRiWfIrytDhgRtQUXKB77+7O
         bEjA==
X-Forwarded-Encrypted: i=1; AL+hErHFvlakzsxSlHH30yO25gQ5xi+n6pxsVOuFQT87sFwPrTqWKg2pobr871BPO/TMziPOrsjQrkWo5GfG2GM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiOg7QURnh4nmzZQe0RWPQbjfNEe2a69eP18IFNyk3GIYFKhHj
	1MDOHJe6DvudfTswmuCc/ZmfgCu+mK2mxSep/pB/6hEBoS1yRiDfX3+h
X-Gm-Gg: AZFdTZcMAzZzYT0QkwuI/SA8wPKwsw1+CHgsLHY30QTZ3jcd4Emio7PLV7ce/yeTN5J
	2tAFZpCC2VrfUGWe4Wp0eqRfFnrgSrfLZ2Y32O4TTQ/+rMBm+NRBBADUdrmaElzE+QCdfZ0pfJe
	n+bUcEpVz2MSkGOROlwyW/cHKmTUaXf7M1ZPaIl2j80yaFn6wYgTJzZINBVr+my/eHhywa+aQoH
	dEqMDg/1g7tK3f93JdKvmi2KNaQ0DOyKRAw9zl6GF5tnPkjEW7v0zUaCPTOVsSr567/HshmVbhA
	gsdrjRMaezgwXKLFIAmoT76XW6LAJkYfABiQJTYz/PjbIXpoS3qU2THKM0S3Ic1ExGJ0zITzCa4
	yOg9NMIuOUFiVm73j8ddzaJxUl+JQH7h+Ps24WOOEtWW9WGCTks3ZRhS8idoBQeVKo4zrdovRmH
	G7nSVhzcX9euvtJJPmvJHfImIbJAR4KickztwAHj0M0qyWwf6oTT1yc93hPx3Aq5PFoE/BB3qlE
	aoe/Mx2hJgUZxljOeg/W39h0ZldtNNuUGdR59HjrmXYFnGBvDFQ4dBpg70DxY9gw88MNYnOKRK+
	r3pGM99rXYUXyLqfE4Ak4kov+z3P3EVlIomaq8em8WXIYYNwE7Y=
X-Received: by 2002:a17:90b:4b0d:b0:3b5:7d57:11ca with SMTP id 98e67ed59e1d1-3b5cbcbe490mr9526442a91.37.1796633961694;
        Mon, 07 Dec 2026 00:59:21 -0800 (PST)
Received: from loongson_v3_cover_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e2802c7af8sm758407b3a.16.2026.12.07.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:21 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] dmaengine: loongson1: fix empty lli_list handling
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.4617208337571372786@gmail.com>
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

ls1x_dma_prep_slave_sg() builds a descriptor with an empty lli_list for a
zero-length request, and ls1x_dma_issue_pending() then dereferences the
first entry of that empty list with list_first_entry(). The first patch
rejects the zero-length request and the second makes issue_pending()
tolerate an empty list.

v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Simplify the commit message.

Wang Haoran (2):
  dmaengine: loongson1: reject zero-length transfer in prep_slave_sg
  dmaengine: loongson1: guard issue_pending against empty lli_list

 drivers/dma/loongson/loongson1-apb-dma.c | 8 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)
