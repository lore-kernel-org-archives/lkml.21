Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778110;
	b=D2M45TNhnc+5dHHwT2TfSUFPSAXy+TQG7hRzjZRfuqO+6DcRIQhYBsVCynphdrCyP8FT
	 Fjr9R51tsStTlEzgK3s7XZEfMxX6liuruQgpatirjS+l9heXTqkS2GZPSYL1pGynG0Yp8
	 21FIR7cJnmPYoY2T7lZ63ukUfIj1ThaBrATE66LRUkcL+gzaotDQ18O8dEmBz6iCT5Lkc
	 NkAHyRtk9YHMvFDlrOv895WpcpemA4M/JxYQsVQe7rsCtVb62oo/SobPnPLiaCOg+a5Sv
	 PNHnxeEBsA47tByf6poOfjrA4WhLoKjFveguLlQKsVi9A33vGWoLIgTAZsAfA05Ljiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
	b=vKKgkhUOEf8w1A5My9Bc5E5Ks12aPgKeCky7onEYytfK8Se9hI/P8hqy8RfcpRMDCgF1
	 TI0rWXbf6c3n0chOny5/bT7sD91vjPFFhX/SWXl6Bnm/gQQHfO5idQw+ockvATwxA5PRw
	 hHmEdB9tTF0oiFFgSzpFVw35IDwIwSwnT0sKKZ81ZQFban7uB8JCPxoIqmjvMci+wSKeb
	 qckobk+ipTvYjmC164MaH5oNnFceUseCGEw3zG++bkKrezfzns8Fykiui4a1Y0lJ7gaky
	 TCBm/QbTnXZEzNU4mO/IqIxRCpB+aklfAefZSqsjFcP7VptR2bp8dr04/l/RybYy0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1474606A682
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1474606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56078cd1033so5572061cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778108; x=1798382908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=QsTTgaR0AsgYCOnw+wdbjRU1Qt2yT959CRaQPTZAMmyixV5fUUzAmafMoQYa264IgY
         OqyhnkVb2WyfvuMIzh4EC4IATcbEKeZueHx+ENU6Z1WUB/6GZFElr1jF3OAnb7Z2F6cZ
         Mqo+e0cIQoNC03Q5K6X97SynT6TloDC0vQDn/KNNE/pztibEBwv+jnX8qIFtfypkYeUu
         TkhkKmatAMBDx3ocZf4lJYAqEgk8ZR+fd6J2SMwDC9N1OiSO7UcctxMkqO2/Jhco1NkC
         YOz/Jmm+v80trAI1xJX33kkNWYpVtAxigirUB2A5Fzog4hQ2h9FZj3+BZUlhwJ3+JmLL
         Disw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778108; x=1798382908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=jGkdyAFhf9Jg0S+19FwFbwA/BKBZBSVl3QKcqPs8QK4Z0mwMmc5FevWypQFYdqWX1H
         3GQAQQzBuSfZH4W6FpOkqF+yMTRi0//ly6FAVhpdOz3ktOBkpIQWPf/1hTd3Tp+TYP3Q
         iZMqzuJ9rMjgtSzhFj3d8z3wfd7kVgj/rlb9lkfJXhRJmt8hnUPG/y5vZd8EFzLE6Kmx
         R4SEdA6fzb2HuEP6Tq+AWOgHYdcD+NzFOg+j5ke7s660NK0LWdY7fwoqF67mVYTQeNnn
         7FrWqxCurYVRclxVpGHTtWi7nHQ5P1tMo834jfwMYVLR4H83xBcp65q558fuZ4aCMt6o
         MnuA==
X-Gm-Message-State: AB4q+uH9wDajL5CwFgXVBmtiOul3JAfHmAbP1CrXMlTX89h71FoPqcSl
	30Q6/IHJNvnfjESnD1SqY9HkdHZcRlj9U4ZVO+8BrtqIGVVn7GOmol5T
X-Gm-Gg: AZFdTZcwWhLVeHxvIZGMlEmmiSrNH3S4TKVBamb5ceIoVr7qbDe3NRBtIFnDerHEFIi
	DGa+qoObf2cgRqZ+3hrlGaIlfs7SqcsolPZa37myDsbgpDVvP3fj4jSLJdJuIx61+5jJQ9jjAej
	eyaZpVrrzW1rufc/Tyu8JZCWmw3/exl/Lm2BU4lrl4PuMORaBg8DrSvSEtH3lXK19JU1POim3uY
	1yUErkoLuTLvgILJ0swlFdq+DmmkU5Wrgwsf/rL12ZFK6llg+NYs2d+iOZQZQfi6RkXS4s1+Ohl
	038jzi+wU0980ZtzB+zzuyKsREHiNXs7LnVWHuA6uBV/kigDFeMTNbX8Ye9sc4X505XIJ+9IRw7
	OzAQcwXE/MZFVJ2GaCiiR2H4CcnCnC2qwLxBiShfWEYghNbp8AHGpT/OSBJHI2X+FiqPJ1n6PaV
	NJ63aiMls8wVSe7k10UJSGDZGTCk6J+Im5RjPNIt32aYr2FIGLh4PasiebMsKFmPaFn5J9huMHe
	1LfUl4t49MdttLKHqiUYkSkB3zpXzE7o/BQQTNPrXuoFghxdfBiqw9peIlFKsvWuQ7dmLE4pDbo
	kARixgG3pcYUH50BmG/pfkCVcAlXuoLMXF4zNghAn0jdeuNHoNE4ZS6dWUziCC8//hA5YWcSYNe
	hUYDNFDd5wMzwAHsUixGoJ5vYgA==
X-Received: by 2002:a05:622a:548:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5606c4883f0mr70763941cf.57.1797778107920;
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm26378041cf.22.2026.12.20.06.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 17:48:16 +0300
Message-ID: <20261220144818.1169-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 80857efecc07..e6affddbdabf 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

