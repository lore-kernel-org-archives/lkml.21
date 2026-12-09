Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831415;
	b=Qer1u1U3SzN1rPAkIQw5Wgtj/hfysCg3dmxbPG94yFeoB6LemtgBsNTBd8AY7fSGWe+T
	 KqWPpR9uf7Y2DrKxpM7Ahkce46kWR9Hz6VFHzoMwPqI52YXViJijetJHa71VyGnlESOhi
	 6KZmygx/ESZa6JiQJTYWjlzlqYWWT5OjeHsk5ZNza+/vGgjRdh6rIQqrpAnnpd2swq+mB
	 9i0PsS8uVnA6TYk76ZA43jmTIOEZmJa+Wn+Bo0q+VPhdmZydDagmMTYwAhgG22276yF3U
	 nIRsOpq26eW+iLfBhR5D+0kBNut059wXLhW7pluOfm8Ho/UzpC0X1Xn4XVqLrm53xBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831415;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
	b=0gPs+qeM1dE9U45p+/HjRDGVY/AD7hZ+RroOAgo6+ZWWNETvbXJ4E/HBFiresId0SyxJ
	 GH+ghDvacL7ow0M85RU6hKnuScVKKzjDY708SEoVVl/pc6TgwvT+/lwbMjPCfMXHEp2Ru
	 XQxPTvoXLqACwgqsgwC8l/KCr+tMmNYoQ5tCE8az1bA8dX5Ws1u5zUg/anevuCMga5NXe
	 0Dokwsn2c1CvwMLmSGcheXR0nMMBrigKBIabby4pqBGM96WSE3AoTtUThHPT7Zo3iZ2tk
	 j+VJT+QX4PGxQtw8Y3xST39uloDRIIvJFaRw+ld5FbuvzXu5Oxv7XknR4chzYY7okmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qjsb+uCb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nNt+2zQs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946CB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qjsb+uCb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nNt+2zQs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831413;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
	b=Qjsb+uCbAdFywfRnxzLXhyp2Kk9+peLWzXI8mFCYPgN2IT0HpyHsXbjzt+xBrrjVCf2t7d
	hgEXo1ta8f+oTT4g9XtcXiLIze1I6jlcH2v0f/lShoJghDNPNX/b9aWeE3Ta4SEsPKSqu1
	LcLHXgUZVGzwD8TipedJE6p859fjxSQ=
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-576-Pg4YFij7M1CloVAQFfoKug-1; Wed, 9 Dec 2026 15:50:07 +0000
X-MC-Unique: Pg4YFij7M1CloVAQFfoKug-1
X-Mimecast-MFC-AGG-ID: Pg4YFij7M1CloVAQFfoKug_1796831406
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so580154a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796831406; x=1797436206; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
        b=nNt+2zQsSbxJWI8bvJZXnOKJRi7yrVgbSYOQeHetyzvBiCT3D4jLiFk9/Zl5O7i07/
         6Oay1aI1V6CTf0Mv8BW7mJA8u6CCAnRFeT/su6+V3ly2jifth076WgRK/B32pgdFygtG
         AyOrmC1kFzFCOebalVrFMRrheEnp4ZWmglvFrwxQgILjxbANwN5THeZcWXiaCp02xKRq
         +zg8VshUryLs7Au+JCb5SOsFqMELbU5CTM/Sv7o/iDmFuJxzSLfDl9421DfCIWS02T9M
         CQMTjy7q33hb0Rjq6SJjCniwGXg5WJYg2iMYSpy5X7BDAUrg+htXeJenFVdXHsssSTF9
         tiAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831406; x=1797436206;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
        b=ZjilIo1Qr3JUhTSOAoP6baf96jRrpi8FXCu39PDlik1PF7EOBAwgUDKdaHe2cDOKO0
         z5xsX6I+QFU2qCmgdqepGEci4TrayeAumSvUPT5zcwlgZY7Zn/KiyCl7q4oYcDdFBFEj
         89kASpYpxL4TTxr/Ts/nqZWv97ZRkg8GNTpuMNPW+QWL7HdrVHVYy0rtbwVh1qds+/NM
         1LGfzDWHtHjWvHIXim1LzGB+Xo0DtWXaGQbgAG5ak4qu0Ag3kmzfNjAv4ZbLBtFa2xeU
         RuJStpLAWsvcm+vOHseowCjZH+rGZjJ91c/KHe6eapkBprMAZzUncZR0lA2SR51VzmVC
         XfSw==
