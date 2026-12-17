Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512155;
	b=QDQlkNLzP+oFMkoXOQwitHZf/lvehKjcYap9nP7qb6d8RhOapInfuRzXIDr/BqB53DEB
	 jnTtexqorUwgkQXk5c7daGss4+t6iTga12mBEI0DydqQDlXTh6jgQb5E7ZdBKKaTc950m
	 5PAoW+dwgrMmeySp/lfOY8ngsfILkwPPzediXaTljp9RukzA9UuJb6ikdpSiNXdFbRLih
	 ksTjWPhHI/q73OA6LaaZpCLWHEXh22B5ShYOk+mFa81vwSQKkIptVpBnsB7JulTyT2+iG
	 zi7hNzrH/C3/2bd774FAPFdk3wIno7ZvwDQCzSCtl7pCAOuec0vRQSCoso6RdE+XtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=LBGKzIS+UXsncQAkO/ufMtSdd1DTyw1vyB2wO+bV2nJhFtHxgAuetl2Zp50Z8kE8LqnZ
	 t0n7APAFHVkRY9l+ZoySTjx1t3UHfhpMxDG4qUmCuNs1aTMtTDEcvxo5lb0ovbeIO7qDl
	 ORjdC/VLtii1kd7pHWwXTRl5h+RXhAvfqpW9rtD/egg5RfGDC+M1p4lAGnVg3WI1LmdVF
	 GzXxb6szBFzZnZKnvOOrLNffJ1icoNoCRbzEsuI/5TgfOrpWWuQ5TscqXK4L8vdEQw/bo
	 MFIA7i23dvDcEf6U3KI7KYZFyqDdc49coKqrW0L3odnPg2ALJXTWpn3nqwgRUjgRRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YNJ7hekp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JeXRPLKx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5A8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5A8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YNJ7hekp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JeXRPLKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512153;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=YNJ7hekpGcSbu3btNOPg85uRKcqVHAw4cl4EC9vN2N9WlDonQzYmNPINm9tPi2hzmyWzTE
	F9F5uPkanAB3oXcetcKKduPkHR2F3kZ2QuC5MmZJCJiGmvDxB/fbzQNhr5bd0AFMrpbXcJ
	tFQfdPRK0Tkz95Pq6Kid56Kcqu4TEIE=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-uQ5wxNVxPH-fo2lLIN8ssA-1; Thu, 17 Dec 2026 12:55:51 +0000
X-MC-Unique: uQ5wxNVxPH-fo2lLIN8ssA-1
X-Mimecast-MFC-AGG-ID: uQ5wxNVxPH-fo2lLIN8ssA_1797512151
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso563808b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797512151; x=1798116951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=JeXRPLKxs5FgXCEsQbauYmRbd/e4hypzDH4JDWXNJYrW/OLRndmSNCTX9ze4QD33Wf
         xYdjBzqLpka74itSvKIGChMRUHlQ30yvJJXkgDDFDpVOrGexh/wkQMNQadenrFBzHXkP
         HMHKNvnR/iGOuX5MEvjCfZnfr5KYOF6de3ajPZQ9Q3ThWl3lqTr+q/6He0l6DVIudx60
         GsEPu1d0bdaVon9NmpxhWY4SDRZGTJaDrRRRhctKDNYtpRVbInV/hUe04RhLAo3eyw1V
         slvGZnbc4KYiEPSY5PauGxQwCgKF/yKxSl+FM760GHGkDQJNGiOomyO2DGNWcP87vIw+
         9j5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512151; x=1798116951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=RCjY6vBbsHSiU/6n8W5AR1IZcC0pSh2D48haDrLSF4NFfUDsJr8CNz6bHDB3mcnOuZ
         T85b2Jz0AB+j4Q89ifhlCNRjEu42z0J13XTv67TcvjP7Ss7xQzsPze6fs4ru+23yT6k0
         lbuZW0GcuqtQ+WXAJT7rAMsUTwRBK6QLV4j+aSi0wP0vGJxry+blorDNo4Pg1IW/FRJi
         Nz1UuEoN+2BBIeEzGj0m0+EQ61sIO+VO3s6x1jl57pjo8K9KvQeqmAYq0QgLLdFD4d5P
         CKieK+SkjICQyuflKv3YPuawdf2dXTQRmrW7S036HbDmCKfMWTFd6HeKQ3tTUXvZ4EW/
         JYJw==
X-Forwarded-Encrypted: i=1; AL+hErEWSbHh083S/jGCA0l6kIwWPLdavXTFdwYeAHbbLGohu6VB2O5Y+ry3gsvOK0hRy6Dz/UmpMOsjAsmXUy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMotUXj0BA0iAmv5XV/Aesa/04MNhGKsCU6IKlks0UCOFn8xci
	+ZHYxjuO4UhoGuqnXtsiCd9tofBwbf9jnhOiV6vdQb11+w8HINTKPgNrZ49bbx5rr36PeTSUw4k
	tfCMKIxNnWgh75UctT3FI4DbIgGvpttmCOnbddpVNaRX6WBLQG6tEXUl0bt4Et6kM9g==
X-Gm-Gg: AZFdTZcadXtlRegYWg+G6HmAcLKP8cLSmkwkc5cD5zwCE5Vi6sAOVmDfhaqvRUhDXuH
	o9+bgtYrtvH/UvaG3Jwne/4hsa90Y9eQyMSihQ7LPUoYi0C6IMHKOoBjbO3OT6POGq+3auCiHb2
	4jT5jSfyWUWkzHjt6tj0042l2llJxg/bGSeTZwkdfBIgN00/mlY8EkGZAVdT8TROWUBbigNevCP
	3Yg2r9YYT0/YwQqBPs03lPNSxhHW4mZvZyw8qpgSu0rxvyuupaYgY+q65zcQvgkeamRxpudPdhh
	uRQr6dpOto1GAN0hjsGlPqzeOXZUNZmxfZjTZiVlb4N8KvYS4hAEBfGhPZCDmWIpx2DgZ51FLeE
	OOf8JcQ905+u9GOoDzyBZu1PaSlKZJeEAAt3Y8VjopvAnudmx4khKqA43U+P1E4mvbqltpEAJiq
	Y=
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330191b3a.38.1797512150828;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330154b3a.38.1797512150377;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:49 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 17 Dec 2026 18:25:23 +0530
Subject: [PATCH v3 2/3] arm64: kexec_file: register the EFI zboot loader
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zboot-loader-v3-2-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/include/asm/kexec.h         | 3 +++
 arch/arm64/kernel/machine_kexec_file.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
index 0be042ec22c1..5290bff41944 100644
--- a/arch/arm64/include/asm/kexec.h
+++ b/arch/arm64/include/asm/kexec.h
@@ -122,6 +122,9 @@ struct kimage_arch {
 
 #ifdef CONFIG_KEXEC_FILE
 extern const struct kexec_file_ops kexec_image_ops;
+#ifdef CONFIG_KEXEC_ZBOOT
+extern const struct kexec_file_ops kexec_zboot_ops;
+#endif
 
 int arch_kimage_file_post_load_cleanup(struct kimage *image);
 #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..58a8a6e67dca 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -23,6 +23,9 @@
 #include <linux/vmalloc.h>
 
 const struct kexec_file_ops * const kexec_file_loaders[] = {
+#ifdef CONFIG_KEXEC_ZBOOT
+	&kexec_zboot_ops,
+#endif
 	&kexec_image_ops,
 	NULL
 };

-- 
Git-155)

