Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621402;
	b=i9qjk3P0WjavVZzxAgLZUgWDoqRBo0dPwqboTj+f9lYXOXYAou606X9TQK37n3t4UPRK
	 FNW50eC1FxKCDPyjyeKAyBUyP06ly8+ybCahQkZC43JQgW5PqRIintV1/7kc5WAXKKdQI
	 X49EA5KyuhOIW+7NXrLeXciZLehTXvYa+piSlz1NIWYWwDsTfCft0gxnvGaA8NjYNBiNb
	 039VbPt3+CJ231bEsUuDx/cIAW2Fste9ywUB/ecIyiUG8rcqp97UpQzsFqvCOQVBe56F2
	 bb82HWk+cpQQjBrE/0AnwNABkBB84pqwdk1IwADLdxLxkSies1UYVkseyp/iclsfkgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
	b=ItNc7IGFnd8BzFjPPFeJi94CtLfmDT/roClWkpKvH9oyvfi2WSQpKliKgLL1RbzGBZMV
	 ysvobN+NhkUjJQKWJzqgX0gm16lAHWUp5zqnpd4f3YyujQXLp/jDJsw2M3jH9P0bXrnce
	 n/qFEqa6tgpodeXbFMoG+PihzvPHe0yRGwBbv1plD6+phptI7tU+q11HkxI4nhmRfJyi1
	 V4Y7nCBD7CwO3DXlK6mz9NRAivtMrphCgaNOncy0B18bicEZR5SIC+RRb93eFixN5VR2o
	 sQMrjSQ+H3xEpOA7ZR0pNWr3fFlisQHKlJUYossUDuliwYPwJ4HYmyAEK9FMNcKVU1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fo4m0rWp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E1B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E1B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fo4m0rWp
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-560479d5bbfso22929351cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621401; cv=none;
        d=google.com; s=arc-20260327;
        b=HhafAZrIATNqxSXhteGSAevqlSjwo73QuCC30yAtC6nxpKWAJLC3XKqP+CrPbuFkZa
         CfZs3zQFwbOkB//m1MeUBwx1YveYpeJTiDg2ZUHQal4oJ8/KPDTzD3n0P5gfhOnGce5A
         RzSmaaw578VQu3x6xC6+Xw1wfICGKozKh+5dFCmfAsT/yz3DYNSRuHZD7bJHrnhjSskU
         //1sqqSfK5VsHgrDDLt/2T8/1MtG+KY/UlhJmknh5bO1SWnkAZbN9ENp1CPTOhS+8GHc
         seXIMecUJzQit1RQ/opVmBg+l5iIV9VN2DQSW4sbBH/zk9/HFxVG9SfwRlKBJXBVO8rT
         Tf4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        fh=dflAe03IuFoGxnNpNcAwE3mYefdoK4e0Zaf4tI5sKzw=;
        b=RNLrxW8uOWxucdAhJe76TolxzjKf+b6YDdM+xYoANBW6LYu4CoQvBx2F7SRWSfy65w
         B90d/VuGiixlhOoqfqX3SsZX5qEt6eiyuPF0veWu4E0EXNneqDFsyuUSJinevchxHzDU
         KM3J4v14Sg6wsp2fF2NiLlsHGFZqJokoA658j2+07BQG050G4sNUuZf2Twvvgb9ZJk2I
         7lgSJxUauU4YaWSYglvCFQhbmfUFP7mc5XbkRfdDyRhUPCJr75xHpvHYt366YxJgHCOr
         TKWgbToHgidwcK5KZ2oeGjyQ0RAKABFFWTzrKuhtt6QAYAwtz8ktzeGJ+CP5b8SZxtuo
         g5qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621401; x=1798226201; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        b=Fo4m0rWpIfRcQLgTX1YdFQTLw+Bnzj8U+O4VpksIKNEWWyUgJddGhtw0Ws3wjIAT2e
         c3PPMErWXXzvTGionI9S8Ke1lSNpOPbTYL+h+BN35LgfQxVwnTXPB5UElGH4KD+tDSzN
         bWt3u02tkZdnYMK7zD7HZ1EIwErvKC1jitx1I/D2pDhpmSuno4XhWhFG79yBBOf27AF9
         08U7jQRYSDJ957j9Y9ejxp+GwxnEDa0ferAxMnjmv5uf+qsIcCSyG985itVKmfNdTSgJ
         IqXWshQlEdbsjlpwxviQXBR4sy8VFq3NIBJUovPIAP5e9SU9Gq5dzE6NNiv6mclcenkK
         SRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621401; x=1798226201;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        b=f/ZdI2LSPwkRwatzS1uwUNxD8Vz+aJI80/IpxxmUaWIoRtuRUxrHKND4g/1PTd9vPh
         kmyfM6nU5/NeOZgOFVdhUP6uWDUmnsJulY4tvHSJpA4vo2gWxuDgdA261CpdMM8kzN58
         OBX3l/q8JXBqEPu/NNs3wlTKBQZUKlacVMP1WFrd6COu0LH/5XxfTZzQjU2z3Jdcaiyn
         pV/bGwJR5/VJE/DTrkccTwS01bjfAcMnDtvSiNOji+e9vrt3k+yDuFmWJokZTI9aWYsp
         +tJTGPOmYEgscqbsE99TrA5W9S4vYnlIIyCw5EKQV5gNjLO9bRt0d9rhfTV4WTrTSzWr
         rXfg==
