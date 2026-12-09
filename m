Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837212;
	b=CI8KmHAURUC19OmSABgLfvNiwi7DYJ1Az2KvRwJPJ7fvCI0LbGf224jS3BCBTO67EHlu
	 sThV3YVAPvlcIYOxWQuOusuQ5RGD559rwsfiur4qU6YWdPMinLXzi91hEZ6mdNPm4OpvP
	 VC9i4ZCP/NsdCKd5KKNDMhi/bwEcB9tUwdqExdaWyX2ioHMD+M4XdIeSevbedsZeuv+Ke
	 66Gv8M6P+N+AIaDfGPsRdKAPJhrnoyfKMTSGBvHJfWm4mVmB3FIkNSoDHyoOTZFW6+P/j
	 zxyes5hMp/aPApeSiqTuxV36tPMb/1pBzguCAIC4rxjHNV1f5IxGyO75EOGOuOXQhmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0sf3eHWeWbT4YT+0CdZwDVQFmg2Lu+jpEuJqjZeQTxQ=;
	b=4/NkAjNw/YnirPaJDXGQIs7HbqJ+eG1BasDOnWP7G7JWs+yRHz0He1oIBZVq3aFPzMTV
	 bwxOSflehfDfECGR/a/+8iN7PYbyH7AAqgdHDOf3gDQtwmQlnrYkcY9tbUok1ApAIqv/6
	 g7jiPgObrnC1k6YqLFTUdwTH8R959qy7rG0H6u003E52kbkkt7Ow2ZqMT9eRuxR2QBNuN
	 DQE7Sa/k/dbKAf0Ie9FeBL74sBWfXiT/uShm3Tz+LzL/bEjDlxyFmxyrXHwZahsS2gPnx
	 BDVSS6mJ4dUsqW+/bgrIasXnDOkHM712UUfo+mFkuSPTCBkO4AB34rPkhqy+4CsTVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ4IJIAC;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A442606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A442606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ4IJIAC
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so182445c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837211; x=1797442011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sf3eHWeWbT4YT+0CdZwDVQFmg2Lu+jpEuJqjZeQTxQ=;
        b=EZ4IJIACC9N6ndvxihL4OSpNMzGxj4MbYuBQjq6k7XcKLhF7Mx021HBD/zIw74AiJ1
         jJX3E7sP62L9Ww7hG20elBXsrjEq1X+nX7mg8sWkl4/JDaoWexxVhiSyulmDAf4x9URG
         0AqqarZAoeZAumTq7I+nKfMr5RhPBCfi2oTMOsvbkBGgF75GNVQbM/dQLmiDgVhcSrq8
         cL8g2tHqhMd/MrcI/M7NMCDSrryTayHF6gbCW2ELpZDjRAyu05FapIeL3FGV/jD3HC0Y
         bfDwzcQqv6JzK9AMmzEKEI7Cx5uEohR3ptmm2OhIPfgKJpDWieMpbbQ2/cZEnzaS8fhr
         n3lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837211; x=1797442011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0sf3eHWeWbT4YT+0CdZwDVQFmg2Lu+jpEuJqjZeQTxQ=;
        b=U3NfiO8GsXjzP3D8uRgI666YAs4mYr5HIAPwu4yuM0qtOsS1O7JY+C1ckgjZQ50y+4
         o12EqCWI8XofAtyCB3WlP4aK2uFFFeVZcJqe/05VaR3QGhVWtshN+UV3JiRzklwZd5hP
         xYfDQRmyZccumeUl3Rq7AjQ8ZEX7h6rXJAzZTGTemh8oU+aVxbyVnvx/aYRvOBLvzPgt
         AA++C86/3818KVhCCkk2Fj9fdZK5gBPojPMVxgngQAxgUvVSXAq6w9pMR2ttT6mPcPmu
         umWh04jkjJZ5QlDn3dqJFFd/6Uo/qUfkUd2epsXltL0lIwQgFvrA87l906/yWh4NQtTl
         EbWA==
