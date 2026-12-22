Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797976080;
	b=zpiORmjZa7oPwazJIhRo/BuD5ncTEwxa2x/sFP457oU5M0dGws2LoNhJ5Nqwju1hEpRr
	 Og+VfD+ducfS9GaX/CdQYnVZUZq+RlbcMQxV2+Gdrg57jvWcAFcGlCOBoCeXYzg2w8opy
	 K913rt6pB8j0LE9PecynxH5d98b5xbU+Up9Q47aSfNDRDyJU7VsiE0j4GBYdi9kJTu+aM
	 ySkLlbirwaGzqSCoXeLvW1OjJPnSr4GscBVuT+Vt9aRquf6mB4JYrrzl+Abw/A6WaDPfr
	 TvsGr4nmg+oGOWGv/cXRcjWzGFuxXl5C7V4d2UM/DAPOav90XLFkVF++12eW1mXvyOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
	b=SqmmmXGd5pnaUqwvxIaGo4dhUSj+ZwzfVz7jpxWhN+hq7sAsmyOPgCyeVfHVhNvALmy+
	 CE8iuuXrwwhGF5/6EeMUHOjuoPP7kqtwgqOLEKwv+qvYzFL5IMhjKPKuvog45fzurgn5Z
	 Q6EDvBKj67hs4OEOXjBEJRG5Z4JegTGc3QRWBwBmEJ+rvc8DbZo2dUSGUCm3G4oJoUePY
	 E9Eg7qCuQTxhePyFXVky6CrOseHH0xF/dscFfmfmPNCgDUIwE1R31R6lKn/GMyAxu2Vwl
	 Ybq0sBPgvSZBzKvxP6j1iokmQ/qu1ovsT/AyA/btXHXdKpV7XAyzY/oeVe5TBd61hlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfxPpjya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015E3606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015E3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfxPpjya
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c29300ebadso8140261fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:47:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797976078; cv=none;
        d=google.com; s=arc-20260327;
        b=BPqFqVFgxdxIsJwPTK6sZ4k0QRMswpiByflpc0VNs4ChYEUH203tzVY8ldm4Qx6qze
         R6jVpFtnhMz7fNoI0YPX6eZP4H7CeVa1IG9snGvJwwwmhOc6uhaN1crKe4l1rgCLT6/a
         pk0eHap8RXrcCFMQbClNprkCftoWc7udePA5XzgHRmZ0fcNPKEVT2+ApvL8k2aNAUXwU
         67OuGPrvD0wpt5YT4kwTOb8pb2K1w0VuAdKS8+GEz+YYQTtjbtdfCP5NbjUEnnOkFXGR
         5OBTscy86LEup7F2ujKPRx25STLMng08OvL7UF48irAE81oI9EyhbU62Va0gO/FQNSTg
         0oEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        fh=OIRZ5j9ARDjoEBZkNOo2uzbumLGnl3ZBkpneFrGFaik=;
        b=lo3r4AZ1PYhzgu5cvZQcmYCfV05NcpLod893vE9mBLCSRYJtpdBqVqwNpbtVKuQD3Z
         UIbo/qAyATkv20zSHDf0SXzkW+ox+VK4vzNftU2Ywu4Ae5pmXhIBViijMen/6L5AWMSw
         +XeAN9Z+y9KbI8Xz8oezBFxm7F+KM+Uh77XQMaNuDUX7ie3kCola65BjNClyRPPH0PmA
         WZgwJ0/bIRvkBILALaQSoL6bQpRZPE9Ct7gU4oqSI+CdjYapQu7pwaLKlhHG0H09qSj+
         7/Gm7tZoo2LUDV9dp4JEj7VijYstrd5ljZS/C17kzFvsm2jHhr1SHWbwhUGEMKSUgszi
         940g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976078; x=1798580878; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        b=WfxPpjyapm/GMMP1x59JBMfO0m3np9HJcFcQMO5a0GZm1lD3uxT1aR5mA/e7fOEfWG
         5xtEahrsTyQo0bpzGUMAycdPiBwNovjEMUW5CNYp0u2DH/5AgrJiJjpvGzstVrJ3rOwM
         Ud0TNG/hLVzff3gCx4xdvsrObiSQ7q+8NT3ipMi3bOa9PWs8DpkoJwT+zyJmZZ5S76dg
         kSW5DmamqZcfALhcoJ1HWWWjFuPsn2OyQOCPPY3W8Zp0kapDNd8Mu3anJC4jIXxL1exp
         hkVkQuLW2a/lOQKq5jMKviMNEDWMahTwo6oUrP4wtKxhG2i0SbzZv2K5PGtJMcMaXIfB
         LYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976078; x=1798580878;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        b=sY8mF0RQNsbu4vSibiIy2yHakA+bif5SN/EVAnQeOIV3sibuz2bSTKMo7WRsJLZw7B
         abTNfR/UYbTB5xT8zgCvXfDpREVAzMXYCxDbtB69VJl3Il7XPYoTAtzFBdlLGAGwQZW/
         M8sk5SOF9tdzMTlWoe6QHpXM7zTnevj7/j8e5N2vLfWUBSewpxJLCL0BgpmTpHSSia6W
         CUjbQgi91VzIbaLBYSmhjD05SScPy1LDaCD5H1U/TOrXi9T+09epeK4X9X0i1zsMiT69
         0GvWFf9txHTF1WD4xCloSPel9GEOacQmNF6HL9BOfkiGR6vhMmClZOTe9Z4ZFHyUeQGJ
         tFKw==
