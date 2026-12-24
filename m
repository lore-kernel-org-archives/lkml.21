Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125409;
	b=Veb1dx4vThpfRCI58V+Tmf6ngAWp3neZkrUdt0vRdXF/0hN0HRGlWfFdrlbi9EqCmJ+E
	 IBoSPcHg/9HZeQNNwMAta3St5QKjP+V29uoZvnJkJUM74cXPeYYqU2jui0lKY/gGXBaSV
	 8+GVjULwRc26vM6RtXmEUkSowWV5SpPqwM6DvsxY9V3MO44j56xA2chOHGLWQa4qBHclN
	 fDOI3/mrZHG/B2k0UU5KEZm64zxJUUYbhsCRxN7wRdmXFfhk2Ns476wTWhR2BkJDr3CwW
	 Jr6j+zf8saLUHRNHz7+PhqxJdlboQolX4qwU28wEUtGi9Kywc6AJXFMn4WGaSZDPACw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HuF4sey9OQ0Fwys9lUW0xyu8LnomjZAW51aytR5NmXY=;
	b=i7iyzuQiOQT3TIhEvcqXG2UTfVT/9aPaETR2jwXIplUwGTZP6dB/kHVidunHWYjq05jI
	 hHNuk0nFBbVIIvkR6ZgJInWDhCy6jSVOpwufGvywj0qyPwg4KhLZ6teV3AAJh856F6mC5
	 stOMGglLJ9ScoKce1NidwWQHdkHIvO9O2YVgtXzPPKLwd8qcGPeYruEkCXLfv7PTQxqey
	 pCauAVgyPAJkawTuDfQ2RFILmaT/X7b887xHsDV67UCyiJB8ric7eGd23PUNIdqfB6+ao
	 lKwmstGRXA++iXXn4boM0s3MPAxdpxRUdsg0HB4GbvQPRa5cnr3qyGXexKx0d95rySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnyS578L;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E54606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnyS578L
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1331514a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125408; x=1798730208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuF4sey9OQ0Fwys9lUW0xyu8LnomjZAW51aytR5NmXY=;
        b=SnyS578LRxPmy0JOoWpYQINrNHT8Q6EqRxZkxx6Ts7vHwJQrcXdBPfVmi16U2pdmSg
         jry6VY0wrIXu2zYSzH3V4x/8tdC7lWjo9a6YSz5X55kP1PIQMHNSEZ8ysL0dgeDS/2MI
         ueEK9AOTyPG878lRAwcqNWY9vezgCEJoavQ0WukPsn55tTuNPWy4dqh1u49d6wFKgxRf
         KBfv7oXS3zCkrDRaDmXKH/DamEYbyjjSRy3nZCBKxzsmYB9cWF+j6NJWBuWYJNf/FIGf
         AvRJn0z/QUp64gr3Z8QrVCXU0bP18tthHjzUSmAvSXnlVVfmpxJ16AA2qjJpV50puuq8
         jf8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125408; x=1798730208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuF4sey9OQ0Fwys9lUW0xyu8LnomjZAW51aytR5NmXY=;
        b=jrlMtAthnQGkKPPGHMluJWn+shLeWdppDaFD5dz/QIsz52v8X7UgJIq7m0IA7XEbTK
         WRdyqUmbWX7miQX7iLY1QjJYeDjP6+WAVNeokqy5bxKo7Hc1j4GOGPL8S2uQm5dY3yOP
         c8Jl/smwlc0hKCFna/xtcb+oY9hhGX+ut1qf0oP5xYmMGefMrSaNSv3VkzJmAMiwAlz4
         xHLuxeaDrxdhgyYLcx+/KiPoyRxOo/QfDC5X0ia3QinF5wamvd/PyUwhi2+kaMy+0a0j
         poEUCu0XRQIVp6Oz5fW4hYRA9PBTF5LbXmJDNQL00icz5Y+FIXdpGmOtPZVSeK71ZYLU
         nasg==
X-Forwarded-Encrypted: i=1; AL+hErEGeynq79oWaUNuvshW9qdYtEZWq9oLBr4bhwLgCxrw6VePIIudr10+lW3rZtAVt+AU71YphwAVMCZZGRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoCHhBNrcma+jZFW+5gUiBr690dCweuJfbqETKnb8nxB5pYWek
	R3OSFQ9F95i4UUn85t1ZOSzWw31W5zuevrXoPYOj2EXAjuM1G0LHsosI
X-Gm-Gg: AZFdTZdQDp6Cc4D/6TOqAP+yR7FDzgny9mHLrNaLdGzzxoVxCooxtsZ5dq34v0ytmbb
	N9IrXRHcJS4haMydDRIec5S4uSXS57mfoc758GcVtS2PRktHUPJbC4BooikVRnlZyZFGohni8vY
	gLMDD0SYMs7+T0FXB2GMrBNgYu6TzAMu78+MJil4dt9MiQJaGMJ+bSDpWJqOt4FpV0Mv0Re1YjY
	aP27M116rt+zH0WqnAlWEDIdXdmbKQsbYyEdB5K/s43rwDSTJ2Igjayp47OuUMnHtSAoS97ryRQ
	k79HgpvyMmX0LA48/c5TRALsx5u5L0X1V0a6qoARb/GJ7chRumcP9sD+9mKWJiui000Vhy2fKAF
	XGyis8YvkXsGHp5X2mgxdpdhKTyFHRz1J4qswHtJaHqcolRl6rpWkTmSLCBtcLlLCsclVCjgsec
	Gwmg/O3ijA7H3IN03N8eZbFLLC7YKwfyo3jglanfWNOxmUIZSK0IquTE6wvzlTNWwb+ZZ4OIEpx
	QS77/GdlnDW04dLfwQ7Lm+D4D6L3EVPjt9oSXTuj8T0nMFiZS7TP9jRUKk5epUGeC7i2jEDmDXI
	5ySwhcmx6I1xfWlq64LGVNEqSKFr9fe7fkIyaSG6KZix5K/n8sL7C94DK1fjlDkgFu8SbVthe1G
	ZygSicUSt6TAn3F1NkXdQR3AnT0+AaoxxWKnJMqByFrNfHUpu
X-Received: by 2002:a17:90a:c88c:b0:3bb:8c11:c7d0 with SMTP id 98e67ed59e1d1-3bbbaed31ccmr7588133a91.3.1798125408339;
        Thu, 24 Dec 2026 07:16:48 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm13821724a12.17.2026.12.24.07.16.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:16:47 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to copy segments
Date: Thu, 24 Dec 2026 20:45:42 +0530
Message-ID: <20261224151636.33871-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

copy_from_user() function returns the number of bytes it cannot copy.
 The compat syscall passes that value back to the userspace, so a bad segments
pointer gives a positive return value and it looks like success.

To fix this, we return -EFAULT like the code did before it was reworked, and like the
native syscall does.

Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 kernel/kexec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/kexec.c b/kernel/kexec.c
index 90756dc63..614af1ec9 100644
--- a/kernel/kexec.c
+++ b/kernel/kexec.c
@@ -289,9 +289,10 @@ COMPAT_SYSCALL_DEFINE4(kexec_load, compat_ulong_t, entry,
 		return -ENOMEM;
 
 	for (i = 0; i < nr_segments; i++) {
-		result = copy_from_user(&in, &segments[i], sizeof(in));
-		if (result)
+		if (copy_from_user(&in, &segments[i], sizeof(in))) {
+			result = -EFAULT;
 			goto fail;
+		}
 
 		ksegments[i].buf   = compat_ptr(in.buf);
 		ksegments[i].bufsz = in.bufsz;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.46.0