X-Forwarded-Encrypted: i=1; AL+hErE22671J6wVKRt/U4YXgsOpY+gnC7Yoh1nEycx4W41Ct7uPBmH5waAqi0VYkaSRnfdvfl8vDmuHwHYqrBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I8sfW47LVS8jgikXOUwiQ8VE47altV5amIS5tp6VhPDjl7UhC
	aiMbI59Ob81BglIk4wSJ+oq6DUSP7k7aUuQ9C1yGZHUKAuvRv2deNTRAsWz2kg4viFA=
X-Gm-Gg: AZFdTZcLCfO+PWlJhgfJXRWX0nYmiKNJWID6bkKb2YMtI4r9UuP6G79XO/iUb+RVNEu
	XqXhmrWZouMC4aZXl0UneUiRUSkauIzVOIXRFdDVHdAMi8tWPaK+fFHO+7N5isHf+iMQKw/wq6t
	Y7p7Lt5HMAIrFSK5HyoIoRuVddJY6EmFP5kJ9oqONpmwZHuOtX/6s8/PEesgXc/C5MLkCX2jF6L
	QwHyTyL0WEvthKQHIAMGKYWJ9QLixV6ZS2mtUjBKxwb0U01hw1Q1JZXhMubNnfPNb2AeaxMxnFx
	ezTDJA6EzD7lDiivs7AWxM7lHwBykoze0bVsZ+KY9NLLUA2O5NJnn1McDvr73zU0FPc2wJ1Vpp7
	rlfftLRNTJFrgHEZM7aBnnKHDxifE4YO8LcFYHd7UCjyuU/lm7OtZ8qGCo7o93FFmpcXttO1V6K
	BFlQQM31IU5PYL0+F5k+KwdjTg6Kl32hqYmoZIi0PTbk7ddrsGNCen/X0956nazDFds1pJti30a
	Ld5wmvS/ekKJB6TfLzreyD0bPL0Y9HzkOo0TEJ0NTZ6lrAQ+wBpLO2XH0nMk0WGHc4r/LjkiQxh
	njZDnvuyelWmsLO87kpscqW3gRL9JO8y5JuTse8Gmdz8prwO0wjuaUVO72L8Q4P6zYdwEjqd8aW
	qClZ8gtA=
X-Received: by 2002:a05:701b:2219:b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b5fe84e71cmr2507181c88.23.1796837211203;
        Wed, 09 Dec 2026 09:26:51 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm9484145c88.8.2026.12.09.09.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:50 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
Date: Wed,  9 Dec 2026 17:26:47 +0000
Message-ID: <20261209172647.2449922-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axlKAkcgzn_DZ7El@intel.com>
References: <axlKAkcgzn_DZ7El@intel.com>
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

On Wed, Dec 09, 2026 at 08:30:58PM +0800, Chao Gao wrote:
> Thanks for the patch. While looking at it, I noticed that
> kvm_is_valid_u_s_cet() does not check that the value is canonical.
> Maybe we should add the check there, which would fix this nested
> consistency check as well. It would be good to add some test cases to
> msrs_test.c too.

Agreed. The SDM (Vol. 4, Table 2-2, IA32_U_CET) says the value cannot
represent a non-canonical address on processors that support Intel 64,
the same wording as for the SSP MSRs, which KVM already checks on
WRMSR. In v3 I will move the check into kvm_is_valid_u_s_cet() and add
non-canonical U_CET and S_CET cases to msrs_test.c. The host-state
change stays, since the common check then covers the host's IA32_S_CET
as well.

> Also, I am not sure why kvm_is_valid_u_s_cet() has this check:
>
> 	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
>
> I do not see such a requirement in the SDM. I guess I need to run some
> tests to confirm.

I could not find one either. The same table describes bits 63:12 only
as bits 63:12 of the bitmap's linear address. I have no CET hardware to
test it on, so I will leave that check as it is.

Thanks,
Zihui