X-Forwarded-Encrypted: i=1; AL+hErFEOqpmCSSo8NkArN7arUTUuXR5iLpKKWECA+YAtneznB8nrRA4Im1Jp8HJ5q7VStaTyxxvq4YCtOgdNZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbavzwHOthKTjMC5v69Ayae/JnYPcED0nxYrNhvE/ZVH38TqO0
	MsSSEvLRetei/ny9SHZxeGmFhz92glb75UtxmtUf9OyWkBqWHgKYiWBtF8ptawXqAo0E9V67jJ5
	hisEFhsnjBI4EechmiSP5w70zWah24aqSidSEwi0V
X-Gm-Gg: AZFdTZejNvvX9B2CKX/+YjhJqHpARM99tUyFQ4n8Nr4kNv5Rw7gkWgF26l9c9WL/SBi
	i2KwwJSlcpcXTxSKx3gwWhFBk6Wsno8I2qVmAiuHQomAfoS6YrINPaKeDEi1UmHPxtFaRB31PVB
	tehizDS8y1W1+UIOgQ8m+nmqhrLf17N3+QCGllyR1qoJxJu1uuAF7BPpYFJlGNByvVgR4rIquRS
	F9lAAnS+vu5irreZcPoLJLJV+QTiMqHI041hey9hEKuZmNGcLnephMUUwxBZB0lJwuYWMIInoG2
	TbLK9FDoquMjHFyQXt0a5Ib4s8R7Z1HpEgfMXNG9vw9kvVq2b7i2bAJU7HyVapGx/BNhB7apLWe
	72uDQa+DxGgn1OVPf+ERnYUfPUgzEFB27umodMAZNYQgOUaI0z6+DxOnIwqNvvJeOHILkzRU7+G
	1hcpaRTc/iw2o=
X-Received: by 2002:a05:622a:409:b0:560:48fb:8aa with SMTP id
 d75a77b69052e-56050a11ecemr116414731cf.23.1797621400165; Fri, 18 Dec 2026
 11:16:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:38 -0800
In-Reply-To: <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:37 -0800
X-Gm-Features: Aa3M54okMmnvOtS13-XMb_ZxiFDccPNIKJNasa8eJiB_HpduJlzySFqvFTQ4ez8
Message-ID: <CAC0gqY44dN1NmTBKPKsejR6ZHc-zCjUFQ5thYUVOMZ_-qyxZDA@mail.gmail.com>
Subject: Re: [PATCH v8 16/42] drm/vkms: Use plane folder name as plane name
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

On Fri, Dec 18, 2026 at 19:28:05 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +		ret = vkms_config_plane_set_name(plane->config, name, strlen(name));

Under the snapshot design this looks clean. If vkms_config_show() keeps
reading config->planes under RCU without config->lock, note that
vkms_config_create_plane() already appends plane_cfg via
list_add_tail_rcu() before vkms_config_plane_set_name() runs here, which
exposes the name update race noted on patch 15.

Happy to add Reviewed-by once that lifetime model is settled.

Thanks,
Mark
