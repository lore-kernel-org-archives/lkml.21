Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621390;
	b=K/OzUW494xUfIecUdTXarB8OiTHytnvKFq+KMmlJntb3lMeIkbeeBLR05btNKCULl3iO
	 9BlD1t5Ws1FHaCQJmNYMbsLsJraNPj33BKhhwrn3QfO0nA6aNO+kT6eizLpe6MzTZ3+Ti
	 ubn/Jfs3ty1zNG1Tccq/LplQp3aSDkc/+qxeaZbGIFEmopRmbLMc2dKJqIUU48smMAdmC
	 dUXhve784Cx6unycS89ypovin2F63ylC0dDd3CutuZRZC/H1aLFxuyKLro3UWaA3r8MCC
	 G2g4Jq2KLdPoveNgxvAeOwIB3lQqFQO9y5/LoD8CaKxuSqj0I4L6UL5g8W+cACM/cgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
	b=OC5Rdck1nLXFWJqVIuQMWtT5sF5CyJGqnrShW5XRGGA20JRt6OlZvdWbd8mDZQZ+TVUp
	 M7GggCrSw+yjU7VUcGVlCBMesIfaT9FMRuPpP4mO/fzxnKEAGt9Zyax4qrflPmQ6wxRmc
	 IqfimbCua+sBzNwr5loYssVo3wfNjne+EOCPojo1J5BUxMwniHl3kPFjb7K8FUDkIL/EU
	 vExWrV3aDen10tMK7GxeXPYSU11fD1/xnGt7Z3/9g5foqtIinC6CEjK45HeuiKuWLpYtz
	 xzshpLkBik716w9jcwB0WF/gJpVJTta3sxBHAxyPMTaL86ohMo98HNFwNSzCJKzZGdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLXFWtxe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45104606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45104606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLXFWtxe
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a7badcc59so219135485a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621389; cv=none;
        d=google.com; s=arc-20260327;
        b=dRUXBk72ZgyWtG/bN1/HdhoGStA/21YANPXsRaESGYCpM/KLUGMqWniOU2vidR1keA
         qbts6bpUF2ZGMa1aKeeCmWl76HNuZXKx/nmD0yRQ025GGcUsbGh2uPime5K8M1MT3K5w
         tcALqIp7G8vsEiQkbz3UNnXs09cC9PYbRPCu5DgqNPrReRxHhgg+mM5dbKvxPdvoskz4
         or0Wpmc7Fz38OzbK2E3MOxITA7B7hyAqB3vESqZWjXzr6gma4dP6ydLrBXbZ69M3Sfay
         6xw7Be7mOyu0Y+/Fra9okbWCVgGnFgKHv6TK5PdBP/1w3LJe+AuV+jDL1k49X0j5YdOA
         mqsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        fh=w4m+pNYHdpij5BMOODqwdkmNv1PIX8/D191VPP+s1t8=;
        b=ojN0DPHHNaBNSZMmJdXh/VuFIThros6ZYD+uXa6lwCRhh/K2AOvFWrRJgVDSPlnscS
         xHeYFlcmfrOGP/ceQxlcFaDVu1Fz2aX/JznRSTV4KuUx9tzXlLwG+9uCGEbqodV9O7aM
         t0Cdque7UVzU9woYgWpGj/Mg6U5wmjw/mayUSGWhbqTrlmkzQ70OkzGTmdGlpPYt0tSu
         0WRPG92l8p1Eb/EfJeu9qI30oaf+2MyQj70w16vpSXYWLQMhEGKnOeOEAHV8CR6t5drb
         SQS9jirJ9cDwI6XVIKMLmIejSZk41O7yhWHfHn4Mo41E//9oQ+0tWDU+fKqjBnb/kK7Y
         fA4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621389; x=1798226189; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        b=cLXFWtxeHLFHW6V0ruuKMWaSDMXD3WuSnL3ydqiTytZuIuOkcdVt2mIqRMsbGY61lb
         Wxd3E0DFvvcJpfdtctoM7Z8PYSCB9CBgIuCx8q8bjLQNVLFuRL2nIyNpNRUfu+xHOhXU
         pB5jnr9HNo2rl+lgaW+69MnoAoDQeh/87JSY//0TC3L9hLmAWH9HXnSp+9DAasqZMizs
         NujFczKwAGljPDo2lOwempa1qMbPYNYAj4k43Gfft3OjF8aD70hokJlIpANVV52pOFu8
         cXV1hUTVMFR3T+eXbxKIOTKPw1Twihemdm/2+HeE4ivxYCTI+InUK9BiC6FF/VL3iLXj
         Opbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621389; x=1798226189;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        b=I5Op6/uomUC71ts7l4HqmDb5oDaK5G1HRhg/obZSFHCFNLbPrm+auuc5LmbIrxriEU
         /M7qfo8oUiG4a0iQCRvajx+ZYTHF3kgAvGkgCL+uJBTyvMh3JytieCmJuU3eCUtLQCE6
         6m2q1nPzGd26BdRGIApCuc2bU93L/UjB/tbkws54Nt3ivWbQ4BvGDKCCo4LUT39JXp2/
         rtSo0eelXzmAao9JqGpjHTBzjbpGpQBxDZOPAQhWsmvoCiVHfewujeA+47k3QHQrro+q
         Mo60vX+Zaty8BTQtZO8WCmYP139KsaWiEwrsahpxbaNpwPPvXeYM30g2xULAnRLSnNmw
         0Kag==
