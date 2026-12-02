Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796216368;
	b=wYi2qF/80TixknyE0MVu0cAnNVN09uxWtFhMvY3YlQwiexFwUtjyL9BqVnNrqzJg+kuq
	 +xSzDlM6mAW59peKKQtie7gGW1NgAH67A3Wsys9ify6eE1sdcE0NS+tskF4gHiLmpT5e4
	 dOkWqH4LxLI9AxWKKg5Hhn4vm1eMFBDm4y0g0M1uOFvY3HQ8CNMbvEJ+84NCyv5A9st8v
	 yfg83O1t0i/Sjukje5BUDJcy41gwXWQud8eqmeRUkW1VbBTkIzJQSrI86HS6ls8rgd9S/
	 T3opAYX+R5rbgRL34KyN8JCpuZ4ojVpn3tbJyKRjK8v8sGW4U1yFPl+tolMojLChy9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
	b=C2tuu/vJQ4OcbZVoQ7Q/aEKsasgIzprnR+9DNQVfJ9ZXrEPHMssGLxkqzXYJ9pJcjWaZ
	 1VmmOy4w/V/LWysEHIs02s4PZaRyaTXj0RHj8nCCF4VjMN22eFhu+TYXpoUkUr1kg/ky3
	 Md4U9wwTwqffvPLLGPjPU7T5sLDUGrdmsiHCzjEGSxMZqiPL91K53eqrAca43JlEK72TY
	 HEGzC6yDNzJtn/XZDszHwt+U64hI0ZteT13/pss7VZ8PZLxWRkHEBafgKDhl/ASbD7R7L
	 dKOJpFgdUcdF/EmS38YGN8mvluyzulXrv9vyJ6V2b5Xtj4aLeeAkNg0PZAwhVawyS0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/kMDYLf";
	arc=fail smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84D4606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/kMDYLf
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso15679381a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216366; cv=none;
        d=google.com; s=arc-20260327;
        b=nuSFHRG0gD2kUuW97IqXeRJt3QLT30THIe+5vz5fj3I88FENnLG4f0Vhjt+4C4hNnP
         BpEMdQs8E++hZeiwAiJjQyxIG+XEVJqE+uJSrxRORjxgdrn9bq/KyX1HqUc+IlYjlIJA
         PdPUO1f1HLIll4Q/3dV5qvpv/cc/jsg9kORn7x/BQaM22jZoFiPuQTM/7NqFX+W4rPK0
         wp+A3SZ7gjeEHlJ8HAsvGuVTgJIHljpUgBGetrYZNi206uorXZ+vDV9q04POHc8PBAj8
         ToGiHrhQdVA6LaPZy5QuIZCee9LiywK5Y7bb+Bne7v9kPDWAFxHlLVWH4bOe81uzCq2c
         gL0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
        fh=wvVHHv9zbQqk8gftMS8FvUbPvGb+VYHFMEQL73QMunQ=;
        b=Azs1lJYTX35c5h5jj8u6HMkZoEjBcw/eH+n0vF3+tpfYpELPxcGxB0DQ4jX3DQdcRh
         N3VIRQQt01ZReHTOqlgsmj4ZCpaEcXFQ6cRLO1Urf+dGaBvxYChmxWsmDKs8rJte0Znt
         MrwMa+HwZ2LEKsifWvINQHmDoaHIwNWAUj5eJxaSikd1tupbzlvhBc1iY2EGL9R2gbWB
         rW2AXJbNdERsG5rwQhMYmHt86epL9/sJxgppgvCKCfYJyW0fqtaldsbIe1pmwyVTuSNe
         gKU6Xaozuli6Rrsh56XP38nunMkTP60Omc83IFwMKucUz/oCe/QSkgwwHC+x93Wl7Z+2
         85cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216366; x=1796821166; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
        b=z/kMDYLffYD0FthY410FFIUQkJWC48k6BU6B8LskW8r2n4iXtn7Jpuq9X7b+tyFn4V
         DFI9GXjtivRB48cWT2PTotqdCRgqmcgZrAtvnlbFec9nyZEQ1Li8D42ueUOibN7zZ7u7
         LlJkEnoqvFS85ndgxzsd41Sw+fB0ZkPvoF2Y8MS+7fYExNCMWU5Rq8atgoJ/YY02QCpi
         Bh/MVRLj2Hbg1HDO/6/qlw6sRsZcjlaEED3jRiIUJswdgewM/9+SsRrbOcT4Gz3oEs8K
         a+fkJ67ielPpxoei3pKiUgUL2+Kcs+TzuJrWJ/ssqPIDHvOobtaisZwSTabGFnRgxPnq
         a+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216366; x=1796821166;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
        b=nBDJKA9l4UQ/1MsW8Z6vhS4CVenykWeJCkqPm2NJ8YZPB2oE3OMwWTwXGWm2qaq7GG
         AjHUoTiW5dR2OGAa8oc3msQ77N50fE0M4RtkaQ7ZJhvnEvyu1b1KIykflkqNh/aX1zDq
         QYhryQrkBmnvT1RW+th3rWekI0FYq2kmri/rGPkMvGDXn9qzhqRrbnphx2CxZwEfwx3P
         rQPbnw7ble0oGP7lUd1Ym7enWWR6JJAbha856Mm/Xi36nxkM35A9f8GTTguEgZqS6xHf
         sraCzVByDaqu4+bbSohdvTftDHfYjOJkP89dIWCiPq6aRiS9IfMdmLlvXPsMnEqpyT44
         SY3g==
