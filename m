Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692569;
	b=X82bfd+uPQHbP8mMijxNbr6WUZAeStVgT58luO9ULEq0Mrz4ktEu5v1oliXyJocVldku
	 2zx55rO7CLBwGVhT09u5xtU/NRSGn1QC5TycyWUZc8r/qUu48eJF3umBGyCO7eMlpewDJ
	 iZjbr7KByWASvtagrH4UYcftB5EeywmVHDauJNkLOV/0tXcz/ZfDmbg4OfbLFBswjA45F
	 lJdXTCdQnriaLXlhqal6+zpxDjQhf0shZ5tsK1VeCHLDfHEGikwMWa6CcmQCetfsJH5S8
	 8QqRQwfC4kqTwAcc42EFz12Hz0fDLJ2e2PV8oz8at0rxeJr6JM38PdkZRd7RVx0JpOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SLG4Zj63GxQlJCvet4GW2bshNaErQMhx6B+72arrKiA=;
	b=pbdtsINr8H7twxXEv2pjT2Dvlc3fuzFyhFHnazZ/uUrIBw12ILzNEKKcuI0VTjDl40LM
	 AJLl66cHlMsUeuB6yp7WwkXFS45ai65O7sroC8o8XdjnSNTHowtG2A5NysWnLiFKzUVg8
	 7eUzgPtmj/g4yb2HLT9zFscX4TCFxx5jV8x439rzeO3Renw6UJIM4WC3ubbfnoO1EyPOS
	 e7IyZkxnSSu3sdQr7x5ivLXguTyiL2soF85TDl3Y0YRgl43j9EwEjcYBULzBHg8llsSMM
	 98UKWbRIbaRjOzOZs6F3FqsHUdwNLIKbF8qR3Yj2uCa7DiU6jHyjuWFWwjzL8vMLFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo1ns8NQ;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E745B606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E745B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo1ns8NQ
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so636616eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797692568; x=1798297368; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SLG4Zj63GxQlJCvet4GW2bshNaErQMhx6B+72arrKiA=;
        b=Lo1ns8NQwvfPDCKQX2c6Q4Ga5mYFgrECCLZa4sb0stGEf/BCyczXEL/RkyGOnP960I
         MKjLUnG0iWtPlCWWRZbNs/TFdHHey31l4C17p/U6TfPPTwm1F4R60cpf/Uq0LYcl/aXU
         WY98v05qu7N8bQgZpJdPvAHkvBb1XiSWT8Wd8tS2qyRbynNKASWY9P4BLZGIPzMvBCeV
         O9ej6INK2qO/013EutQM/u7nVp/LBatuORRnc+e/HuOZGQPCSEibXMzu7vDe2bbRhB18
         yggj5WQiHMia5VCfEdYcOb+WaYkMuueTybXf6D8RqSWdMS1lt0Jq5Wo8X1I/raVrhAn5
         QWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692568; x=1798297368;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLG4Zj63GxQlJCvet4GW2bshNaErQMhx6B+72arrKiA=;
        b=DX0Xqta3GSgJxcJLtZCIgMCAGICL5h2bkhkyrhIURGLIkHvlP4OdBI/q0zCFfEH8ge
         B7WjxsKemZ0AQ7rWE4c3bQfLHXwxLdO8mrRvRulCS0G+ntfoYG6Bq9J3GSkJnxcbtB/G
         tRr2645RxV7LTg8w21x2jAT4JhSo10Kukh0adgzCY2QNkh+Y0qvHpz/d1RvuxYqi2TAH
         RkeatTzhTE74ow/uSPxQm94qeb8/NVYC6Od9QQzzCjccssW+deLmJDo3w8EDIbuFzgOy
         UrsbtUlMdFjzdclgVbVMNfWb1c0RKDDBSQ4qAkxcEx9jxfUSXYeddcK2Mlgt5wqTA2N5
         PixQ==
