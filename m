Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765799;
	b=P/NRPPxQwzsZ1iLQwCYoTO7gC96Z8Y/RJddmg1E0LUPeVLg+b4mXDwliOYSaAihONWzX
	 vsPuu7vmItLJFr3+0EPZXDNksp0ur+hfyaePGOK4U/SD9M6q7/zFU/I8mDkHoFFd2WpHw
	 NDtBXxsY4HyvtSoZveGJ1G1WQbW7q7Sni9w1pQ9mtYhrFStG+Fw/mS2l62HkC6YIACnuJ
	 mixzz5AROt/17SVsHDoLzE05MPHxOIU33FnuEuq6WBwYYfu6EhYuFul9j7MzDK+QzwL3C
	 F8RUBU62/z3EL1HWbp8Aoau9atA4tTvkHIYXUAzkm1NpneDlLi0d1A2pkAGDwfxpWtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=drsMd73E6aQeqPq94lspMUF1xD3KUJQ3n23AgM415E0=;
	b=bU7XujDfyac5XU7koI0B4EHvqunU2Pm2YX8Dt113GazaY2CXcigW+pvpjzU3Byo41vfI
	 OVoSYj21XMC43hCQOV5Nz07fcUWI1dQTZqz5ww1UvRhjYDUdx6CtgU4svSB74D2tZAAU3
	 Qf6X6ndEJKHuK8chDjpz8zMV/hV6gmFaCW1w+TzH69vaKzuosKPAjPiYUXqdEbYRnoqQ4
	 kCfr06cGAy6pqWcwQHZt+MfmHLauw60/v+bSrVH2Bq7oH6WZ4XDG8qpXDGESyWWQ0NXlj
	 Q6QZjBApv092M05EXjSTHHyxsy4Pf89b0PC/X1GrjXXbTmAx5k6csT6AI6YcsQQ0fvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gyxpoh5P;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A49606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gyxpoh5P
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5fe5174so230921c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765798; x=1797370598; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drsMd73E6aQeqPq94lspMUF1xD3KUJQ3n23AgM415E0=;
        b=gyxpoh5PXpSyH/sfkGq/vhTmx+vXBEGc7/0VLJL7C2tM1dJYraxLRXRKYBkdkqSviO
         5sgJc35QeAbAgIgcGH1HK4Szj59SxI5+BkhgWlwoC9QOh83roVQ8Txj8ZP4mI0Ys4hBJ
         Eoq6wK/+JxWk+kVxVnMeEYPpoMFDrFKYcx/6fPmJ7CNVREe7SqwPg2Id1j7O5z8G61xe
         /k1ubACBGZ7Q1jQawLQLCMEtb9EwmKsTpy/GRPakdoQfCtzCcOWqi12+CuMGPWSWGR9d
         uwnNGMf8ZUwsMjiTnXUyga3uGO1GOIEjVoNa/4wLA3ixvJkk+4Ee6SsAvRqgvzI8tK//
         beuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765798; x=1797370598;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drsMd73E6aQeqPq94lspMUF1xD3KUJQ3n23AgM415E0=;
        b=W20Vu0UgumxhrzFR4rEm7XPI3QMu3Izq2G819W2qtgq6un9tGyJky4s+XKjAoHBnSk
         YizNOFlJxXOWywsVzzy72CwvxmIqdvZ/AXXnyITw5ds75mkl93mqkziDfl3iT4X1/AAy
         sdC/czZbhYFtAXMtxD/EnoHcXBKtUrPgvFc7V5Do77Vi9oMVdNo6crCKYGeUvMRSHsqu
         YVRMuTh7wMolrNubmaoXcmdt/lLKj/u4ieAMw0uSEJUeNMM/Z634HW+LTP1EtBeTyOEA
         hAwFQpuJxYa/rieOArIsnZUz+dXOUT7pfgSCpXYugN12IBkpr+cWHU9/+oS8VZGy3g8i
         pmRA==
X-Forwarded-Encrypted: i=1; AL+hErG+S+Z2B27bKqShJraZeGvwKPap2p9HHh/ZDmZoxWMWPw+wkRCyVcRIZ07wNTN2pdRxprEjQkkZeCQ2KM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/05MM0TeJKii83PDUIBr1xug1xsKpZ1A3DuuGY0xSs7teAzjd6
	MkS7cvU0zJURe4MR4z8fwPUJmKBMoVQPTDvZJN3ICdgpJzNh3NPzypJIqovrXj7Xs0Gsq8pa0o6
	dUyz3L/Xqsw==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:42cf:20b0:1a8:4997:65f6
 with SMTP id a92af1059eb24-1b5fe890c48mr354138c88.20.1796765797452; Tue, 08
 Dec 2026 13:36:37 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:26 -0800
In-Reply-To: <CA+w=M=Q0k8srO8UV=gdr9Y89ASEU3gbC9AOGoLJfDLKRp7cgoA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-2-irogers@google.com>
 <CA+w=M=Q0k8srO8UV=gdr9Y89ASEU3gbC9AOGoLJfDLKRp7cgoA@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-1-irogers@google.com>
Subject: Re: [PATCH v12 01/12] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 9:01 AM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> The code change looks fine, but I don't think any case mentioned in the commit
> message can happen today.
>
> The only caller is map__for_each_symbol_by_name(). It first calls
> map__find_symbol_by_name_idx(), which calls dso__find_symbol_by_name()
> and loads all the lazy names.
>
> Freeing symbols_by_name doesn't unload the names. dso__shrink() only
> drops the symbol table when nothing else holds a reference to the DSO.
> The loop holds the map, which in turn holds a reference to the DSO.
>
> If you respin, it might be clearer to describe the change as being for
> consistency with dso__find_symbol_by_name() and dso__sort_by_name().
> Either way:
>
> Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>

Good catch -- you're right that map__for_each_symbol_by_name() always
resolves lazy names beforehand via map__find_symbol_by_name_idx() while
holding the map's reference on the DSO. I've updated the commit message for
v13 to frame this as consistency with dso__find_symbol_by_name() and
dso__sort_by_name(), and picked up your Reviewed-by.

Thanks,
Ian