X-Forwarded-Encrypted: i=1; AL+hErE1xmJBzlwiGy8Zqs2Yq280QOGnpoOCJ9ASY2uZDd0tR1ItmcohIaFGgsHsbox2Adef+3Q+1C5wCQdMLiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CrB8fqe4T6cBo/J9DNmegC8tSkzJgDvW8wLBRVDyMD0gtIYPU
	gO9vhVQ2Mf4PcpkMGHhiJ5NOA0GR/rOMPdL+8rPRiMpI9y4KgiLbib4offAHwpv6IWTdS2QT0tV
	f36LtiJ1GRPhnyNX16CjTml6XF6ZkjHWk0p6eNu0=
X-Gm-Gg: AZFdTZfBaeVrXwR7pHSv12tUAIUNsGfWlRAwbjBn1xCnkODiMRMvSvdCuWFf/ShhRSF
	dkylHnh2j5QIozvEc1kbh5KIKIqZII+g0s22yj93JkHErUhB06pd0CQBXPdlkESsbwj2rcx56J8
	IzRxux8iJWs3UukvJbltgJgAZygViS5hBr5hj1AsnbsHfzmTOKGUkL137j7BnfwfOnPNAy7x+T/
	FrER8ztG9kgsBj7l8INwxq4WWl337IIgE5q/1RTVRbGKcHwmRhBfhJp0S+LsjKXOWLgWOY8qI17
	3jeQ6TZyiOinlvRocdEEQ8DzDX3+OcZox3l9eLQGZPgI8EmqvFdqsb8IZrkg6/yHXaSlIcHfj5/
	iJ/Rf0uwNzahpkymeCYbFCteLjxh8+0yNnLnnjYM=
X-Received: by 2002:a05:6402:5411:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6ba37ec7ca1mr30039249a12.38.1796216365970; Wed, 02 Dec 2026
 04:59:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112235003.18608-1-ayush37735@gmail.com>
In-Reply-To: <20261112235003.18608-1-ayush37735@gmail.com>
From: Ayush Yaduvanshi <ayush37735@gmail.com>
Date: Wed, 2 Dec 2026 18:28:48 +0530
X-Gm-Features: Aa3M54q6afdGiB6C6nDm-gNEeZXWPEf7yvtKqCBeaoXSukdB1hgS37ixTuTXD4g
Message-ID: <CAPgWTUQk-RXWi0+6134dk_UbdoiFwbZs9cGPvGvZdj=e5doWTQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] perf/x86/amd: Check CPU hotplug setup and unwind failures
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, "H . Peter Anvin" <hpa@zytor.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Gentle ping on this 2-patch series for AMD Power and IBS initialization
error paths. Please let me know if this looks good or if any changes are
needed.

Thanks,
Ayush
