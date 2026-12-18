Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621430;
	b=RqruPNnjA1pU0RLfvz2PDa8lmzNYoIIl/XeEydifKlmbeIZicT5wHfug9jxgvKVLGRH0
	 Z0fkt8eNWqvZ1udUcrGA9aboCvK8LCD2XMn7GgQkx+XZEXDHsDHZ5kecyZgnTrdgZqLGQ
	 8GUlw2XuQy/8NAVPJ+eemJ0gUVmMqJQl1vCHeKXxubzYS/J2l90uAZijy7Ur95wbKkUbu
	 v0nyeIbzYkM3OFINxhlONLIaAnKDnruuZ9JuZXx6eDn+bEmbELIwIEregi77FX2qa1WlB
	 O6m49rzKWIQVLenLBR1PW+/+nfOvkTCMgaxjFdv75qC0iKtryVKNZuRaQLzpEmG59gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
	b=HS/ItmBCY5X/BZXV0kOC8GCJ/Fr/Y11vSMccbxx10hG/I6e0rtOUwjMuORzUhqH1xd6a
	 ZwmLdH/qSWyuZvPasYjGCqWAjniL2KiIJEAyiJqwSJVbSARoktLT1U14xdadav+GY4KdE
	 7XdADoaFtg0LKIzKWytkd2C4USmym0SSitqgJj9+/Fw4Cj7W+pCYqulBEJJscB2f7GeSA
	 gooPJE3I8blKOl4vq5OQrg6GkMePdWe4iqv3BHpNTSkUyIb73MFZdAkDSw0jIjIVOoh5y
	 Lbom8zjE7vQg6QA8HnIO125GAMzFskkqmoslyuNGoCiMqw/a4KerJmgcMVPVGBKPpZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c81FDceU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D774F606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D774F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c81FDceU
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0361b7cfso222674385a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621429; cv=none;
        d=google.com; s=arc-20260327;
        b=GUVTRIJvgZYt/H5zA+MuHQNXE7OVMX9j/X7cYnm5vZ1k4W8drh4JUn8HC7Q3ZfyaUJ
         cLn/qPBLV/uWziG36HnOGPALyFQSSzySEP54ko8ULljr/sKjWvAAsmMSRQ96H3w9o3y9
         ATFR7e2bWv7wwUylqr/S9EJpSSSKQN/xy45JbEcNrB/MrDnSNheAwgOHQCC4RPj3DExQ
         K4wbA17DnIdO1KsiTyuxqN4Z6ipGOkuWexExKhhsjDrwj6SVVxfOOvMCiU8vT9ugrnJs
         BbuGU6rofI/uAMjadqlnVkEboM1VN5G2CWVOX6zJIbV7ESd25OJRSJJ/3zjUrxxXKETW
         jdng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        fh=blK+EVkLkGaQfRQoGu47efSZQrrDnbSD8L7fsDGGmiQ=;
        b=hCJq/zrid2KNddkqi5C6QphqaXoi5B/CpmxLAPmMIroJA2aaa4SxJgDxyNkM0cJYEf
         8LtIkfhdPLstPSZRbz8FcA9OuMh/m+SFjxWiTOsbf/lnUDA8YFQhzzRsBdUZxGjW5vhq
         vJzOX/Tj2UGs0xdDw/1Lg/1u+h6vb/Jb5sEM1lPvsJycbEEfMT3RvmrBZ7eeHJ8wJmYJ
         +WC8EhxlBZhVrBcXBGEQfv1gLnxwF5VsAybOB4uHRJ0+jatfxnqnR4l+p6Ud2dub6hB0
         UGxahW9ZL0ptcU9cDcWxAlf7y34zT+9FXsJ8hXQ8uFW3VHj/qV7dH2b6yepoRPJ6N/0s
         MbbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621429; x=1798226229; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        b=c81FDceUzxfNHFsnMbyrbWcuTMBR/KB9zLCgyb23b1sX5/1f8tRMv49oBhETZG8I7Z
         Z7OiBdKLudem/2mbWTTPUixSADLkU9AV3qs8NBODpV9bgZcnqd+payVh8YyXW7s8MnEw
         gcpqpTpUhm69U9FbYToUiUq9qtYnZ4j4x9/4ULjc6hvLmrjnxgqiQAonPBT0ZMFqVOHC
         Yav8wt/W/2ikf5Xah1YEG90yy2bow5c/0qLY4GsYYptZZqRql8Crhrc+nlwrh5268JCQ
         BOWXkfZsYhZU+X1aUpotmYd2CE+d3hkXSZgscbIOAuj9kkFkjo9CPQOjGKqty11o40Hw
         6GvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621429; x=1798226229;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        b=FqWHDp2kPljE+A5/eitkJJeuh1UNPZ2LrlOjr9pepjQ5x7JfiegSG+6+o42tSeUUU/
         409tm/y6TwD2XdfyGwoob76CpwG5vY60FYXinzmoijGMLwFeaEmPeqPSvc5skrEVRQDN
         yjgEVnIsrTa9Os+Bqm+LfEklduxgRB4MdMYpkAKn1rTmsVZH0Fn2SvrSFmg6K9Skul3O
         HMH8GRLE2/66eNt/7vUPh1nGT0vFWcQv03LRYYMLZRbv8gcYm/2uX7PXlAr304aWOR5C
         jt9niekcLcOHKxYFV2TVudQLeL0QCmbQ5Bj/DsGLGhPOb7MrjA2xHGyawwQsUZfgSs/z
         0RZw==
