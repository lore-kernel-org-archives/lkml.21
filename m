Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665454;
	b=FuFbQkWbymGzfWptgyk5W+gJXYjPWCyDqonAU1O7jP3DbL/Io2Z8l0kMPiBOFMWEx8Bg
	 aScWbkIk1Kw3CxJqIeoQ7bk/qZYtIHO5Rcz4JM1FScbZh0S/ani3k6WxaIiCoz0D5Se1w
	 hrLmbn/T5/7fcidluLCcznL81FR1bW1uPNWuVXwHqxMPWkx3qZcFDLwdYuyi8fcFWJ3hh
	 Vf7uXOtTEcALiW9VObrCT09dMdyFN7TnNEOI2qDRo7R5Vwio+oTGVhCvRFljozI8M6/s6
	 u8SWA3xiA9ZTvcPSdeepIs2nbRJ8yAl6h5SMcSM97DIdlW7Ye9hr+b7QytqTKZXOd7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2OaGuFtVidB0gtl9UJDHQrQ42Q+sVmt72gbH2TflmSI=;
	b=VB0chcRGelRFSwtgKNwaPF7vI+KLJZnB1FcUlTsS8NdIk/uJnG5Jl7oZpAIGEr28Ro6+
	 iVII5WKOH9Ja+LVrS1gdY/LT3vCEQdKrAS7vB7f1xR+xIA/cpf0wEmvQbjBAps8epD3Sf
	 7ZyN2DuutI0X8ckhdOpw++8ZxCYhHxC05Pu0w30eQaEo14alcsHtUaPZtoDXViUA1Bwon
	 ABC5KyEjY0bN8yhPR0v5nf0FDsJkimig/+NQiabcgNBRdCRfU6dySEjX+cKAmWY1nvp92
	 7FoXqB6LI7JLMZgk0wKaKD+QMat4ybP/0wiDWTgkxOHwa5cAD1T7EL86LE99cy8vqFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeUJAKzc;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557E1606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeUJAKzc
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso14281085ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665453; x=1798270253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OaGuFtVidB0gtl9UJDHQrQ42Q+sVmt72gbH2TflmSI=;
        b=jeUJAKzcxl+5T2mJelUEGIGKZWZVSk0lMiuMJubjvlhNe6vqd2jdWYnBuoxXo4X7s8
         YmiL9Oto3tyF0GIlP2P1m7VCPcSJT195oXinu38v2uQmbFqBycF0LpJQ4If/lGfzhtZN
         1OJ/PnY5PZ3TPnOYPPwDKkj602raggwRYIsbJQyXq91r7JeJP6xr0+IcbmvC0nna1zH7
         LHlO8+3f9ykLH6ePzBtspF2TWBwbdXwy0ixhk66u5WBaU0BqzPOy/tFK7zMYoxlgWAUR
         DsI+fQ1iplcNY4HtjYEF0SXe6ESLwGnbf0I0tZt2+PLDHlHDgm3mRxcnVO7+ToaiJg7u
         XErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665453; x=1798270253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OaGuFtVidB0gtl9UJDHQrQ42Q+sVmt72gbH2TflmSI=;
        b=dPAFhmYEQ/fNhrY2vIS9VEryAaA7jaJYrX0XX0je3pjZCd2+yDSQLPecwR433TTgJu
         oE8xkpX9NHala6JVIQocNjDEiAruYftQA97txGGipRvJYliOpkBp+xaZhKS25FnHBY+C
         dV7EIU034hNwhVFeR4VPZJmgO7J1TT6k84OyRpm+Y0u61xK71ZLVsT+OHA6SufQEqXYt
         QsTADIFizZebUUesNIqbVxO3Jcqa9QC/kinOmTjpRGiDwnx2OidSzNiy6ZKMIH/Ui87Q
         XvDul8lI4/+YWfAI5x6Is1qiaJmFsFg66RxhhuXM+kqs64wFVOWwwWdc7Gd4xgcP4bS9
         q1tA==
X-Forwarded-Encrypted: i=1; AL+hErFkKmlXAdL/Fpsv3DiOh9Ig9ZnqcG4lHybWK8K56NpOgttow4T6JFqSJdM7kgzSWq1gI+/WXV0lTaOlMeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGol7eUHObXACs2UTXpLvXY/W7uRyqsowxFX2AKNRpCXXR6isIz
	ykjs6Mym1GGwevvdUNv16CAoF7GAPj09rkSAAEFpz2E1+vsGJNW+GIgG
X-Gm-Gg: AZFdTZczYMtTExmm48rF5TPhLRsz0a7tw+3miZisMSqoQc8VToH1aiR+rp9HX/SLN4f
	uX2UdX2u0fp0+lf7vELbQkqN0z3X+Yj9EgHqJ2NNM8G7UHbGC1ei0GxdlCWHeSBPaFfX/hJM66P
	HOATKnNn2i4/0vHv4BOSUDOp/OumOenE+A0cYpUA4FpbSIdysY1as2X0UF/dRD33qhbnc22f1ZY
	smE4eZZl9gmWML2givYdJlmA1Wrh354M7y0eoePt0bjQ8dCc6iID6iTnLC/IiJPo1+3d6wr/MJR
	iKJXJCyn+0Ygxee93BGknR4BIQjHGazN823WshSqRKlnek/cHVtJaCxav9QduBSeix/ZjTwvDCa
	jkkB2dcSHxadYDS0okup9bybgMvDvbQ3g67vxfmPxdTM1xyJGNPiZD2mVYRp3jqm3xoRMCHB1CI
	5auVwrDUt7uHD38guZq+ZjLbyTXBEaYEwVJt6PWzSodVs7Y5tHjLHQsvA1PUF4sVqqIM4Tp1Q3H
	kP7nwkazrJY0X7Pf5mwe2Pxq6pDgLEHV48U3UsU+RIv9VXGzQtEufL9xZECuio8unbJ3E/eabfq
	3zWA0f0S/Z6HMvikzQIB3IonYNJLvFGruiazjtJ/ov28A+8hglcAIa/vdJJRXYKHdc4emQGg/TV
	2nmo4
X-Received: by 2002:a17:902:d505:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f591074057mr7130895ad.60.1797665452655;
        Fri, 18 Dec 2026 23:30:52 -0800 (PST)
Received: from Arvin-HPi.lan ([2001:56a:7f05:d500:1ff7:8f3b:ff4b:969d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm627943b3a.32.2026.12.18.23.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:30:52 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: alirezaahani1386@gmail.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	krishna.chomal108@gmail.com,
	Arvin Sonuhi <arvin.sonuhi@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Ignore status bits in thermal profile query
Date: Sat, 19 Dec 2026 01:30:40 -0600
Message-ID: <20261219073040.97513-1-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261021223430.26229-1-alirezaahani1386@gmail.com>
References: <20261021223430.26229-1-alirezaahani1386@gmail.com>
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

I tested a backport of this patch on an HP Pavilion Plus 14-ew1xxx
(board 8C31, BIOS F.16) running Arch Linux 7.3.9-zen1-1-zen.

Before the patch, reading /sys/firmware/acpi/platform_profile failed
with EINVAL. Tracing hp_wmi_perform_query() with bpftrace showed
that query 0x4c succeeded and returned 0x00001001.

With the patch, the same sysfs attribute reported balanced. I also
verified switching to performance, then quiet, then back to balanced,
reading the profile back after each change.

Tested-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
