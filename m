Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766320;
	b=F7B+54Okne5mWu6CCMWc3Lt7mVIts3TDln2uxMi9YL0y5N1ytW5KCQ4vPwOcBm8b3w3L
	 ImWyKWVIWCaMc0ER7vT6f5qyNmQyhnjxvR8FGo7iuC/hczcVR54d9ULlvtt8xn3lQOxVL
	 vModJqz+1XZIIyZRKMX+OFBaHGiJB8zS7Uey+PSKIVOcz4ngprih/UIErSvrO4UB0j45A
	 ZnG9AbolVkEeTQ1lOveuJuhdlKkoLe4JunMGr8HFuAFlpVO3GTKQfGv2rozKO7OrFqZB7
	 KrjwQ8fwhR8SX8bN6UHAPai6ESKbSpyjg2PhSB9P+B0FR7q0N+Df955agAK8PWL3/0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lSc85BrZThqtn4XR6XqABXtqhGb2OTJxcsIPeP7XWw0=;
	b=sZfZq/elBsFtNVbTKhgEuu10aTcppshReXhVmch33IjgVMK7S8m/Ev1o1UYsREvLuhIr
	 6xJSy43g5ZsNx2AwUnaULZFzKVXk11RAodPxuo6PdH8i68gobXEADqnza7sAOaqXF6NJ8
	 jAZRn9ydqgaFDi9CzP+1/pfOyT4LmCVtEhMyfws8Gt2ZSzMbEr8uSNHi4YhRGQdnep3j0
	 Gwwzedz0j2cL/Tgc5MfKsTqp+iFy9V6pkQ+fuFQ1YmyUbuT4AapmiSd5wcKir+rTKqomF
	 wKVsONl/jL19grqCwg7KSO0RfGcwFo9VeHs6U1IXFf2Vuj2eyn+m8vC94b+uZLenOvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=goimuNrG;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1188606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1188606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=goimuNrG
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71aca016fdcso337514eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766318; x=1797371118; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSc85BrZThqtn4XR6XqABXtqhGb2OTJxcsIPeP7XWw0=;
        b=goimuNrGxXKI/Yhc4yG53LtScSTV6zwlrzDtEkc0w/HnJTMsyCc8SiVDLQt/1KyTJ+
         8WbJvoGIAVeAFMzkHilRX6RncAx05dbswFR7fFXJAbavjqgWx1OPA+VbUPHNU/KzIRix
         S7UPfwgIiCPRg/S3qf8tVAcu8SywyAKIU6U1Nu/R7LZlK6MeC66mAN/+lRHu7J0bCohG
         MJAQPNtTTx6pBfkqf4SXoj38EyHgKFFoZ8Og0X2TJ5t1nPMwRn8L6aKwvsedQ16qu8ID
         hNSGlZDFT/b4lgKxIMOEIgulz9OQ5GBEMcyxZsWYlBgOFe6K7p9g6LhXnFCeZAcLJjwD
         pu6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766318; x=1797371118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSc85BrZThqtn4XR6XqABXtqhGb2OTJxcsIPeP7XWw0=;
        b=XWaycD0Ju3vfcswXpsUhSUccRd0dVynbfbOmpqw7D11qJizo9+AY0KfpEq0tweConx
         1Jdo3rQTS2cwAuiFctRrA0XFeS28KFhLEt0IDXr7G5ZmjYYrihOQRdpsRAy3SONlVOBg
         sx/kiSwC+X0oDx/9xOlQE9bBfpj6vIt14L1SSvJufymGVgv78zJmpH2LZAFbm2e4nNat
         szok+9SBtj78dYcnCTdrvL6GiL7dg8pRFKKoR08JCu8NIWx8wcJ49ex+c80lgvxO+HZ6
         b3C4Lr088SKf5QkDVa/RIecGBAQe3cYJrw9fws9y2gLxcQr9X83bCLZkrqgRY54Be6//
         MYAw==
X-Forwarded-Encrypted: i=1; AL+hErGT5E2FrvZ51smG8zZJS5LyjRfsqPzJ3ModK2U8gHd4g78UlZ5Pai+WNFiAu/mxD205EBkyMArKiQ454ZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yucdqhF3T3i781GROW+lBifQY+hnv22yttL1mzjK+nRyr6tsH
	KoD5kcWla9P5Dp9sdG4UGhKlu5QyclA/IyvZupMiVbKYAMXvncY4BBs95DJhyQXzHmU+ce98Ehw
	oHMStmlfQVg==
X-Received: from oobcg15.prod.google.com ([2002:a05:6820:98f:b0:70b:8ae3:8a12])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:5614:b0:71b:193f:2eb1
 with SMTP id 006d021491bc7-71c29594d02mr483120eaf.1.1796766318485; Tue, 08
 Dec 2026 13:45:18 -0800 (PST)
Date: Tue,  8 Dec 2026 13:45:08 -0800
In-Reply-To: <20261206224731.3306351-19-namhyung@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-19-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214508.2300690-2-irogers@google.com>
Subject: Re: [PATCH v1 18/21] perf dso: Add lazy_lock for lazy symbol loading
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Alireza Haghdoost <haghdoost@uber.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim <namhyung@kernel.org> wrote:
>
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index 15c59ed67c1d0cc2..9055a2d564cc13d6 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -324,6 +324,7 @@ struct auxtrace_cache;
>
>  DECLARE_RC_STRUCT(dso) {
>         struct mutex     lock;
> +       struct mutex     lazy_lock;

I'm concerned about the idea and name of a "lazy lock" (dso->lazy_lock /
dso__lazy_lock()): it sounds like a try-lock or deferred-locking primitive
with an unusual name, rather than a mutex protecting lazy symbol name
loading.

If we do keep a separate lock here, naming it after the data it guards
(e.g., symbol_names_lock or lazy_names_lock) would be much clearer. It's
also worth considering whether we can avoid adding another unconditional
struct mutex (40 bytes on x86_64) to every struct dso (including
kernel/anon DSOs and runs with lazy loading off) -- for instance by
keeping it in a lazily-allocated struct when lazy names are actually
pending, or seeing if the dso__data_open_lock -> dso__lock(dso) dependency
in __open_dso() can be broken instead.

> @@ -1149,9 +1149,9 @@ static struct symbol *dso__resolve_symbol_name(struct dso *dso, struct symbol *s
>         if (!symbol_conf.lazy_load_symbols)
>                 return sym;
>         if (sym && symbol__needs_lazy_name(sym)) {
> -               mutex_lock(dso__lock(dso));
> +               mutex_lock(dso__lazy_lock(dso));
>                 dso__load_symbol_names(dso, &sym, 1);
> -               mutex_unlock(dso__lock(dso));
> +               mutex_unlock(dso__lazy_lock(dso));
>         }

As Alireza also noted on patch 20/21, dropping dso__lock(dso) around
dso__load_symbol_names() starts here: dso__load_symbol_names() reads
dso__symtab_type(dso) without dso__lock(dso), while symtab_type:8 shares
a 32-bit bitfield unit with mutable fields (binary_type, dbginfo_type,
has_srcline, hit, annotate_warned, debuginfo_searched) updated under
dso__lock(dso) in multithreaded perf top. Moving symtab_type out of the
bitfield into an _Atomic u8 (matching binary_type) resolves this cleanly.

Thanks,
Ian
