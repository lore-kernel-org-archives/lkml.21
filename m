Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613235;
	b=2YSUgeaQdmCVU/HQ4dAjHt5TZj2HynaftWx8dc9G+CBRVBXnwzfP0kt8NBAkiIdo+MJu
	 hjI25xquP9759WFb/XFgHaClhfTxdr32a4hP8d+Gg3bnR+RNDx4DKyPhBcyWRzoZio4ff
	 iKMnPOUfJtR6H5oT3+0IarjNaeqzI/dUxnfOT+WloirrQ7qGvLSWeC+uthDelYcU+T6RS
	 U7m6xljQmKwlV86W/WhaIHD38+vdQuIGLTxcA635WzmfdWPrP8XZllorX8xgutwP6djcG
	 8l8sxagPTcl+FuwqUeaz4SkI7Jj9yKNN7giJAtq7k6HdugnhTdmMfGg1l/06jcPqPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
	b=qbO6GXcacbTVIQCqHeIv49flmfNXhOue1NRy2SVvuuI20sw/EZcO6FJO5qDMSmULCuto
	 +juNuMvjXEg/R6fOlmSNubLtAOvYTNLvbBTHBbRWAcB8qk2i6ac6ZXrHLap1tXFgCDAQL
	 sEBo4sR9WcGukfnQQH3hm408lAVrdzX0eUujSUBCU1joXvaSC4p47UHX9bxvQ+LsFwF1V
	 AJ1HrAx051IbTGdAy+3E9R0HIGb7j7LD/u3z8qT3pYzyAF1pKCXtFIwZ60Ey5e2D24POT
	 DX13EsA6KwOofa3wf4eNEYJyBAjPhbyZe7eMVyavBxQsPcegH8/ZmqtQ8/2y+D49fbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hB41hDLv;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB15606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hB41hDLv
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4e937c5bd4fso1875754b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613234; x=1798218034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
        b=hB41hDLvxd1e/kMZ00cKw2g+UlWD3P6/+BfD8CcdyAGU8bnRK1sgYbpNRAyntnB7xL
         mFuUyns2wJHyXKiwUrfj9wibSg61o4AfN8X++nCKW3sTbKtxJDWYhtYh+9ekiAkuY4cm
         vDjHCUlaAl3ryOZVJWQe7XgTpGzj94/wQ3Eba42Qlb0R/BbaYrGqH8YagOYOrgAxd6mb
         VzHgQWI4zEiJX/dDDbL/WdxAOY+G2ZL99GG4mwsQTCW6JWJCecitTyJ+a9E34kGbkapX
         DRk3EGl58g81tijv6WRTr3FvMU+/YqvFwcKkgcqNqZ1GiBc95vmv9PmtnSj+rQ1DT2q1
         lGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613234; x=1798218034;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
        b=vR3dsR0On6e9IN5ITCpJdywmwGu9LegIYk785/mo82biWaBbZHZEMSJZbZVluBTZOs
         /aGB86u+kX8v3417eaghZRqDUgd5XPZ4nwcGEaLOizMNb/NcBpjzAXUQr5S0qGiEvNrh
         DOBZAz7gcSXpqGBTP7ZUyz38lH3Vsf02V3vcUMGqgZ1SAC3uKvM6y9ElpfhNynDPDoNo
         tgeQqWPgM7l2Vmqimn5larRkLAO3cvV4mkIXnL6O9/FCYInhlRKGKyrF1idpJGDrz9nn
         NMEVOO+dDKd8EZe25TBZkcEblVs9Q0Qc1HmNXgjz65wnw1YsLPy6mXu0Lqj/PUK3HKwd
         t5fA==
X-Forwarded-Encrypted: i=1; AL+hErHWEG3YsvTo0bLM95BLOC1tGlMJnUusHpRDiZwOQPAmZlgEOpZ+rnquB5e91lM9vu1+RjJHZEvxv9ddjmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVwRlnuFmnRO2Zs9+VrIk4lI1spajBS8/uuwoN0lL7os7mUCie
	fWPEC7B5JIlWznKLVvUTrC9y+lWPQQf0oFO9j4EZhoyF69F6M0nJIROc9tILHg8uG6Ry5obiR2r
	fPwCKqH+f689kn7MdIHdA+NuPd14LivifDA==
X-Received: from iola12.prod.google.com ([2002:a5d:980c:0:b0:9e3:2593:86f9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e82:b0:580:313b:1e44 with SMTP id 5614622812f47-58271b2a05cmr4411874b6e.37.1797613233830;
 Fri, 18 Dec 2026 09:00:33 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:32 +0000
In-Reply-To: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170032.1260477-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] ACPI: APEI: GHES: Cache EFI memory attributes
From: Priyank Rathod <rathodpriyank@google.com>
To: Rui Qi <qirui.001@bytedance.com>
Cc: rafael@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	tony.luck@intel.com, guohanjun@huawei.com, mchehab@kernel.org, 
	xueshuai@linux.alibaba.com, lenb@kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Rui,

On Fri, 18 Dec 2026 15:06:19 +0800, Rui Qi wrote:
>   - Drop the RISC-V hunk. arch_apei_get_mem_attribute() is not yet
>     upstream on RISC-V (it comes from a separate "RISC-V: Enable ACPI
>     APEI support" series still in flight); the 2-arg definition will
>     travel with that series instead.
>
>   - Bound *end on the arm64 failed-EFI-lookup path at the current page
>     end, (addr & PAGE_MASK) + PAGE_SIZE, instead of leaving it
>     unwritten.

v2 looks good to me =E2=80=94 dropping the riscv hunk keeps it self-contain=
ed on
mainline, and bounding *end to `(addr & PAGE_MASK) + PAGE_SIZE` on arm64
lookup failure handles 4K/16K/64K pages cleanly without the extra
fallback check in ghes.c.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
