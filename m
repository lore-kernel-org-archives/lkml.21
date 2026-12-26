Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282338;
	b=oTh6bTMzLGQqHRW32WR4xtBujflmEfERfZPLPqHNGVsFfGG3BlUnVcmTAIGXpTL/Ee8O
	 Ahd5ypo+XbBYWQB0xSMrl0e9B9xqR1CTtLGALXA5++mfs6xNV7GuBhXHn6To/sawpSZwK
	 zYhUy7PG3f2Wa5nUfTmirSKi79ZDk1Qtn2GumEfdfFqC3s7Xa5SAI6ryvOI0trRz8b+KX
	 wqbMPdP/2QWKtBtFCGBwwxxzX3+OtfnK5NxzFobwKqriOjArUbf9zLlh0QhMc91L6nyTe
	 IGUWjmucmjR9V/vYQHc8S/RojPgm3k/nXnwmPd/psNaPfEBxFPYOlwEGdLPXllavmKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282338;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
	b=ivClvAt4wUugaPZcncgxLY+uXK+kw/UFDLdGs3LnRgMrbRk+kat8kzRZ0HkEpraBwAbu
	 x0w+Kt6HFko4/QHPb7YEoH1++4BzqsWBecCqAjMC3brsHIgGeZy+quUFbv1NppNfDb5OZ
	 ZgHfO4AGMEM6ge5QiZ66Vl7xGWZX6dMhwUZ8YeobJDe6pccCQcBUiVJy7jzSoAOoptoxF
	 tAQcf0ATnwuAX/zQ/G29SMSgeH8AEzw6sMxKcsRmbBemKb/LUC/VsU45sVSRftyoLnnQO
	 gcaQ7j7Didor1iiwhgbVP+1X9ufevclWJ+x2I0rQWR/hOVu6/Wf640gwH9gfQvBUOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lhg3TbBG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dNFHruS8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E77606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lhg3TbBG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dNFHruS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
	b=Lhg3TbBGZVQfiMiRRTijgtT7ayEpPW6RAy8YJ06KwZa426vGEYCT3dHmLCLE4ehV2o4aiQ
	5PMfqR6WfyGD9CbCVf04kLqDBIBIS1lIIBAYKxs+gFmnaZqrHM0+4+YeiVr+rav33g8Vgn
	Vl2iB3tuPlGm9FSIff0yWofxqTxp3Ko=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-pdoQI275M0G2qA-sSQD-Zg-1; Sat, 26 Dec 2026 10:52:15 +0000
X-MC-Unique: pdoQI275M0G2qA-sSQD-Zg-1
X-Mimecast-MFC-AGG-ID: pdoQI275M0G2qA-sSQD-Zg_1798282334
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so42037895ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798282334; x=1798887134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
        b=dNFHruS8WJUDUD2kvpTIMYRPehtjrkXiNltK8lby6hsbikxvZYlCM7sZueB/J7wEhp
         0uA2SFm73ZvRoapkA/scoQrGZHBeu5d6WD+UZobJTmWb8J4EDbC9IO32mjD1AzSMVPxw
         8qcqV8pXGTSoAhKwM69XBa8E1tXwhS68E6cYl4Ll5zkxUi5IOhBCGrxR6PNakolOrTJ2
         Tvrjj/EqmiVqIS0IIH0I5F71Vx+IhH0VoHY/W5o2QnxgBzTDmtrjl11axAFfpJq57Zky
         LPK9VTKySZ9ub8Ga2YDFQmq1iGvBePVLboY1BZYbG9HCED8J73Q+tM6HWvUK8UF1u4z+
         x1lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282334; x=1798887134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
        b=p2aEQr3EaiaEvyNF8d7eF/ssAcNe1zd57yLB7L4eJLR6NOI7NT+EDkra6H1maXWtiG
         6Wvm/Gjt0meJTRv9H+HzS16QqG+xODJ8jB5tJ/iUBJZKd4mIV8jOvRiy1FqLWNFRKbiO
         54iVHrqsb60d7bZG+3sFncjrRmGl4Je8ANGasGNY5X3D0lXiJpd4sv8BGcFUteHP4Th1
         VEdltyDjQK1szANAg89QPEkYAMTZ9nb8mQgz0EOED7v4wXeBpTygq2onbaUIRPGdbEjg
         O3LGx/fiEckJOS3g4U3q5feiDCQrZCywIqrqQ8p7NiCnboG0vrMQoSBPt497lxv6CKZj
         ekzQ==
X-Forwarded-Encrypted: i=1; AL+hErHGS8wYFD/oGa8gWIWt9LI2Md1Uikz+a6F5tWbOey1HTgBXX0aiXnyZcp+/i/AMJdS8jOplAZD49iWvYOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgf0NBxXz4kjS2UcFVJcut/XDjHXegAAp7f3afKQFUKUhXae4E
	TV6TDdqWYaFU0b9egxMQVlB2c0KfQnYrzbSxgxOsOSGr1IY0Wt/K/Au5kg/itHZ3Ml8uAlc7Avv
	Zr7SWUa6fn2yoefMxRr4dJyFvd6Fn+tirr9FUsR9YxPitIxiSYPkkHHueiYbdGIfFng==
X-Gm-Gg: AZFdTZeoOKFyrBqua9V/KXb069y0KOdjbQh/Fywul0grCong8BAeXZsGn/5lc6hVKq2
	zc8Weoubx9/T+8/neBMVoxmFUc46J/hdsZ7A9Lilv26vaVP3ilaIohnbpKajLZYrUJwyzPTAZiU
	C3P4m/mryL+RWVmfbF/okUPswz58IUHau41P9gm0M6gQikMbYRazEaES9MumhK2/T6cooMcPzd/
	urLcWcXKsCanLf6WV06C4MqrIcP1mY3Xj29vXv9gdKvpYjA6+fCNdx5O/F9h8aioKjKC7eN4H5Y
	avJTaDcYGxOglmTCJ8taQQfliF/0Okd+2zOzNw9ivx19Qd1VQ3NNHbHcJ2iSPqp4PQzr81fNITV
	ljF0T1k9TptIop/4CWgToR2ct0xouHdmjUJu2921+9gdog9VtA03+Eju+SyjklatipBtpVmUqIr
	XUUgTKtxnn
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470595ad.27.1798282333882;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470485ad.27.1798282333471;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:40 +0530
Subject: [PATCH v5 2/3] arm64: kexec_file: register the EFI zboot loader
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
Message-Id: <20261226-zboot-loader-v5-2-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
In-Reply-To: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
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

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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

