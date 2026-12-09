Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826635;
	b=arjWkK/0fVwq0G6HDC/R2zHkNI/smgBv/m9m/mHdR72kQwhVmgYbgH+1Bq/N/mMETcfa
	 cLfBZtzHMUG6ycqAy2RaOySiI+Qb9N4UXoMvAmFaiLAj4qOw3o+1ZREnwic4FL2YyAlQK
	 jeWd8bTocPh6UXLdfB5Pd2j13QSWM+hKIZownQMoUI4O/a1R2mlA2LaLEFYVAF//qekbI
	 QfIF1X+XB+Wh/5JeDpXYT2thphxI/luTDOGQDji/owX8oF6QRg9C+TT75y1tyJlhRvETJ
	 DE4xTMrNC+5WEeCsLILRKaqWo3g1E+oSjem7iWMeq7jUeFz3XJQQvr7fWP7k+qIgXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
	b=EhSrfx6yPRMZspe4Ap4Vd4x/ulh64iVvAPtOmEyU4ZU7dPxXaMu/w6fqUO/Om8zqeRS7
	 uY5+lDzsSb04IhF4MCsZQCWdl4voe6Uf/lprC4CvMGx+EcSpwbVjTuuGSjw9DLdjhtwh8
	 fBU1M/YPHCdC43Jvh9f7+mGY/oAwHkKdMk2qMoKYFKrMaT8uoEeHHRKegcUFvGi6xQneA
	 8sVC4htXeKUNDNjoCuCKLvxwO4YnC7pfU0i643id3clzj/uBnRSwuK/6vbV4tKjWDaIfX
	 0+kuuBoDMZleHD78xoi4nx7oOWayilZ7IFELrC0hZwbWzVgz/b77RZMTX+mJKwTPbJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qosMd9pM;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BF6606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qosMd9pM
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so1377408c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826634; x=1797431434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
        b=qosMd9pMxQ4lmhsLtCiAbtcugpJsIVqt4bxzDbDblNUq/bDhq2b5rCUVW8qB3hy4g8
         DxGntagtWs1F4pKvr4p8inOwMUBA2FhyA2kR5JBcE0lGHGMxw/Lc3O7OOQIyq4lyu83O
         outs5baQFr/UjVR9DQ7c44sIUXjfTJCffyw+Ror+wDcEGbLMx/xhzOSAMONvRCDt/5QC
         909De2YdKGmfaDoyHgM9qsUyuBsXpMPvKFt7rHF3aEyddH/y3ozSD+mvRSqZq/zU0ibt
         n7mX0MMy7ddHQJUhHDDUiXggchuBBbMTyjHsTGwUf7joKWuexVZdr0bJUaxMdolJCeRt
         e2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826634; x=1797431434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
        b=C63ZLXX2kA7KLJGj3IHQukxvoweb5UnEwwYwN1tQH7Ni2430mKqkDI9iXuS52F2Fz7
         /72tP5Xf529IwL87NqqwIekCeyF6wjHnPiiSTo3YqxznFqbDd3mlT+o+U7l3sVz+Xy30
         snSmIREe2UW6bJtenoQJjbCQj+2hXXq08d0RElW5vF+WGt7yXoetKEQqLqfW6bTaKrhD
         XHQA9wJe4rrQIpYJV+CAgNReTAsBnaXP1ohD5o3lUvkCm3FT5cadoqJoAyHy3/EQrPG6
         2Ex+NpzuZKBV5ffDCvHDjspgXCTINK6Cknah9YYPVuiYojASr2tUG2QKvF3YuMAulAUz
         vLmw==
X-Forwarded-Encrypted: i=1; AL+hErERsfDzsagjeKcEv9o8v3Tm0YAHrvdvCmez3hmPmlYteB5tyX7nMdRALorSMxRqLvkVHtu/mZxASuzZanI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKfKT3GhFt1/YSeXE1KRDZIJsSXLCs8ySA1qfh6p/bHkamGiP+
	JfbrEys+KkxZd8WttQ/pIeT+qt3UClR9KJhxGh4EeqrLDc9C8l36CPZv
X-Gm-Gg: AZFdTZdrmZYhSDeyq4tODVKQRriXNPZtdfn32/r6ZNMckgTWdxb/NCYTdMRKoKgvwsi
	vCuaQbDCk7/dB99nZiVnu24JCRTq1IcfZV+YoWDvt+QhLyBrwf9z1iVM1Sf4bMd7ivRWgnApe7g
	bD98yJYHUoW9UA0Sb8cVoFoFoZ3DkOAIZXZ41MMO2H+tJ7oCNjIGpc6wwQElBc4/h9GQ4mHFqnK
	FDDqn9hqVVaN6TUnS1QRLkG1/ABImpgw5f/XUl1TqdLEd+jCXQizgeEVPMnUqSNSRSCW7KFnc62
	eKzBLO0NnSg1L4RixxpH0AuXQg0UIRDrJV1K87rC1rpQ8pp9xMtNGupG/nRvW+ryyPjMhTnMmGb
	8s34wzwyEQWt48myfH/yMg2tp5WXoIg8KZdg5Qc2zSDAF4M3h+/enwsxLotQt/8IlEgbkQdxxC5
	7QyPE3KMOwGS4qpsP2wSitdYIkqqitidCuU5Gj+0MFe3omQJ38+VJgGqrOdnH2Q5iG+r7L/+7r8
	iMNh2ER3XlyaSYc2KTZvV7BhReNr+19qCzI2Kms7XbzehWfHVSqzPVa0IZwkcX9Esre5dcnusjs
	A8RvviKaSWTecNkjMkY7+X1Ugza841kcdvBlCX/H5Qkh0p73yE0=
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389bc42d827mr3168409eec.2.1796826633582;
        Wed, 09 Dec 2026 06:30:33 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm8410160eec.20.2026.12.09.06.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:30:33 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
X-Google-Original-From: Yuhan Ren <Kh05ifr4nD98@gmail.com>
To: Vitaly Kuznetsov <vkuznets@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted() failure
Date: Wed,  9 Dec 2026 09:30:28 -0500
Message-ID: <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com> <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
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

From: Yuhan Ren <kh05ifr4nd98@gmail.com>

On Wed, Dec 09, 2026 at 01:09:29PM +0100, Vitaly Kuznetsov wrote:
> Another idea here is to do the same thing alloc_dma_pages() does: try
> encrypting pages back and then only leak them if encryption
> fails. (Maybe we can have an API which does this combo?)

Thanks for the review. I did confirm this live on v7.4-rc6 in a TDX 1.5
guest (possible_cpus=65, failing the kvmclock MapGPA with EINVAL):
unpatched hands the still-shared page back to buddy where SLAB picks it
up, and the patch keeps it out of circulation.

I tried the alloc_dma_pages() retry-encrypt idea on the same TDX boot
too -- set_memory_encrypted() does flip the PTE back, though tdx.c's
nr_shared ends up off by one (32767 vs 32768 shared PTEs) because
tdx_enc_status_change_finish() skips the add on decrypt failure but
still subtracts on re-encrypt. A shared helper would want that sorted
out first, so keeping the one-shot __init kvmclock path as a plain leak
seems cleaner, at least for now.

Regards,
Yuhan
