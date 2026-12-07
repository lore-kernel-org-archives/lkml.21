Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681940;
	b=W7AUKsyDwC7AZ+qjwJxEjE53JRi+IN62TMaCdEmNM+Nw7+mkDiU3gU4xinFDfIOiPqYI
	 OGo7EA8HBaobOS+GrnCHKo+9zjNvo75pUjbP85jcWMqNHUwgpoeWoniux/BMFwVkU4Bzm
	 TSX0Q/ZK9zufDvnCnXpPQEje9AhGGgoSFNCS7luQdmWWE1oB6OyP0ja5IbjfQae+HqnBR
	 /epgUIuuD4hRIOkafTTHeLcPAsRMd0lPu1nKJ8rIRsgzpd6Kvq8UliExHjdtK0bZnlsE4
	 iK4PuWs47dObfBwuUr+5ArJ/s0UqE8N8PQ1cAQHINErZAfJLXCGeuDeyYvKSJR5OT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6Q6cQBvzm73zY52wnb87BCfjZ458QaXsakZzrhX24Hk=;
	b=juLpaUPAteUYB3se53Yj/dcBHMlpqj2McM/hBGKibWmuds1UUwt4LbC4Ili/L395yXuW
	 Cje4LcLU/K9Dy5RahqrOWyf7VBa7UmKTrCwm+t8ljEjoOez+rG/H9pMOIfyO7jAWqgauL
	 PB2SbCF45DttRXx/0inSQPXjAOqALFGBHaCJY0uKbx2USPhCRxi8a2nuNA3KD59W3U6YI
	 6ebOE44m0xTri2ikMYzcp+WGhf6Re0KJNyVjP9M2T8Mq34fpRaB/6oOS/Q4cJA9DPTjm8
	 ZujPTm0Na/Jx9xWKirYuiJusYlikAjgZI5EhPIyhUHydIx+LEomtpXjdc00yVrWpvhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k4BLtIIU;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637F3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k4BLtIIU
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so32951115ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681940; x=1797286740; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q6cQBvzm73zY52wnb87BCfjZ458QaXsakZzrhX24Hk=;
        b=k4BLtIIUBNdqYGJpC8hgF9VTmrl0ugmFLVUo8fVaoasD4m5A5L3mIFs6khxZjX07Yy
         ddbWAr6HEJ/yRb46g8DaZoB8tiJXg/Pp7w4Imw8sMSJvznKD7N8NiARVi68wbuHb1bHD
         ukWc/VdRQTAh3v6zCtYY3i+8VehrdiqSWviOlYakDovmLVhy5cXewpBYNkyRMJBiF6Ez
         73q0oEbmJFCuP6yPESEIRLfQQ1flOhk3KNGFyeERwpBW+m8aPBaDcafi0X/bljgMimTr
         3ARi8fSGYOfL4xwArigdD0J14c/FSy6DHoyHF/u5CcJqwn33rxP2Ax480fS6QJ+04yHE
         yfqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681940; x=1797286740;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q6cQBvzm73zY52wnb87BCfjZ458QaXsakZzrhX24Hk=;
        b=Xnj4m1PLsHr1p4pTZTcPVIZwiAMBcWXg8eKyI+23123bRT02T0SuO7Qrup5247XQqo
         MHg1vTZF9RMAKsoaz75XWoG7E+ZUm3YbBKlINgVl3D0NUoQWYLtE20XzSsKQ7wq3Gy1C
         cIvt0fchcwHD0RE7/FRdyo7k/FtMUz20OyNn+9QpGfvrwoQOodJx+eHIlL8F5t6f5Xzo
         ODaj4SOnim2Nte2leUBZnsq41nVputWPq4oBRyvVY49poaa7Y9dyEY8G2w0ryBz5metf
         irxE0Ad2JtSQIJxAsGOXFF0KH5TRRSIa0goJlrRThtvFWY5YMtW0OfMUbTCftj1ZNz4H
         CilA==
X-Forwarded-Encrypted: i=1; AL+hErHFrMW9b5/2VD4mj8/TK026+Mnh9D6T7TeKWS/dMpMOELHAExm5jxl6e9jr5k5/+83F1a0xBCPqXyPGf0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrNyU2SpfUzuymvCI5EVMg31GaiRzBK4rte0Tq03qAIH9MvfMf
	sGFVrAw+28Ic7qbu83uwi7JDtLuPzh/JUlNWAgQOH7iaoJ1SiI3LbdRRnujBZGPv5Rv5oHOnWHF
	R7kkbIg==
X-Received: from plrj13.prod.google.com ([2002:a17:903:28d:b0:2f3:fc8b:61df])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f641:b0:2ec:ff7f:6f1
 with SMTP id d9443c01a7336-2f1ba12d050mr123936715ad.11.1796681939673; Mon, 07
 Dec 2026 14:18:59 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:45 -0800
In-Reply-To: <20261118233719.2101265-1-jmattson@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261118233719.2101265-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668132622.59621.14625856521787082113.b4-ty@b4>
Subject: Re: [PATCH] KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for
 an IRQ window
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Wed, 18 Nov 2026 15:37:19 -0800, Jim Mattson wrote:
> Per the APM, the processor takes a virtual INTR interrupt only if
> V_INTR_PRIO is *strictly* greater than V_TPR, unless V_IGN_TPR is set to
> bypass the priority comparison.
> 
> In svm_set_vintr(), KVM injects a dummy V_IRQ with V_INTR_PRIO=0xf to
> trigger #VMEXIT(VINTR) as soon as an interrupt window opens, but it does
> not set V_IGN_TPR.  If V_TPR is 0xf when the window opens--e.g. when
> CR8=0xf (in L1, or in L2 with V_INTR_MASKING=0) while a TPR-independent
> ExtINT or userspace IRQ-window request is pending, or in L2 with
> V_INTR_MASKING=1, INTERCEPT_INTR=0, and vmcb12.int_ctl.V_TPR=0xf--the
> priority comparison (0xf > 0xf) fails, and hardware masks the dummy
> V_IRQ indefinitely (also stranding any VM-wide AVIC IRQ-window inhibit).
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window
      https://github.com/kvm-x86/linux/commit/985f2fff3ee5

--
https://github.com/kvm-x86/linux/tree/next