X-Forwarded-Encrypted: i=1; AL+hErFGmmzJ78uZcV+71cyZ6nJNfkPEdDosDNtptUCzId/FXNR+9mNlSXqrLwSZ6Ww87idN0Y1wmng4DjWEnQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+C4zUuCy5bpdbAVCnhsmUvbvC1C3Zcb8cOvjsqkkBYhBPnchQ
	X2TYON0+v6soztaNEOe162d3+nwaXdEx7pg/hH99owJhq87GBVFybGZMTiyuG0CQJsmsBqgV7Up
	M8Ogeg0Klvtcy4c3C9KP/nlPAizE2EtXpxnksVfJb
X-Gm-Gg: AZFdTZcI67+P6QutkyhHfXSZpW7lDGWkXwJqT5sslx/UR1Xt/rz69wjRFfj/gTHVu3G
	EhqmVssiVZKGaH3sengSQ4UT6/LNW6LIXW4wctpr6KmJYzsu/22TesjmKmoS61NvhmiiSPWmFxp
	uLdtQ9gEG5AdqnPlkWD9vQyxPwmOtIV7DiyDMZVebxQHjsg9lRWbYueG2i0rGTxqteynZuWaMgn
	ZZs6rvs+QushyaLksFoKqdFMmDoaW216SYbKUIAd8Iw5Y1lpwFqdjiFFCXToXM+6nyNX6ai1iEF
	aKfPnOv4aAfD3Sry04eZyZy2te7fRPpXcduUBJ7Q4NeGQpA++SyENAYlDBtO/vbdgygc7v4ELxM
	S66LEIaiR0pR0x0nObLT/mYJvC6qjlsyNsQ2heVBnl7UVPqWc/A4oqigTIqUxTUXNFbSe7rhRJM
	s0gfFPJfc2gg==
X-Received: by 2002:a05:620a:298f:b0:94a:d8ed:ad7f with SMTP id
 af79cd13be357-94f13849be7mr1059105485a.70.1797621388463; Fri, 18 Dec 2026
 11:16:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:26 -0800
X-Gm-Features: Aa3M54qEMfR3Fd4GYDMDrqEzaeWSlMlcEWK0WCgWWuDrYx5X1nwewxeHXJTSzKE
Message-ID: <CAC0gqY5px8GEuqogy_=QA++faCAvUU=51Eo9QrNMKKLiZY3fxg@mail.gmail.com>
Subject: Re: [PATCH v8 13/42] drm/vkms: Add KUnit test for device lifecycle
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

On Fri, Dec 18, 2026 at 19:28:02 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static void vkms_lifecycle_test_double_destroy(struct kunit *test)
> +{
> ...
> +	vkms_destroy(config);
> +	KUNIT_ASSERT_NULL(test, config->dev);
> +
> +	vkms_config_destroy(config);
> +}

vkms_lifecycle_test_double_destroy() only calls vkms_destroy(config) once,
so it never tests calling vkms_destroy() twice.

> +	/* Last reference: connector and configuration are freed here. */
> +	vkms_config_connector_put(connector_cfg);

With the refcount cycle in patch 12, this test passes while leaking
config (nothing asserts that config was actually freed). Also, none of the
tests exercise concurrent threads (for instance, toggling `enabled` while
reading debugfs or running connector probes), which is where the locking
races live.

Nit: EXPORT_SYMBOL_IF_KUNIT(vkms_create/vkms_destroy) in vkms_drv.c are
placed above the function definitions of vkms_create() and vkms_destroy()
rather than below them.

Thanks,
Mark
