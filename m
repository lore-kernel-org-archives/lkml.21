Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761895;
	b=LAsLjS/Vg13kd5dO32FeprYIZhxgUCv61LofRzWw0jpf5svNNPjscDubqsVM7gD3IrJK
	 5c4gnu61mI+tVxvAFEv+YadesyOORrE9RLI5QuLHRYxysJNWxtGd7gZWde5nb7f0jsQdv
	 BBmvkrt6WbmOJjFJS8oQCk98/cGPhgq44ZfmM0A3BHHSvOLA+TLfTwLH/CT00aVWCWWcA
	 hEU4aY04AH372ttINgYmwwPWjIKTiqLFfNtLHvdND+ti2htHheNhDKytIML2asU5RJ1Yc
	 ABP/8ggS7cE2e0YE9VDg7h2vofAmhvBZ6PjkwzP5QXhh6n8APU23iAm/DkqUIm62fSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
	b=zSNLY4HDvX5dGb+KMcK3ZJzSl17ZlU/nkCMSLfQANE3vtrfYlVbTQkPqJql7qxBinkiA
	 zA78NCNyD8UfrXgbw2V2m//imDOcjbU1ABMwgoWEQ77d8FJ349EMhz66/GFqA6mVzzRUI
	 rs8KYiz+Cfwrdj0PFcf9Wf6d+D2/7zA83H8YzHrGoF4DVvdKBoOkP4iPApUD70L01I0eF
	 dnFxpPDlkcqw1VWDYy1Fs09P/aGkCqh19zkhOoMlBFctekLRJ4qjD9wsZdIRfczZFEWH9
	 COrER7xBimZPzSH2Wz+klDQX4NAFELOtD6rQcSj4J85fZ+2YBIefENqAn+O/Qv41dSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=x8SZh1pd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E724606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E724606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=x8SZh1pd
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67bee1f693bso223240d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761893; cv=none;
        d=google.com; s=arc-20260327;
        b=fVJxNCJCNZFfdG0Q0h1tELomJn3+CTG9RI4rUYbquchYkZ6hqeCZTDHGgQJP00q0zB
         5N8kCkpZBi1iCKHnbAp6c8tLF79Vp1PZJpI93UxBRhfnRcNA5ytBVADwBRYo1nLiABUX
         bjhf+MSY+gjscCfNp67zSwXq425AlbkPMAGuqdXPjeJ0WMREFzmtGTO319j2Yf0/QTbt
         AHAybDs9GCJprotEc/jOpPyOFW9k4BGNAh2qSRecM9qe8Bc9zft2LxOIJT7g8FLa/qMO
         63w0wrbRrmx8w/Zn3Owl3Yx6xnVrFNNmcGl+Rm3cAt1FhRp7yC+MY8Y9X4MEIMma5mfi
         Xe7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
        fh=gcV23kjK9Ysei2gglhh2EozZzf2o+8j6yhrguEQ3tmw=;
        b=L5Yw761HI9vdC48DK+cRDv6j3ZgejvgwzQN4ddfJ7+KzNEYFb3cLinBt2DnAudAlxD
         PbPhmnp7n0G+GGAGz/urG63wBsdr5c5+q64fI8INZjb1U76WeB5eGoP5U417NZE9IIZe
         KTWEp3gYq+ZMsBIlos3EGjaTc+3Nu4RDh4lvZ7mUpGm+de8xuHWn8Ob2Xl51JqUzhsnp
         PGPQw2y5vvoeB1YYD1RsOOX+WTBvZpEjRrNHH9L1VRikg+iPDL21PPHtE4OSOGSSLwfc
         cyd8VA7hhF9hiZ3d0Hc0hK/shrDYXwZzLbgQNQGnmkTtPb6S8xAzZhqPek2yW/mt0fTh
         YVcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761893; x=1797366693; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
        b=x8SZh1pd4fKqmJywUH1fcs+1rzidyVyR2x/yb3o6v425b6OrONmDMKZTMjakA11I55
         UrNCcInc/TkJ02IhdWML+FZN7SX9haPsVifpAtOFv61CXKW8ykmZCpYgJBz6lvTAfBr0
         Z2nv8wCS3kuBOspxCE8FfepvPpiIt2SAWytow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761893; x=1797366693;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bSCpXGnDPkiGoP/2v0PIULZTJhAFe+V3z6Iv/2VCpDI=;
        b=Hb2uMC3UQJAQb0f1++MkFufsGPM0jFV77F2v5kBMyNm1wnu6/uvZN28P8JZvE1eHIk
         bkXE+8aDMxCS0Gq+q64InosIFsOfBPVuBwODS26eRv+sPVrCX4wk5NPeJEXna0Rrl+5E
         Ld3+yHLrqXhYjTELQmbyROxTkEEW99kLc1u6/SUfAIOqO6oBmveZPZcWPTK1V/zh+FJ3
         TuwvRxj8dzlTfSvqB2RU03IEavPzFIbNoCLvQLSeXZs0CwGEXlZU8SQfYSBxgNQCeKUG
         FPUi2nSAU03JWvYt3bBHZ7VZ+9zhb8xLtmtQrskEcqjOwBhOL2uliwEQpvegseCIi7FD
         9Ypg==
