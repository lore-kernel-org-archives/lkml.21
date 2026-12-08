Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766331;
	b=nXh6v1MteqdjtlABA64Gw9z7Ns+AcCCtueNXf8ENQqtNfayh4O5TSMlUdRt/Q2sPzuGf
	 6M7n3ZpNVS63AVANFKFljRcK1mWHpyWE5Kzu7EGPLwNDJNeBxUE/6rBdOL084KVII0V/o
	 yPQzES34YB87fPKpQKcgRwzLlaw2qRNmpi4hAOyMhN7vVAxnpHOyXa3PRS7StwaGKsAu7
	 CkZTXnqsEEsyLFS+HTytwGSWB3nIukalwq5tXenmNOy/aESES2cpUfk7wIinGknea+yXz
	 78Ir6wgOwys6ULIyL0Knsj5f9hcaGSjfPM1O5S6kw6nmeDOiLbAqf2G/b0bbLdKwwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7S9cjtQtiL7oEj5sd8UIDVnl1BouSsjxc7zRAuLVL+M=;
	b=2Ke+luVYXDhPo659XnLHbBpEmBdFcBX9eUopFEY3xdhPfAQubOHAKtbjV1ryCDeIF7PM
	 7KYWv4yxXsiLAXnVNumfSfpEhJZoOjJ6vAxSXCzO/T6UroypwEybrZuS9YV3xNFOuAEsa
	 GScQoGI/HAM96hU2jJnlhXqqGPyXz+AzmDRlVzjYjZ4HxInZd61EOVzWLyMaaLbVKywmA
	 EtfRgHO614B+QXDIHoQGUYxjSYUn7hh9BsRt2hsYPVfCNh+fTQpgJZMOKWBncgN5nLk+z
	 2+YL7WgksoWPzSs0GA+3hsaMKgfQPn92keQ73YufXHXnIhYq5s3V0T9rMs53BdrgnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FvwV1kxp;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B550606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B550606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FvwV1kxp
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so631409eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766330; x=1797371130; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7S9cjtQtiL7oEj5sd8UIDVnl1BouSsjxc7zRAuLVL+M=;
        b=FvwV1kxphRWtsVFYLNGXheF1a4krlINfOq2uD42X2uhiPIzgpZiZzT/35mJr0FXUZD
         CiSn2IZSiToEUN7b5ClYlK0+T3RaZUx4l6iGdSY2Z8rs+ppVODVrom66sLfzbwmdsZ2+
         IfCXndf7jfa8buzwD11GfPMXe764GLMoZxaQqVK6SW7G+i0+/j2boKH7EA3VV9jq/NTT
         uyoilIjen6iM+oN/68/ZeHunIavsakDXl6KsEFhIjRhIxe11wBu5CddMwAePCKcScNIP
         ioFXt38dUgs8Ki1/B7ZP/DBz5nTVgBhcDHuI6FhIFzpq5n1UU4WY9ifWb1Eo6gRL+/kn
         hXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766330; x=1797371130;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7S9cjtQtiL7oEj5sd8UIDVnl1BouSsjxc7zRAuLVL+M=;
        b=0dLChosT9GWGcTiFcUFgwvSNpmG3f2XiFnNRVPSvQcP23AgudeNRk0lonBw21V7lao
         O1vtkiavvJe32Kgqx0k1MtNrBlV9jJ5qpCql2RUGJi1hiNQsvTQsXXU4yW6xmauv08W+
         mEJknoEPdo3uAfCvsUBVg0zsV9SEwHK3+kQ3R7Wr002XI6Y3xRhIKH/bhyjGzqwRvUhZ
         iSDe8IrPtYaXG54fPpaubglhdQY/X6gmKXPZqwkkaMhjxCNXUYfC+cTV2sm/Ozs6ACC8
         pNK9XJA69mwpp7uUf7DnsAlN4ryuiJgUfpweCJXWm7LoO5PByvtQB08eOGrbLDr92oik
         YVAw==
X-Forwarded-Encrypted: i=1; AL+hErGugRShPP0MZbCi19nGIQYpk73q7RyW093o9E49LAb9Rg6vZ3uWdLqrSSD3Cm7/QZUOMOOpk0AbIuo2zYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtGkR2mGWs4GM54iWTAvqS8yLNP4GWxNihliqoCI8FfxZQsy3V
	0sfU1QyvfcwajGNEE9zpm5iT1bjQPP+KJPT8P7JZUOj9u+O1aNjU79vpvpdUtDwyXTqDjtaiG08
	nXt9qGhRJew==
X-Received: from dybvz14.prod.google.com ([2002:a05:7301:7a0e:b0:387:4d44:7a5b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4f26:b0:384:b001:4350
 with SMTP id 5a478bee46e88-389bc5418famr692549eec.24.1796766330115; Tue, 08
 Dec 2026 13:45:30 -0800 (PST)
Date: Tue,  8 Dec 2026 13:45:26 -0800
In-Reply-To: <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214526.2301690-1-irogers@google.com>
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 8, 2026 at 12:20 PM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Almost all the pread64 calls left are from the load-time alias pass.
> dso__load_alias_names() reads both names of each .symtab/.dynsym pair
> through syms_ss->fd. The 338 MiB binary has 429k .dynsym entries. This
> series doesn't touch that path.
>
> My earlier cache prototype didn't help at sample time either.
> Buffering the alias pass did. Based on my measurements, a short-lived
> buffer on the loader's open fd took perf script from
> 2.65 s to 1.90 s for about 1.5 MiB more RSS. I can send that as a
> follow-up on top of this series if you think it's worth it.

Just a heads-up so we don't duplicate work: in v13 of my symbol-shrinking
series (sending shortly), I have a patch addressing this exact load-time
alias path directly from syms_ss's already-loaded .strtab/.dynstr Elf_Data
buffers instead of issuing pread()s at all.

For non-IFUNC groups it deduplicates identical .symtab/.dynsym entries
in-place by comparing the raw ELF names in Elf_Data, so surviving exported
symbols stay lazy with zero pread(), zero extra buffer allocation, and
zero load-time demangling. For true distinct aliases and IFUNCs it reads
the names from Elf_Data without pread(), and for bulk dso__named_symbols()
walks (like perf probe --funcs) it sorts pending symbols by name_off and
reads through a 32 KiB sequential pread() buffer.

I'd be curious to hear what that does to the 891k pread64 count and RSS on
your 338 MiB binary!

Thanks,
Ian
