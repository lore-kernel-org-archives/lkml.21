Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681935;
	b=hCBHZl5dRygp9bFE93iVu5W9JYDv/cIrJfGw2SLpRfduEIDBR9vzN4hfREzNirO3o+kx
	 bPsXPmCJLOoGE4khEO1tI8JTTmjpoarezhizLRVVqIFeZ9Coss9VpJDJsKBE+6iAB/aAo
	 fq7fpC2kjFP11hmLkYCV/x/tZ+/wxSKov2MAkq5vllmQ87xF2XYrjzyO85ACm2cn1vvb3
	 lGHpVYslyQJ5seI2e8pjZBXgKtMoKiZK8oR4HxjKlPhvZWBP8soNEMnmWuM3K0m2Wo8aC
	 /S6PXTtoS1OeQTXwW/U2Vf0ys3LvjBsLhTTt63ZgRgLGI39YIyPZ/NgIHqefvZlrZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g4GTCogE5ZipLJZdRC6gSRtILXmYbiP3AKelEn/ZaI4=;
	b=wYaY9fkLk6lBskUaMJbefycovokA5AcQQAPdSE6CWxSC5LOmqn7z+Hlmxh7PhKbZDlK3
	 sDazvnXW9wDZxJ9rNMCjbomFQdrRaWYXDVmqfH5oLi0YiwqtJraAOT3W5Yd+fWZP/JTEh
	 I9kbkHoWjYrG/VqRrCYf2e8cXAv6NMwaibuUh+PnMdYEgtOyU9bum65l+Q69Enn/Fn8ti
	 24x0C1rBwscFnN/iMEHoZ8TxBDrgiE+Jqo2w5wRvxEnlDhfRY9aGYeo4MoZL3yzPkxv88
	 MMCjmfY9TzSliXJ0rFq/Lc27b05E+SKpJsCUwjGYuozQYYPPds6xSa340P6x4anmjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGRGxM8x;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9E3606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGRGxM8x
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4498208a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681935; x=1797286735; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4GTCogE5ZipLJZdRC6gSRtILXmYbiP3AKelEn/ZaI4=;
        b=BGRGxM8xcGR8GamxB8vMS4MOBoHul1Y7cbWbzyXmY8goeZJMVLfIPi6DaKcN/6VQhi
         /kjZ+xTlBjiks7NAEDP/A8iukGvw7i1ttrZjjgMaDPmBirw35dLSW9AtefpP2SQhQ8RU
         VhrbKfa1sekbs+52AUjADs5zri4juN8us0GRyHdZOrJf5yaB2HMjMEDh4FRsFdUcnAF0
         zIUDTX7dbiUHAteqW2S/Y8IYYeo62F0B5ICih1y9UDDIN3UfUxOIMBY28PUYffdQ5c5c
         oDBk3q6rHBnjwzmtogZju5V2+wjP7vTWHdt9gKUFgyf0sS+1b/Fmm9fW1G0bWTktMwgH
         JchQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681935; x=1797286735;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g4GTCogE5ZipLJZdRC6gSRtILXmYbiP3AKelEn/ZaI4=;
        b=H3gbaKezxNXMTrGiWII/2em1Fd8/MSyRfqziXGe6VSVqbzncMBJsxGgIKr3Sal/v10
         va3SPzySAwgrvkSpSFTyrP8pipUbC/mcJgC9V5JHdzadwOp2hgJQc+fuQAbZdR8YCJZO
         INu6RQxnrs6HNPrrHKg6hQHIS+nTIuvtJcYhbPWixSCGu6tXkPOk94n1Gg99EmZOXdsI
         c/aMtqQHt09svqcaJIhosk4D4hQ1jtizPz/CxTbAM+I9XlXgT7fg2UCiaL0xBcok2Joj
         JxsM1oF79rFw+XCh8sU35vmisS0f90rjidg76NQWN0e7P9sbZr+mhZ30T4y3Q46xfWOk
         j8YQ==
X-Forwarded-Encrypted: i=1; AL+hErHHXNxyui01Dj1R8pIrmBhM/bL8hmFy+MYigYorUpBKWtvxWxGWO8/MyulYpznRC5ETLO7IBcQ3C4OCQZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkiKnllffn0ayhpZSA/pn90ov0vmpqBDl2tysU8GdtN0twUN8+
	RdfKwfDLBrqCAgcAAAwStzYcmgY6KwppgPcG+EohN1evzw2zAcaTf9gumu9y5hnWP8zoOBObrYA
	fsEC9QA==
X-Received: from pfdr19.prod.google.com ([2002:aa7:8b93:0:b0:89e:21d4:190c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3bcb:b0:3b5:dd3e:91a5
 with SMTP id 98e67ed59e1d1-3b5e067ec1bmr10752601a91.33.1796681934720; Mon, 07
 Dec 2026 14:18:54 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:43 -0800
In-Reply-To: <20261112000200.3005587-1-jmattson@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112000200.3005587-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668146203.61027.17213546914473919353.b4-ty@b4>
Subject: Re: [PATCH] KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 11 Nov 2026 16:02:00 -0800, Jim Mattson wrote:
> In svm_set_msr(), writes to MSR_IA32_S_CET, MSR_IA32_INT_SSP_TAB, and
> MSR_KVM_INTERNAL_GUEST_SSP update svm->vmcb->save.{s_cet,isst_addr,ssp}
> (which resolves to vmcb02->save when in guest mode), but mark VMCB_CET
> dirty on svm->vmcb01.ptr instead of svm->vmcb.
> 
> A stale VMCB_CET clean bit may result in the loss of those MSR updates.
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
      https://github.com/kvm-x86/linux/commit/329e201ca10a

--
https://github.com/kvm-x86/linux/tree/next
