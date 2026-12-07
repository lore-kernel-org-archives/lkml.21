Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648595;
	b=4oqPf1pB6UFsIhxE26r/LrEzwSk5QaCnvuT/zgDv9fC4uBckod9c90YpBRASr+slnPIr
	 AkBHEAK8RmANDcUrr67WJYgwTRPJr2PIFlL8E7RjBbhOBY/+1753EsDS7rK0YL2FJF1C1
	 jz8vsMcgCz8yS31jAvSr7rGnVRM3JPJFQ0dRS6on/EAXjyj2plaV6H7ZHH1RrRkP/6pWg
	 hK6P9MyV20VLGvrGnHqGEr5RTv5qfOadcSxqD5vbUjP2vhun1MkYrWgcH0nwQ8/9nMcxv
	 9+BFEGhfRAhIiuXWvzUOlr6WBB/qTAuHck0nGI18D7iZnOfROecAmMcdGld6wgoLGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6vz9zUsYaXGtYR6GAuNI/1T4IMAF7wh8UALdnjhYV8E=;
	b=hfsAPbltiNiJwTnExWLbr/zCb21NyRFW5oYaMw9ugHWOXrubjUGIPzeAt55pfk1c8R5E
	 v6BVTQ9vSsFcXs5WtoFzTDxBOY3duep291nztGo2bkv23tGNUlOcMzeQffCpTdrAEaXUz
	 kZJmzDWeUs9iKJf2vnNr2OVPEHOSOGRk2mfaLXXM1Rhu4hdPEcyHXSsUEyuyymnJg8UqR
	 SRKpBrBigH8r2hSbtdATlgvarCA5CtUiCZy+0gDYmHrQmcZjO93eNdkHgP6LbmwWhp82k
	 f2nh+kMnSzegAhOGJvhIuja8t3+mj7ZAi91ar3wwbXDaqXJBpcLLBDoymfHDYsTp50w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbRiEJue;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34FF606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbRiEJue
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55ade1de0b4so34213481cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648594; x=1797253394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6vz9zUsYaXGtYR6GAuNI/1T4IMAF7wh8UALdnjhYV8E=;
        b=PbRiEJues2WCpUQgSeh4rZsdJMGBX2cplDHRlYAxURQPZ4zDOfrSz9Z+AHok7W/25G
         TtRLoZCEBSnmsa5MuO738Nxk0gGBK6SEJenNwlf6vEB/o33dD1Ym7HF3Ux0yRgXKbhfj
         NY9sZro8PG3RCGGCwqsFsSnPQXhp33FGm4YGi03RjLXpfOuJbgelwgmtenrT/Xv1YGSD
         Ntwhc8Wxq+0ZMwZ1f2TaMsMobNpKj/R5kWFjX0rMgYFQ9ZZ2MaeXr1jEvTy6nfJfoTSE
         /Aaamk9xfW2zCGbv+N/ZXfQ4NBKGeenPuEP1F5l3jmFl86xv5xElTZ40U1gOq2s6zDL3
         O5og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648594; x=1797253394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6vz9zUsYaXGtYR6GAuNI/1T4IMAF7wh8UALdnjhYV8E=;
        b=z9+I1pSk7hSKtAeSZdVXRekBLKeJ52ygmd7+1RJQWz7bpDtO9uM6iASegBicVKuHb/
         nfXL6krRM/TXmSgstmbfNvnoEgpx22Qli4htN4PTxEZKnie3ebG+TavwJ0IgHwYuntAk
         bWN6KOt8tV/1Q7d4w5IrJsCWZa4W7W5H5DPVQNR1vd0Vz2EDafIwPnQhOOTKyYHHvIT1
         DNB8YXLxHCL3VKiHhyZPqiUGWyWt6LQibi6qE8SPzdutcjA2SERq05ytZwjsnRSHPG9q
         xMmQOANvbZAMqKJ/cYlBJWOAk9NiPG41TWZsg79e3dICkwZhv5bFOTjucsEAvgg3x1wy
         qx9A==
X-Forwarded-Encrypted: i=1; AL+hErG1TYB/pLj0q/NU7YaAeHNOK3zax1xbqDlaYemSahUbN7ejzewAdObPCczhoyCgr5KUrmifucTr4vLZydY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jxcz4ZAZAJqMQ85/eBwszyQj3vaxzHpMUv8o9EetdrpZzyTva
	gBJlHKvwrrvppWfNzbdIRdXT10k8J/UyyWknZjxTrsXB5h8+fZgVZ1xG
X-Gm-Gg: AZFdTZe8sb0+9ETWHYHRWL5tWMHYIhHL+PJBHzhNG2x2AEskXzHHoDfysu81xwKlnK5
	BHNVMEfGroBxeZIyPzlH87DsFq+HtGsAZZKLGDdkalYIFbGR5geD62zJj3KCY7+jWlADnttspMp
	E3MnCJxvkT+STS2BnZMqyPNv1q3dA3fTgQ8wxsRNs7kn5XExSIR5bOShr2m4ItJRTOREuCArEFY
	IGgA3SrKN+SJKhfBU6NlzIemubL47WHzjfAwMHph9FnQg23Lo/NV4c0N6jEVize9+wwYxCtbbiN
	L0j/D5Z/Ocew1bWybxrM3JlQ/YAaDs57aWMJtw7fXsZvzbovBTSzwLTzJvykKjIYL1CCK9QvD0q
	uEtifiFSlzKTQBMZwwlCvDuk8W2T00F4U4NlueSolf4vvNlWPFX5LFqJkKz1AT0kSXP3bqKdBW9
	UCzKsjsPvnGKcsZYajJbdTtyZ+nAwSblSS/jvGbX/ong2EVWX9k/8DP3H9tgfbAwj5Vpt/u0qUY
	RoTlfaZwplbuk2cAIVEsXRM3WbO76Ozghh5k8bjIcm/aQUgF7Ez9MwdnPzjxuuDmAvStPYcES+N
	TW9gVA/XJgxRLCCe2ZypCJD2
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr142119931cf.35.1796648593841;
        Mon, 07 Dec 2026 05:03:13 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:13 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] Added FS_IOMAP help section
Date: Mon,  7 Dec 2026 18:26:30 +0530
Message-ID: <faa973ce04dbf9c511c5885ae22e2fd8f3647d60.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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

Rudimentary verbiage of the purpose of this variable.

Signed-off-by: Bhaskar Chowdhury <unixbhaskar@gmail.com>
---
 fs/Kconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index 54cab974f849..a6a51462303c 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -17,6 +17,11 @@ config VALIDATE_FS_PARSER

 config FS_IOMAP
 	bool
+        help
+	  iomap is a filesystem library for handling common file operations.
+	  iomap only handles mapping and I/O.
+	  Filesystems must still call out to the VFS to check input parameters
+	  and file state before initiating an I/O operations.

 # Stackable filesystems
 config FS_STACK
--
2.56.1

