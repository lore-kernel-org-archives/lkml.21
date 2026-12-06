Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541064;
	b=jH203O4E1wJvPqcRpqE2jKiEPUpsD1Dr+HuhP0ZDUoIWR0lnJB5w6B29JsAnR3+VMp7r
	 UlKNUKffnU5bJNL7kH65Oixql9gLs3tyhowMlbSAZxF6WYLRJx0zRn9a6bRJ1L3xlEYqs
	 NePsrNDbvivKPdcaOZK3nC4xzQ3OrPM7twJjtvLRrVqVtUbmVFOSD7h70kSIINDspaUBP
	 ifqGAhYGkCEXexQwceR9rysFDS/JFFngW02G3ucJ5vRKcy3bu5b/RuDBrCkfiCpBQDHm1
	 HBiXEXKgR0z5fmSc3Sb2m9QavkqGSVlMG81RQetqAwv//CpI9jWjxoyZF9+dcH8jecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QoTAK0L4uQ0xvNbKkUH9EXskDTWVSvnUpg92OjNCHPk=;
	b=sQL9Ae1s838x3238XBvhEGV6ymZOyGTnK+7pZ/PCXKqyNEJ4FBlJmXpPhSQwny0ABIWw
	 o2ePhaK7uKiueHhRjFl9U/iX63InjxkYBO9WnlhGcRh1uaQB9AbPsDR74yPqLP6MJ6ubl
	 a06jNc9Oom+LiaRCN2/tD2vWMZAs8i6s6bBf674rJdXGtT9XETbMwrqjQNG2TU1k1heLK
	 yfkICPnA4nwpo+ZKzGLv04PaKbc2PTuuoDhopOxhv1ZNyijpdYc/WXuMkZHQYDLh18aUr
	 xD63nzLGKvkSaWehcmKbV4huOFZN6tYSJ6JGeR7F/qtmst1NpVkHpFl+XO+3zAMns2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vC7zYOBp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35A0606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35A0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vC7zYOBp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so22928265e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541062; x=1797145862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QoTAK0L4uQ0xvNbKkUH9EXskDTWVSvnUpg92OjNCHPk=;
        b=vC7zYOBpW6GRtzc7Ikz0suif1FAIlm0rtTkLedPNi6avURcAN7SSdqLupIYZY8Oefy
         VYyMgTIkhUIEP86NMDqlbp5CMqXddScEMzpq4l+rjgc10Be/mGeIrQspnzew450gd1aN
         63UiY/iJxJR3dIMckD1c5GKcw8kBE0kO1VqZetDzvfTkMBerA6yn4h96pOzo+1MmcLWa
         Nmyir//dXt4E85b8DzmFaaHFYR2Tv7o2Q+5z/H8FzOpVuytpD6GNcvdzCWyCwrTUC9zi
         j2Xml2kV+Xz8w74sUqVxCjCcH7JTjizVRAAmoVD1NZ1I8QHdPn5VQZJqe6Y5qEPYndb7
         ciVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541062; x=1797145862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QoTAK0L4uQ0xvNbKkUH9EXskDTWVSvnUpg92OjNCHPk=;
        b=k7D3if3a5vQmdzmVCTRYcKsC3hpKFVQ2qdtB1nofjPw2zdVJgFvytL0YHr/MfOOhVz
         a6hBjadw9vIrf75y/EtnGh4DnW02VXqiGTqdWDTM3GPUZVZ55u24FXd84iXkt/Pd/qyt
         9l4WJv/QEy+H3INmP1/AXEyd37EHalyOzUCTzXCfGlPzVMh6muLoxX7k7AAiB7MgRMQb
         +kCElrmTZg8HtoZcyaeMXx40Q6SmqZBACKn5wYsS5M+leAre74EBXs5mbE3nTdz1HIYp
         rvcxcx6DIpvmegGSZ5SVmsmgDoQUIlWZV3isrElnVw1NLUd1CozXgsyNnET+fEvhC+Ej
         jBLw==
