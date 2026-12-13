Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134960;
	b=0DVgBDo1ZePOMxk4gcanPQC7k0zJRZNTnu9rnwxzrjm7i8a6Muu9fRVvCIBG7DkCbZS+
	 FdQyecOoQYraITGdK+wGMNwYP1+eQkhAzHDhMvggxm1vTBbibq34nnuP+kEVhWPokWMO7
	 uhda4t8RWknAeCvoMm7cGC8vdIZjjJpg4cJitEHx2fBQj4DVWPDWW3IQKlwc1+wJs7hMr
	 hl56wvTtB1YwC9mPFCQUpSTAqG7wTfsaRQzQKCfth+t4NE6kvkla0p2f8hXrnYtC9XoFd
	 aqUWpm7p60fWyluAaVGXKFye/2rATV5TWVXyzg3KMocWikTaJkEhXVEJ/SFlecgYtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SJHLtEK3tZTOgdRhpLCq1YlBnipduATKMV97uMDoIbs=;
	b=k1Ck0ftQn7A2/7FBC0/3cAltbnZZkrp3t0dgxNXndIMMnHDUiKPlCZMUSA/xpmgO1SQU
	 G7tVkcAjSrX15NHkkyptUYoC7O9+1G5KUTW51AEpv5UM0zAZUse4URM43DOiNZ8KHk3VN
	 VMrySgyJGyn43/QMF4De/7oZeO+pOCqWtKbQG7LlmMdT5C78smDc/nDJX6eYGwzOW3RG4
	 8x/fYSb7iFTZQoq751oSy9tjGAWtbzOn60HzjN0a3kC2Ecg3m9dO/qdCq2Yn7IG+ea1KB
	 NBfmFqdu4y8heKTBQv3TM3aMwKCg3p1bWSq75ZdS1vBBBbmAHiO6xyL07UjR5/oakWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4AfRizq;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D10606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D10606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4AfRizq
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-716d052dc23so956489eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797134959; x=1797739759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJHLtEK3tZTOgdRhpLCq1YlBnipduATKMV97uMDoIbs=;
        b=F4AfRizqOl1qiaX3iF2otFtHov/Zk+9yWpHIC7VEz4SukZCH0i6xdtxuELsUs/ItDC
         ESsMA1OOWOoMBItCtFsNlvBXLNFWHjDpeuGknOJvekQqQuzkEY/Ui/66z0vYbg8agBhe
         u335e+EQFHnXRr6HKrf0u7M+ECbd9QrERBb94i5SW85xJggJnitovD5WcXkNUHUJC/ay
         QT7B4M4seXZhOih4jRx0LpB+0ioxmk2iqvbq7/dD2neUC5eg2JFodM2XyDbqkiDkAfRo
         1GlcPsh3dWj2Z6MZBgL231T+wqh3Hx322tNGn63bkTBM9YIIwcAviZYJFhtTFAs6Tvk9
         KIMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134959; x=1797739759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJHLtEK3tZTOgdRhpLCq1YlBnipduATKMV97uMDoIbs=;
        b=GN/St6VsRdF36Kw4RitAVo0XmlpQ5JbZkD6cwqlOZx666S5h8dpXprGqjXkL8nkUyW
         9+E53GiK9TyRKZawllvGiidEXdqoJN/mmy598g3vMPYF0dpwutTOOya27+BzBLR3VMj/
         wOOypYOq5SrDTNo0GnLzC9ihRdZy9dwgyQZ8r0LbtUA0HXz3yBc8Jf7lHN2PJzffHgaA
         fcZFBZrtkvOF44DY2SGMDDHkuWQHWWVDkqxICugNbnO+4+7p0IbY4e5z1zaFoqZkVNxc
         olIkFqIsKEHrezPncT24p+YsT8+FiQWXboeA+MG3hgIPvgSmVdiZaOVaAE1Pv4TVXQv+
         GOqw==
X-Forwarded-Encrypted: i=1; AL+hErG4+Zgd7caTvesePuRrm/OQgfo1Q9UeI2W5xTf+xHyooayK2JbO0uh6mVZTWSXmmn9kd13RAGS0uAK14e4=@vger.kernel.org
X-Gm-Message-State: APuU4Z93D3eMbUV13wg+a9HDTdfIrFVkKLumzD0o5rMQgDRulnJP6fs/
	Lw7GWgjDwoLSz1Vr6mw3clwAHzgQG3g6FJSHQzeEBOPofchHlFZo9rFG