X-Forwarded-Encrypted: i=1; AL+hErEmFLFxs1JQz7xOG55Bv3LefYJmwbrYksrcgRAXdiTQYtxm9WzGUW6FBGextnnKFyBU61rKaCnnY4mDA8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyAiJ1FhL3j1dXs6vg31TX9fSwSRew/XDrJsPoOsYG1ZQpAw//
	yyNzJ2q8bjwEwCpM3Gg0B1g1rBHYh54hIYaq7PINajXcZJgS1wU+AoWi
X-Gm-Gg: AZFdTZcCsvtMSHATWNGJfaEfBoURz0EQ3dqyde11HzuB31gm0DCX0R3B+KnkmdgLAPF
	V3Yj8PcbHhHAT4TdtbvKI2ykbL54eZS9s7CAELo8yH8lb+CYvEL+HipaSXofpZqRpgJPsCrnMJp
	yWB1mgcfsePBDVXAU3Rn3fEvSfVcOPt3FRWaDpnebIGsWhB95R8sGCt45M5ugNZ9NY6af9VVRoi
	YhrtEXnR5BoiSjWI3kTU+FAHf63lEc0I001nfZ5FIiNiPB0p7CcI36T+7MaT8Rdt9kx+yU2aAIC
	pMIPhoNh3XFcqE97bhy0eiwImRsaDi0mLRnBh6TsTWRw7xhz+T9+AjC8rvbCfyb9RUAO3VIPfcF
	ukjvg/2NO63KUZeQjj7q6Lm5mwG9B3m5Zd38/riZU0CKhjXzLocuqyXwQjfMQK3uPy4hfytUjFn
	44GQiQLL8qioiwg6qkxwVWir8u2+fXlY0p09PwPAL1BBJYVW8xpCyFVOudYzKM3cLI6HC/Dy8Pn
	dqN2e+YNdF9Y0h3sB7etRlyiZ7VFAr/d+H+wX89KGVLKMODJFe9cMJwMayUQw3MaiZLrPmkEG0g
	ptSaIZc4TZclxjT8SlqAoC568ISdjIZzTfiyZA+RovdlHcwd1AWu71QZuA==
X-Received: by 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr2974950eec.17.1797692567679;
        Sat, 19 Dec 2026 07:02:47 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-78-125-86.ap-northeast-1.compute.amazonaws.com. [35.78.125.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm8408082eec.24.2026.12.19.07.02.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:02:47 -0800 (PST)
Message-ID: <6b269c97.4e338e4d.35c78d.8a07@mx.google.com>
Date: Sat, 19 Dec 2026 07:02:47 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: kvm@vger.kernel.org
Cc: seanjc@google.com, pbonzini@redhat.com, x86@kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] KVM: x86/mmu: Wait for lockless SPTE walkers before
 freeing shadow pages
In-Reply-To: <sashiko-outbox-279236@kernel.org>
References: <sashiko-outbox-279236@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review.  I intentionally kept the synchronization in
kvm_mmu_commit_zap_page() via kvm_flush_remote_tlbs_sync() rather than
moving it into __hv_flush_remote_tlbs_range().

Moving it into the Hyper-V full-flush path (even gated on !range) would
also add vCPU scanning and possible IPIs to full flushes that never free
shadow pages, including large range flushes that fall back to a full flush
and TDP MMU VMs after shadow_root_allocated is set; that was the over-broad
wait raised in the earlier v4 review.  kvm_mmu_commit_zap_page() is the only
path that frees shadow page headers, so the sync helper is scoped there,
kvm_flush_remote_tlbs() keeps its existing contract and barrier comment
(referenced by x86.c and powerpc.c), and future arch callbacks get the same
synchronization.

If maintainers prefer keeping the workaround in arch/x86/kvm/kvm_onhyperv.c,
I'm happy to respin that way; otherwise I'll leave the current version as is.

Hang Nan
