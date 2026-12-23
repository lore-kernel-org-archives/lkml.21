Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023883;
	b=Iulh7kHPqVPE6gAQay6glt5ERqfUpmvqxYNb+PhEujF4Af/78ZoMj06KNIT/qraZoLj3
	 s7X745MczgLRdaUQfJtGLjEZ9baWkNssd8sbicS6F+U3x/KxdmQRqr1CDyNc890uWZ8yT
	 sYqRFBDQCEcllXVKWDyqjUmiSEBNCPH9TbJY0oHt+NkcQazAuwOj59Xd9zSQKwSGfmGXv
	 FeCyV17JhiEjbWOxCwxeFnRY97X+xsksSoL6WBvSsyLfz8dCecjkS5VIuqiIjDQnCP52e
	 yTNMi3/QyqWaz/FOiVPMg74koa96QfnpvaLd4q5NuPnbVVfWwjTkpDBH0LNHESLx1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8osarkBuIdcKslydwQA0EK1rKSvvAGoWDnNesbEsOg=;
	b=yqSyhy164KIl4Qa7d2XZciVGxjWWIURYA17w8Y3vFpaDDJe8PllZuW7v3xgzyEptMOC0
	 u81BWhpk9ZOSo02rCjQzimT5yXMH6goOzfh2Bak5MNaErS54V4cQcgIVu1ttVni0aCcHB
	 u6rMP3bgMCRRq7nz34NvW3I0gBTzoqqwuyVHt6skGkNnizsr/zUUSOxOLn93BghRRkCGa
	 87bdzdyujy8oMKSc2awgvrVs6lXb0sHT3Qj6s+Q17DfGXPhAP/t6OZZI1gYF9DrrxcNMp
	 q29W11b7fksZraq/2pbUAtqh8zegxTLXrP5LT96N0QgR8ed82h0NHqPC0bg3BMO6N6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xnpomgy0;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F2B606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F2B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xnpomgy0
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bb70a29d57so1309123a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798023883; x=1798628683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8osarkBuIdcKslydwQA0EK1rKSvvAGoWDnNesbEsOg=;
        b=Xnpomgy0q5iJv6Xlht4O66KKUIv7XB7lFIgC5wo/2gNrn4xMIS07yWbREAu7a1n1LE
         yg5qpCLIPm1Zr5dApPst69N1DSrW9aOiYcMG5/InK63Gx/91asukU7s2+1wrU2Qo3P9R
         xyDdC0lEg2q7B9Ba8uvSeH+e7rmS20K+r7Zx2jASaaV+z0rqnHxCoBt2GwEXDGev7Jzk
         AYIBHOJjJbYoF4eq2W1wnc1aB63iG0LoJqAYFc2KLHRYq1DGK/ziYXeNTXus2178HxxW
         zjY6d3WVOvS72qMNmlm/hZt5nWeDhb97v8f9NC9GcmxHd3czxoKXrFNWQMaorPggFfsA
         2hmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023883; x=1798628683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8osarkBuIdcKslydwQA0EK1rKSvvAGoWDnNesbEsOg=;
        b=ehB8svaUrMFtkYd4ThAO4MPznt4ckjxiK5m2+aRfXexku6DQFkGXsJrB+fLoMnCoUg
         Ho6AS98GRzj/dvCfUbrOU1AAnWAAiSYEdLqFyyMg0cPCk5ghVSdAkfkY60+UvwZzRI0O
         Zrjh4pMbUhPsWBpQsrW4kEiul+PwHElRSDkn/upmZnXcm1MXpZmSi1DV+4jZRZnTYWYZ
         nBKGaEcbyTp+moQQboRvNkkTikNVr2No0V+TkIl4BCDUlwNW7Xt3hLV5cBzLJMjS6phV
         1I6XwlEdFNOaEMB3VPp6vjusEgn2Oz1OF1H/AIhfzOvnoU7eXj3zwn+PlQaOzAgKI4r7
         nTWA==
X-Forwarded-Encrypted: i=1; AL+hErGl/zYReehs7VIsoOvQt1WdWbCnpD83GQriL2bLsQDoIXye6KD1WiKpKIYzjrnfR5+VgsGjsLCVv0q7ohU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE9jz7a7pOtaY8hykud2g5oAFPjugUiPfU8cQRTsWoTvz96Cgo
	kKDvW+GbDTTeN4iCFQR+zuMTZziJcdi5HSgNqhTmOZnMWQWq/U/hHmhF
X-Gm-Gg: AZFdTZcvYGTHtnHX/86rBsxqugELIKRcxVZiolOyx6U0pyhhVqyIgHfMOJhsfytfHdr
	DC4drqIR+5urx+Ytuxjp/ZvSbB5nFRmUiopQCWs2qJ1bOu0YcDGvw5CzrH3UsAN/T7zBZPrMCms
	Ag5eH+Z64fWAHmQRneCsGfarmdJL7J4agU/VXSyfbuTUMwBRHLUvA7gZNCnDTMtQUqurnzVPVVL
	T9DyrsG1dZ+KdSuoxRtS4Ziq1NjJBBG7nVONffnA/mKOx/5oFk742XyLDWJE/Wa54sMYHDnZyNf
	ogb66aunxOi/lEC9gwye/kAYIendYsC0mwfT+dZ4XkQ0xUfAlklVusKpJsvx/K4a4KBppxa/d+R
	1hHE7+33KOx0gAOA5db56XL4v9V1g5AHlNY/qtqEjWUPToRT39blW3aoWYSq/jNCez7rMPvlu3e
	27cwKb2CdyWiAeonC1LxwZXHQ7ziHIDkdItRukfcfAHinKqjJN0OcUyTqfdPzKB9xIxo4g1u7BM
	3udtaKT2S/WCm721VX6JS4OgBioH/jUZPGuGq5tqjDcXG4/yEcOrwu/ae23UHPaPWblMzEwCDtt
	p1g28734+F4iiwH+Rrdvx8H7eMlink1GQ9i5LaAAevEhoxM0bZX78LoNc5siEwioJNcNJQtaRse
	E14tCiEkaCQwWlMEMrjNRTacMaFhfH8bzJfwUAob4mAdieF6hJw==
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id 98e67ed59e1d1-3bbf26d4c06mr788078a91.13.1798023882679;
        Wed, 23 Dec 2026 03:04:42 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm23013789a91.3.2026.12.23.03.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:04:41 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] KVM: selftests: Test non-canonical values of IA32_S_CET and IA32_U_CET
Date: Wed, 23 Dec 2026 11:04:37 +0000
Message-ID: <20261223110437.2170318-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayuZOp9fQuaMTl97@intel.com>
References: <ayuZOp9fQuaMTl97@intel.com>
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

On Wed, Dec 23, 2026 at 05:49:46PM +0800, Chao Gao wrote:
> With the alignment check dropped from kvm_is_valid_u_s_cet(), only bits 11:0
> should be cleared.
>
> And there is no need to mention 4/5-level paging. How about:

Thanks for testing this on hardware. In v4 I will add a patch that
drops the alignment check, and use your cet_noncanonical_val and
comment.

> I would not special-case the CET MSRs in host_test_msr(). The __msrs[] table
> already has a reserved value for most MSRs. Can the host write rsvd_val for
> every MSR?

From reading the code, KVM rejects a non-zero rsvd_val from the host
for all MSRs in the table except two. For MISC_ENABLE, the read-only
bits are not checked on host-initiated writes. For TSC_AUX on AMD, bits
63:32 are dropped, as for the guest's write. I will add
host_test_reserved_val() in v4 and handle these two there.

Thanks,
Zihui