X-Gm-Gg: AZFdTZfiWhP5GzZhDL4eKWkT3AvRdD51O7x0X4/DaZKbpZLAHwVGh3syrcpc34x1VEd
	kh+YD4oqaziJBX0Jb01RLPBqK0EGuUYzxt+IllH+LJM/KOPHp4L/G+9DtZWLMW2EgmyKWzCJ2Mn
	9l47TNWzowvcB+k82q1F5SpYRuDurx+I5zQBd+aZb2yuqc0a+iEfrcHI/p8fEKC5ozBjslF30qK
	otm7Oi5fXIBtnTRg5UjH/OQanAq5aIGlkOcZLYvAUJErEGJbYqGi9V1gJXcWNCEfHxVUkYSTP4Q
	KdJ7i1KerFNakEJmLA9kaD0LO1hOAM7rI4b7F7QQBqmmj6EOhhmtf32KXTPKTvALIYiA1qkCGyH
	TheYCZYMgxmavR4Cl9N8rn/76WmNESS8vg4a+ENaR6xMX0HSTfRXFUeLOxtVe+YyTg/mW5NwxIq
	yFlCWib0O2ElFIxAaN+UnaemQDomUD2U7WrnaGsSAStGKb7OOacHRn77xxop0IdOZcvrQhdoBEw
	Tn1HvQpYYKfElPdsjlBUDvW/vSbwnK4OafhXfcqqk+mVYrJ202kAeLTBh0rFUoSN5mjoriRGeXd
	piu31tcjsZiBb2wn/3CXMWX7Nga0n8s7i2OtVP0Ll/GZ68jdNdWULNcYIr5u89sJG0PpMqPANnr
	KFkbrtY09qqLDXp6+9G8kuZkaBOWzQRG4/IccR2uu0LFkhiZ9cw5X2vlnwVQ8/AjC1U0=
X-Received: by 2002:a05:6820:2915:b0:71a:e932:8688 with SMTP id 006d021491bc7-71c5fc03ea2mr3095329eaf.41.1797134959440;
        Sat, 12 Dec 2026 20:09:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca6a5sm2010895fac.8.2026.12.12.20.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 20:09:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Wei Liu <wei.liu@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Dexuan Cui <decui@microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] Drivers: hv: util: Deregister the misc device if cn_add_callback() fails
Date: Sun, 13 Dec 2026 04:09:13 +0000
Message-ID: <20261213040916.1352999-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

hvutil_transport_init() registers the misc device embedded in hvt and
then adds the connector callback. If cn_add_callback() fails, hvt is
freed while the misc device is still registered. The freed device stays
on the misc list, and the next misc_open() that walks the list, such as
hv_kvp_daemon opening /dev/vmbus/hv_kvp, reads freed memory.

Deregister the misc device on that error path.

Fixes: 14b50f80c32d ("Drivers: hv: util: introduce hv_utils_transport abstraction")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested in QEMU/KVM (x86_64 defconfig + kvm_guest.config + KASAN,
HYPERV_UTILS=y) on hyperv-fixes 35c5d5ba4410. QEMU has no Hyper-V util
devices, so a test-only initcall registers the KVP connector id first and
then calls hvutil_transport_init() with the arguments hv_kvp_init() uses,
which makes cn_add_callback() fail with -EINVAL. Opening /dev/vmbus/hv_kvp
afterwards gives, without this patch:

  BUG: KASAN: slab-use-after-free in misc_open+0x266/0x2c0
  Read of size 4 at addr ffff888003c24520 by task busybox/73
  ...
  Freed by task 1:
   kfree+0x127/0x3b0
   hvutil_transport_init+0x53d/0x680

With this patch, /dev/vmbus/hv_kvp is removed on the failure, other misc
devices open normally, and there is no KASAN report.

 drivers/hv/hv_utils_transport.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/hv/hv_utils_transport.c b/drivers/hv/hv_utils_transport.c
index c3be5c570263..6804f5e302da 100644
--- a/drivers/hv/hv_utils_transport.c
+++ b/drivers/hv/hv_utils_transport.c
@@ -310,10 +310,12 @@ struct hvutil_transport *hvutil_transport_init(const char *name,
 	/* Use cn_id.idx/cn_id.val to determine if we need to setup netlink */
 	if (hvt->cn_id.idx > 0 && hvt->cn_id.val > 0 &&
 	    cn_add_callback(&hvt->cn_id, name, hvt_cn_callback))
-		goto err_free_hvt;
+		goto err_misc_deregister;
 
 	return hvt;
 
+err_misc_deregister:
+	misc_deregister(&hvt->mdev);
 err_free_hvt:
 	spin_lock(&hvt_list_lock);
 	list_del(&hvt->list);

base-commit: 35c5d5ba4410fcd61abc05df2103451822a79800
-- 
2.56.1