X-Forwarded-Encrypted: i=1; AL+hErHa+saL+qCahP1066ygyCAD7OfFOctPsX4ABVGpISjRHG093UJiIwnprQuFUluKNQPte6jTJbnqHzv+Ie4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aaX5zjlSvkswzJ8ssYGkGBIvC+xoERBzM5oLZyneGshmeG3xr
	n2povJgB8wXVIjrLtHPrMt7c8NjFpbogZ8sZptdDHRuYuStg3m0Zv0oz
X-Gm-Gg: AZFdTZe25DzhpCjMsXDS5bziXeLUk8WzNB9b8DWc6+wRilf2VkM7EaZm0L0pqPtvuUb
	AAnG7w8zN59nGgpkZferTdjtZpsp+VrRoTuj7srs7WJkL8E1QMXJP32Y3rr8tm6CVeZVo86oSZ1
	YosW1hiffaIu0FgRSwqz86fCBM2RfsruOhXYFLHHP0EWsr5sMNy2VYfY1zE1svG+4kbNSHwoSxh
	AnAIGxENl9TKxHdHW8uNkp8b+yj0vKZ/0EKgIpM9QQrSaT7nPGBC74x2thROGprSPG8dFsa3aZz
	iimQYUTN/3WhADl5LJ/AqrZdb1GrZSBMQ7SMh086qA3QtTsVIIJ8udsHmAOZ6WCY2JA1wKEK5M4
	kuadl6Na9Ivycvwlpbc8FApo0w95IRMqAE4xe6u3X4VCDX6cbXePR2RmfzyVrWeyNOh+SmsE+/b
	sWN1D2zttNE/2LZ1/EpA4UgahV2vpOeYyJc1gtZ9l2ykGwmpb76yDzfwZDUQMYW32UkZZVA6ggj
	tpMBgfg9qt/rYasPksSEtyjF5XB27iyVOqhAA4hF47lW5toLL6BrTwTZfw0ArwHjnPseKnX2do5
	33uF8WyTx6N9TUbkYoXmTpNVqE6h2eneEvt/Bl4pbk1NdnP6xWzWjS6KFa7CsZpasYcvMM2bAax
	FyDQ9NpVnHnhaMN8IAqyOWz56jKDn8ZyW4DL9+czBRaqNj9Ci0FKSfP8EUFqozmXX3qIqE6bv8l
	Yemlt8gFl445Vd
X-Received: by 2002:a05:600c:a4e:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bbeb879e53mr132530355e9.14.1796541061979;
        Sat, 05 Dec 2026 23:11:01 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:11:01 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: [RFC PATCH 2/3] NTB: ntb_transport: Retry link setup on a zero peer MW size
Date: Sun,  6 Dec 2026 10:09:58 +0300
Message-Id: <20261206070959.8519-3-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport_link_work() reads the peer's memory window sizes from the
scratchpads and passes them to ntb_set_mw(), which returns -EINVAL for a
zero size. link_work then frees the MWs and stops retrying, as it does
for an allocation failure, so the link never comes up.

The peer writes VERSION last, but a link cleanup on our side clears all
our scratchpads, and when that lands while the peer is writing them,
VERSION can be set while a size is still zero. That is not a failure:
retry the link setup, the peer writes the scratchpads again on its next
try.

Seen with a test-only delay of the cleanup work on two KVM guests joined
by an emulated NTB device (qemu-ntb), with only the previous patch
applied: a trace showed VERSION read as set and the MW0 size as zero,
after which link_work gave up. The next patch avoids the clear before
the first link-up, but a cleanup after it still clears everything.
A peer that reports a zero size for good now keeps link_work retrying
instead of stopping it.

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: 84f766855f61 ("ntb: stop link work when we do not have memory")
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 31c214d14..478f2f6a3 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -1172,6 +1172,14 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 		dev_dbg(&pdev->dev, "Remote MW%d size = %#llx\n", i, val64);
 
+		/*
+		 * A zero size is not a failure: a link cleanup on our side
+		 * cleared the scratchpads while the peer was writing them.
+		 * Retry; the peer writes them again on its next try.
+		 */
+		if (!val64)
+			goto out;
+
 		rc = ntb_set_mw(nt, i, val64);
 		if (rc)
 			goto out1;
-- 
2.34.1

