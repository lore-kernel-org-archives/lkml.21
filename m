Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055997;
	b=D1Qtc+6vpUoI/BaOJZGkNrcqYc/psuSmkMIp0QVKTFZNGXK6gg+ikwRnXz2HLmwEfzmQ
	 bGzCufNXEPqmxwh0aeB/PexEVA4Z07mBAqDEyfA9Vt9jCu9pOTFvqfpCGNWN+qxFtmaxP
	 40Mpijum6E0X16U3yr4jL8nti9GA63wuLzayyv9SFy7diP094M9DXAuZAi/buF+vI5mXG
	 +6my/Yyqfi4j2gB2B2/yWvMw7739c4jkRdyC7/rVgB1ti8sLuu8n0+R4D+dDBeZj5TjUb
	 m+QpZi//OIZvAQJCfmtpWB1dYzpN0OYouX5929eYLAKzdpHLT+jH6nCDLwgt62KgRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
	b=RHiu2siopuKO7InwDQCULQxLkaAWI6/U7J3j2HTbCXP7bYhqfmzYT/WLEvvK4cOCbBFa
	 Z9rClNkywnVrRbMtNlukEf0GR9vC6jQq9ylQJuC1SwHCMONThND1E+HzVFJPmG/Tnar1m
	 7CDYd7GwwEuSPj045i5yaJLZxejW26GYqi73CTAuvRgGop83izk0wBMGjD8HS+eSxIzSi
	 Ie3dxcZrhsUcpBddTZla1WKau0mD/M9h4yeu6sCGykqKCM61NuMAfb3hlcHT9T54IoDAd
	 CjzZ1FFeT/Ynh7Qm0YfYR0DdFJpy7mH2L8JckilvQfc5/3sknKEOXxyj18Z2VSoBFCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEw+ETt0;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A0D606A6A8
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A0D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEw+ETt0
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so1138227c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055996; x=1797660796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=BEw+ETt0cxQCMy8mUZziCO+mPwcvmos7nvRx4ruy5aYqBaaBME4Mk07QfuMkJMFnRx
         Alj5C2lQGdCuYrDq6D0d6twevuWRHKaq6+2Oyl37Tlnu9YjapFmCeaPAB45xDk2G5u1w
         nQG2RN+AObgrzOL7M1HjeLprd+5mF07tgDc2FoTCTdJ+HL+32ibxjfkyYpc8+UVHMaBx
         QYJne3/nyQPC/htM5poHYE0mf9VpL8SgPBil50VleuWvzsgHwO3PBw408H511ecDZELl
         2KZ8HiSPDg5ibmtJWWxwqKIdKqfeCo7SmtEWzNtfpNvNI6gj9bpRBq9Lt9L/Ua6lmdRM
         RczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055996; x=1797660796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=keNuhd6bNqGWdmqiZUIBM4hKSJudEkUjTMARIV/0pE56Dt+Eib5G7QYjPAHNh6r4yH
         6y8yV/DJvB71OfxAjCx0YqUXxS7NrnFoxYWqbxW9bdH84fhOQuE5VN0QHHPgMZWWouKV
         xZwf7bhnw3uK6G1eD3SoOKgvESe6ZIaEAErMXH36gE8q1ExO0bxSgR02JLQDzVOM2PaF
         VgY6pAVOpYCkxG0txHuMFSLZsftu/QH28/IsP8lZXcG1+h3fD3tBiH0kiJx3onCqeVqa
         1G+miEp8oNiWx3doYZErGyXlVJ57BDNTAUlHHTdYzdMk9btAcAcCjH+OFVw6CUg1o1Dp
         OABQ==
X-Forwarded-Encrypted: i=1; AL+hErFtq0VQqQzmWedv8l1wM85Boqd/aNoqNZd5WuXxtzz9MF4fHJBi9xuNEv+Pz48Xe+l32OWirGl8K6yEP8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KpeWbXqtHj672VXtmCCc3QMMoghosOU3yjEtaxLDIrlGiu6wD
	+BHT/4QWQBwa5R1Q8IMYiY0KFwEo9A4z2OkPej8qmAzwotoLNSgc4AjW
X-Gm-Gg: AZFdTZecofoKOmYlUbJLwJr6H3+GvIH20KBX+jDc3S/LaQ8y8Bm/FxJx+W9x4ee6yMM
	hAd9D1Cg/sqXR7TUkfxAFV4v2i7dcentu8Nc46vpJe/Mqto0oknUjl9lNkIYf9dOde8Z4/hv9CI
	l5kJDPEaKkBcwcIy6qjml16437lKkkVWCSQbfZlbO7OKCJKJGWxcYTJ/AznE9YwqcKhCY10wCz/
	F9K8KA1bHEisRxGhW5whZhkdm3s5GSHFD7GK/y9f1xnYw4SBGbwELWtU0hrfw4PrLiSwE/Pu9mt
	+XUrqHn8+c7Vr6E5P7Z7DTD9qxOjG407HLcexzdlO8QPHklcn4MoJy9OWGtphsmUDuTJiodLz2H
	AxTpCv2vTUmqM3viJ8fW7exMSNxVdlI17MwfuDV8J/1jApsBesUIcppI+EvAmWr0UqexWIinGEN
	BA9H1ZBLPqKx+Ia20mDC+cFKsQRbZ7mGSxpNKy16aJbELGlHiOQeTZi4z9U22S7F3ZxlDJaOEiu
	d2Hmt+R27S9FOgTOlh1XDSzYnVN3vFXPNQn4E1NJwRJHZPJpi3iK7Qr/pWNWCzjGFe/LQ/xNLNR
	sB3eBz8Ut9yUg1vrCA5ViVInvq9miZNETSCseuxskD8TX0qQur3BXGdy3wpt8x/mQajfJLn5W73
	oDzkJ4hni
X-Received: by 2002:a05:7022:b047:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b6252bbb7dmr39072c88.23.1797055995835;
        Fri, 11 Dec 2026 22:13:15 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:15 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Sat, 12 Dec 2026 06:13:02 +0000
Message-ID: <20261212061303.3478504-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5: "The activity-state field must not indicate the
HLT state if the DPL (bits 6:5) in the access-rights field for SS is not
0."

nested_check_guest_non_reg_state() only checks the range of the
activity state. The hardware cannot catch this either, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 gets a successful VM-Enter where the architecture
requires a VM-Entry failure due to invalid guest state.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index b74a8d7e2d2f..be2fe8fd89df 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3259,6 +3259,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_WAIT_SIPI))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

