Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902622;
	b=IA26aqBk76hjX6Sv4wiAjAlkpIYF1LoNdQP5fEdC22r4PLAGQIKgJRRK94Lwz7tD6cs2
	 Zn1Yin+LK/E6p0qZqCGLv49n0d3S1Xg8HX1nlL73b9oyG+oTYsIlxQEYP2SlNOcn9opJl
	 iGczP6ggcK6SebwVjPh5nbWUZuAcvrOJHQC56Ilwn5Yfay+sH82qCS10RYrh1WYeGtxiQ
	 SuBqo6LT+gx2Q16UmKCj9sMPYpLNN0xfO6Q2bwpsw4SwfuPQgLICjL1/V/gXHtY/hm8Jy
	 qk9p7q7vpzhzP5ey45NyyF8epnSUDaQ4Hyup04scL8IicMaW5+oL8jDqvZ1uB6+9DOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
	b=Z+IYHQzL5IRLiuzr84QovnveOHA9HuIgdHvraH9XIHWkOelC6KzCtqBT2nOZiP5XDOgV
	 sMettaUG7CjyHM8i69REHtqjIQ/GZjmCUy8BQv8tAtbPaNxqwlwm9VBzchX4lVI4nWUJv
	 HqVwms7Ft50QHvotZHOYrQx6kv7Q2YGVW79rrg191tnpB0QU9P969MBlwTQPHVqPfPU3X
	 A7KyqhlgVXC8laKNhqEWKoHB5FQfB6bdQ0Hvn1jJ6HHjGE5DtOwY1wUnvmDGHw0PrU+YL
	 DrSTooyKM5A8IHtGTEajRImCfwLceXk81LK5iKJma+QHH4cFAAbNc1cfYaVyM8BzXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yQOz29q;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA666606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA666606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yQOz29q
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86448194350so196359a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902621; x=1798507421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
        b=0yQOz29qa9+ULav4EUC7StLWxlb+4697s8nJDJZVXpualZ+ASV4udDIyVB2Or+LyJT
         t1uD4RykZL2y36DrjB5ThT+puM9tX8v857/3ZgTPfgGZ9TfFLD5qZ6fhq/7H6ioKOAUs
         hMfVjvqRmSGsicsxpKXNCLT5YT8ft7mGfNEJgT1S1JF5r3d4Etbyf212xVIzf+0Y/k/d
         rWrU3DVp+uI3Rs0roROqjeJnd0srhAtm4InYa5WTXqfFv6ZnOI39dSO9Loq/fYSHa5t9
         b8JF+XRL78rlh4/cUfektGkWPAVyopAfHY94YnmPdTkrx7HOydO4cayw2X5mBDVd/5Cz
         j4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902621; x=1798507421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ttWeNkWu/LRs6ElyOwn2P8ayqJUcCjYsAVS/9hbVkeI=;
        b=VCI5D4P1B8O83hRyTBfVZiypBrIGso89M37YuVVfESsFO6/tSvFR0k5TAWG0pFuy3/
         B2AB2QXXbn9/Q2V2329RgDDBwSn3al8yeN3b488nF4s7FLlrbItRM4gA+Ive99Wo17Ft
         b19JFr3MtOkcfCn455FeKJ4F/3A2dxv7TT0MN+dkFdpIeyKha6EY3pwpwzo9cfWY/gUU
         rBb37fn5WozCaLlUfZ11p8jug7YS7BKteSLQHv5x6QYu/wigoyu1OQRFBpyDmIDRnCFh
         LXWKYYnKr1bq1pAJL4Zxv0PUPXHDPGmudMrbmyqOqSLf59NdJG7YZaHmAig2EDP9v3JK
         RyaQ==
X-Forwarded-Encrypted: i=1; AL+hErGrXFPcmY+Hr2Y3+/iv9vzbWhGMWlJCutRbIXCXbqaFHC7ijJiWZxT1a+tTiHEvKhG+N+Zj+pgQbUzbU08=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWAQSwzWmBFafrLosv3ThR42dSL+HctjGbeEQ4LslDVKXPHv7N
	AU/IIxmgj/yzMU+3MLe1yxRtlgu0yyGEJDe9xxV1Vny5HERToYLY5rzT
