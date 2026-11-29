Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912912;
	b=HlWuEffcE7KIKxaEJQfGsh5ZrboL0IQdvaj8lziHqlALyjA5k2Touc+9JO60mkn7daFo
	 P4vHRwbtBxaCSyZpo9pI83Ic5JHyW6t+ZmfBlB7jc96gbLFcJalLIPOvJu+nxI3EjDEFE
	 NQZK9Vbj2BDCro+NhT1jv/tSdOxqMkB2coCOBU/yjnPAkQR8fKrR9WpMw+IigmKg1cp7Z
	 7UsKwvD0ZNMn8Ufp8c/85R4Q3Sn+bUL3h5wEgOqC4nbbIVE9oqimaW2TLf4M10zznT75c
	 /HBVzACZik/nXQoxz1Hr1ZXdvqNQ2YjzqGhnWMEhXokJCN4xbg4OG3FjGbOSMISDo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W8/UvNd7/RE73KNRF6whgCpi/OMMAJXxV4zsNztHnLE=;
	b=xvUepZ9BHVM9UQ8pYLvvvtWCpNEGcakg/D/WeFqy3uBRRH/GoOB3fD3zzWho5Vy7fdw4
	 dVMrKz2qqWUY2Wqw1cXbT9kvfsPMipQey0sZXotyqpDqAJH0v7DuDEDlYwLBQZQbCQzNp
	 JEZk/UhkTAsa6vxWJYbRLMQpZej8ZlNKOp+QE1bS0fsmVV535CA3KQBS1ps4YHk3RtMT5
	 rBchWbtgMZIifzEQMZdUWcEsDFR5jmfxzZDfBbriGUPl56tMusNxr8g0ghJ7CSn4qDBB1
	 AaU2Yd3X8i4LyoFfIhcMdQJfW+BmJ/N7xbcdmBWgBgT7CPMAhHMOOqsZcyWfIG5Yarw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yK5f/JWk";
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2572606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2572606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK5f/JWk
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-85c1135c286so6972644a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795912910; x=1796517710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W8/UvNd7/RE73KNRF6whgCpi/OMMAJXxV4zsNztHnLE=;
        b=yK5f/JWkJniogLzqW/76Iigs40VrYqWMP7+7rKoEtSIqzfBfG0MSh4AUytpxnkOcpJ
         JaMm2oxOUdLJ7o9tfuYwD9HmHhwQZJhfyL8UvV3MZwWvtNXQ4qThv5lrpZie7UD+QZVo
         MK1MlVjJ7+m+jKzgEtCEvshL4qLuuhe9ZQWhZ8Bfij7eibItLaMqAe/ydwgdmUz3gMC/
         pYUVb0GeMtcdpeuyXInL4wyya+vUfwaApcZQUJMieyDpBMzsYiDwDLES+bg/94YV1nki
         QQHr1cWNVqL50qSONp1oEj4mIDaG1/rKl8oyb0ubTaSPOhCiz0Ld8FgZ0AKpDIyNBfwp
         fjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912910; x=1796517710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8/UvNd7/RE73KNRF6whgCpi/OMMAJXxV4zsNztHnLE=;
        b=zYV1ydXlxMUjIAXzfugbosWOsnWE+3UnjVDPEvPfcum07SJouS6nWFJ6jwUa++PBj5
         +9Sfxtm2WuS46DrJ5jJaJKDcmWHE8ycEa9nPQ3tODQKjumZhWG+Qike6XurnNF9oEJfW
         l07KxzanQF+f8QzLfJ/5oeZ5Vk2Ib62/GkrEpFSqBo2axwY8gam6g24qVcPu7qrR1zO4
         heRghPZlkut0yMHgTzzV1sLD0gbdYPlvyBjVVnF0+/lINwcNptPJU/OSAl6w4m5Kw3jC
         yddqHGMOLbGD7Quurv3V4npac95is4E5YD75Mi3CmJ3nlIe+z5FoO2E1uoXHeA1ImxDj
         5+Ew==
X-Forwarded-Encrypted: i=1; AL+hErHYt475I5ASMbxRzpvqsKl/Ao370nXKYk/1C9acR8fqOyETnx5KYwxG2mdeac5bAHFmsrpWaG3FI9gMDF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z971excBIXGmQc0oh+O42kO++G/CkDv+ofZ7drA3RR7aCjpKgGM
	m9Usui/p/2Igrn88Idyx4cl7SwQd/9fa9rabHJTyBbJnNDviIvyjT7tA
