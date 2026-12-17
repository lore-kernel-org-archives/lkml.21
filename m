Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506963;
	b=Yw531h5R3o97lGibO1OMbGfNjXgjJr2pbLunQ1ft23TRvlYUw+c2OrtrMCZOLB2ZFcOs
	 mZSnBjQzoptZpJ0wod/35lxKS5I2m6bRCEwrOHVyAWbcoMENO1zBKHta3/sRQ/hBgL/TK
	 MsbA1/JP5ZdRnw4JXUjY99UGfTdiU30+XtQ8Czu87t9hvXXscmDgg+xUHIUyyUF5LmM9G
	 cZZ4yl05bg5J7uoRPPdzMtSMEzUPQnE2Q93+F6/fFQri4cHkAsWD3q2GwOw+w5uUi1rlj
	 I3RrPOe/goKzgE6UpZhOeLLQj60toyMIIaOqxNz+QMvJqQVMAcBtv5+qIATDplgHSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
	b=wqYZdDp5wcAAjdeU8geQ0EYpg/2926/xZ5BEZNSJCUy2BPDusLBW/QWPOBeiUiGjW+Qj
	 YIRgYmHpLw7PO2bP5Yc+xJf7roq2/wOCP/DntMHdbCETKDnzXmsK0h4Eu0hWdZJqDc1Rm
	 PjlTtgmsFy0yUy7Kp9EdXG3CfFVYPxDkjXABA0oXCrqeaaPSw+JS7N4s889Kt+D3cSgjj
	 VbwEzoPJendIuApWIuFrLV79EB+OAHf3dx5HEf/Pb/yLYiFH+i3ymgCm8HShPcaVarZPL
	 T7Qq9Z+D0ZGkLzSe1ToLQzqPjrtSF+crnvmYZSZM5zVfkZHzk5y9W1LpoOs3rBs1oCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwF784A4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E645606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E645606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwF784A4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec860521d9so295272f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506961; x=1798111761; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
        b=lwF784A4G6PhTyIbtGP015MLpiopayY0WjK2HcgYB0jgeP6KL6l+UI3BhYwi/uey0R
         2t8dEWlU4I2loapifrZbKe7xV8XmI0iSKeUny3GWoJIG6jvU6YxxA6TMJQGDl+YNGjet
         oBZDb5Ef3g7seG09Xmu2puOQ/zN9ppdfaZfR3/vxBW59hCH2tNAxFS+mBkDIL+yGvra1
         yjLr5JULmdYUcNprWrfj2AGu+d80WbqSMFvqS4mw3ZAIYXpTodrJ8SHv7EOEipi2LtsA
         sYAU/F5w147S69IXYXwLJQr2bedYipSDKLf0GgVyTYEEBA6gdJZVtci1QnUsvGmux5e7
         /dXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506961; x=1798111761;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
        b=fe2LHuOhtHCu2Eq61VufmV3vi3kwAsPoEhEzmf4aGs1edNCD24Php6KgUGm5f1igW2
         6oKrdeQZ76FBdtU60n/4yh8t1wJv7fQsCrmWDNHZ29rPcs3Z2IKPWnql6HtDi4ojGSL1
         g5XzszPQbIfwiumI9UgxYSeHL3WlG/U/WGVV4XnvNudEgsIJquX4wHuEQOK8ngl01+hx
         yM+nrkNm4G2+IOHhV2Vfaf7MfU2SFTJOPnBJCVdjmiCQ0z5IvJ4vd4P1eB9bFWqXejog
         0djsJVASOdEN2txJlcSDW+YuQotAOArkKr5+diupzhuhgTpJAKjrUK4Fh45i2IN92zHb
         x/aw==