X-Forwarded-Encrypted: i=1; AL+hErEHVgo3F171bUzyFGxZ3ohDrev6DjM85+euFoZEtHFYGoCG4swa8vnF0oamA48UmS/5T2YMBiWv9vbERqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA5c/KZ7+fn6uNWdyNtCIuOWruL05rxCSg248cJpbk4p89Uayr
	wr/rG9TzG1M7U64eCHfLxaK4bJjuZTKMsKPbHbN6cRfjeZbaWPz0fKuIXcS0aoFmTfmrYRdfSNy
	6rMLgGvcFY6a8AZVlkCeQx/TFwoyxRG/brp8F+eBy
X-Gm-Gg: AZFdTZdn/c9ZqpFuDzQzfjGgkh/MVasy7txkGQ/C3vL6f79cg6XF1eRnlhexLYYSx9g
	fTDGXTwu0FoJpfccJxBtocxYQBTDbYm7rl8rV/cIiOP6KmQKS+TF2Jd5xlYReFCjUnf2sdqjXVV
	lkUzgco9HbPXyvVPgZvPF3nd4mAlOuxP3kTtQqgxrFp0YY9SKQ7qv7xwv5TZnXamPNBcQUqGPJz
	5PtI55HXBaqkAnOSF1jOyFSWRp4CNUpqlUR4cHxUhREzUvAx1+EZEon1jXCYesXQ9KQyOdz2Po3
	VMybWFRQLXATQH6UuXgw+ClX19AZGaV+PQDZrkW9GDJ7hoJpmTkp8eSnhmlGhdKCpTmLMRvhAtm
	l4DkVMU458tsEDLBhdDdXxcr6wS1F49dv8FuSfsVD0FgcLf7BVoQsoC/l7rilBNU/Hz2jaFq8b8
	FPitqKeGYjiaXP7xPu946OtsXNwLlfRIw=
X-Received: by 2002:a05:620a:948b:b0:94f:9842:1cfc with SMTP id
 af79cd13be357-94f984228camr714133985a.8.1797621428281; Fri, 18 Dec 2026
 11:17:08 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:07 -0800
X-Gm-Features: Aa3M54pbCd5jHaakSVSvf52DKoImtkXijpruDbc-HG7TXRdXA4GIgOnQm_qkbQU
Message-ID: <CAC0gqY4B-m0qAxVLdWGtEJMbpPRd35EyJmD96tn37jj162xQpA@mail.gmail.com>
Subject: Re: [PATCH v8 20/42] drm/vkms: Introduce configfs for plane color encoding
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

On Fri, Dec 18, 2026 at 19:28:09 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- supported_color_encodings: Available encodings for a plane, as a bitmask:
> +  0x01 YCBCR_BT601, 0x02 YCBCR_BT709, 0x04 YCBCR_BT2020 (same values as those exposed
> +  by the COLOR_ENCODING property of a plane). If set, supported_color_range
> +  must be set too.

The COLOR_ENCODING DRM property exposes 0-based enum values (0, 1, 2),
whereas these ConfigFS files take bitmasks (0x1, 0x2, 0x4), so the
parenthetical in vkms.rst is misleading. It also references
`supported_color_range` before patches 21-22 introduce it.

> +	/* Convert bit position to the proper enum value */
> +	val = __ffs(val) + DRM_COLOR_YCBCR_BT601;

`__ffs(BIT(x))` is already `x`, so adding `DRM_COLOR_YCBCR_BT601` is
redundant and only happens to work because `DRM_COLOR_YCBCR_BT601 == 0`.

Also the same base-0 octal / `configfs-vkms` read-back format note as on
patch 18 applies here.

Thanks,
Mark