X-Gm-Gg: AZFdTZdAItDxEd32+tP1ukJWMKvLADjpkLrtxgNRZj6uuJsYxZ7Hr0spy9ROYVas7KR
	SzdGB12tGlIetf+GNL9unPOcdfjBdKZlABg02yaJbm+KEORlxH6KAuX0f4ZnWT7qfAw5BbyAgl0
	BHQR2ysmMGisnVYbhEUbkTN68KpaNpqdge5/BB3xZOqNiD5RJefilHwChMRlaKCyHmM4SVpokYY
	dQWx5P4iy3L+0bBj1cWMN3ecoSMSjrH0KnooMIlK3Q+MZtBLgiTdyHraByYr55c4TTc4fFiq8k/
	kfDlcdx6Yfku1ol328V7N8FtGwpOe2HkIJuKiNutcsPuJmjkALBO2gNxI49OaMPRUgw1vS/8+dd
	cBTbPMHOeh1UCSkjV7PHW2g4obtwMgF6AkSYpuwIveVv+/D0aJuATT9Yfah7fCtw5d8r6Ux8gmv
	b9Z0seyhAcrFgUkdGokaw1hgghgAe3HEWheeeEhmVlFdMOMTyKAWCPRBn8JiTchuGQl68gapAed
	+HVsMQHL3C4P+R/XqH7Uq+YDo3aHTY1YfraLDJuwZ3JHL2rLTeKWUkPNKtyQRbZOoZTWPOZQWi+
	xR64c8R21nyWihjp9n3iRkds6EHLOns4uITYiBsJkez7hgNccCNQKdETlJPrYgh7R59RSiQL2Md
	u8JcJXBLH/6nuQxrQeIWXInETJqP1gM1kz9OcwEOJCTQqRKz54ze+ADit6StbMwOQTCU=
X-Received: by 2002:a05:6830:84d4:20b0:863:a0e2:399b with SMTP id 46e09a7af769-863a0e23cd7mr3204467a34.8.1795912910488;
        Sat, 28 Nov 2026 16:41:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639825528bsm3939682a34.1.2026.11.28.16.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:41:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/privcmd: unregister xenstore notifier on init failure
Date: Sun, 29 Nov 2026 00:41:43 +0000
Message-ID: <20261129004146.923611-2-oss.patchbox@gmail.com>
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

In an unprivileged domU, privcmd_init() calls restrict_driver(), which
registers xenstore_notifier when Xenstore is not ready yet. If one of
the device registrations after it fails, privcmd_init() returns without
unregistering the notifier. With XEN_PRIVCMD=m, the module is then
freed while its notifier block is still on the xenstore chain: the next
register_xenstore_notifier() walks into freed module memory, and
init_restrict() would be called from it once Xenstore becomes ready.

Unregister the notifier on the error path, as privcmd_exit() does since
commit cd7e1fef5a1c ("xen/privcmd: unregister xenstore notifier on
module exit").

Fixes: 453b8fb68f36 ("xen/privcmd: restrict usage in unprivileged domU")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested on 8dac6df92a2e in a KASAN guest running as an HVM domU under
QEMU's KVM-based Xen emulation, with XEN_PRIVCMD=m. To keep Xenstore not
ready when the module loads (as when the guest waits for xenstored or a
Xenstore stub domain to start), the guest booted with
"xen_no_vector_callback initcall_blacklist=platform_driver_init", and a
test-only module parameter made the second misc_register() fail. Loading
the module with that failure and then loading it again gives, without
this patch:

  notifier callback init_restrict [xen_privcmd] already registered
  WARNING: kernel/notifier.c:24 at notifier_chain_register+0xd9/0x300, CPU#1: insmod/73

The module came back at the same address, so the chain walk found the
stale entry instead of reading freed memory. With this patch applied,
there is no warning.

 drivers/xen/privcmd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/privcmd.c b/drivers/xen/privcmd.c
index 221b31611343..5983cf65b471 100644
--- a/drivers/xen/privcmd.c
+++ b/drivers/xen/privcmd.c
@@ -1750,7 +1750,7 @@ static int __init privcmd_init(void)
 	err = misc_register(&privcmd_dev);
 	if (err != 0) {
 		pr_err("Could not register Xen privcmd device\n");
-		return err;
+		goto err_privcmd;
 	}
 
 	err = misc_register(&xen_privcmdbuf_dev);
@@ -1771,6 +1771,9 @@ static int __init privcmd_init(void)
 	misc_deregister(&xen_privcmdbuf_dev);
 err_privcmdbuf:
 	misc_deregister(&privcmd_dev);
+err_privcmd:
+	if (!xen_initial_domain())
+		unregister_xenstore_notifier(&xenstore_notifier);
 	return err;
 }
 

base-commit: 8dac6df92a2e66e2098bbc69061964cfe7e8375b
-- 
2.56.1

