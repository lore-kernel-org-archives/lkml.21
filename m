Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097474;
	b=VJQnxGEERAi653qrYPc+YYFc5qCnav78K4WmVO2GL7ot7Xxe070D7xtXnQRMs1iP2glm
	 q4d4+EZzyJOEa/hiqqYo8vuRAq0x33/wMK+8XH943nNJo71msIw6OQU/GJpdd4yi3DJbQ
	 p52twBB6iCnWtZfjSKcj2o822mCxyxtix8nT7HKV1wG6IUVj8/8Wx+Q9Gxt51EVJFHweB
	 p5nmrLtu77CW/Wb5FVEcCv/Rhir4hqOgc9BWgqKWQyMRK7Oy96Qs5ne2JnFrvlFKbSBEp
	 ENXFRVlYxEFTxgUI2N2J4qsJQogKbXuH7CuVfKlQX8mBqmQvcwimRduaIIcMEIzgeTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oxnW3YedzpoUehnMuR5fk1ezu4VSOPP3cH+466+nyjU=;
	b=ev0uhkmZ3YJivH1u/qgH17YehFG0mqdvQ3jMK7GrY5DxVVbcnzFXAlO5zeAp7MQ6j2mG
	 5loigs/HDTn21GXmBJL78lw8ftmhDRQae8kEE7PYmNhLzhaWuTBC1sNW43JVoF/SE+1VA
	 WG7jKFlWqogKcnDTOBs4Q822/Sfdeia995Uh2q0FSSGl+dLZco0iaE4w5ztZalEFa40PL
	 I9yE7QX9E0rXB2HjDqZY8yfZCpIX3H3IvEioipUgdc8nIsVEGouk9QxLr8u2NcnIUyzm8
	 LmWhjupIL5CXHxQLx1fjYPtzCI1xpYRheBpixqoPKqyhnD+CL//wKG5cfZNVhjI2L6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KTz/IH39";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76E3606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76E3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KTz/IH39
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1994623b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097473; x=1798702273; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oxnW3YedzpoUehnMuR5fk1ezu4VSOPP3cH+466+nyjU=;
        b=KTz/IH3956ZORVQCNGbrFWai3uLwx4mZmcUDqrjMB0FKHfa76782DrqNjyIy26a1ge
         OWz+p7yooe50xHh0YULfBFt+0OJdsa/yoSVNE7LN4NNC6DzjNqlHKDNqTXhWKHfOqzUU
         Dh+oUL7ZiC2sWv5UIMHaJ3Z1pX/yo0lUs5MpAHEBPguj01GVtfnlN5hx2BpxAzOKolrc
         LyUjRVRMOxWiJYMbvViw7LrYJla0Bq0Rn6ASyXTRT9Ta5KWSPgRN218BZKqj7oNzouzv
         U7zvV5Ce0MAy3WPiQUWszOezyQNjfZPem4WvmaRx2R3DHffOOotWnk/vPtlzLJBMFn4C
         EmTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097473; x=1798702273;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oxnW3YedzpoUehnMuR5fk1ezu4VSOPP3cH+466+nyjU=;
        b=moq5YBAYsGHxPUoG8ZfqBg4jGRNyDTawc/iiZroMgGfwotGVlXvacoipkBOlwAfDLs
         nuC3ME/c9NuT/MBT/JG+A6U8UdLv79lGpQvcWclb7ZQB32pFJZMYL8XFas+qsqBF8eWD
         eELpCuCQL+XB8eApjE60ihRR4vxrp/DbwWBO1GFSEl6HZLck4KY3+WT8DRSpKeC8bcl4
         Vtw4+sbVrZ7FSiOBy+k1Nq2ROC5vFXKSPBTSQZJZP9j/TB+d3NAygVlLOMdIR/5ejh12
         ZxmdGwAvK7wH7RLrTAVO/hBaFzA6E2G7ypdygDDijDJ66qxYJr+kOsbO4YE2JqRUCB4D
         W3oA==
X-Forwarded-Encrypted: i=1; AL+hErH8zkapJokhbF7t1VEx97d88RGu4HCmTUZNOm1p3WhCAQZFouOMTMCXwi4MpeX2RFb8MMV6wLDSzlAOzy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeoEYYADeT+O0CTeRoASjO0A1n6w0o9T6Xyie7sG4yfULmTuWk
	Bu+OkVnEf164Z/rgKUW6qjupDAOhv6hYF7gtqDrETLFf2PX1rY0hf1GBtVZSo5p6F4UR25/42/a
	l9E3jxtL6ZcMSkXRJpE/c1g==
