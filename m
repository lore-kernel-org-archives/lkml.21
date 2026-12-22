Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901933;
	b=IDJvcUqVmh0YR1Clm+nVjcX90PiNYpbEYHoqCdmbZ0UPxQkn1fLQHddN44920jtC1a1a
	 6zp2sxOaioXvaK/J7FebPHaF5cYtoEjykCOI+3yMBOoxHcfOk/rb0rpuU7+Iogd9GJkk4
	 LgncYrOsFU95+WDAxOeeHDlaTbaYJhdPf3zsg1ZTa9/hKVQYzSwLnPX2eShCN+QBY69iu
	 o0Pvi9hOdmLEuLSmpOp5fm75RpoBQ7AQWHsUHf1/i9h45xp3jh7EBpKU1sXMh0cqjhaka
	 ID1zExyCxYRuItLL2f0XxKQRr4gUH+pqY6hCcv3T0uwZx1hjo0h1lwCMMPI8dQZj+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
	b=x1mMFKSzC1BipL/S0t7olMcfiernIAB4AGSq7OBItPA8YXmIilZAn68VYA2JrksoLETA
	 wdgLoWortH2/fXrJnkG18IyRaI7xfn3QO58dSnKJzJTtYKDelPrfxj6mndvl/phcaA4YL
	 IyeaN+asMW7s93rCYimJaTe8B01HgGgSHb8dBSKhOtr9EAySRxBfQqt++r318KM4jYDc3
	 Pee4EYoqf1zQOO/ySCHwOulPt4/hHxDPKIc63o1TGFvLv2U8dBt8q3h0J64SjwMfE/fp4
	 KszSuKdw42pCG2RTfwPGHC9oExLyt8FkLlBeA/RAvNiOCoY4mB4ECuEQq+rxJEQMlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBCV07Jl;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C512F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C512F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBCV07Jl
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48ed0b68895so172530fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901932; x=1798506732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=XBCV07Jl7/LuO/nOUxt1uAGTaY0UdmjYKlPtnT/LPpkMdW9huNSCmc73p4arTaeF7w
         x6aX1QPtKVMDU1o9VxnYggaxSCTm/gJfwFLKvARlIdzhIeEjUVvYiuDFJyvKzB0qhPTm
         dF49E6dFSU8+Oy5qmdaVwuPGY7xHb28DSTXtvvGasSdBINyCJByAQw76WVcqhDjEh0x5
         rU3dwHH1/9QOeCn1xFBvcE9yVA68YTLFOdmirpqFS6iuNEI+BwAIjst78OkydpJZXBFR
         pEHfx74EYgClnnl4X5g+WvdwEcIzrv7ee1mYE26pZQHlRQWy3TFaIscGV0rThBkZJ0HK
         4h3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901932; x=1798506732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=BNCA39gncKl2CRITR2xvaXCJHqBJA+szwAPsq2zEAcPcKDVQ5+qpJHcAmQXyx5rFDT
         cWVbz1xeLxF0iBxkTHo3hYDtbHjJTOsCRsriOImWww87fcWwZTfGuJ6MZ1ieGIlyYBrR
         +RiEhqlkb7cEBIOp5kzpbJOK36J9rTnpOpl0HTkbZvc7IUDMqS3UtOAo+gWeU+JN0EK9
         bWN9aCfiN9+PqSLZl8eSJLEbO4Tzdg0lREePQlfEcLi1nMkyuhcrUPEm4pUJEKtPXgTi
         QotQizqVDNqfLTnFdkJVYhzHHKajFA0KKdxHLQlhPEnfBz5/aSF1iEPzyrwCm/6RPzDP
         lpyA==
X-Forwarded-Encrypted: i=1; AL+hErH2g0ZjvlzSTZkXcKWq4qjnxxt1jkYxmCVAGQcqji8iDbiyC9/W40UfsJ2+nRYVAfxdkV2VtICIHPMpjog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh7TthWgYYENYfM96/mZ/YjeS7sntTgdQJY9hFzhpeB8MUxcw7
	hDdPMi0sczWFyvq+LuhaJhWwD1CSJq7SWd665FCoEaOh5GGnGo3i8MFn