X-Forwarded-Encrypted: i=1; AL+hErH5dAMbPW1ut3P71262LcYusuP7Ce0hd1he+HYhPKqCmcioioMIXGSdJ4aK8dBdRpDPceyeryX+JJ9HAt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW4y6FCMwP43FQA5z9RZZ9ooRNO3pkccscQ1XU8nHnjK20l1og
	xBJcftUoU1IoNIhO3Jx/ztMn2xMKloKhOc0cnI2h4eHrdi4aitSiZVJpy6r5/Tafysc=
X-Gm-Gg: AZFdTZfodeR7ewWFwE/yRYnr5dRyhuWbUo+7onK4ild8UY8lng+dvvnB+LOxYHGOF/D
	zQN/MvbBM0Kp5k/yHWPUf8qmnGUeURu+ZLFiWDbcZe3BYrwGvuUs5qSgNu8GYnEQAAvvuWWpN+L
	1vT7UE2J7RuDEjiCsM6DD0j2Y1dLf7bNusu1V5UPaKc/YbVyV8X+FjVITTnJDWn8sifVOalGV4/
	bzN+VJxELw0P7XCSInciTK/kQvr+QsZ9ZLL6q7nMVlUxYWCCQBUUoiWgdUphrmu1KMkAgHV46Pz
	C00d4IxazWu4E+yMnbPKv9NTOYtKCT8SvWFIxejG8kWaqZQqtWAyGJoWYBupbOiJEdLqQJxsDgS
	A2zLT3YljOZ9ZUCVlm5Rvtxx4+8UZq92Q3iYOy8qc0ChrH4lpBMhq/ktjkVXa0mlisHkP6x2VNs
	kaTGDoGHP/FJT6iXkaDWQfy2ZR/ksbhuNhMcZWvzsq0tL3A7iRdeW9SiWMYQ4UY2YxW/gClI/vC
	OF+1hFKVTJGDohE+ZtHPmNlGrfZBIiynt7zs/+k6kd6Z1cOC13OTtFyFYH2EBpYUtrRZ3+Q+XkQ
	hgXsrZ9PFvVW9F5gLbBdr25pnNKUhBMA4mwOzU+w83M0JJDotxE8aw==
X-Received: by 2002:a05:6000:40ce:b0:4cc:2387:f571 with SMTP id ffacd0b85a97d-4ec1f1aa5c9mr3109667f8f.36.1797506960741;
        Thu, 17 Dec 2026 03:29:20 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm11619681f8f.11.2026.12.17.03.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:20 -0800 (PST)
Message-ID: <6b23c790.6be96c63.2c29a2.8ef8@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:20 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: prevent private mappings from becoming writable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

gntdev_mmap() rejects writable private (non-shared) mappings of foreign
grant pages, because a private writable mapping takes the COW path on
pages that have no proper struct-page backing.  However, VM_MAYWRITE is
left set, so userspace can map the grant read-only and then upgrade the
mapping to writable with mprotect(), hitting the same COW path the
check was written to prevent.

Clear VM_MAYWRITE for private mappings, as i915 does for its read-only
objects and as fixed in drm/vc4 (CVE-2026-68445) and drm/panthor
(CVE-2024-53071) and ptp: vmclock (commit
a5edadbae57e2298a56cf7a4e774a027905a331f).

Fixes: ab31523c2fcac ("xen/gntdev: allow usermode to map granted pages")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 1dcc4675580ed..b71f5bae25b63 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -1066,6 +1066,13 @@ static int gntdev_mmap(struct file *flip, struct vm_ar=
ea_struct *vma)
 	if ((vma->vm_flags & VM_WRITE) && !(vma->vm_flags & VM_SHARED))
  		return -EINVAL;
 =20
	/*
	 * Private mappings of foreign grant pages must never become
	 * writable: they would take the COW path on granted pages.
	 */
	if (!(vma->vm_flags & VM_SHARED))
		vm_flags_clear(vma, VM_MAYWRITE);

	pr_debug("map %d+%d at %lx (pgoff %lx)
",
		 index, count, vma->vm_start, vma->vm_pgoff);