X-Forwarded-Encrypted: i=1; AL+hErFLpKy+sBr18xTVPgo9QaGqtlRqfAV1ZB+rsUF60vi5VjCFIoYjEAsvWIrSGbh8euCLM+K0dK4RHgpSsi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELXe9dISn4zs/C9Bu7tbaBYTPXmhDrlAFQo7hOwPz41nNtBnO9
	Qp5WFfQ0EAYrbkdhXPl5wG2BTWKbSjKFDWQdgBofsFL33Cqx4EYqJxF+4oFlSDvMbR/rRRXPyM/
	8Q2MlmzmD+pO65vtql2BLi0yFXdYYGrA=
X-Gm-Gg: AZFdTZfC88A3aTrhy7thU7ek8buLCIvKaeDZpREljg7DvYPG8iSHo0raQ6Ubp52QQc1
	WqpNeVttw3HzROt5fiwdIh1SBbm5XQ66CFOC/zVR6ecD2NY64nzmKeYo34Gq8ONFFfW+EZPkIqh
	fMaqTb+k9OPriuQQlq9Tiojp2CpETJSPsI/aSlm/ocNUHwaH5YAzB2OX7Zgr2OIw1RTZEMOyE5T
	GrlhVBxElowNHPbXzFlAHmFjSlBkvunrO7FYziPoO9eTCxGatWzMyj5RpjTC7UJvLJNR0g1tj4W
	VTz0O12FoAsDg/y9UhbslQ5A3XRVv/Chk0jRMnv2YlV5Kiv3yRWEs0MD72FWzH5e0s8r9hREUGV
	SkCTMQ0zJp7RcP/rDU2UAdp9zKBCIxpS4PEU1KlrXuQpSo/vakPwu2x0nub9H5HspGUHlxeKi+r
	5XkV1qHQTTpX34uK9/XhpgKl44n95P25k+PqtE
X-Received: by 2002:a2e:a99c:0:b0:3b0:3230:76df with SMTP id
 38308e7fff4ca-3c2518f700dmr9521521fa.3.1797976077861; Tue, 22 Dec 2026
 13:47:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 16:47:46 -0500
X-Gm-Features: Aa3M54rhbkYI1yR0XH6Z_aJ-dMe1yNiOmTVHRdqr4-tFu3v776jXjVUBrDpaCow
Message-ID: <CAESH5ociYgKxg_v1k6EMzxW03u_GRHtzLfNmhT=o9Jo03=tSjA@mail.gmail.com>
Subject: [BUG] rust: pci: cfg_size() panics on quirk-restricted configuration spaces
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: linux-pci@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Device::cfg_size() assumes that the PCI configuration space size
is either 256 or 4096 bytes. However, quirk_citrine() and
quirk_nfp6000() restricts it to 160 and 1536 bytes, respectively.

Consequently, calling cfg_size() on an affected device triggers
unreachable!().

I reproduced this panic on 7.1-rc4 (287afdc7671a) by applying
quirk_citrine() to QEMU's pci-testdev. The issue remains present
on 7.4 (c912c0c963de).

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
