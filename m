Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831420;
	b=sHcTSUL3aZzUgzo7zonUtJuM1ovr7gmyONs7l/f/8PB11jsp2Ys5YgVV/sxg60fz/Cfs
	 4nK3wkDqv4cYF1wnqneYEUZKK/qD5OcpIlKTafrBHG6YKkkPw7XT8mek9UdfaYd31ZTNx
	 5u2KC0AniSG921xmVdlT5AO+5fx7F/3c/6e5Gf4Hpx2/n4nrdsS137j24goWUz1u9AIIV
	 Jla87fJLsib2h4c2fUBffBT4DVHjT1ZNcNGEAICnjPfyFArcVnA3Xfvbss60cHOaiyAN3
	 iS1008z3vMCRRJYzj8Weu8xYZBDm4U/N5nzx7JJWqgumPnZSB7zOee1xdlTDGC6BMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831420;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=EMu1NF79w+9UGuVpD9oK5Xe7LXiQktF/pQ+lZr2NFWWHnB8GRku9//yXfIofzLwoYUF0
	 p7hkoZcywwjw6XiuAeoLC0ftuK+zT60d/9x9alSsp+MLuGT1ldh0QqRRLSBgUhxRH9OsW
	 eGTD6D72WUwPoIhmEreKQRK+jaAccZvHPJ+OUZmQq+bPnWTGf1u8pb24Isj/cqibH/qes
	 sXm8QoNinOLDVRWJt5KPW8jVXiPfFk7jzLZHG6NhxZdwZgBj1M1s4LSra0sDOC07JAKgu
	 MMpZ1Ffp2dlBtQ9EDlZuPZ88eGvF3MjIewjVTyWHLl5uc4ZvvZ1FUYgZx+QS3h60AtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gFPNWNE3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fZMdpSSE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A997A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A997A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gFPNWNE3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fZMdpSSE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=gFPNWNE3hIB0ksp3RqdtrzaUjM8s6qfc8sfQ9XTOjjKQd3mVSb/v670ABLfHvppHPkaeGh
	iIqlCG/hPYk6fyTNR+lgIaqxDF31ScL2k1g58Xuuu5j50YZBFVw5izqlSxF91PAeEj4OM2
	2fO99fzdas2ipPiIoj9fOhSYUViQLP4=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-mSDKV0t-O625T87EP1wHRA-1; Wed, 9 Dec 2026 15:50:16 +0000
X-MC-Unique: mSDKV0t-O625T87EP1wHRA-1
X-Mimecast-MFC-AGG-ID: mSDKV0t-O625T87EP1wHRA_1796831415
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04053e460so9346165ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796831415; x=1797436215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=fZMdpSSEzESzgkZpxtmvgDPe6G/2lfNluQirvYaRCt/HETLpCtOS1Q+yZgyK6g1u5W
         vxQsL0CH8mQ9JBJhry9P4BWrxewJIGiVwXLvfDYY4w3uaMYaJrcDmkjWEz9pwea3UqoJ
         Mu3eOVwo6XELpVDDzBOvoH0hEJ5Bm5u5jRKgzibjQWf7/KgbH2i878tWRBWRmX0YmG67
         vxxj2czdwQTyqvm4jEzZmEh2DFgFQ+tAxpZ9aSaI24lhz6oVGbaZgQgN8y+InzFXsiLe
         QZhXqWJHXuxcTCGS44Ds6U4SqPV2hrXzHvkhvSu7XQ2JfMlSHSPcNeR1OYT5tIAJvW2W
         Mm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831415; x=1797436215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=A6p8ogLiuPPYJgpWo8HrSIjzdv6s3rdlc1mXJdu4vSuhuMpQvRXrnqwvpXfId3z9vm
         zJ6ByZIxH0bR04x2Orwr0ru/xK+KhQbyC3pezg55rEVeF7K+PJlweEFIOlhd5Dx0Q032
         jaeXdANgYcfW9sEF+xhKz+HMwcEZAOlhiwqCPYs+B+yHeyTNh4ARH0EAtrCIdH+xsPtz
         cUtLKSvfLT1F5n74AKu25eRANQF2lr48BIYRX6aty/hK9cRUfs8pdyTPjIcvhUh5yG0n
         cFtnrILi7ILcwaygHpc1XCN/zJxxJo/uayGB83sbHmlfFH2naZN2IciDelNQqYLsqz1I
         2iyA==
X-Forwarded-Encrypted: i=1; AL+hErEoN1mtt/bKdwis0e2l0izNsFpofj1N6h+j28RQJGgimpcFZT51Hyd2eZXDtF1Dk6DV4nUbV0AfLAsoGek=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQoW7sRZ7MZlRPPlWYBxv4DVbpFjsKATryKxDYFbc22Hy7Ag90
	bPga2Wv1RwWjGLk6TlZ59S57i8s4hp/S0gFHesVlrNyBiclzPZK5Bu9M6PVctPq1rLPNQcJF/kt
	HY364VXK7M334KXezd6tAjYgTvMEqcStHKACCa14ydZMtbNbbU9jbi33UiLPDkDpUAwXvWbMHPw
	==
X-Gm-Gg: AZFdTZfSdd9J1xo2Pbz7r3dE2BhxXIAGcE8UK6uBWvfLl0VB2B97CJar3oM+jybnWXC
	QGpuOrp1mQIkoCgAtf8ovNlms30Y2oAwp6DkSStzSrT/9o373IUYGtguBaYQRSKxdtE75lmIl0c
	wJHVHr5QTEgbzvxBfm1nkCzEUdjl6ccl4zfRCJzQhLbD6VKtJJU94LZ8vrYOiTMxUXCgTrf5HBN
	FPHY87xp3995O2F0pg4culjzD4rkS/07fKCF1jAul0GeLBhzdL3vEcBjeCaOpIZHgf9m5kJ0u1F
	AYC4/Cn3mnee1YxsahfHNekdZu/KLEvMnAie04KHaYVXwarsLDX81rfNuhv8aW08SCocTLd1eBK
	tb2ya6uJ9291FbV4OrvRtTDbwofraPNmd8BbnrnUA/ntx16wy6jjl0MnsjhroAqAcmVZfw0+wEQ
	==
X-Received: by 2002:a17:903:3c2f:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f42c58ce8fmr30744455ad.41.1796831415152;
        Wed, 09 Dec 2026 07:50:15 -0800 (PST)
X-Received: by 2002:a17:903:3c2f:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f42c58ce8fmr30744185ad.41.1796831414717;
        Wed, 09 Dec 2026 07:50:14 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:14 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:48 +0530
Subject: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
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
Message-Id: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
In-Reply-To: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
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