X-Gm-Gg: AZFdTZcb/nc2c7KDyigsFsSYPC9wAAjs317Mzb+jLD7QW+E/OimOyrULQHo+wX5pO94
	+ogEZ9ymOKPphreGxIe9aNi4WOH2HI4psXegcCR0VqFOiKi3O/7/OInkVqNwp8CUo14kA3YLGK0
	8LrRIkLjUjMAi0c7GAYk5y8t14UCVnZ+R6hhpSRoOrAvBNwIhcpHVpoY8SOJp81ZxX8lGH2Gc99
	C/f1mN0gvrrqUnleqCv/qNc8NXt0mj46hA7/WMnP3It6mBN0oplziIvmglHgmqXnKnmyt7w4Fqs
	JA05V3iYuJS9IYYkYFpGqoRig+PkijGWax4iLsH+fstjrybL/ROCPX3dGMHLjZlBuPc0wiRnJr+
	CwSI/8lxqrinpr32E7B3ET4+BKeGwg2yWTyJ9YFoJxZ5YvPCok339RdXsH6201R7oWkbXjtAM1B
	e6GbkHz8atvYQT/Glmb6XLPI64cn4XnqmHT1agFmjmw+gk8pQhX6DvVyW9bFVmEIvrGZ9DYYJMI
	0I2w7qAf+0VQ30TnKW2h9FI18WYRH0M7GMnCglk4VgpaNsFLpB+7Lx1JhvFlnpUk/1Xaz+hSlzS
	iriVN7r0o4pKGMVlnxg3wqHvHFiL4xJWktB0UBcfL1FJ/BLnzzNnImml+M2WRakojIDd+l96OIC
	Jq0A6QGDwspQ2/5eom26tueSysVlWeG/em/4sg9tJQyeGALBOQbRgUIZVTpehrft6y15wxeObWX
	RmJBUzAaHZM4ku
X-Received: by 2002:a05:6820:1354:b0:6f7:b0e0:63c3 with SMTP id 006d021491bc7-73ac863efa1mr476996eaf.86.1797902620690;
        Mon, 21 Dec 2026 17:23:40 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm7717130a34.14.2026.12.21.17.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:23:40 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	xen-devel@lists.xenproject.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/pcifront: Cancel the AER work after unbinding the event channel
Date: Tue, 22 Dec 2026 01:23:33 +0000
Message-ID: <20261222012334.1125418-2-oss.patchbox@gmail.com>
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

free_pdev() cancels op_work before it unbinds the event channel. A
backend event that arrives in between makes pcifront_handler_aer()
queue the work again, and the work then runs after pdev and the shared
info page have been freed.

Cancel the work after unbind_from_irqhandler(), when nothing can queue
it any more.

Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test.
xen-pcifront runs only in a Xen PV guest with a pciback backend, which
I could not set up here (QEMU's Xen emulation runs HVM guests only).

Compile-tested only: make W=1 drivers/pci/xen-pcifront.o on mainline
f0457033b41d (x86_64), no new warnings.

 drivers/pci/xen-pcifront.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
index b8f2921cc253..4f2e519945e5 100644
--- a/drivers/pci/xen-pcifront.c
+++ b/drivers/pci/xen-pcifront.c
@@ -730,11 +730,11 @@ static void free_pdev(struct pcifront_device *pdev)
 
 	pcifront_free_roots(pdev);
 
-	cancel_work_sync(&pdev->op_work);
-
 	if (pdev->irq >= 0)
 		unbind_from_irqhandler(pdev->irq, pdev);
 
+	cancel_work_sync(&pdev->op_work);
+
 	if (pdev->evtchn != INVALID_EVTCHN)
 		xenbus_free_evtchn(pdev->xdev, pdev->evtchn);
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1

