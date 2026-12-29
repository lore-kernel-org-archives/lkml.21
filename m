Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534575;
	b=5T1bY3r99+PjGZnb3SfkJs7oKsnY0MyG6M/8PJh1OiLRJ8sExl4sTuEbXPiZgWLkLpTo
	 +iKY61I8W3tohUtHyUp49mUYzmlRJG4HeO9l2zE70tbErVJChh971F6waFRhJtf5fuCXv
	 b/FM+hl9H/PPBuELiauYTzxZZntpcgi66JZMzZt5gHWkPDJe/pkDjXvJXPQ6x9+UVWbHo
	 BkHPcbhtlhEl09Dh9vu/7rFMMBQryip5+ojmztzsz8LBqq3caoDlJb1FMy54j4ol7+WEi
	 t71s7ojlnuce14kkN+x1G6d0GlmoZVWQcmBlOKfXlI9CzLJBwbTnWmbxrGuDU0uyjKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YpoUEkcNAlBlV0fn5HMDK2pwqw24YjHN4mfxjhpEhM=;
	b=nhqHgldU0mgJkY11JXvJ8HOsuxh1QSu5IJgx+q3Go1eOmCipbuJH8d3l8d2HlV4Bzp5b
	 5Kv0fJha2Fhx/+rWlEtKodFlLaqfPIR8/50VD5JtuNJm+AcHpg+QrSpaOd8OnSLZ27OGz
	 xWuQO7s952XoC0m548cJX9SrUon7LbU9WBvcHMv7BGaL2VZn0C7WPrYO5/GdDe7Mvr0yA
	 YB9LAjfVGrSZmoRjPEwsPiaXnfzAE4oUZjg3daa+7Akhh6uAM6rzSMxzmc2gflVnFuLZx
	 yB+PJ3rFzRnLLVBQBMkbbBlZVtamb+Ueth0tPHoGEY+KCeHr0aQc/eTWlyZDw3ulW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cH/U7Qpa";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1167606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1167606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH/U7Qpa
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a82078eb6so5649366b.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798534573; x=1799139373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YpoUEkcNAlBlV0fn5HMDK2pwqw24YjHN4mfxjhpEhM=;
        b=cH/U7QpaW9lUq7ZntA3X5VYeTsGe9zfIo+A0JN/APRaCQ5/LNGtTnLQBioryNYyxej
         +W1BqbomREgeJJQuc/GwpB1FUzfi81vo1gRizBcHWojXx+Rx6YP2LRv1PUlj+O9ZNJ8s
         Vzqos4dVE3TnmfxKXpK5ANUL+rWcOFVXg99JWCSFEK1pVBV06tttqKSeMExMh88n/wQM
         wxR9ipIGoca92DqeW4OizlVfBTaWYyrhoeS0IJrVBNHVA5z9KnKSAynUu1mBDhimzc40
         7toO1h4sC1vTSCgiTRVpn/esiXR1IT+1HFnKXfn2PyAoeXkHrMm5Xznb/WnirpJLPFgk
         Bprw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534573; x=1799139373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YpoUEkcNAlBlV0fn5HMDK2pwqw24YjHN4mfxjhpEhM=;
        b=UOpU2VE5jVhDzRc1i9fV6qJcBIx2b7YwSvp/Le7qVIW1sBK0+rSpkiMv40fJuHNJnO
         JacJ5+qxQqaFTorr7wtPKksKsfuvpepekkVfuVKxebUhXDFP8OHRsGBsl5pWXtrco9l7
         ssE84MM4+ASfLnbtvw563W3mzybn4cDj7YwUrnUS1+QEm8SplTdjWtLDJdzbm4DAJWi7
         FNocUeTyUC392F0XTaDJs46myR1coInSpObiWef5laEdwHzw4sLttfxc+6OfEWulxndy
         kwnUKQfHLyn5kuUflZ0MpsboNvrAgq5MP1GVEVmyKdTskArB3t29gS4F7ZXq29WJAqdn
         yctA==
