Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807442;
	b=Kqk+Xpn7awv2y7j6M7+aIFANZFSK3tcFeXRri2hrMmAjItiNFW2FvesJhPBSZ9LqiK4o
	 KdN3IITGfO01mpbo6zfGoUzuhgRM21sEGS6RYWKAQ0K5NTLCD9t/n+SZgWSZ2x8fFj6Ti
	 EXMqFRoKQi5EQ1v2isRq8j1DJ8e2B4+FiQPpZRITd2hxSFuP6EXfxLXJr6Tr3OLSRPGCm
	 E0gPLLMinVL3FoYBS/9CcANHTgPPHGrAbUJUOv3yGeoLtgy3JfwC4xtLIN8pHxwkwm4nN
	 hwfEsGPxDZrub+dCXlihZOpXMCdCyUXpNOYDGdYatnrJNOTAMrymTKjnonNI9EMLd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
	b=uNwxxUFdYLDUpY7XKnaL5whkVYv0yECpF7+JVzcpPy2G1H+VHp08DKxWNcIo3/LxbpAI
	 iRx4LFKq2K+7Zd+faqO7ZAbnBHF8cTOmHHqWE5cqBXY4vpioKq80CD3Wkh5PQGR1R1Djp
	 e9yQzJ78GCLgJMbagDA6wrqM/pFjzK4x3ynOA32MpH/WJVnkpsOfjiTW00Yo5R0ngEXvL
	 SYMcOgMDGjWZcY4J7Rlg58uDaePgsr1kBNjFeSjoRW9zpUwvdtTAVEV5mpQrMeHEceNgd
	 VsQORUiJ9SsPCGnQ5WB8kj3xdyXA0LCqeN02D/b8RAQwjCXNBoq92gDnS+cgX6uqgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKHwZTah;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCED606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCED606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKHwZTah
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf36e63so1093527eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807441; x=1797412241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
        b=bKHwZTahFrHnfj7P8quAZM6+oaF1szzDb0Ir5XyDAgYkdjOHewTFIR+kZWdmTkwHtu
         JFL49p6UbALB/qDaEn6yDfuRc9N9/n0EeObnb+3hpeIG7v3nEpaBDZgRMPVTx82CKECN
         x4c7M6Zw4F1WalGQjJhrplLPRnhGh+LRGzv7ZW6/33A105ItU0rsnc3NP8ShWV2OIDuP
         DHw4iqDNSiLd3QFwQCirP2s5L9mJdmNex6N/+lwKqbqxR9IppOkrWfm8UGg3087Sdcou
         cVbQRfENgl0HbNFT4AAzmXDB8fnQDnULaMC6bZ/EgdTZfVGK2bOtXvFwPnR0krE96KrV
         18+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807441; x=1797412241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
        b=Ar8VJ9ZRvYS/lpRoTa/EL8gHoZRM43sN9st59T6tdUMJ0MKGkZuH5kP4t1D1x8VvbG
         yF4uCKvxbLbo6GzM3BHUeo1i9TUzK3/bRR/jwAE0Dn9paRrHtxO64zLFCtA/KavFx/Sh
         CCw702h39CNNtQL3vnsdiNEavY6KZ1A/KlMjEwVCdolQqrdKgG/ao6y1iK2N3SBWQ4px
         TPsD3BGnratv48C9r2eICeeY1OuLiPnKqO9GZ09JFv+AlndAIg8lKQHFXQI1E7MXIGhn
         S1lBpl6MzYDqQENw8jrANR73gowiHvSYwrhRpSR9zYlhgnppX9gXDMXb35aFxzp+q0uR
         16zw==
X-Forwarded-Encrypted: i=1; AL+hErEnFYh61ERa8zTxKgQmXyrgu0WSUxSFMLV0BpXlR1uGbkCvWefjoMeHu0RNzRb9xwMXYnaKCwwW5+teVX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWS7qWjL6ZHlZKCCemTmJSuu81SYALUU4MyklTthMeJTRIq/sf
	ox9bKEDCCZ9jXkpBqoZL3OreAsnJUGU3mY8t3YoRPHwhldHy0lYQXzRk
