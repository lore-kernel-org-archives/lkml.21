Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521316;
	b=nGzkqsk+22xmCBGl9EFUJJ8S683QO178lnZPy2FAuuGOQMO2XkpWL10yZlqsy78X7Mnv
	 M58Mg/qiuB16cOT1G7f4UxB80VBYLarSAwVp6lfEg0Qft+vbcNLU0DBOCZ6m942UHwHv3
	 VDpSed7Teuk7m0heljrNaKLaOS/34rNKEPA3DdghriS05K3/Ov8PpmG8/u5Ne8smuVbD5
	 WKqehyd+6h01SGyRy2GlmO/X0MW1DOyZ1g5PleojgZcQcaE28Iy7EWl42KCC7t5rOckft
	 xbNpCCp/5Cozcg4C7xzNPGh7hdFfcS1Qe5gxsbwA3eD3uI7horpT7e6RjEprDXinsFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
	b=GdezoZDGoVZQqAwZwecJo+QJCAo1DC0yCSEFgM+lOtj1ftxk+UZaYE2lqMIFneeHBhUX
	 gM6yIaH7QIJiUu1oSKz1VwUzONu5f45Brrf20l1ZnCbh9GQfzswPrtWSgJ3/zCl3RoghH
	 2ynpz8cIQO4RsCr4z2FUlbtVzOewRduXVSpJdaMWayMzFU8IwQTPEt4BUV2U8sY326tKu
	 EYHvYMMeADevuRA3pNFJndYXfVSLzPRbYQ56D76X4f2XUhYuwRD3WPKc7J9UcBlOkD795
	 5XSxT7aIdqKo4pm3emW+HZwdWWhEMxyamTo7HML0KKNNcvvBQ61zqJYMyaFSJX4YQiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GmmPNiqK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7454606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7454606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GmmPNiqK
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so413032b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521315; cv=none;
        d=google.com; s=arc-20260327;
        b=ZanVLQdC7+C/yLmt3FWF4+oUaNMlZGqlpkvYxkLGTsnyeTm1ohOh0A22X4dZGXMi6t
         UNgGMqfo5P2gNwA45lhZtmRtrNGU4PwwozQjS6nkjXyMqcU9NrVD1iq3AN5rVaPwWsmJ
         Unpyp4Pe4hULirrFOtt3Y9ZP4yXD3zKy2VDOoerhCalfHdS1pyfd79YfFJ9Du3Q9WiaZ
         JjSFnyIhKZvd/5/4RbQfNXoa4T4KMwe1lk2n/x6+k/MzZTvLCk+Fx4foSOrZoKzFHJuz
         s5TO+GRHqN7wR9txPsO03gnZUMiZAhZ1FemyRapjkmrCJkgckXO3BMWmZzQTeqZ0Xzff
         Sf0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        fh=tUMdO+1TW4qILWvsTWHotY+/Zsyvjuoy93nZ0Kexk1o=;
        b=QyTBY6vqYos5ldaOXPj7I3E/+gViofTdmtutAvmFVdl09ylOoK9LLlAcM1Oa1wDNe5
         eWuAC5WsZU3gQ8b9UYbcQdkyBGLnSdIBozK1HngYqAz/0ESuOdfiYeS4nn03NP53zkne
         yA59/HqAJvVdsoej1mVmnxvoEml/y0JIIQpN4535vcBoj8HQ9ktsMNU7nDma+GEq9GXW
         9oYGVbtsiL9b14cW4T9OR8Iw+CzMUDfZ5hpp/FAZFuJQNO50IeRpweJiXzWltu7ygeNP
         O5sxMoODNlGGHi6Jrd8tqFO/zGMxfok2FLFCV6G0hshPfRNcp8IaqLYWjojbUwALJFgs
         KitA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521315; x=1798126115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        b=GmmPNiqKorr/7dNLSyGuW8JeA6aOk2V5CiH4VnlRocQS4q/eniFovK6X3O2eTD2PEJ
         ycItvEDOdcwCZenfzjnGm9xFfeM+d7w/W9It1rNROZZSqd2ni+tXeXP3WIrXzA5Eo0d9
         mVmtIWdjbivT2D54VmvjS2urrrDvkw1oagWVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521315; x=1798126115;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        b=tXiZvgyNJZ3tiiN8mBAB0b1DZlJ31PK7gcjHGcF/BdSaYnai9IaTjToOeh0NXpwlS6
         XyVqNu8IC8K23fh4Mn7GzIgF2OXEOecGVzij0S8OH+UWlb6hTx0I/F9wpH5cRnMYAujk
         xqhH8N1GHf29E5pYhcLsdwy+8ue6mx6QSGMCv8k6Up6jSha4+QX1wqYb9BHRPHCOlbkr
         RLAESl1EkUJEOSKZjfCfDKdvfvUWuIproZLpjISApyLSmAkyfK5soZbXPYc7tM4Nd3Bp
         bJ2H4m+LW+6jUXutMNQXWRLJ3du8929Lj3AZ5ivMfoZoFq2l/egxwX9NJ4CekDIlXl3F
         7j2w==
