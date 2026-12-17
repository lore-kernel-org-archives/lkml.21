Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506949;
	b=YKRftftgwBAZ7agGMSJitzEm3D5LXpG0DaAhAww+IAvQLjepDETWoKP9UOakjkhpdP2t
	 Ihav8+P5slJe3NC3h0rd4ca5zG0R5hZHsypj0HhaUwaj6BEhZlGvT0aefvqe7pmsrYfqO
	 FwJWQEy6ZsLLsow9cSB1knx+DLiQW/r96/GUXFcP4jODeUv0waJ/sHoMK5ZqhY4ZwtLSW
	 sTb+07XQosLJhR+HYla/oV7LUiRDG3TJrvllZVQ84CLn5Q7bfDl/BAEukc4nz05yCxroW
	 8r+B8e+plvWrdX9JjZnWDiGM8tGa06w32eFE3VaITV84V8ahK0Xk/oDsuEy851xdrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
	b=GqFgnRX/o5Bjg31OSKgPvh5Np36EuaSUCp8TzPVQHCRsAYvWKe4jWA4UGOQUHFtFq1W9
	 ueDQxuiXo6buNVtUFS75e0BV1erIQmAyB0Al6ATWwWMyg9js/306ARzIv58AFVC5TLgZx
	 G+LioiJ+f3737+EY92CiRo6pw82LWFZfWWj71UaAsfQE316xIJbdVJExeAdlWSngIpYrq
	 tQmc6ow/hwMFeXQlhK1/syDvW/MJFWfeAvg4NR5NvCppgKhxDcuwgXwe95QoGhL8FQMKC
	 WZwzaupFoO+AoIhh9zrIxFpTqB/1wM7uZWm8v4FMG+CVbn6WIjwx/2tYWipiTjhVLcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoKOa5R1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82582606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82582606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoKOa5R1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso11052f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506948; x=1798111748; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
        b=SoKOa5R19PZyVt+BgeumdBAaf3ncXMTgZu8R4ak4zl6KzfRdLAPg6BvdQcjE2KTh+W
         d+fodRi1VIF/7l1g3UJZ9ov3F16CqfaA9c4jBGVYWZcy2QqPMEDMP9R0wQOQzZXaH+db
         1AWtZUfesCZnA6Iw7lXxvKynpIIjXDq6tWFiiirLemFYwQGoYNPl5nBjswdam9mGMiDv
         DCxmoH6nFQqYdoKyRFnkPQKUn83J4jyAFt+6BSQ3X3iHax9V/gVFDtGAk/CfDyhhosqA
         TiWIQkM9CwyelevrV/QDpvScSfm7bJEtGdoelDSXfR2tpdIMKXvMh29p1hPVPfDxl/0m
         yNpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506948; x=1798111748;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
        b=Qsa7pnFI9rLLnQ/sg0SJlivaTrExu+SUf3a1gBSyxjqdBC52jXLZHXOR+3kDAjnJ8J
         bTJ1OgFwI55nIHLHvTou+NPzrMBNzYMGgy2t0fXmz299cwMnMR8uhEhoIDSLwgieUthg
         tmiCsr9Vp2J9WYI1VGX3kwlqMZavi8nohW8By3kfBnc9sC1tuJf31R2Y4O+xauCJ6+sf
         2GxQQ3gvz0W9BcCTp9tquo//NYW/pQnblBi03iRa9g7RdODT5fxm2iKxvv3iF/C79QQE
         qD84O+vFv7o6GPOi6hN426UMtJzEDtlfNp56uAqskEC3W++TQEHXnzAQbEMUk1Uk6xje
         Ln8A==
X-Forwarded-Encrypted: i=1; AL+hErEX00MEnC7WidfeytTomoM/wXK72c9qNISuvB/XRGmpTW2YDYDdcEwd6GUBLJPQdQ5WLmCzm450QNnV6Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcJ9rHvYJV4UHF4k0UVxJC4h9PN35OYtbRxS0MfVjJXZ68XvaU
	LSm7/YmAVKzZPRqQsKLCu5k+lvMbcWrYZqKyH8uH5Tse59e5Cw6lqVPykNrAttgqcWE=
X-Gm-Gg: AZFdTZdnMpW8Nx+rw2B8Pq1iuCTkL8B2WAocJglHtLIse2Z7FsEmRr7tSHDQDcsDp+1
	gL6/BygBtQddpQ6xG129uhz+scwsQoIAeHFDK6ZACErMkb+UAMQOqwHIzAqJB/mctxrpiK8y4dZ
	ks/f48WsHw54dxFYaT8IJyyL3Sdydu2r4fehV9ZsIjqbJMMLtovw1V8qT2Zf4xpkQKHdD9wOxCT
	SxR5KLFSB3bHRL+FpAPzWqjShCw6We86z85GmWvTE2mZfnY2JIONGh2fPkU4u13YbpfRlSzq109
	kMq1oPS2x1oyfZLh/Uc1+WqUvyEIuqsI4S7iSvD1bMesp1yrrGeN1glTuXQ6uD2+SvydcMRFLM7
	LkYRKqsrSOJqJTCeF6gpJ8tx7V5Em/8Ob7ATlJIm2TQzfOlUAkTn18r6CKqRwWAXJWikMWhyrAu
	pbfZjf55pr6TxKsftXVHMtIuHVEEAntdt5AEF5dqv+jszGBBa8v34kyACOwkN+JZjuupVmVFD0R
	6OHxbTVaiAocyr4QyWKV9TG4DYqFNP64hAiHBmA7ye1KwWuIHgwRhJ0wxpD/c0uTd9ENP0n9+g3
	DWfTm8Uq1S/ExqqTcMro+oHK1ToPCMtrGvCTXqWLTQb4KAeoMoZHu4e8OZaGSdTMbK0voYh0xYM
	=
X-Received: by 2002:a05:6000:22c6:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4ec1d5ac680mr2603764f8f.34.1797506947719;
        Thu, 17 Dec 2026 03:29:07 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm7605076f8f.3.2026.12.17.03.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:07 -0800 (PST)
Message-ID: <6b23c783.5a7bf041.188c97.0766@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:07 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, dwmw2@infradead.org
Subject:
 [PATCH net] ptp: vmclock: prevent read-only mappings from becoming writable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

vmclock_miscdev_mmap() rejects writable mappings of the shared vmclock
ABI page with -EROFS, but leaves VM_MAYWRITE set.  Userspace can map the
page read-only and then upgrade it to writable with mprotect(), after
which the guest can corrupt the host-written timekeeping data (sequence
counter, UTC time, TSC offset) that the vmclock ABI defines as read-only.

Clear VM_MAYWRITE on the read-only path so the mapping cannot be
upgraded, as i915 does for its read-only objects and as fixed in drm/vc4
(CVE-2026-68445) and drm/panthor (CVE-2024-53071).

Reported-by: Abdifatah Suruur <suruurism@gmail.com>

Fixes: 2050327242269 ("ptp: Add support for the AMZNC10C vmclock device")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
--- a/drivers/ptp/ptp_vmclock.c
+++ b/drivers/ptp/ptp_vmclock.c
@@ -372,6 +372,12 @@
 	if ((vma->vm_flags & (VM_READ|VM_WRITE)) != VM_READ)
  		return -EROFS;
  
	/*
	 * Restrict the read-only mapping so it cannot be upgraded to
	 * writable later with mprotect().
	 */
	vm_flags_clear(vma, VM_MAYWRITE);

	if (vma->vm_end - vma->vm_start != PAGE_SIZE || vma->vm_pgoff)
		return -EINVAL;
