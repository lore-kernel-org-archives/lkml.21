Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218896;
	b=wSZz2gJTRlGh+6jR80v5o/j3b6Yf7Bb6fHrEVarxYRPAAZEBc41Wfo4iig8jWEwf83J+
	 Phg5jz6zmz/4SHnnZHI5EgZF6H9ejG3+RFzglTAlGjnDJoiUtqnlIpYgFmwJFASuyn0At
	 ULng7A7ESb0SUQ2Z+AD7kApF5xm/ARWERyiVLWQaoA3F0DCXU+Inw4S81AYC/RktLzVJY
	 tDRuddM3vSgO0OSXoIZlKpgsrxdBQM2ayX5Xbu2SJcv4u/hu7lAnOqANHvak41DlFAoqX
	 VevjFkk048yGNJOc9blUp86bvG0PtEhn2ZABoPirUYHwQ79658OCnZQuLi9VK2X6gAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
	b=BN7dZonJCibTXVRJ3M4azem57xSv8orxLGjBLHW4PtoycQX3djVFxv8lNnZ4vm2zYHso
	 hqkYLAjQlETQhKSgt3ZeSpL3GNup02ie+cQd3UOoZAB3D8wU3AJW6AdJ5khPwd5E0ynMR
	 l97JNbE4u7xLIUO64uyszvoDM5GX79zpRtWqYxNiQ7ZUB/wltENxeElafWV038XUDiy5s
	 oK2xUaWSjgllH+BCjbBLXt0n6ijOAmwCU8whxdMS4z2609OCgR06gWvAUFo64K5AQIkpP
	 ADiF8dJLukJpz8I+c8ARfNhfIs5Le8kiZXlwSPPXHUWJtZ5GHKjHOkYG5I4jRAg3/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOwjaHzg;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C21606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOwjaHzg
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213e130a16so76940406d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796218894; x=1796823694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
        b=fOwjaHzgKGunkVPFWRZCG8aVUYmt8Y8p6AGjRLqMGEjmkfakvvZQK81d7QSM1Zs2Lt
         W+Xxd4AMrjEQd6FDgxB213sX4OkNUnztf9XMdhWEr9qPEyk3gYhTx6yJOxhoY2V9xpYT
         zQGwT7OonBNqjbhiWw5ys9wFtfeST82MRvRWICjrjmF3nnbcuLilvBha39Hct2JPrWh6
         /ybVrkuH3bjSClMdmCi6VqHUfuWIAJ93647PfXo7TGfZuMfU7OdkiA+EyCewy+5v+ifM
         ZW5T2wEe3IaMviP9Js/jTNImXClOjQ+lg1kkTtwlUjcvB3vi+cC4BEOY847C99O1sQiV
         kifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218894; x=1796823694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
        b=MaEyFHflMeKHokGoBRBIkS8uOSxaYwrCsSrMRPsnB/8HuS3EzZ+jleM8c22slorwEi
         BGvSy1CGuA1KAk93hCu8RHHZhg5U34UYGe2cVsZgDO8HWcac796F8ePHBljGfFBhD13Z
         CEVd0QwhkI8mJ+sAX5aRZ+XTjTN4OVLWKlH/bByZ8M5bgEvPzu74JLumSVSLSHcrJQIC
         4A5pZGEOErlj23UsHI6AjMKnsDsePpcOTe5/UWwiBzBM0pptCKdwZUhfgj9OsD1G3TJX
         UWzZ0URBG8uKUpp6RSA0HHCBe1jJtYDL2ICFCYJdzQAUQc6wnZ+nxT2wYS/g3wEdD/HN
         5viQ==
X-Forwarded-Encrypted: i=1; AL+hErFhZB1tanCtasI7nw7QZ//HUumgttoN2FduCwaTl/2ifdLeYBFSsFjyxCKYshbqs7zykxiTgNymIAiij30=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m3NoksYmcy7H4uMbTSgUuP4uKZdupvqdz0cmFvUs8z+m3C8m6
	Eoi0zYdRksLgI9ZQ5VjYjt6igGAfYw7lrwN/8DjHWuCU4lg0qrm76CIa
X-Gm-Gg: AZFdTZfLe+IdNFZAGf5fatpRINeJGCpa4QWEdGBSE0Ov2WImRNLug4I6VR8XGn1xs8a
	nGcoUrtTCMAVvFTnN6JilwRQU2hJUvhTf8Iz9IInhKlF1ihbIthyQDgCAuSibet0nfIPNRViLG9
	WeqzYA0+SnydJtCsSys4jdsmkyRY6s82HBOqyaTIPTqVEotMq7vdzHjOuHyj3oshpiUIGQNBEhl
	F6jp7TD+o2ILB1B+q03T9G9XRf9mEewQu/PFcO3BEmI6mZmfBs46oB7d+hJIJEYUPDrTM3tjGoC
	ONxB0O850GTfsx3aGS5a4puDid4XF2seULMk+2Ahmyw3n53iBuOshPJiypx3jI9/Ki/Y6upy8Cz
	IRLjur1z04pZYmhusQmnV07dWGPgDj8UNZpbx+KXzilZRpyulRtV/es4kxhKxHlrLbnAweSKdeq
	bSXx45F9sZk6Qf8mBt4MGEA4EhKRkIpXnalYojig6nfgZ9xVCPh1nXZ0cr6azZm1dU32X+7FHAE
	FkfgolgkI2FHSBC3cUAkH5b8dw4qYK30EiCfYftmBHCun/RPGdMO0zQ8bMvbG7koDlp1C7j2MAk
	42XjLOQTb0dCIRMKF9FwTOwjhBhNSjVyMsW4moQpr9bZq++wuJiw
X-Received: by 2002:a05:6214:4014:b0:91e:9cb2:d528 with SMTP id 6a1803df08f44-92134b88e30mr754508926d6.47.1796218894093;
        Wed, 02 Dec 2026 05:41:34 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0827sm350824776d6.8.2026.12.02.05.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:41:33 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:40:28 +0000
Message-ID: <20261202134028.3369-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
References: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

 sound/hda/controllers/cix-ipbloq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..2deaba95591f 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -163,7 +163,7 @@ static int cix_ipbloq_hda_init(struct cix_ipbloq_hda *hda,
 	sname = of_get_property(pdev->dev.of_node, "model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_dbg(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname, sizeof(card->shortname));
 
-- 
2.55.0

