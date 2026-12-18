Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621511;
	b=Hk9yRNWVNDGzAPykQqNnP0fHEPBaMs51Z+USg96jmqbwHflGPyP7aRBOkgXB/kdoVJ4P
	 +2OkXSCyN5lfErQPj02rzr+9pQCJLjBniPl5l8irZ0lWfwbd3zUM2GKIUAYZc/KBa9MIm
	 abtn5fYpYgJ8w8GnevUYwrKOIgzmq6g+nxZZvZfoKtJbHd4ONNs1f5VyyGyoujaj7Y1ly
	 EqH25p5rsOCTNcrZilJAzl506bxd2dj6zeaIdi78uepyiFRQwlkZxES/QKek4cwrx6pai
	 vgTJatsbiJniTpGgrPA12uzzTEz23+l08Up/RbV1s/cUnypUHJxSipkIwr5lfbu6WHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
	b=tyeNXUsYAVHqUbi13IdRQlkC8Xj/7JbVDLLMNIe35WPwEs8A2aL+25qHF+Jc44EgIKdS
	 lpm3esHRkD4srD1a+9I9qP6L+isVK/N3xW4RBCRyii+GmvBOl/BXv0trQMXn9+E8p10E1
	 CmoHJzNM5RUZwQwFKVfZypgt3amexRoNE7D3c6Qa7AF5Ede/0lPQpP+SjcXSEk1ZzGRBc
	 UsE4KJpd3sw9nBNyMGcZhk/4PVE/75aR9TRpvco5+sfs+BOQp5hXQ8/Pfu+wS5UpSwSAK
	 n5VsPiDsyPVWuKTHOyTMKc2EWXzhEfc+Lwsrh3ixTjqaxXqVpICp4L+BVdfPJpApD1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="He8/vu/s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44DA606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=He8/vu/s
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e717f7c9fso24810281cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621510; cv=none;
        d=google.com; s=arc-20260327;
        b=spuUDsxNpnDj8L/SdRX0hEwNA1LpPjJ65hdOzQRJIl/vC9x7HipOTx0mNZHCyHrCbd
         CS4tDHpqSXIgXNZnATyDkE5X2VMtLATF5dVU8Bm5LIYzM3ogPrGZNTBBXhcN9ZzNzSvo
         er73XYGjP8l/rjsMo8cwkPVIGeO78rjP3uf/JqTJyWeWtbarGNvHvfeem4giMSrABVuc
         QNh/vyJRXYLzdqap7sgK5LYXtSAWQC371kaEX2OWFzpnl9ToAl9jDzCGywLphKasiwse
         Q2P0S1xDVoXozw11Yf68UpkPG+cbG9LRkfwCToO3DOwTpD+stt4Q5ogJEGKloeoc28tA
         Peng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        fh=VRxjXP9ePm1aGbhh3QDUhevS9deK5l2F1Is3Sb6ZDE4=;
        b=Rml5aGu6r5FSl8fXWDJ6On2f2dCnXG92bmrMnbmyZHmgzHy7sQHQedMdlNvKphEF5g
         OaGUw835mqn7F0UDRBrTOpQaFjz7shcyJUesjWkjVdzeFrvL0n5Kyr0qr7vA9Sm6RrwS
         dtw6jV1aV5A7tpMzaSfZn7AVMfgMsnr7w0PObMiZp1CyvVIYar9qn8IVtci1DZD8n3J6
         qNggNEVhtaRhtrpzimPUpkBUbD/17o4eUwnJHvQqbV/ALLGYORCeUPqb0gBuKSg8gHcj
         PsH+9cpGquy5DWs83EOrT9H9JkcwHmhITCnvWvOmzql4iZpjALcnwUVuIn+Gc6KZU7Uy
         G4Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621510; x=1798226310; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        b=He8/vu/sCKYzA66LB+9LaiEy5gHycWWcrJGyR7gcICeFsp8V4VCmrg3pRkknK/PQSz
         QXvMoMVUFM6GfDksX95B5OZ1sMg58IxSw9J8wdn6wg3fCl4gSEuV3tplUjmd8oSV9oUB
         uXQiM1daLA/k0F+Y5mHcXcPtZZtXcfa4l18dAqoQbTHfH9SGDS7pVd6q3QMjCMT4YfKv
         spe6S/bFO44/b88lKAxi36S9HTdoW5hQ9zyE16pcbNK5SJiieQEdetyc2XWqZryihoV6
         eM49FMjWlVBRePHREBAPDOLtlqgmXi4300+h6bPS4/q73ZTjw45ubAx87KjbJZ2Ldc8D
         FqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621510; x=1798226310;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        b=A5cNdgzeJZvS3+yBa++WaZo1vwVtfuO1BV7qI0eP4+xfy2GFgq1nO4AV87qsKOiPQI
         uvODh55v+UwfwVIrB9iJhFMbKakIcxh+1E6ht4EKDslpsmnZDhzhwP5fHhufiQtC6s/l
         VraSNycARAgk9hKsFa/XgIqnoxZVNe9wvKpbFoQU1GY6hOiY+87SGyNLXUaWQkcOBdAw
         ExAMWWDm58RBVndqVikC6xADjS4oE3c1ioLIn/+yC8ecIiQFNbGsyKNAD06l3I3vHS32
         eajIXPRaQhEQWN8543290VN+KYZ+LDjfGuB1tRzN7ocas6Y4RXwNyO0tbvQyrNXaTv5y
         Apfg==
