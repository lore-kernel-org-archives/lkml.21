Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448129;
	b=SiDJ4z+Tjp+dOV3MUKX0xp5L+nvWjxyHZYzQueoO+XM8KDtL1Av/xNGDYt+ICHcS++1/
	 CbtBYpIZpvSzpSTx+F95yjaj7IyBO6CHhphUhEm+mmSZ4G+iy6jN5AqnEjxikFhdhxizx
	 i7NAFwSDzEOYP2xRrrFzOSo2Ad0H+SwiHwPMRGzPWjdcGU5AN+3NEqOeMXIwUAHzETGNV
	 YEBnvv9DpACQeVRCHahcz+oSkHWlxzEKRu/w+688hAcGg+IwpwReuRDWgQH8sqzSkUmFn
	 AO16KkThvF5s7D31SbJLaCJQOw7UcWddNXwzoIi8crlJMNkKLA4xwVEsjeIlPkEVo8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mucf0JJ5idc4cvCqyOtm6j/zYAtp76ZUObXL+kLDmpQ=;
	b=uxwzD6As/oB9DF9gzIDFhF805yssfp7ugsjVUs/IcZ8bk7IoR3LjqvxHxy/2CwAT1yrG
	 kWj1fMdmc65D7zL0SV3lFCn5YUBvv7pnM/qE+x3tVmtg9BSVm5yV8b1Gb4Bp3EhN36Yoo
	 uJaw6HcPKfqhlZr/OtZDNRyt/a4Bg3lPrn7KYBJaKhGYedgquyvRuFd5ZvHMaBTT2uF4a
	 Q5Cf4khR+VKdXfd775S3pePCbVk7V40jago9ntsj+SlGC0NtVmPbXDp/H3exMDfl4Z5At
	 AsiSTwHbvXbGJSv1jomN6tbvZADM+TManGF+eaiC+Yi2y1BAX1wdwpaFeVWV6hhttVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgFR7BPL;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A435F606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A435F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NgFR7BPL
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4af81963f35so1419607b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448127; x=1798052927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mucf0JJ5idc4cvCqyOtm6j/zYAtp76ZUObXL+kLDmpQ=;
        b=NgFR7BPLjAEXl7VToDJyf9EJMMZVRnm7i6CuEjjUyChjikwdBdXjs24KrOBsOxEkb7
         5XcO2dgAvMmbnRjetWxDBmCzCdNuVSjnqjjDi3g19vvebutK7n09ZoTw/J8aH6up0sBG
         1vvCcnv+84HqG1u7fvijHNZddY+zjJvFbRZ1J5j1w6adsvNHUJIPLjG5HiVNiitdSHk1
         Prns71CaTirNrKpwO8zFLtrqhWZdnrxDCU3rLyGNrc46Ub2zwak6nhfcARdLh/e6pbWE
         66TZ8FT4UAQkjMO4ru+DYSfNi/a7nFH/24pbeIeYSzsRDBlYBi4DHiurPZbDjPg9yj0p
         k+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448127; x=1798052927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mucf0JJ5idc4cvCqyOtm6j/zYAtp76ZUObXL+kLDmpQ=;
        b=ZCP5+QqTBP5BdDtx5iuhHSLb6qmDdEdesgvFrl2E3l2ix2NZKa+TQXsgALiSF6g1/I
         EdySTV1mZNa8zNVaWgav+5I4XxmsLvsWmHOzXklTC2Z2Nq04bfdwTfybAS1UUzuvK6T/
         3SlPO5CrUrAx+VDevJqe6Wc+OsCyfWMnyVnFd0ztQXyE+SS2uIiT7O/b4m4E1psOhwgH
         pRECBmMANaqDhOVaqAajg0NSvbwzT2Mwj1+6TSBh9oZkxhvFrFmRSPjYlexe3LGBq1zu
         IPQlfvmK5dkSjVyHI0u6Q5eCp90J3v9/cZcY8+ORuHTvzVsj8AeeXaCkFw2pFcf5aIDv
         q+nA==