X-Received: from pfeu14-n1.prod.google.com ([2002:a05:6a00:c0ce:10b0:8ef:412c:37ca])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3d0a:b0:8f2:2b71:6db5 with SMTP id d2e1a72fcca58-8f274e1fae6mr6619314b3a.52.1798097472997;
 Wed, 23 Dec 2026 23:31:12 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:50 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-4-cchihchien@google.com>
Subject: [PATCH v2 3/9] PCI: Add 10-Bit Tag register definitions
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	Christoph Hellwig <hch@lst.de>, "Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Dongdong Liu <liudongdong3@huawei.com>

Add 10-Bit Tag register definitions for use in subsequent patches.
See PCIe r7.0, sec 7.5.3.15, 7.5.3.16, 9.3.3.2, and 9.3.3.3.

Signed-off-by: Dongdong Liu <liudongdong3@huawei.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
[cchihchien: resolved context conflict next to
 PCI_EXP_DEVCAP2_TPH_COMP_MASK and updated spec citation to PCIe r7.0]
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 include/uapi/linux/pci_regs.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index facaa324bd86..3c86213d3f50 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -671,6 +671,8 @@
 #define  PCI_EXP_DEVCAP2_ATOMIC_COMP128	0x00000200 /* 128b AtomicOp completion */
 #define  PCI_EXP_DEVCAP2_LTR		0x00000800 /* Latency tolerance reporting */
 #define  PCI_EXP_DEVCAP2_TPH_COMP_MASK	0x00003000 /* TPH completer support */
+#define  PCI_EXP_DEVCAP2_10BIT_TAG_COMP 0x00010000 /* 10-Bit Tag Completer Supported */
+#define  PCI_EXP_DEVCAP2_10BIT_TAG_REQ  0x00020000 /* 10-Bit Tag Requester Supported */
 #define  PCI_EXP_DEVCAP2_OBFF_MASK	0x000c0000 /* OBFF support mechanism */
 #define  PCI_EXP_DEVCAP2_OBFF_MSG	0x00040000 /* New message signaling */
 #define  PCI_EXP_DEVCAP2_OBFF_WAKE	0x00080000 /* Re-use WAKE# for OBFF */
@@ -685,6 +687,7 @@
 #define  PCI_EXP_DEVCTL2_IDO_REQ_EN	0x0100	/* Allow IDO for requests */
 #define  PCI_EXP_DEVCTL2_IDO_CMP_EN	0x0200	/* Allow IDO for completions */
 #define  PCI_EXP_DEVCTL2_LTR_EN		0x0400	/* Enable LTR mechanism */
+#define  PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN 0x1000 /* 10-Bit Tag Requester Enable */
 #define  PCI_EXP_DEVCTL2_OBFF_MSGA_EN	0x2000	/* Enable OBFF Message type A */
 #define  PCI_EXP_DEVCTL2_OBFF_MSGB_EN	0x4000	/* Enable OBFF Message type B */
 #define  PCI_EXP_DEVCTL2_OBFF_WAKE_EN	0x6000	/* OBFF using WAKE# signaling */
@@ -976,6 +979,7 @@
 /* Single Root I/O Virtualization */
 #define PCI_SRIOV_CAP		0x04	/* SR-IOV Capabilities */
 #define  PCI_SRIOV_CAP_VFM	0x00000001  /* VF Migration Capable */
+#define  PCI_SRIOV_CAP_VF_10BIT_TAG_REQ	0x00000004 /* VF 10-Bit Tag Requester Supported */
 #define  PCI_SRIOV_CAP_INTR(x)	((x) >> 21) /* Interrupt Message Number */
 #define PCI_SRIOV_CTRL		0x08	/* SR-IOV Control */
 #define  PCI_SRIOV_CTRL_VFE	0x0001	/* VF Enable */
@@ -983,6 +987,7 @@
 #define  PCI_SRIOV_CTRL_INTR	0x0004	/* VF Migration Interrupt Enable */
 #define  PCI_SRIOV_CTRL_MSE	0x0008	/* VF Memory Space Enable */
 #define  PCI_SRIOV_CTRL_ARI	0x0010	/* ARI Capable Hierarchy */
+#define  PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN 0x0020 /* VF 10-Bit Tag Requester Enable */
 #define PCI_SRIOV_STATUS	0x0a	/* SR-IOV Status */
 #define  PCI_SRIOV_STATUS_VFM	0x0001	/* VF Migration Status */
 #define PCI_SRIOV_INITIAL_VF	0x0c	/* Initial VFs */
-- 
2.98.0.rc2.307.g244b56dba8-goog

