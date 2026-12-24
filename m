Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075257;
	b=01TIwKfGwbHvDFC9DGMfyU30B4ktWq7/BXOvEOObyyR+vVgAtdaF4k1V93EJpYcvlB+N
	 Hn4CmBdAi2/EfnnFgvK6pz85LbBDD4Vzfiu6pjDUW8pFOhwM7npKGpdsaeJWSPorYRKiH
	 sQA9qMABpwZs1P9hx4vGOkZjWyaAg1Gfwq72DfAR6C4ExyPBDzHAR4SsSndKCCnAjqDJ4
	 D3stLhBsrUlZMf7CRkcblPn0Y8GUpqm9Lu0uJOA1Y07aU2xMxqmzyoHMU1gvDC8ov5EjT
	 U04y5VWjxVCPtof0dd2TQ9m72EMx7UkDz1F6VtBN+UjAMnqc1/2Skok0WvGeIU7Wurw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c4cP+DzkAszDp9kDFZtDCYjWF6os7kpf7BWGAiaMw5A=;
	b=OxouTMej6IJ6eWz2f9ilKjIjuGC8WGja/RpYtElBjx5NaopVbkEin4d4zaqzPFMfypW9
	 QjTnsmI+HHugbsj/gy72yQJmiSs2KHpPTnHLvV94W0pjnOWTcAkuZ7xLDCeGLWhynZHBn
	 HjOQ20YZ0iT3+EUSqvRr3NlNCXzFisevQKbPI+YMlRsUWqyl0Pg/MUdsK5DtFMhTQJ9Va
	 DQ2q4dzNjHRhMcQC9CJSoor3td1hLJ+YOWcRqm2z1fo/ookbH1suDkmM2xzSjbcx7+coZ
	 ZKNOdE1yrSkeeUqtO2d1C+mthv8mt6kX316AFpMsi98Lh9NiYKmCC/JATGl+0IUfzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--afranji.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P/0KGpGv";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC98606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--afranji.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P/0KGpGv
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso2416997c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798075256; x=1798680056; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4cP+DzkAszDp9kDFZtDCYjWF6os7kpf7BWGAiaMw5A=;
        b=P/0KGpGvpOh/QBVWnGV8i8C+EhHBZzYeAjiS/W3OXSU0xM0DZ9n4yrUFZ5WQ3wqZoB
         fFXb58e9rNZXlRUgmsxz4CM769fwGDITajrbplTEViKlG2z1+oWGZ4bIXkJig2UcAb1i
         7QgH/99XPGrWBk0Rk5haRifM5qGXEejYDJnfiJFIrV1DACxMd2FmgyoDUjc/r++hljKh
         6dFn8t3zmEM4tmtdCZ/ZIAXA64YaXhGuICoY7HCgE7HqQa8iYRoGcPLrZC4EbN1aRik7
         4x9n8cEnwvumvt27JeutJyiVLvrhjjTJLHGjY2nBSXhLjo5gGZv55OdC90Os83BHCvLO
         4xzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075256; x=1798680056;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4cP+DzkAszDp9kDFZtDCYjWF6os7kpf7BWGAiaMw5A=;
        b=WkF3Yeb0keqriTKLS7XRYxD9nBxrplid3oC0zH6mbUKM4Mf2tdAGNtVNtQIHFk2BD7
         vJjqY1VPTtIexrDtARmL3EmH9ZG13r6nWxT/XGpmzO4Q0rQUKbkaQi10Wd2JAx9vAjwn
         MocqmX3SlUilYklmfpOeZdBfL7FHlI4/exYLjDT99upSMJUgt27H4u/h6sueS7UceZ2B
         A7m9Y4mHT2VqwUDzPSrQw2CwczBN7WmLS9n7ef1mu0zn0hGCFFAMGB7x8AtwpCyVkzbY
         UJt7tHDgYgehgVGMbdlXlf0/crxSV8Rib7rXbajsTfok/a1x9gn5iLEGzO6g0cZGRf+E
         IBrA==
X-Forwarded-Encrypted: i=1; AL+hErGYMSF0WD7kXWYksrPV1J9oc8WWtPhoTwK5tyfJKTdbFWsoS30h/+fxWZMbGrlo533iNA+Prk0g3g8x3Qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxWumvFrJxvV1C7OE0Usszd8uVMVFWEg2Na4pk1/cSx3qM5LcH
	j9EbCgWc6EbWU5loe4bEoJtwzN3yz1MZMDX6UNdnnyViwcjHQ6PgYhhFXchqCqZWfQG4h42z88/
	mEm5kdtWQJw==
X-Received: from dlgj8-n1.prod.google.com ([2002:a05:7023:e48:10b0:1a4:c892:b166])
 (user=afranji job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbdd:20b0:1b7:7637:2511
 with SMTP id a92af1059eb24-1c9b731b75cmr6482978c88.13.1798075255302; Wed, 23
 Dec 2026 17:20:55 -0800 (PST)
Date: Thu, 24 Dec 2026 01:20:35 +0000
In-Reply-To: <asncgdZbLRuPAEhu@yzhao56-desk.sh.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260928090729.15468-1-yan.y.zhao@intel.com> <20260928091021.15583-1-yan.y.zhao@intel.com>
 <90ecae2e769c85d5c32a2d31f004dd007f4f6774.camel@intel.com> <asncgdZbLRuPAEhu@yzhao56-desk.sh.intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224012035.1925124-1-afranji@google.com>
Subject: Re: [PATCH v4 07/17] KVM: TDX: Add core support for
 splitting/demoting 2MB S-EPT mappings to 4KB
From: Ryan Afranji <afranji@google.com>
To: yan.y.zhao@intel.com
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, pbonzini@redhat.com, dave.hansen@intel.com, 
	seanjc@google.com, kvm@vger.kernel.org, fan.du@intel.com, 
	xiaoyao.li@intel.com, kai.huang@intel.com, thomas.lendacky@amd.com, 
	tabba@google.com, vbabka@suse.cz, david@kernel.org, kas@kernel.org, 
	michael.roth@amd.com, binbin.wu@linux.intel.com, linux-kernel@vger.kernel.org, 
	chao.p.peng@intel.com, ackerleytng@google.com, nik.borisov@suse.com, 
	francescolavra.fl@gmail.com, sagis@google.com, vannapurve@google.com, 
	farrah.chen@intel.com, chao.gao@intel.com, jun.miao@intel.com, 
	jgross@suse.com, pgonda@google.com, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Oct 10, 2026, Yan Zhao wrote:
> What about:
> "Something severe went wrong. The VM is going to die.
>  No need to unblock, which could potentially fail as well."

The mirror page table is updated before DEMOTE is called:
tdp_mmu_set_spte() updates the mirror page table and only then calls
handle_changed_spte(), which invokes set_external_spte() ->
tdx_sept_split_leaf_spte().  So the mirror page table is written on the
expectation that DEMOTE will be called and succeed.

If DEMOTE fails, the mirror page table does not appear to be restored.
It then describes 4KB mappings while the TDX module's S-EPT still has
the 2MB mapping.

With the mirror page table and the module's S-EPT mismatched, teardown
of the VM will fail to clean up: KVM zaps and reclaims based on the
mirror page table, which no longer matches what the module has.

Is this expected, or should the mirror page table be restored when
DEMOTE fails?

Thanks,
Ryan