X-Forwarded-Encrypted: i=1; AL+hErFEtHTccVJJmhKSUii9ZyslteHDHjq8FzidWxYk+wcMgigdPDH8sPl8uSO41xOjQKEYjio/pTQ9jVC46I4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp6aGS7Qf/PQLsSpGU4scw48HdFAOOY5LbHz0eaqgfjurqwIwK
	FBIFd4FA7J0KVOTKvG0C+2Tox2KWvJ+6vxtD7H60s/P9knPOX+ddYiQcN2g9hZmswYxRCbV1C2p
	QG7UCDKLdcntAm/ZCjPRD6xBMA9fP0qCvbPbX4VtI
X-Gm-Gg: AZFdTZcfbOHQlZAgfPCmenjGozYcvQ99l/ne/gj5LQZz2wvpLJfpzw6z3QrxXluRG3d
	YRjMJwMElpuU969+xoVc5od0tEo0iU9uw8lzjcYeCt/h5ZqVXy5d2NyNe2Nbg0iB9iFg7eN0RgD
	L7uXKUGrmARAoIKJYgXugjbO8kqSQWgrXPx4UNK5ers+s+k7OYwi3wN4uxHaEVSnMKi/Otn3BEU
	Ggyi5RTSfnqyHPf0lHEywuxnCN816S79FV0yFptxguoBpJAjiD6bwRQ6B9R/H+zMp0hK1A6i982
	P8YnzE817ispbYhE+2htPQRvKH3XzhYew/P6ckJ2slt6YiNowbhU9vOjvKDylozXuuz2xfnd41a
	IXzYFoJ+T1z9nAQqgI/6i4AEOJ8VDi96rys9Im22yfjWxbvjAQW7gF2k+4mx/x09NYoz963lxz2
	WluewrNFTrRg==
X-Received: by 2002:a05:622a:1b89:b0:560:2999:ed6b with SMTP id
 d75a77b69052e-56050adf542mr103259101cf.58.1797621509142; Fri, 18 Dec 2026
 11:18:29 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:28 -0800
In-Reply-To: <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:28 -0800
X-Gm-Features: Aa3M54qowUK_Lq64MhKs9QdOdcHY3bM1-uMgNM6NtRvns8t631rJqL6Ztk3Qeqs
Message-ID: <CAC0gqY663LvrXG7gz7Q+eQTDhPeJdYceU4dgG0+06+b1u8Mz=g@mail.gmail.com>
Subject: Re: [PATCH v8 34/42] drm/vkms: Introduce configfs for connector
 supported colorspace
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:23 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Add the attribute supported_colorspaces to configure the supported
> colorspace of a connector. It will allows emulating some HDR features of
> displays. This feature is only supported for HDMI, DP and eDP connectors.

Two doc/message mismatches here:
- The commit message says `supported_colorspaces` is added to configure the
  connector's colorspaces, whereas the attribute is read-only
  (`CONFIGFS_ATTR_RO`), derived from connector `type`.
- `Documentation/gpu/vkms.rst` says `HDR_OUTPUT_METADATA` is only created
  when `supported_colorspaces` is non-zero, whereas patch 33 attaches it
  unconditionally (patch 42 fixes this; best to fix it right here).

Nit: `colorspaces` in `connector_supported_colorspaces_show()` should be
`u32` (not `int`), and indent the line inside `scoped_guard`.

Thanks,
Mark
