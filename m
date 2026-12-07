Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682615;
	b=qLI6Eh2bqYX1/JYwFy07zQyemmXGqwNs5D8vnkilW/eJbQ/2dARZNCYSYBsKY2EC4tSk
	 mb23PKTYKUEu5kY3LIPykUp6z00iM7hVXYleqvgV4421ZonwCWFRMT3d8Z8hyXcaK7OCe
	 vnHrZvCH+8bfXscond8MMASIlkftVkuQjQJ5M6VbkbBR52J6/JaNy+c4y16FYWszpTb1s
	 wFnCCU5co1P7z47SiZIFOHb4zoDt4/QhqKjEsAae78fzhE8A/K3+zt1qfS4ZMgnmh6gdv
	 IArQQVQV2G4kOGAsO86ya2hulTJxr+x6MzA+Ev8Ylh0ZgjPgfWyAAT1ByrtufSbxXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6wpxzflIguFR4Zt1wRCcyYpWiyRtVv3Bo7h82tQPIBQ=;
	b=5LvaOG6SItVTzH9PjHkx0nT+KhXE7nW1YoGwYcHTGquENcoj87/u2iVUXsQuhMUWQzCE
	 YWv/6WnfEnaHf2Yicc70KGrybpymzzrjxUPSDi/SMYXaJWF6YilTYuWnE+KxiW/dyZ03D
	 FzuopS1cKHd8do77HwQU2wUnXhdWylnnEA27/gqeFrvsls/EoYm+bHv+eoxuwxZcWBQ7o
	 HRfeMIf2qhl2eadyCenCmvA0KRRsq792trQ0phaX6icF+eQjI0A4m6WzF1PGQQ82ocaOi
	 Y0KF6BcrDMRegT32UpiMcdMn85Viq82Q4peqIA+fwBk2VME6OwuVm4OyDER2meaHtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGNgC97p;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7918D606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7918D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGNgC97p
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso3491999a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682614; x=1797287414; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wpxzflIguFR4Zt1wRCcyYpWiyRtVv3Bo7h82tQPIBQ=;
        b=RGNgC97pQsCZ+ADnsSTsK8WuDbZLLzCLCZxYIINUDWOmFv2/0EzlaQ+o33GqqGkSDM
         RbcD1isvhUmpZ350qKFnoBG90UV16HTaDi9ROxUBGCnqGukvS4vNRz6u91ybzJBw9La5
         mSbfiC6LOvIO0+STgAtlZMy7Qsui3kax/lAurqFXh31QCQIr8MkRpvgp+ibUkKBUKTDs
         C7blGY5rUz13hrdPcIt4grwnahanQjuleKBZ5Wbq4G/dZcanzAAUnyUpdsWxvWge9h9n
         C4ZKJ8uWQAkmvg8SkOe1/3UihMcAYsw5KF9MTAmJFLzU3sWtliYQuVBHpF9Ej0iHNnir
         iS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682614; x=1797287414;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wpxzflIguFR4Zt1wRCcyYpWiyRtVv3Bo7h82tQPIBQ=;
        b=ZbG0ftZ/Bz02JjcWZBVN7PSz40OGMtlRuzzdJXMHb6SpqR1aRsybR/OAzu1xsy7mRn
         jaXu4epwnteHwGxMHFQd92UXkvAUaiZeE9usvaouthDA5e3+Q1W7/HCvEqgbemRi72zx
         FpsmXw6qs/uQgEQ0MyUGsNhcD+0CzTbs1AA7sm5udr5bGDJZREWzUvQDKp4IPqM1177n
         145HCmyhx5D0uEyrtFI3Q6ITb25iQXnfMl616okJ1WgUi6w0Mfzpmw41Ph0wQKPQqBBb
         yXMusia8GemFfMY4dCwzc2sOWV2akcH//gM91GWCbdr3eYHRTc6AhufHhfxCFGCu8TFu
         wGGw==
X-Forwarded-Encrypted: i=1; AL+hErG9gukZ6BqAsgSpkRM97jVMdgaib7azdglDts/6CPTsxv8DXsx7Wqs8UV5ZIcPCESuq5o2tWccKZsP/x/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WG8K3w8nGn9P/+XrvKJP/zann3xM6BrLmUZTT/iYSsILg06X/
	B6vd8eFt94ETgTsKcqhYDFU13fMIHblqdJyUiOulnELYEnUjmKxlKG1KATYLWje2j15Aw+cO73I
	52c4GCA==
X-Received: from pgmu25.prod.google.com ([2002:a63:2359:0:b0:cde:b74d:6da8])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:da05:b0:3f9:7db7:735d
 with SMTP id adf61e73a8af0-41562b1641bmr12386653637.36.1796682613624; Mon, 07
 Dec 2026 14:30:13 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:53 -0800
In-Reply-To: <20261113162556.461390-1-seanjc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261113162556.461390-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668148119.61283.18258374502451808300.b4-ty@b4>
Subject: Re: [PATCH] KVM: SVM: Sync CR8 to the local APIC after marking the
 VMCB clean
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	"=?UTF-8?q?Carlos=20L=C3=B3pez?=" <clopez@suse.de>, Stefano Garzarella <sgarzare@redhat.com>, Chris Oo <cho@microsoft.com>
Content-Type: text/plain; charset="utf-8"

On Fri, 13 Nov 2026 08:25:56 -0800, Sean Christopherson wrote:
> Sync CR8 from the VMCB to the TPR *after* marking all VMCB fields as clean,
> as syncing CR8 can toggle the CR8 write intercept and thus mark INTERCEPTS
> as dirty.  Clobbering the dirty bit can result in KVM failing to detect CR8
> writes if the underlying "hardware" uses the clean bits to optimize VMRUN,
> e.g. when KVM is running on Hyper-V.
> 
> Failure to intercept CR8 usually manifests as hangs when running Windows as
> L2, as KVM's view of vTPR stays high and so KVM never injects pending IRQs.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: SVM: Sync CR8 to the local APIC after marking the VMCB clean
      https://github.com/kvm-x86/linux/commit/a7ca78c2d268

--
https://github.com/kvm-x86/linux/tree/next
