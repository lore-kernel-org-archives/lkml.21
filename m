Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907623;
	b=nlDj44kWvXVSrs6K7hmvCGAnVj0UUQbDG7IGSJBaMnndAPADpMKNT2lGDIbMNBifLtY9
	 H96jHoM7iwA5pGB9U6efXgCXD1gBfBRVmHvS5zQhmK39nBZGtzrmHyaf0eMDZeKSBPk6L
	 HfbXEeU6vVVcXwivuSWbSW3gkPLSkAmOimVZAG1sX1ZbUDymhM3TfvkezwMFDOLjc7vVp
	 2A7II67I+hJxWkBOe0NpIGjzm0M/9hUQnv8ldmG3/6Z0Isivw2+7Oe/KsykVC8GwpfnsK
	 0+QIGapugGRVB4N2jJVRJcj29QWrrbqPUa9AsZZ4OtlpF7EVq0XVuaTRSpAJ390yPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=QWDdfudiknPxZp9bCxI15Re1yFwT/jvBM+VS2DxlM2aO4xIWdLMWTmUu+xNggtNlF19J
	 /xZRsSdp3cHEuaWBLif6j8ecOQyVWlQE7iFVN7ykwGeBaCkqEfPpHPM+beUEAokbp8DUb
	 z71jq0ZgP6vVzJXoh8cPFaqwxI1wej07svHf0SlSf7xE6GQTorR5/4vxUqOJVWXuKsOmB
	 2UXhF0syrd4NGXufERJveLdPKG4AfUB/wZKbLi542BBtkCRs8hvBT1qb9zS7solAowajB
	 +/orL22JZTB31NWR8UHORtqwxzVQyaSI3Zy3GWeVTER9JxxKf1dpvPrUm+kwYbYQLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvgmGicC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T3TJoMY7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3F0606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F3F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvgmGicC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T3TJoMY7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=VvgmGicCklXdouLakefuxpzFENGZEw2uDx+xVZTzHtp5WCOLP7ZYh+u42G68WPHCDoHpJ1
	CXuhmBQ9LPv+vGGL/HajAuf27UXGXPJmk/nKpXeRAjE6JKGmVkWJLVGAPBjP3UUcbNjVdM
	1r6PKgsjG4TzdIUjsG3+5ON8oJuO76w=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-230-JyzvLP42OvG8rVJ6HddP6Q-1; Thu, 10 Dec 2026 13:00:19 +0000
X-MC-Unique: JyzvLP42OvG8rVJ6HddP6Q-1
X-Mimecast-MFC-AGG-ID: JyzvLP42OvG8rVJ6HddP6Q_1796907618
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f19a986336so5340275ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796907618; x=1797512418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=T3TJoMY7PfKNFu1FuVTx8hFmqjGoyd4Zaz2UT1JKkik5w62JrXaHIPGE/8t56VnhiE
         B5uvE73W3ZHjpKt/2CWibXuGySidXGXestQ0FQIfErsT/zg0m2YWfNFTAAM85jAIB8Xb
         wJntElHPomjzuAD+TysLO3IlsEcsfq0pkCtRuM+I0lv9ZyL/lDkOV/XciPgr0UP1zRuQ
         H7R53xVcg77XVsIN/T12RxpjRStpoI5cb25XVtYsaznPiHkLlBHuewESgW8PdN6pO4/2
         LnuntTfdBLlzdnpuv962s92ugWZhGuD60lqbcFuubAN8DCuCd8jYzFyvQsPlnMKz1Lae
         rB8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907618; x=1797512418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=SA5kiM846Jq5H4xxgU18yHq1yRDWKGKqL0WcSqP3w1fYf1E3XAnVKzHSz5HP8qa0E1
         09Jch73+1ef12AoxlevzaMCNw69ddO2BTZQ1EprvPzGmHlchU0NBpsXjPIIXhD60aeC4
         Ff6iXD9h2AloJNfDPj4wANu8O52h4uikNXxCNygkYVgKwA8qNH0VwXnDaHGFJsSGWtYG
         BFoqLhYlEdiAWKPoqrIpRKRzjkj9IAwZnI9CH1Ej0ZGh44UmGu+Gl9t1G8yVVK0f/pPk
         16xKoT/OohmZu3WrRUuQEHcqWMTJXeZf/gAJJRnWET7i2ZEt6oppkGzFclLWpMiW+DXw
         UbKA==
X-Forwarded-Encrypted: i=1; AL+hErHS00PAImPQhHm8LZSvtfanoby7VyyLetXh1B7E0PRXc7yw/yzfAngtnGGqluXQv7kBHOMH6TeHHnxhb5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF01yhJ7zthK/G+Sw0hz11AYhYrT9CeTbXgEiuZUrQ5dqyDu7r
	3QM94KMGf5zqcDDCAonyYl0yr8UWPKzI0pOVcHSQZ+hY10nPFQBrFEfUtFfI5cJOuyFBaaMjl3Q
	XWIgLmBIIYmKbdF6a22gZoNwcjB2RAN7MrU4eLjDGQ8bV261z9ztyFpy1xFgZINZ4jQ==
X-Gm-Gg: AZFdTZdz1IKccu5t5j9klrLLB67uaa82TRmSJkT6FjtZEbPaZb/qm6qU/G4JWXB9At2
	p+KolCqCUTOn31sG+w/vbWJPYB4PY+Uz2CoEkbnNHHM9GvMJ25TEOJM2irYaOf+XKo+USVXgPmi
	nXQDQnrQpb4H9dvNZ4sEmIUCpW/0MKv7WeFsuhsIc9QkXsTSBmgfwZLxCOmi1HzMWQAmHdRTGmJ
	dzTMM6i49ab3LXPPqYNaui9gmwo1AH/tOEX32l0cideRi1XdO1pmWWLW44iyKK+jhor3PVg9mGA
	g65SMqOsXW61kCX6jkKRdxbM0mL4Gn6N+GBSOVW0HDnSZydNNeFxOwz9w2BGMSSgCvP+Fh2/k61
	4ei6I21XmkszO6s5b/8OJZta/q2OiuB8MFnQn/OgcxnvsEhPHuyLdT+rRapC4hlgQ0X3WuWHc3Q
	==
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65440445ad.61.1796907617663;
        Thu, 10 Dec 2026 05:00:17 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65439895ad.61.1796907616932;
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:45 +0530
Subject: [PATCH v2 2/3] arm64: kexec_file: register the EFI zboot loader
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
Message-Id: <20261210-zboot-loader-v2-2-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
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