X-Forwarded-Encrypted: i=1; AL+hErEwjpVgwM9uoNZnn/yWVBiGtT3RcHaffbgt1kGNBXCHVeB9/0BD5tSxLXZJoV4BdLJeOf0c78/0qcJCxq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHudOAShcDGbqaHSVVfm1uHn0wG9eKaIwtkOAyafY822MGRqlsK
	Wt/QSWWgFeKMZMciEkanlgCjbf00+Ydim8tqCew1vs8y1fEawtKJ5PKVpOvJWZsMUrN+nbvy6Mo
	iOBPJ2WjwWpqDApYuqVH4hEnuZfK43fLCEo78r1Uwxyl6rQTMYaRXBE+8tSV+TCE1Dn3h2Z521Q
	==
X-Gm-Gg: AZFdTZcE+guitB/3ZqLzKj9wwRhZYQmzqQnQ88cwOVoY/6u2wCDz+HaM2XRaff0vVAr
	hMIbZx7mf6QaoFvN/MmrgGFz9zvILPMDNyhjwg/MYM36XoMYUA5kNDUH7jrwxoFCMX2eYY+6ErU
	aDYDJXMNqrF7nK1/YEdXN1tStKeehUt+I/ibi5e+skleamwBwTw6M+D0OaiG5Dl2KSbr8uYyvzR
	DHaaXReNky/l/3RyQhDT0IZcwr3uteKA7iCnzJPfJAMlFh2k+Df/Pc3P0yG3FlajvCXwFczNfpf
	dC+P9IKwTnyEDOkMep8HPTv+ITbYx7ah1jjz5LA/CnxAOZz4Uy3r2Uq/pj8FZIJJz6KXHT/f0Dv
	ua9RR9ZtKD017CfXT/gyaXfJFB4yLnfSDXY8+rKv9lwtAN58F9dluDLJKGiCbtUmtELji1uybHQ
	==
X-Received: by 2002:a17:903:1986:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f42c58b84amr24669765ad.37.1796831405890;
        Wed, 09 Dec 2026 07:50:05 -0800 (PST)
X-Received: by 2002:a17:903:1986:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f42c58b84amr24669515ad.37.1796831405190;
        Wed, 09 Dec 2026 07:50:05 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:04 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Wed, 09 Dec 2026 21:19:46 +0530
Message-Id: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ5EMBRG4VeRu54mV4UMryKz0PqZK6LSIkK8u
 45ZfotzTgrwgkBVcpLHJkHcFJG+ErLfZuqhpI0mzbpINZfqMM4tanRNC6/AWYn8bQq2TDGZPTr
 Zn139+TusZoBdfg+6rhsAC+62cAAAAA==
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
X-Mailer: b4 0.15.2

On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
/boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
has no loader for that format -- arm64 only understands the bare Image -- so a
zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
Secure Boot, where kexec_file_load() is the only interface that verifies the
signature, this leaves kdump with no crash kernel.

This series adds a kexec_file loader for zboot, following the x86 bzImage
model: the whole signed file is handed to the kernel, the outer PE signature
is verified with kexec_kernel_verify_pe_sig(), the payload is decompressed in
the kernel, and the resulting Image goes through the existing arm64 Image
loader. Both formats Makefile.zboot can emit are supported: gzip (default)
and zstd (CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   3 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 300 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  16 ++
 6 files changed, 326 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>

