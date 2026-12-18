Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621423;
	b=IkvTgDn8FYU0Ek4NoJxlhYFJ72tsXlVAmmsliO4l16r/mg0cl8sgzKq2SxNyePESFWTs
	 Tx9xmyE3ri+DcVqkjKbytEl5jJ8hhFC2Z+sJL4hJFlHtZAnq9GNdOsKorXc3yH8MjSsSe
	 GmmcfG0MmbQfLwfBi6qaD0IzITiiwezdIQgAwK9lImYi+RNbGOINjPi2ma3JHITjjSg/n
	 WC7ZbqH3Y9lWSX7WozQQqk+sR3rd6tw0gq5pIeuOQE1N6rX/ufZd8XRgkbd7tWDKciwU7
	 XzaAVDYQyjg6ye2lIf+XpfzKvmOuqKiPz39SR+o6NA61ynxfbLw658H4BJwSU3hntcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
	b=hDjBNu+Eut7NewJy8sTAcEbGPnVa+V3wv6mbG0YZG0RIDO2kHI4t6sWaTqbHqg6zaxgi
	 iBlBdD4H/MMRADP3nouGQaXqLObq4dpOzHbvt4CiI37P+ztneeVBvLTSA4Sdv5LguUbPY
	 scO0Xa5YFoOUto1b57H6yW1CrV/6yNIE8BNitChGOdoJU9TDtac/PUBREysgKoHubQFoG
	 tHikMTn9IspApy2vNuUB/zRAmeWs6oDTRgKdcIPH/2dmDzZ5i1m8IxlFu0rtEctQacDv+
	 fuyTS8rLsJsCzS1MT8Tq6QWBiSn4DC1iGkHTpoAxc+ZAl7mD9jLZ+DQIfZpY3Mc7gVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yg37MBm1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42D3606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42D3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yg37MBm1
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f2f2edb19so201654385a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621422; cv=none;
        d=google.com; s=arc-20260327;
        b=p+lpLwhq3DyaVI5kC9dMexjGVAV0KkqALMEMPf80KGzLJk8XFFFcLlntbt17UL9qg0
         NEFloB919WkRill0P/xQNW0lMNwKxDCWviO+lfJ48A0Z6wz3dUsv8TrOHpEJ/5K6Iqi/
         iRR8Mh940hjTT+RM+hFmmAzeTNUHlkHLrbX7O4Xezu6d7wn+KIFhfpefN3ZbCYEwGEV0
         8QY6rDXYbJIj/vqL6W+2k6qZaH5WZKHZiYGC0lNfUiLuO+JUqa5F6ULmwHQk8C8ZIRpC
         fqndGwDf9SMGSM42tieZUcFwDD2SnrWd8EzUo3PdUaa96GaDwIpcBD+PrBTdOxvcMMBh
         oNoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        fh=aC29cdEelCzTGLiERGG502nd46EGd9/UUcDpSvVSV1g=;
        b=Ew7tZ8Pgr2m+egdvUpV2EHiNXC/wNumOFapFYwXRCSVzRqlDOXGPB2U/G2mfHK6Pqv
         /DunHA1jyyrK2ekEIrTvKYZQI69/F+DqDEpFyqjFXBCyQREbJAk7mjj7Eopvoz9O91lt
         Jw253vc/iZGrx6Bs0SEO6A89OHc1v3CF2ab/EHbakszs9vl826ezynKajlcLwp/EDZFu
         nKkmec5zqpX08uy1VpaPMoCwZ3MSGDafdGw0w8153nDvnnmouA3ppWIN0yM6Zv/dF99s
         kVjr+YgWZgokRrcK8evrSXDxJdiQTL5/R8VHLW11tjP53WfxfoRq4a6TUEXYPyH2vd9f
         h0jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621422; x=1798226222; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        b=Yg37MBm1knhCEAn4bdgTGkyZnY0WZtb0gG6yu1BzYtGNcSuyOolWtqYxGjqpmanglp
         UXPbuoDbLp22lu72XNTByTJ0FCKHDa6QHnqInTaYPj81WVw36gWU58i4M9l3c65Ldd+X
         3DpdEasSFQwOCjbPNDxdfhC+V3DJ42EHhMeH8eA+baxPtTEwcOSf5Ea9kyNSZyF583gz
         OnUuWW6n+a7pJRi6x0zbSd8ecvEkP3RdX6N7oz38tDfYPBRiuhKcZkreIX+ZWGSQyXau
         eCZcDJG42zN1ZslqCrN18cFssJ4aSsIf17TTTHq9U3JnCICSZsaXbqX0qOyOnK9Hoc02
         JJ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621422; x=1798226222;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        b=Rmkv+aXgIh2ni/Y15fCV37WLmlyBZX/2vRLxOYhkUa2jrvN4azF1yyXIxp11VwjWqq
         /RiiQAf/EYBK1RpYosxDlQjdogjLR8zqPo0LFAzSbIlG5noqOlP17uIix7HU30rjwEwK
         wtYR9wpOWCSdyVxxZrw9YffKDxO/dz2cXFQo63rfxE2Qm5l7EBj65XDdb0/VY9KnYPKV
         iSK7A6PGXV6/S7+Np7CF+qsgJOY6BDA9Fx/+OBkIKVRmQ8M3ojOvvCYNELDos7hHlCvj
         oZ6kjWOwhpnJ5A2eaEuv6+atJmAZnEKAeCLV+CiJsh/++0VZDNrQJTppgK+AW5okK7j1
         0LGw==
