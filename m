Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681821;
	b=2U+pBsoklQMLdrEpSepzgGEgVR6LlJVKUKq1IIyInl8afJQACmnbYiL44T5WHtqSidOa
	 pTWPvyllG6rMbqtVU82zqigfWUaoxlDp94433ZgOwrhALPDWkefZCGcLue+gYLjk9uAJZ
	 2PJq5kW8hAt/lRoDhYTrWmFwf51UVvn4/iYtXOYtFCYUatD85zZ0bGGiG+y41j8SUtmMG
	 Jz3wBiiRqmthyRgeCB6AhxhbpMOWnLSAoJjaVSi2ikqzKMI7HHduOCg2pyZVisJdmsaXE
	 hftJE4Gec7MYhDJXK8cHbLTDC99l/Fjca+OJixc7Ddfvbk6FZ1UxSpTVUuogQAVyxjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9/zGYsQcaSTPoXKEtRzHnOIsbRrpFEwLyYapy2IlnZg=;
	b=lqXHg5Z4lx2ZJER4/Iva+bEUDmZmv8oKC0ni5RxX6spY5Ei/qTmZh0qzvEDGGhOEoUQq
	 78k0gUT9nFaBgTxrjnHoX33RXp0tI4jQx1VVMN3WFYNfkrn1g53Y/iCsXAlmjIoP6m2wG
	 JJPKcOQysGpOZJ1TUtM5WnPDqDsUNy5tdWWxzUZ74ZZQyZ8prrW83NARCQbDdaJfK8VwI
	 kIcHYpQ2+M1gmauy3TkcS/Nk1gbBUegbsFf8cIaVfwaT5vpd/wyAx1DjRy7qJLdQ9cZBz
	 iVbthbLfrcs46dyz6Feh1MGrqoa8qjL+v9vi3Nj76cNs2f722dCQwxNGWGzaWtrBEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QkGsJcS8;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658AF606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QkGsJcS8
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5456419a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681821; x=1797286621; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/zGYsQcaSTPoXKEtRzHnOIsbRrpFEwLyYapy2IlnZg=;
        b=QkGsJcS87/LfcsMqnrRIm/YHYB2xy9a4U12CO6CNtnEPNr3dvtWiYfooMsbU95uknR
         KWi0nGqxQPMtd/rhRQxeQjx5xb6osiyLsnWJ64+PjxyyzJJBqxORIXaIblss6YD2QvkU
         RM6mlTCBmx4ZhMkjAmqGMvZykEezzlCxJ9zOD/4+bjPHsqMBI83pYXDS0DL31hto7lw+
         +8N9NKWhZ4BD07he4r3yH4A+179aAueXss9eTaVdrdvLwj1oQ7yLNroL2HDjsMcxhHTf
         ATQUKCdRvHugCU3dDY8NADkyrGJlMjN33ClRqleRn3lzlndNai6BmrVexM8FqMMJp/fB
         ZeCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681821; x=1797286621;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/zGYsQcaSTPoXKEtRzHnOIsbRrpFEwLyYapy2IlnZg=;
        b=l5o+B5p1aZCt/IcQXmljClDsM5gQw+rk84KNqzmudah9tgvhRM1/3eE20N/SCmoCS/
         Sm/5TQPb0qG4N/4eO5kt86+lXUD/emKbArtF6ZvlyjyDYolI5mLYI/EzdZxYJoBm5heZ
         7nDpM5WG816bmJe90OfD+ytAFJa/0NbsfvOmUd/Sqc6BBAydj4jIHEuja+jMIx8OIDxl
         iyiXc4gbUutQFSb/ilbmQmYzehWuh25OEKpS5MO9ZaF8uHZrAzO42ghQbZLbaCapeMY1
         ylQjAlr7dECKnk4p/PWotfgq88nPWJRMxrpZIOJuACpSmQ1LvIetmCZi3a/5XW5BHx4/
         YfPg==
X-Forwarded-Encrypted: i=1; AL+hErHVlylsfKJnVpE3aG9jrnTn3PtqGd3V1uySCxJIFLnhVv5fark8rMFgYgtLwm+USHVPCzmNJEfNuV0iepA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmVqUamg2mIeOsAPEpXLICDHpLbI3lr6BSiwFHqAptfTyig/tP
	MvGGP1dh1kiBsNPpBYkat1KsYnLNE4/7ykMCRGAet4mUa0jUUyX6D7eDZSsiNltLIfPAVb1XUrA
	ceprZNA==
X-Received: from pjbmu1.prod.google.com ([2002:a17:90b:3881:b0:3b3:a2d4:ce8])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:584f:b0:3b1:ae88:5c31
 with SMTP id 98e67ed59e1d1-3b5e0692f56mr11018509a91.43.1796681820606; Mon, 07
 Dec 2026 14:17:00 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:24 -0800
In-Reply-To: <20261202052754.3170526-1-yosry@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202052754.3170526-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668115317.58077.4920571211552349159.b4-ty@b4>
Subject: Re: [PATCH v2 0/4] KVM: x86/pmu: Always defer PMU reprogramming on
 nested transitions
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 02 Dec 2026 05:27:50 +0000, Yosry Ahmed wrote:
> When Host-Only/Guest-Only bits handling was added [1], we went back and
> forth between deferring PMU reprogramming vs doing it synchronously.
> 
> Deferring all reprogramming is incorrect, because on mode changes (e.g.
> VMRUN or WRMSR(EFER.SVME)), this would only update the to-be-emulated
> PMCs after the instruction is emulated, which would count the
> instruction in the previous mode. Real AMD hardware counts instructions
> in the mode they retire in.
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/4] KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]
      https://github.com/kvm-x86/linux/commit/516ae3c94a8f
[2/4] KVM: x86/pmu: Recalc PMC emulation when deferring counter reprogramming
      https://github.com/kvm-x86/linux/commit/a75219a80cbd
[3/4] KVM: x86/pmu: Always defer PMU reprogramming on SVM nested transitions
      https://github.com/kvm-x86/linux/commit/a91966fe9f2b
[4/4] KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in svm_pmu_host_guest_test
      https://github.com/kvm-x86/linux/commit/a4802359fd74

--
https://github.com/kvm-x86/linux/tree/next
