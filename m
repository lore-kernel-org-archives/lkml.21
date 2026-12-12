Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797117871;
	b=4pZX/wQngmtz2ejAqIvVcRIAIUMAqX1YaQahxY+qXRysx4IazfrS798Quo+D7+ikVcGQ
	 vyoW8rdiTz5Db2fDj818mC5O78F+DKgEwqirN4eW9bO0aEkoEcA8L4wH+KCcomm7k9PHG
	 zmLZ5WtijbV70Bmb5QT9h8nYC08n0St3J5vImjtdZ+fXL/C7VkEJunW6N7i0xB6GCjc9Q
	 foBpECwmNfMn9gna/tsxa63CiFUxiAmS5wfmKy+FguoabHjLbGw6URHTHSr9ARMHvEUrb
	 3jDnjYcHhOFJyV/fq1DJGybv/swPtRaTYiLRuIH8Qv5PGDAP3Qxsp/rZYCKlReGRs7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
	b=cuZu61QxXssDclZxpfBloDbgmmfcNpjqWHiRNfuVEWF1acu1OHUQj96xxtYPS5m/CnUJ
	 YygbhzhjQpiDXAqA0UQRRYjK/Gg482olTasrAcHtTo5wAkQf3Phj6YuTu/Bl2LcMua/FH
	 UukjKXRv6fvoC360QFEKTL5bXMauuMCiLapUw0gtGhJZ058FP0vYv7tmTgDp6J2IRARlD
	 uZEu6UQKd/CsM7xXNC03LRHO9xz1NQ7mBycjvj4O+I4j0msJdtXeZU6QZTlAEPRUI+yUw
	 3wQz7NeAzCNG6K5h45ydvE2l1cnHSaVGwQseE/XYWKfhx13ikC7KC0yPERWNOgVXLHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=sKuPqjOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807EF606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=sKuPqjOS
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b2d14968c9so17528537b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117869; cv=none;
        d=google.com; s=arc-20260327;
        b=ooZMKwL8FBREXsls4QrKBKXTlxlT+xIAAdugOs71IsUM3PdHlUOLShMp4PtPVcjgeB
         rtr2/Apxw7TNbZgtWlr/GZHvmMpZrtB7Qglki/udGBHCKo0DJJlfehkb0kcGCmAkyVIK
         UaSzlVPnjK6w03WNdM3i7NXdxMlUeXLK/cPuTwaKNQZ8A3TLGJLW5fJWVJDXaBzYd0j9
         XXAC3aHIrmDyn3puBhkS+q1bvm88dmN49cnd6V9Nq7cX11V0ZIU7bctWTkyMDf2DDqy/
         jsmdQPfkwIFWren+PPqQjrjorVAIcCY3cuDswt43rhTz4vxJZiX9a0QbCdf1uYDlae9c
         1EFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        fh=KB00JHXW1OfG1JfpuEW5RCXBFL5RRGZt55Fgm8A1gdw=;
        b=a/n3ZGWC7ZGLnyAuqniwmxImI73Vb/Gbh39oC5L13yRHIRDFD5QkbMTWLxBEtfNhRs
         XEiqPmhXflt4ffjbf15e7SiTW/Xh2B0PE5Sxcj7HCT0wfOd6T8JTVmy9rK7i4CDiuHxm
         ju53AoIK93IswJ7OitDS58S6FYe5wSu1vVXvz0r766TVllU9RitTftD7RW2rm3AKY+JI
         lOMQN23q8YI5jaGsWSCgLVjE1tCe3H9W49N+kkicIhdhu1BdYebinC2m02j134OH1PaO
         RTRQgTRlNX18rKWXlnnI2hrIBhmJ7HuG+rDzgTY4NKqQZbxtUXuw4K5JYj79U4uf1Gx3
         wgig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117869; x=1797722669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=sKuPqjOSfP1ofk50HrxZhrJBrmZmsfM70HjPiT6CEH56nvYzPEZ5NbVUfdy2fnF/FG
         Ah6C1xj0cYPCbJxWMbtV0wXu+6MtFipBNFELvByD0YXYBDxkq5/8mg1bpZJjOJm8RJjc
         MpTW3Rpq/UlgHtfGdXoRGs2qT2uTLp5mY+yPo+OSPl2FWf8+BdEQHW6Wfvy/PrAxSrFR
         34UpwZXNzSyheKxAjdsFFxxoG1T42E9r0eNRVZeGa+E4k2Sf+5kAa5OqKIi16KVX+Yzw
         G5ZsSHmGaUGzKnVzvUk4q+B5B7h3A8dtKIlR7KuTZdl9LP+xNxHqTfIDZduk5pXtr/CP
         7jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117869; x=1797722669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=1OhGsLyg6/MFYy5tJr9E1jYtaEk1Ky142VkOLXJ91vo9pYRtGcNjy6W7muuKmFulg6
         ALUhT0iJguITEbC2+/hbcyFNXqeEpB/RY95aDDXRr/eeCjUU+Ue4KzUweI+gEZN9s6aW
         O4ejigQ75vrGn98Y/PaiMDvw+tpNMZPyKIiCFPvOPcDZHt/7xi9n6/pWNpt2m99W5+wD
         ZDInJu/arJxp5Nyq67BVk59akBc4OGLN3hdYV3mHdUCCTcffGCIPByjidOYobDKC8RSr
         QbFkcT2bzo8Re1AP8V+ARnJLnRg5STy7P5G+clan4EHgcaU8hJwAxxHCi3BSsMwE9AxS
         N0Kw==