X-Forwarded-Encrypted: i=1; AL+hErEZl4MjtdLy6x24R48znGP166PVtOVs/6efoPpZxruPKlEvNqYRhYmG7ol3hYrLJrjX/iEjQAo7IA619jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/JQb1QKoXR9j5puF3vwOzV16Sh6KUCPEGCvAt/6dqGhW96z5Y
	z23jcfC4/T084tz3jzPZ8c/sHL/BJ6ZbU97DZdfN9jmmC8nZEeuqPRGaJFg9AZNWqpiSmyBCPx7
	YMK3V+HRJYP1kGnR02bHs3b9xcGaeDusLSEDHoZIh
X-Gm-Gg: AZFdTZex6nkqyIzr4GHP4cDV3c0/hgCmxuDy2a58Bbm9FYYq8otE+UfsDWmpI72e9lR
	bf6/oUFMEYh7OT/IyqEGE8QsB7hd3CL/ihAR5rfEPmGNvwv/+8zox4j5Iqyh69vO07n+7vEF8qU
	A/Acf4Pt8j7L3QzJQ8p3glvJApZESK58dIa8eqc3KWVL624xB7FWLqBsyXxtOqrd5hkozRYVGZp
	YtMcVxV/hF7FvgQ4ufkpKxF4NkHhS5zQ40U8L86fAP6zheALNF8ogzc8U0V3cvCru2bY3KeKICW
	PQNpfxwPIWgcG6urxPgb2FH1/EAg/Kj3MJQF8lniadK14XLcd55mDTemLsdorpoPyv+cSymKEuz
	ySggsc3vLmS2KyL4uJX7dvWX3YvgketaigKecmHnSijNCdQlwEMIfKogrsVcKe3HmsGzzJaA2cb
	oHjx/aC6423Ls+RB0D
X-Received: by 2002:a05:6a00:66e7:b0:8f2:2638:b7ad with SMTP id
 d2e1a72fcca58-8f22638bad2mr21922b3a.14.1797521315256; Thu, 17 Dec 2026
 07:28:35 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:31 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:30 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-9-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-9-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q6EWQHbtOsuePIZY5XO-sa8N6MuG-0sRp9-lh_PGpNlcDg9TCSvoMq_XU
Message-ID: <CAFLszTiVSpJKYhfXe6Nw_DcQ_PwG6Xjqsme_CY0NGAVVTA_ePw@mail.gmail.com>
Subject: Re: [PATCH v5 8/8] fdtfactor: Parallelize blob compression and decompression
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> fdtfactor: Parallelize blob compression and decompression
>
> When factoring dozens or hundreds of compressed DTBs (either standalone
> with `-C` or inside a compiled FIT with `-F`), running `gzip`, `lzma`,
> `xz`, or external `lz4` processes sequentially spends several seconds
> compressing and decompressing blobs one at a time.
>
> Because Python's `zlib` and `_lzma` C extensions and `subprocess.run()`
> for `lz4` all release the GIL, add a small `_map_blobs()` helper using
> `concurrent.futures.ThreadPoolExecutor` to decompress input blobs and
> compress output base/overlay blobs across worker threads in
> deterministic input order whenever multiple compressed blobs are
> processed. Now that `factor_dtb_files()` also reads and decompresses
> input blobs up front, drop the unused `fdt is None` path from
> `ParsedDtb.__init__()` and make `fdt` a required argument.
>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  fdtfactor | 149 ++++++++++++++++++++++++++++++++++++++++++++------------------
>  1 file changed, 107 insertions(+), 42 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