X-Gm-Gg: AZFdTZf/ajS6fBlrS6XFSdEqTj46jGEdkeyhpKIAP5aBObYNrbkupp201B8BLrz0Vw7
	ukVGkWkOzB3YPechxi6RebMlE1DONuD8eqTbEREJ/sIHlrZg9Eb2hwjIYj9BKoaIsQB6o2djTcy
	txZJht1o/DYQwtBoeI7i6TVj4lsTx9laYBq9uUMjQZpYo8FBbs+rquaVJ8xalZq4GuiZWM991gZ
	rcfMmP2dqzuIimN4UCtL+pkE9hgZ7SaAuDnAN7Kh6nEmPnWqlDEnGNj2c0wiK6v0zHHzE340JhB
	SMFe8k9GtECI34PfJGhqJ3KkURT4nyndYFM90InRlTysmTTEQE/E3DMou06jVxQGL3FlGK0OeeQ
	Lpde/mkrEPUutTaGCpT2pGzFL6/dbZNAIKJeQQrm/fVAONyGbEsosceZF8AoQw6hqwy8Hn39Gut
	4LBnPoR5+AZuOekO27yVSVkeRdBBLM/VgFmGwkFlPgdinf6k58t5wwkLPYB8XSTlMIdYGJixX7V
	J8DokFxFVEsvXAHwZSspyFEnufV9wNldKHhfTntDSHG6xdLrISFpmPpwmXL8BNiKv2/wh+jzWb2
	r/td27GxeoAkGTIVDgJOQ/ql2+ObutLpUuGLX070v40NdTZ7LnO1+MezdfATIsmEbZjMkY6C0B3
	cnEMEUrRcC/wWjdCjnD6i+UD/YvxqNghItErFy8VpuWswFr6xYm7PVz0XXb6+wBa4WWDmhvf6cU
	5cr51EEl8dGSJP
X-Received: by 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr420837b6e.55.1797901931696;
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2539684b6e.16.2026.12.21.17.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hvc/xen: End foreign access to the ring page on disconnect
Date: Tue, 22 Dec 2026 01:10:34 +0000
Message-ID: <20261222011206.1115572-2-oss.patchbox@gmail.com>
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

xencons_disconnect_backend() puts the ring grant reference back on the
free list with gnttab_free_grant_references() but never revokes it. The
backend keeps access to the page after xencons_free() frees it, and a
sysfs unbind frees the page while the backend still has it mapped.

Use gnttab_end_foreign_access(), which revokes the grant and, if the
backend still maps the page, keeps a page reference until it unmaps.

Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested on mainline f0457033b41d (x86_64, KASAN), HVM guest under
QEMU's KVM Xen emulation with a second xen-console. A test-only QEMU
change maps the old ring grant again 2 s after the frontend closes and,
if that works, writes a marker into the page. The guest unbinds
console-1 via sysfs, then allocates memory. Without the patch, 3/3 runs
crash once the freed page is reused (R13 is "XENCONS-", the marker):
    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN PTI
    KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
    RIP: 0010:free_percpu+0x42a/0x870
    R13: 2d534e4f434e4558 R14: ffff88802fe39000 R15: ffff8880311da5c0
With the patch, 3/3 runs: the grant can no longer be mapped, no
reports. make W=1 drivers/tty/hvc/hvc_xen.o: no new warnings.

 drivers/tty/hvc/hvc_xen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/hvc/hvc_xen.c b/drivers/tty/hvc/hvc_xen.c
index c407592442cd..06494274a083 100644
--- a/drivers/tty/hvc/hvc_xen.c
+++ b/drivers/tty/hvc/hvc_xen.c
@@ -410,7 +410,7 @@ static void xencons_disconnect_backend(struct xencons_info *info)
 		xenbus_free_evtchn(info->xbdev, info->evtchn);
 	info->evtchn = 0;
 	if (info->gntref > 0)
-		gnttab_free_grant_references(info->gntref);
+		gnttab_end_foreign_access(info->gntref, NULL);
 	info->gntref = 0;
 }
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1