X-Forwarded-Encrypted: i=1; AL+hErHPkFB94Iec+XCyeqkIgk0ETJ/rfxXKE90guzF6QPNj1mWEIjBq1wcChgt+Sz4jfberXLJYvMCANSVbPSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt3gKlKJED3+T2XQG3KQplREqibkvH7cw1g6tMvJJKWqjX4YSB
	XjcH7hpx/3BoMYFq3gs2r5hH0gD/GyWFJs9/+U+SjVNVZDeSJ6hRbeY5Jftd0QFlEbmO7aLBQQ8
	cBZsw4huCrAKNAyly5tTQJfF2cwRm68snTgMfebHX2g==
X-Gm-Gg: AZFdTZdF25sKCWGf+5eMxauyq9EiHl5KljlBlVa8iodglI74pFWjKZZ2acxe/RBPVUa
	x7URIzLZJk7bDEjd4breuTjQtb89o1r1HRxNfDjkDKMRk9CgvL93wiw5/PfgQyUIE9Xn79Knemc
	GSHhpwIuH4NRQJ39RrP4bSMqwrJrnI3adBidPVoxjXKNwf5ZEghaweXdGR87ETSjjxRpTEHdSsi
	ePVUfodK/Je1XTIFHYyQ4pzbIDkyOvuza6MZemGc4eqedV3dKjYYxDkjZkKkkDSRjUvWWx5sq+I
	zOjrlJtlmliTNuCBo7bRiX7ae1LdkilgEp9lnunYSIVTxfEE53eJqw550EW735suxpeRbquSaxL
	eFEu9unHNofa+Rpj7iasMOnCi5uSDcyEsPyPeqEIpVBBf8C8n4nNbAvlrwRr5yqZ1afkIcA==
X-Received: by 2002:a05:690e:400b:b0:67c:257a:cba6 with SMTP id
 956f58d0204a3-6802db3f256mr127625d50.62.1796761892834; Tue, 08 Dec 2026
 12:31:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-21-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-21-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:31:16 -0800
X-Gm-Features: Aa3M54qPzqZaBUCSuNqrQbQET69e95tpPA9cm8KbhfBJwy7oa6CeF4PvIg_7XyA
Message-ID: <CA+w=M=QWccO=P+rEXukugtpz3UmJvSDa3hOtNYWjZ4nvJc=xtQ@mail.gmail.com>
Subject: Re: [PATCH v1 20/21] perf symbols: Use dso data cache in dso__load_symbol_names()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> +static ssize_t read_name_bytes(struct dso *dso, int fd, u64 off,
> +       char *buf, size_t size)
> +{
> + if (fd >= 0)
> + return pread(fd, buf, size, off);
> +
> + return dso__data_read_offset(dso, /*machine=*/NULL,
> +     dso__symtab_type(dso), off,
> +     (u8 *)buf, size);
> +}

Once a name is strdup()ed into sym->name, we don't read it from the
file again. The 4 KiB blocks still sit in the cache until dso__delete().
That's small for sample-time lookups: max RSS on my recording was
182 MiB with or without this patch. But dso__named_symbols() reads
every name. After a full walk the cache holds most of .strtab and
.dynstr in addition to the copies. For the 338 MiB binary that's up
to 35.9 MiB + 20.3 MiB.

Since the blocks don't get reused, could we pread() directly from the
cached fd? dso__data_get_fd() returns with dso__data_open_lock held.
For a full walk I'd dup() the fd under the lock and pread() outside
it, or take and drop the lock for each chunk of names. That way other
DSO data readers don't have to wait for the whole batch. We'd keep the
openat reduction (1,223 -> 52 on my recording) and drop
read_name_bytes().

>  /*
> - * A name that cannot be read becomes "[unknown]". The file name is built
> - * again and opened in perf's mount namespace, so lazy names must only be
> - * created for a symbol table file that perf opened there by that name.
> + * A name that cannot be read becomes "[unknown]". Reading via the DSO data
> + * cache opens the file in perf's mount namespace unless dso_binary_type
> + * requires nsenter, so lazy names must only be created for a symbol table
> + * file that perf opened there by that name.
>   */

Before this patch we'd always reopen in perf's namespace.
dso__can_reopen_symtab() only allows lazy names if the load-time open
was there too. With the cache, open_dso() enters dso__nsinfo(dso) if
the type needs it, and map__new() can replace the DSO's nsinfo on a
later mmap. That means we can load a DSO in perf's namespace and read
its names later in the target namespace. Is that what you want? I
don't think it needs a guard, but the comment above
dso__can_reopen_symtab() still says the reopen is in perf's namespace,

One small thing: dso__load_symbol_names() now runs under lazy_lock only,
so read_name_bytes() reads dso__symtab_type(dso) without
dso__lock(dso). symtab_type shares a bitfield word with binary_type,
which dso__find_binary_type_locked() writes under dso__lock(dso).
TSan would flag that as a data race. The value is always right since
symtab_type doesn't change after load. We could read it once under
dso__lock(dso) at the top of dso__load_symbol_names() and pass it down
to avoid the race.

Thanks,
Alireza