X-Forwarded-Encrypted: i=1; AL+hErGCnq0hQ3zf5n7HBUvYDigbCMhkA/FY1K8ALdnbG7Z+LAgZlTLhp8E8iIC8uQXNCJlN3H8GZNPYIZGAGjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7ZiXahutMzmgMhL8Hk7KHt+9o+VykZhbpx0qeMgVZLc3CAPuQ
	D3a9J/0Gc43MvwnXWcZbZFyeyUjrNyc2ERzBLL5O+NmmiIevuNl0LArVDLD7dLr7BUq5ra6zwWc
	YGvZiXsJretF0vvDhhsQzA7Dm5NYUEEo=
X-Gm-Gg: AZFdTZcjmut901QB0dMls0WUADswSQ7Pxt3ClX0fN7jpT2dlNs5ntre+ntMVhYzsVpl
	nAUjSSZ/gomyG3rYkMo7T/XR+VLvTJd2a8oHccXLnEdC1s83rIxOA1n3mY/ocnlXPkqjwsCdmM0
	KdqNRLFsNvdukCntOP3/qtxJbyDx/zvtgrrNJro4Ef9nD0yzx/rr+gjYj2st3f9aVq2Xv72dTQ7
	/FA8HVMhvS4UCQa/DwfV1dSoBSYAN9RM1sjJqWxZL2nwIXU57YmrBhlN11VrtUlClAt/RWe+Oe8
	Yup6YlyNT074qaFQKowcR/LJYdQqgR3x3ZqPox/fWhJu2QbnSCwMc6cV4E1/8HkgDLR4rsAYZZe
	OBrf+nibbQmUft/9BTgjLz/CeDGww0IO2AM368FlOB0R1Y8NNEWYmfMVlKi87283w7plfAw==
X-Received: by 2002:a05:690c:86:b0:8b4:d0ea:ca9d with SMTP id
 00721157ae682-8b77757369emr5032917b3.25.1797117869335; Sat, 12 Dec 2026
 15:24:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:24:18 +0100
X-Gm-Features: Aa3M54o4T_nK_XXZVdFKHUPvC7__uEE8sbJOrjs5VoTWCB44qccxH6lRqEEle-s
Message-ID: <CAFBinCDKt5px_Ot+X6VhtcTozmVjQKV4FJhWA7DGPkHmXZxhAQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:08=E2=80=AFPM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> meson-mx-sdhc-mmc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogi=
c Meson SDHC host")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
