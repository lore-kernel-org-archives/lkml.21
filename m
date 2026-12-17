Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523507;
	b=2mp6GAo07M5eAeFlr6tzOiZVWH1N1JtZmyGaVRr/9Vw2MdpYBkAAkkgTb628AahOB3Pz
	 wD7ogukwBZYZ7P2LRbc2CYWg9B31WbpuZ5DM02NyjSWxlBG7Sh+nNT/Bae1KrKqlLFPxa
	 sXyHebR5lZQoGhl/k7tQn1rxXeRG16vq+PsiYNi5mLNc7qt8ZfpOYFCIv9DCachSHbkYG
	 Jr47d7k88HYFWjWV2l3uRkZOI0+Mk5cLrSoeIPa1DixcbZW9vr8DMtGK0fSzasGigP53H
	 awU3kGDp7J1H9nmewWRoXhUJm7XTeBHFAwYpBecoVYjRZDzY6B1ta5HcARaiDFuro/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
	b=TSKOyOHcrsQmFR76I+QxodrQXVb60kr/2iSQ6tPVlno+u9tFfLRdD3nkLZhdetuAR1zB
	 MaulZ+tfoqbiJFXn4bHxM/xrqhEfMIbMSswEoqs7tduDcDJNw+PGOLu1xOeKBbqcO52M1
	 bqTJSxcVSD1wctov7jyS+GMTqZWc8DPrz2ICvgmvgFWUx/z5OsvoxGlFaae4KCEp3ypCL
	 aXAIVKFZVkItvCeAW2rutH1Hd6kgZ+KxroLOpej6/B7Wj/EAeRKOR6PNuTLYnvi0VhDA/
	 b00Xa2AmNLoaNJ/ePzf3DLP8gocXS626tLIpROsLvVtfxJUKHg/d2Zym/XPrCmPiRGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGt3quKY;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CF606B7CB
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546CF606B7CB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGt3quKY
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c558d76a3fcso15730866b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523506; x=1798128306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
        b=VGt3quKYzJtTcWmX5NQhbIqFjg24DUp1ws4pK5bRnSY0bd94yaCoKng3whVlll0Zmo
         by26rPgXHhPU9E+KGftBJA6W1puOq1iJPvkHe+JLIhaBoufBUfGubToCN8d1N9nCwGE1
         ngwe8WhkkPdJO1k8rNXJN6TUqwH4QbHo6DVwxUVDeC3FW9xEj026eOzhvBQcMCcD/kz+
         xN8YCl86TX/E+43igKh8JjejgNGy29dc4G4OUq3BHYA+NakeHsiQ6a3JdcZKp3gYDvGf
         ld/BjT7SL/ut4GdapimiGCvrf5xkGJdU0uXkX/+sVeQcGVltXWTKRTNA9xTX+l8bdhWI
         KR4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523506; x=1798128306;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
        b=ZWeV252z2MaisTLsVm6RL1hVIUaE+lPXIeQzFQlHCpJz9w1wiauqYQyGnkjZh7Vv+P
         mDEeDqr+hTfrjokA+/X7dpHBHqUWZCHw2Tv5Hgx4VhlifIXivvFUtHi+OJGxB1JlJ9Tf
         xMaHPAEvs25XPF0kvwkp1mGUiBah+UHYEmludKvJwVKnLJArwyTawEsz2+AQr2hfTPTV
         W599EbYwPuaU54aci/jli8aX5zAy3NGb5jeID/qJkQ61f60f1W4CAyISAISOdkQ3RTDW
         vbBRJIQ8/p56ql/Yma+eHpVi1JQpN8VH6B8W38oWfWuTvCk/sxC05ggUDs6N+Ggl80OK
         4ESg==
X-Forwarded-Encrypted: i=1; AL+hErFhioIANDRSXm/gkcbrG9j1xMnqjfNvcAS/Z2SvONA+i3m6Nqw1KdtAsoJvW8LqFybLviotMkezcAtUadk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBp2YFJKgMhB3p0TKIyugGsW1pKvWRik2YGUht29xCJX28fAiR
	y/Hl7s1vGfvK2ijm9e88q+ha+dstvWiiOxmifaVknNHjB+Pce+yo03iK
X-Gm-Gg: AZFdTZf6btsK3reScITfpg2BfpNRa2j0U3B0p99vBjnwlBf6sFFvDZl9bW5auSGMdRx
	+6wrXOKgx6X78J4Rqz4wlyI+TqA76e1YdDVDqhhkLTDFdRKLUWiEv1PWEOBFUzRgHaRrNBBQWcv
	O/FFiBbW3JwnAuO6cDGncdTmE6fW+Omu14tHQAE35YS02uAQ5zsvgCeuo0v6IHG+CZ9prsV7KBe
	0FfqoWaxBssmmNZK5DNbbAubvXdPwHHothoScTI3aiY5Ap06NiTXrVnEkb5KtwIzPILQyPwmz69
	TN2sUP4ZoIaNO40vjUGraw0LWlveIiFjSnVnF71BKdgElSMp+Ff1DbVwr0eDZIstI/pw0f5Ys9F
	DT0WgA3+1k5RycsmUCpmyITHX2ZGQhYfZhrGUvI3wFUpmreAYVIn0XF8E2Xkwpx+Jmj9wRFIXZr
	6uEnxduC20w2jLmDTfDR5S7kE4Rc31Db1muRYgAF2Pd5/qS2K7/9hjjDR2+Bav96jd52VrndDbk
	OLPqxSX5GlC9MP+JNl5waLE1N7uC573kYLH7rOI4hzbV4eUYGZ1of0a4iRlKXmu+TYeh/yeG5jg
	sjSi300g1HGyc8KDEgRpwrHrTnFMQc/5WSwu/mvJFoOydpuULeseAjCvmB5IQi/QEyqc76CwHzC
	S8UuHA2yXzVMgDS9eOGkLNBTp
X-Received: by 2002:a17:906:1dca:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c56a35b7579mr166068566b.2.1797523505274;
        Thu, 17 Dec 2026 08:05:05 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net-next v2 0/2] nfc: nfcmrvl: fix error handling in nfcmrvl_usb_nci_send()
Date: Thu, 17 Dec 2026 19:04:58 +0300
Message-ID: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nfcmrvl_usb_nci_send() does not clean up correctly when it fails.
Patch 1 frees the skb on its three error paths. Patch 2 drops
tx_in_flight when usb_submit_urb() fails, so the device can still
autosuspend.

Both issues were found by Sashiko while reviewing an earlier nfcmrvl
patch. Compile tested only, with W=1 and sparse.

This series is independent of the following two nfcmrvl patches.
I checked that they apply cleanly both together and separately.
Those patches target net, while this series targets net-next.

https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com/

Changes in v2:
- Retargeted to net-next, as suggested by Simon.
- 1/2: Reworked error handling to use goto unwind labels, as
  suggested by Simon.
- 2/2: Rebased on the updated patch 1/2. No functional changes,
  kept Simon's Reviewed-by.

v1: https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
  nfc: nfcmrvl: drop tx_in_flight when URB submission fails

 drivers/nfc/nfcmrvl/usb.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

-- 
2.56.0

