Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506973;
	b=J5a+CwasOGqLqRKJTY2YkCkahFszAYJOEKavTZ3Kgvek0/TIcvqQQ0upZ8c45erMJm42
	 nuBAVvWUyURag6WezGw+TN0m/RvG1Gk1cvD6cQBO5meTEfbKb83zWDZIHtU1UqXORribm
	 LkzJG7mvpZxl+IUKHrhN5ExrJWuiJrR0uaCEKmP0cZRm2XdtYhkDqKGWcfu77t3JdcCVo
	 EJLNKKFRvX4crNO4FJi94QVAQ7qiJ+ad/TfEFJ7HeVaaMF4Ke7yffqoC/kzIJUVzxImFC
	 RnOPKFDJokJHkrrlNV5rcQb2UJcKMJ0bV58bPuEHBXn7m4VRbKVwZeSuH+n7Ph97dPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FbEmBxltZGOJf2gby9Xo4vCuiRF7JEIAQjTIWNVZFks=;
	b=4g67PwkHaLK/Nelki1GDBMu3tAEpygnROlm5f/PFnunHJRkuBHV4HaD7tG3o7HvNs280
	 GZ2+BGZC6S3xdJTKjXZ2LBR4ipBNcPhU7/JxTpfjWT2JdvIE2fO0UyLLTTQB+O61f9d9L
	 B/aNiLn9oSaG5/2n51NvhW4rhgX2AFu4b8lhzBuY0Bw++cApWFd/2T0ojcG5/nG/Kr+Ue
	 q4lg20f+P6Gt8OvqcbdJdz5bhZQPhjMLBhFXJ19yOhh5mCkXfc7d822mzlJES3gEIjnyN
	 tadSH8qNZOG0Tr7u2cdCtXzYyTm4+/FJ9ZDFf9eI0uarscvcTCBjOYK3AEE5/QVo2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvZDzEBM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75772606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75772606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvZDzEBM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8327165e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506972; x=1798111772; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbEmBxltZGOJf2gby9Xo4vCuiRF7JEIAQjTIWNVZFks=;
        b=EvZDzEBMFhY/PcXJEOBXdG1/k6ZeaWQmsLrQMBPcjaq0KXRtL8f1IVq37snk6NZX0l
         dYNBOQB3wfhrwPDnmCAuB6wJnukHDtEv+Apaj4chI45CQaRzL++Q1X5yo4FgbT+dbQIv
         D7RlrZENESGbCd+JR0NGS2tM2dJpypfvrQg3T7HZrzLcck4Aa+JwsLfjaXfMMqzOwawS
         IGIpfkPfv+ZNFD+NRBp5YlMpDL2nt58SzH52tjLe05CrKskKwH5vEke87SwYVGVuLbMs
         LCjCBfEX/Tp0F/aJPf/Qg9eXRQGUiHioPFqYSBShPVfHQARQ0u7BFC1Y3l/cCGxn8KHe
         V17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506972; x=1798111772;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FbEmBxltZGOJf2gby9Xo4vCuiRF7JEIAQjTIWNVZFks=;
        b=cemc5KA+d5XhVtaEncN6R65/15Y8LDqe5Lm/S3bFvq0u24MNNHPhyHs17XNMQQ3ShN
         sVLMV6E01dTV6/MKepI3rIHNXR1OiBjN+GibLkSPD9qrD5X6Xbhcj9T83ab4MT0woxcT
         TqVUndAjwuY4xASQ7G+BygybeY1lAIOPPgHmGloFLci0Eh2Vw38oMPTzRHW0bq31B2Ka
         itDVPE6V/7VjcBeZncM+aogGxuLRYc6vvDVPk+scjGZ6IcjqRgjdh7fNfupmI+Z+8Ysx
         VPgbd1Ogiy7hhcRa5rlM+v3R08AEfM/YL8UUBZXOzWtKWqD/YupvQqVFGDHpg7OYr0Kr
         fTHA==
X-Gm-Message-State: AB4q+uEYja0q9tjs/m6TE/PfrXa+9URziKOeh/fGESAOvyGEKldGOZkl
	l+WsuGbPwAJQeAHU6WO9tlk8sK/cB+5vTbh/O8/NbHlce0naoMU9jrDg+Z5obQGThxk=
X-Gm-Gg: AZFdTZfb1PA/qGu4ZZT6ytbtHvB6gEuaMRVDB5MFCg5U7IDGS9hmi2wsbvPN1stYzYt
	rybH1uLpDwz2RK9da/ao2SiVMqlMxgnbVrxXakAJDpq41H8uDeGycbe+gH3fDcyz5rq+0amfPZD
	s/bKSdKZXETbmYQpm0ZbYAbTiINV4+LWQph3G5fNq2EX4PKIBxlqpbz0DUIQuDj/bw26rfZTkvP
	piAjKAzNkqKRZpTuoodpLj/HIuw+hh+lBboILLiWJsJaZvZ7Umlqmcs6/UIIlpSvl3nLRJX+x4c
	GCblK+rGvAlTHnZ7R57XOHTbje5/RzrlXKNiws9IuR3f9pGGUVu5Gjmk0nQJZHiw+cmyjno4MrH
	r6Zeu47pib2kuvvvvGc7oRjIxfsRqT8t9YaqEowwwiiRBKGzCdjiogaiBgKnjg22EYEM3D7H9EQ
	saI6Up8T2MjZ3dPssb2RWvVMb8aAFOFvHxg+qPf8CIucuaIkLF8JJuc/n6sxeOjuD2wAnqbccdR
	7AfeMQuM7DLCOEhJcGrXc6fhxxTFeI7odb7sZkbCy/Q/WdkD/2BW6rzUziNohsPviTCKoBOck9c
	khpdQ10+xQId1xDaWRoYWkd2Frn9XW2ZNtuBBzHvXi2GYbMMkWlTCg==
X-Received: by 2002:a05:600c:430b:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bd9901d5abmr43657305e9.15.1797506971795;
        Thu, 17 Dec 2026 03:29:31 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm13041074f8f.10.2026.12.17.03.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:31 -0800 (PST)
Message-ID: <6b23c79b.a80d427c.33aff9.0125@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:31 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-kernel@vger.kernel.org, trivial@kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] char: uv_mmtimer: prevent read-only mmtimer mapping from
 becoming writable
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

uv_mmtimer_mmap() rejects writable mappings of the system-wide mmtimer
register page, but leaves VM_MAYWRITE set.  Userspace can map the page
read-only and then upgrade the mapping to writable with mprotect(),
after which it can write to the shared RTC registers.

Clear VM_MAYWRITE on the read-only path, as i915 does for its read-only
objects and as fixed in drm/vc4 (CVE-2026-68445) and drm/panthor
(CVE-2024-53071) and ptp: vmclock (commit
a5edadbae57e2298a56cf7a4e774a027905a331f).

Fixes: fbd8ae106850b ("char: add SGI UV mmtimer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
--- a/drivers/char/uv_mmtimer.c b/drivers/char/uv_mmtimer.c
--- a/drivers/char/uv_mmtimer.c
+++ b/drivers/char/uv_mmtimer.c
@@ -154,6 +154,13 @@ static int uv_mmtimer_mmap(struct file *file, struct vm_=
area_struct *vma)
 	if (vma->vm_flags & VM_WRITE)
  		return -EPERM;
 =20
	/*
	 * The mmtimer page is a system-wide read-only register page.
	 * Prevent the mapping from being upgraded to writable with
	 * mprotect().
	 */
	vm_flags_clear(vma, VM_MAYWRITE);

	if (PAGE_SIZE > (1 << 16))
		return -ENOSYS;