X-Forwarded-Encrypted: i=1; AL+hErHOa8hE48lZW+fLAVV+iA+/6rg7NTE+L6hR3hxKihOikc8aVXpDk9NSV1XFcC3SBTajLJQAakmplXA2T8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv4lbt6y5heGXPAjjHA0LgrQYxeVEivGDXiPH2TkJTzGNk64lF
	J7guBqsWRl3QmNkP8ic8wND5K6yKVb8noOwHA9fnk/mJEh6qthGWq0TG
X-Gm-Gg: AZFdTZf44m+O23dLoSh0x8zS+AegF8hy3Oz1ehRIZsGcrUEDoTT6fhYWMIAF/7j3ihx
	Fl8Z/XE1W6BIOj75imDFN7XaeFJ7ysgD9St4N1ZunHDIssvNFyR1RrUvwwwP3T6+i48XzRj89va
	W/b7ylzj5NYwCfjXJV1BdBWhzKNHC8ZErvb09ML5RJpqiPMqlDvw9YFtYjlLKTEi6d0tR4Jhc5L
	ycWAj5iNb8sM+o4fWo0jafT9wenMPTPSCp90R+FKVV0akmdVaRmv8itVM+IywT/2Ft9ugdvyZz+
	4YzkOl6L2FieUegy7uk2vUHJLO5v7jWPK/Ca6pHu3shp70AJSS0v5dsHk1otecRIlsmXmGgcS0i
	TE2c5GuIlAdBNFuewkCwVvbgIQShhVaj3tVRcFTve40jS71m2RL4Wt5Zt6dlq95TLaq2IKeWXSn
	ITJPjB9QF1aSU9xRQBCUJ6ZBP2Lp08F1WS1+mwEcPAk/yV0Pf7sj70XECUgNhNUIv33oohXpdxx
	7OPZovlSeDh3/eW0aDd3jekcxWDM3DAPfS5IGpyxF+V7ivUjEldOn3F4y+r5jOGTKHlndw0uyoL
	AIJNx7NYkHaRs5VXLb2TIypDsSWkJA1UyhBqeTzWMor8qEKdJW9AUshjoA==
X-Received: by 2002:a17:906:99c2:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c59ea8257e2mr1238888066b.30.1798534572692;
        Tue, 29 Dec 2026 00:56:12 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm861542766b.45.2026.12.29.00.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:56:12 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: qingfang.deng@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	conor@kernel.org,
	rabenda.cn@gmail.com,
	alex@ghiti.fr,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the SF21H8898
Date: Tue, 29 Dec 2026 09:55:18 +0100
Message-ID: <20261229085517.976511-2-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <dc376eba-fdf4-4323-9279-3b13dc5b41fc@linux.dev>
References: <20261229035237.69657-1-matjss3346@gmail.com> <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev> <20261229055331.381073-1-matjss3346@gmail.com> <dc376eba-fdf4-4323-9279-3b13dc5b41fc@linux.dev>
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

Hi Qingfang,

On Tue, Dec 29, 2026 at 02:25:21PM +0800, Qingfang Deng wrote:
> Without KVM, what's the intended use case of cbo.clean/cbo.flush in
> userspace you're going to fix?

I do not know of one on this SoC. I hid Zicbom because Conor asked on
v3 whether checks for it should return false when it is not usable,
not because of a user space program that needs it.

> Self-modifying code should use the baseline riscv_flush_icache()
> syscall. For user-managed non-coherent DMA, your patch just breaks it.
> If the goal is to enforce the memory ordering in userspace, it's better
> to trap and emulate them - by clearing senvcfg.CBCFE while still
> advertising Zicbom. ARM Cortex-A53 errata 819472, 824069, 826319, and
> 827319 already use this path for its `dc cvau` instruction.

Agreed, that is better than hiding it. For v5 I will keep Zicbom
advertised, leave CBCFE clear on these cores, and emulate cbo.clean and
cbo.flush from the illegal instruction handler with the T-Head
operations and th.sync.s, like user_cache_maint_handler() on arm64.
cbo.inval already traps, since CBIE stays 0.

Conor, is that fine with you instead of hiding Zicbom?

Thanks,
Mateusz
