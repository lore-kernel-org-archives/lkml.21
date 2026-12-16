Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395128;
	b=GaSUr7JYZ/tGQRKar+C2OOUs2I2tGrJlCdeR174iHH7IDge7iKv6EcWrxpufWC6x80B9
	 im1lagjn7CZEijawJAx2XyfPXWJKSooIPWCOCtkDtGBFilPbMlOPoWQiS0UjtWumH0QwD
	 Y15NCK1j7e+RwkCJqO0HEbRDcCk5rEVpWXld+QkscuNnbT0FmaR/Ap6mJjPkz20hpMIi4
	 XZoQQ7J1wBlVyjPPz31eI2BIIBhCfFFK3AE2yYQB1JnKCvg5AQTaCla3OLEj85ZnvEhXp
	 8F4HoQ0bvNQK/UkFuyPg3kdZdm9h7ZxtRDqL/KWvb6AkVJmEJLIVyXI0DCaFTV5kH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Reply-To:Date:
	 Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pOtp8rhWMMOrDVB6UmSnwFjt+86qHS42cPlIIdbNk0M=;
	b=P2SiDo3gxZ6xomPc8TXwAr7b4/RylerYhENh1ohlyWF1SnS/IhrG3r6jyK8JL4NJTnYR
	 F95rND7oknvuzRULlIYbc1TEoiVt534qDdo5/k2E+f6VVCWfQJHSQy+6YVpM34hScTEfS
	 bfKRF8YlBBohHvKo1A+xiJRQidlrtHLQGxdGZ8xJGvvf0k33BbQrkUXcAEGeXcmmeh9h7
	 noJ93n5tGKRYZWCeyr0JPD/1FytKh2xvTwAxdxljjlUlr9NuPCerdTRLVB39QGLVQ842D
	 gDLDBBkrZ7U+qOevtFFPOUAi0N70+undMG2+7H3vMC2CrJB9jpuV4lGFwacuX4eJrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihXCiztk;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A17606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihXCiztk
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1351546a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395127; x=1797999927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOtp8rhWMMOrDVB6UmSnwFjt+86qHS42cPlIIdbNk0M=;
        b=ihXCiztkcLEMagFsNskWfSzqiRRIBnmRZ1l2lxdPSMjGf3iN2W7p7uTH57sr3a5SXG
         3Bx3cFeq+z4Em+7uIbfkxjzQbPz50qRpXKYwpUcDlfqILsCRABMxYrMQMmtKJMd+eoik
         w0MTLsjeensf4esa2/w3Fjw0U7gRS0EUUh9iBzgU5o1MmTRX/8QiCdrlZkwM7MiKFAud
         AiZN/ZSLT7JDW4R9gJ/Cj/Bszp51IRhV3PORwMiH9ig4WUOwWqzA+mPvT4rUPKqnpSct
         fU7taV3xikq4+pmV+lNHz36m65Pq3DktI1Lu4IWN0BG3uNcqRJZx5pleJ+KEj99/UHE/
         oOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395127; x=1797999927;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pOtp8rhWMMOrDVB6UmSnwFjt+86qHS42cPlIIdbNk0M=;
        b=tZGD3nWpsYfwPGYtkM0bTzCRMnkoPG/4YYHnNYz+MdvEnhIOTVIM+jGmJChtw2Lt/f
         BZGH1eLi4PFT2Tl/lj+F2926jguqxxuboTQ6POT9iWVTNADS7IMfICgzYvxeIj+3FTEM
         B2Mmx+KG1h9mCGyHb6zSIwB1iEBAndDwYBNAwgGGMTsvWqldt74aeOIeXKFrz0G3USb/
         UxrZL8IMXOD8f4BcL8S6I5aOrObNuFkcn4jrTxW62nyRrAXPMt9360fJVlv+iZk1+HXb
         mmfIg5vUF8B/MD34GSxgoi0pwFl2OvnWKC6ViJx/CGwbvZNUX1O5W2mzHQ7wRsj7J3Ft
         hRgA==
X-Forwarded-Encrypted: i=1; AL+hErEtVZSeQXiyBP+5r3OaysN39AJe+LTRag0rSAXsl8iiYN0Tt24nHvKIpjEhKjUsr92cO/lR0oWNAakYX88=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdOwYUbJ+3/cheWwrf9YkvPsJuydo0SSadZzBRWofvfr6wPjDj
	vuyFyEJ0MHG/F/kpyFamCtjTx+5Hjq1U44rMeZAP9lfLsl5e9S+Xe7exHkPaH85P/ZGrRxizKZG
	ACtu9xg==
X-Received: from pjst23.prod.google.com ([2002:a17:90b:197:b0:3b5:35ae:2317])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:54ce:b0:3b9:4cab:8d4f
 with SMTP id 98e67ed59e1d1-3b94cab8e38mr660431a91.3.1797395127063; Tue, 15
 Dec 2026 20:25:27 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:18 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216042525.65520-1-seanjc@google.com>
Subject: [GIT PULL] KVM: x86: Pull requests for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

Sorry for not getting this to you last week.  For about three or four days in a
row I was *sure* that would be the day the vulnerability bleeding would stop.
(cue ominous narrator voiceover).

Nothing too notable this cycle, just lots and lots of fixes.  There are a few
conflicts, but nothing major.  Details in each pull request.

Thanks!