X-Forwarded-Encrypted: i=1; AL+hErEstDKewLycCFBbDh7USqkdpv1VbYD6hct2L2qCfRNIOYTCeaCaVePAxYp6sm7rSg1DzsrK9J7J48M2pEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjkLwYF63NqIzbaDgmmmXPO15slVeSfgvqT0jdxhsnama40uEm
	10LHBt/PpJpJrIbrpQ6qyVfpqo3eL936HrlNRQ538T/hm5Z5h4hYZYOQ9CP1UQ==
X-Gm-Gg: AZFdTZeQlFHQOU7kwy1F/A1LyOgNPM/5sQ68g14d/HItKFGAroe7JwvpXDkK0AwBkqa
	x4muBpTdViqv0grRD5UP8QHJFCU7d/7v+M2ioTNgLS8TZjlV/I0TMEAj8R2h8VlUlVirCHHQV8B
	mgwD+OW4C8Lhb5I7Dlq1N5I7aOVA24ztgn5BjEEMrB/RyLrwdn/WeXubEXvYxhuRu1gD1LcmAUL
	CrdPvi3X3nyJAMz6k0Vjin4sRH6CE9ySRNp+7TyYQZsFasTVL9Gxzu+ENp52/ndb9dh0H5k1E+s
	RXTbEFH0p6MnVc08nPvjHEQiax67Rqt9iumhLvz4tV+pj9OP28OQTnni7xHawYw4ezw9lXS5UtR
	POet2mXCdLJ8vOez2fxCTsgWBNDpEvXGvLVSSryN0wRdEB39dX881cDHDQj2wdwfMBID3e6jIXC
	FpvUgmI8tDGs+2MOZjvZdG52ybuWTMne13/VSqM9+Bqf4Hpdl68GDxl5pUOhSYm8jLSVKdzs/qT
	N9avXvIuqwwyrpX99BrLvyue44hq6A/zWhMQMTqQmdxag1q4jNFFJoBZxcI6zC8oBj57UUt1DmS
	fHuAJivrECmXz6PsCa+b0aB7yBCtEsmgvjBaXT02rAwSNlwHNkrQlIFInsftMwYMDqx1SqxYd29
	RbxEnh7JWDAnEdS8GrMKguoF3V0uQ+ghotFFTOgwNsUBmuEgoBpJx2ijC7dRkR7sJz+kba1e1k2
	X727oByf3Nsy7/
X-Received: by 2002:a05:6808:179b:b0:57a:b753:fb4b with SMTP id 5614622812f47-581f1fb44aamr3625341b6e.54.1797448127407;
        Wed, 16 Dec 2026 11:08:47 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1730bsm5987201fac.3.2026.12.16.11.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:08:46 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Fei Li <fei1.li@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 1/3] virt: acrn: Don't free a VM the hypervisor refused to destroy
Date: Wed, 16 Dec 2026 19:06:12 +0000
Message-ID: <20261216190841.4149960-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216190841.4149960-5-oss.patchbox@gmail.com>
References: <20261216190841.4149960-5-oss.patchbox@gmail.com>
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

acrn_dev_release() frees the VM even when acrn_vm_destroy() failed
because the hypervisor refused to destroy it, for example a real-time VM
or a VM that the device model left running. The VM is then still on
acrn_vm_list, so the next I/O request notification makes
ioreq_dispatcher() dereference the freed VM.

Leak the VM instead when it could not be destroyed.

Fixes: 4c4c1257b844 ("virt: acrn: Do hcall_destroy_vm() before resource release")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
v2: shorten the commit message, no code change.

 drivers/virt/acrn/hsm.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/virt/acrn/hsm.c b/drivers/virt/acrn/hsm.c
index 0c0a5504fc4e..c72d7e74a658 100644
--- a/drivers/virt/acrn/hsm.c
+++ b/drivers/virt/acrn/hsm.c
@@ -427,8 +427,13 @@ static int acrn_dev_release(struct inode *inode, struct file *filp)
 {
 	struct acrn_vm *vm = filp->private_data;
 
-	acrn_vm_destroy(vm);
-	kfree(vm);
+	/*
+	 * If the hypervisor refused to destroy the VM, it is still on
+	 * acrn_vm_list and its ioreq clients and irqfds still use it, so
+	 * leak it.
+	 */
+	if (!acrn_vm_destroy(vm))
+		kfree(vm);
 	return 0;
 }
 
-- 
2.56.1