X-Forwarded-Encrypted: i=1; AL+hErECKEFhN5Md3tDo79PiUj204r4dEsE/ScnHisUHt7hBeEpRuTiSgT/YymWmRAin/CHARpPCFZcEdoEpIeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTDuxVHugFOqOPKyRJ46gevTAXHIsTJcmQsVLVljJgNfoYQD8R
	mVqorW1nBINjpZOS3DpMYeZs0Ba4gCy6udt5qyUAQi+npp5nVtX4HyRKPYXebd+YJwDA8BTmh3K
	QrNTiTUk2FzdlgqJybdCldQ2dSuyAEwUaHXpBP5WS
X-Gm-Gg: AZFdTZffJ385p9WuKfXFHHw8qNYdbBX8O8kTuXc+ecT7GpdClHkPPMQSVZ7V1kOtugN
	GBv2vRqMQLGmgAuiy2YzMKAY6tIxFMxqUptMcjUvuN9ZjwPeifdUSzpHyuieeOOXPxfsaSEC1ew
	3gzsNcAtuK2QnVjvI2XduZrTV/kNHWSQaDbREOOswTYRlD83LfS0sZHf6eFtpzgLzLWKESHsdbS
	jEA7iA8L0gWJCRW/i1DJMfc/p+u/S7Y3lQlEuRVwefZC04MoHvGgMPUMPFXgdcd3ahhH5TbK2OM
	1VSa2djcPU9s9spOPeu2Lv87GosSxKH2eAKIt8zxuuAVIDJt/zNSwcUKQt0RPTV9un3jm5dsr92
	R33osuPyqqJvcfwqlT8yZG7wSi4Y7g4KTwslPS2zsjLaip/WR4daEiAHB9OU8JN9mDV4e5f4m2F
	OatfdSQVfGMA==
X-Received: by 2002:a05:620a:5414:20b0:949:7270:b95 with SMTP id
 af79cd13be357-94f122e6a56mr875994785a.32.1797621421201; Fri, 18 Dec 2026
 11:17:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:00 -0800
In-Reply-To: <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:00 -0800
X-Gm-Features: Aa3M54ok61vrUZG0-zPqZjv7vzkn1FqbfAKwTe1vK4tMr5U1kjrmdnaFNZr33dU
Message-ID: <CAC0gqY6TGavF34DOXcN=aEruRKak6juW-3w2w20rEBpeEUcWnA@mail.gmail.com>
Subject: Re: [PATCH v8 18/42] drm/vkms: Introduce configfs for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:07 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	ret = kstrtouint(page, 0, &val);

Because base 0 accepts leading-zero octal (for instance, `"010"` -> 8)
while Documentation/ABI/testing/configfs-vkms says decimal or 0x hex, it
is worth either mentioning base 0 in the ABI doc or handling decimal vs
`0x` explicitly. Also, configfs-vkms documents decimal read-back for
`supported_rotations` and could state the same for `default_rotation`.

Nit: the `*_show()` callbacks here (and in patches 20, 22, 27, 30, 34, 36,
40, 42) use `sprintf()`, while the v4 changelog mentions `sysfs_emit()`.

Thanks,
Mark