X-Gm-Gg: AZFdTZcD+dhBlW6dov8EXaGlsQvzOnCSWhDImQ8pQEGQScMXHv/L4kQX1LGFUF71LF/
	CIukuUJj+Vj8krzDQcORn2EJUmitCk8DVo2vSiOepIm5bVhNZMWYtkHwKYbrdhE+V/PF3C7MbjT
	epl3o26ISh6WPzw5RK3kjMC9lwT+B7voHnAQU1u4RYhZ2ZNheKxPJ8dK6nmEXJorYDWDJxwHHDT
	Em6y5apdaQ8emyKRYx6O/ht1L1DX8x77lCsYw9GRouZVbGHvmOImcKSZytOyzHbhYJhTkPr1NxW
	LG2koetPFK+nh80ebsi9fosI8nmv6vaShkv+jyzf9WQk88rUR5ZXsHod9QHHxNgWRs0oN+xKhM4
	lx2TA0wiOF923w02GkDoJWvK0ifPifF1Cmei5att9BMr6SARIbH0bWFMq6T1d4k7WtJgRD7nwDQ
	r0iaXDSF9jWBLK4USujsDHTvzp4dThQTv46FD54A0OYuXinvbbCQSxPrYQOpCxrwcng9yozzAkU
	QszAltjkmxTX2TADXjuAeHQ3MvMnyR0GoztRW3sVkK6OEHdcHLAionyzV7WUJtEE9e5LbO/koMX
	fR6+yqRkFPnHJj3ETI8Rk0p6bpeqvN5nvUgFKHJi1Q==
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2244018eec.41.1796807441060;
        Wed, 09 Dec 2026 01:10:41 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm5755873eec.24.2026.12.09.01.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:10:40 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: selftests: Close /dev/sev when an SEV VM is released
Date: Wed,  9 Dec 2026 14:38:57 +0530
Message-ID: <20261209090859.205245-2-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

Every SEV VM opens /dev/sev and stores the descriptor in
vm->arch.sev_fd: kvm_init_vm_address_properties() does it for the SEV VM
types, and sev_vm_init() and sev_es_vm_init() for SEV VMs of the default
type. Nothing ever closes it. kvm_vm_release() does call
kvm_arch_vm_release(), however x86 never provided one: the __weak stub in
lib/kvm_util.c is empty, and arm64 is currently the only architecture
that overrides it, to close its GIC fd.

The descriptor therefore stays open for the lifetime of the process, so a
test that creates and frees SEV VMs in a loop accumulates one per VM.

Add an x86 kvm_arch_vm_release() that closes it.
kvm_init_vm_address_properties() sets vm->arch.sev_fd to -1 before
/dev/sev is opened, so only close a valid descriptor.

kvm_vm_restart() does not reopen /dev/sev, so SEV commands that take the
descriptor will not work on a VM that is restarted after a release. No
test restarts an SEV VM.

Fixes: ae20eef5323c ("KVM: selftests: Add library for creating and interacting with SEV guests")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/lib/x86/processor.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d844..b716c53b6721 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -1347,6 +1347,12 @@ void kvm_get_cpu_address_width(unsigned int *pa_bits, unsigned int *va_bits)
 	}
 }
 
+void kvm_arch_vm_release(struct kvm_vm *vm)
+{
+	if (vm->arch.sev_fd >= 0)
+		kvm_free_fd(vm->arch.sev_fd);
+}
+
 void kvm_init_vm_address_properties(struct kvm_vm *vm)
 {
 	u32 gpa_bits = kvm_cpu_property(X86_PROPERTY_GUEST_MAX_PHY_ADDR);
-- 
2.54.0


