Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621489;
	b=G6swm2zwRhzuS9JbPa2DOUWfbDL37FF+0RsGgmqq1P5auYR0JHx9EfXpidvjYmveXaD9
	 x6npJBfzpAT11ZNIyrgrpHVWbuvlIoG4+FYPC7yIr/oOmWTVJJ+BFs8kExl0rjXVvV4EB
	 lSJ3lpurlJpIBp7RPb6uZPOCrJdk5ncz9wtJFFuvZ5GwhnlSY3B7SpGo5AU1gyd5xBTUs
	 bZsMhH7DUOYFWEP3W7jvIZ1dalwWPFOFCgN3UTPwrEJioXTcBDKoHCc+F2q0CFOWvZ/O+
	 KN1Cq2tEt5TB6Cg7UmZ327Q/wJ2aYetEf6XFpBTOFfp5iLPjEvo8xKZ2bKjCafBHZjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
	b=DgqN5LZXtyvEV4hFQPHDHNjjrGtcidcsDcM5vxT6XrPHxmrW33bEBlj41YRG9Wv2/O7q
	 31UIFouJ+58wjDvgrUDaLHmMX969iXqW7cJ6gv2p2FFOt9p5Zj6sZWz+Bm9RrncAjmjx8
	 3Hbl3wW77+ua7dNyBptKgsnJT7nPCSgfuneNXnSu981XAlazEdtlH1Up9fgbKk5ez5eRC
	 fyQgFrCB0XBpepPfQbiuwXO6t6vLS5eS7yyVhA91aDwb/uZ76Hp0s5AwEzl+8Ab8gunSQ
	 Gt/5Xw2n21Bhsfq1ul8XFSM++hLLtSUP+2y2/8A3aJVVmxLRdCUEtuHObjqw0DB9mDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cTYry/OH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64090606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64090606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cTYry/OH
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e6cf94434so23317341cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621488; cv=none;
        d=google.com; s=arc-20260327;
        b=fHHiu9x1bp5nqRuMiH5IyuIFYxf/er2tp0OKOA3IJwfY0STvNe03YLixD/U/aZUSC7
         K4lSzvLlK91hHsHXkW0mJXfena6m94/cElArbllE+AWRw+yyWXHfK35qy72LTHBS1pcQ
         8ctnITHLyCqPNOj5k074DiQQkFx/CNYCH7u0H61SRrIyuk5/KTps5EeM+9xkellKn1IG
         BMKchLGZGibetWeRliwHfnVW3tz9GCbef2gSjPoRmpyzCOux8rFzFUURm4Xtq5uwn/PA
         MLKGQI55M0fqMsPkcGBM1Ne71dw9kpEZ5uEQi2cKABTaa3MM0tTAetqtewXxySTwLIQZ
         TCeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        fh=L06Ar54kW7By2j2H+8CxLkkW6KJfPEuHtV1CawX1BXU=;
        b=CGhdsKcwT2dEVLb/CzLpD2Xtl4xraYzRJtCsjM+3eKcp0pnuSezPgsNHhs0j4gw+QE
         EJZOrHGmM/nuMAkkOBoQJUcpfnus1B/tfcq3dUf4c3ddgONDtVV2BceMn750TJRHzdET
         YN0fqIpj+Hk8aOc4o7iSvK3Rpty5YJ4VX1uMmbjetHKFPWQo5vHHaNJw5figakRXyGzH
         YneQabvbPkhv7OGUHYpldhCTBSJPWxsVl01LTuDCChtcdPTds3UJPSXen2+eV0bu+olf
         vAwRlGndYXzlmBjWsqGwOvqBFc056/AaevWy5JWgSdCqvq1yfOHksBxGwrbWjz252bd5
         5scA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621488; x=1798226288; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        b=cTYry/OHVs9EjkMFje0nf6OySFdELPhB6VOSzRYpER8OaairDDpHnHCQo9EAVapjUZ
         FVEdtLnC153qt/WiAZwMIhMugHY/Xxlt1GZnViLXXlrYvOV+kiLLFhlMq1PxY1JSPwOe
         vNeKVXetXhkbm+dcPVUSe1ENmKQCODjxy9QaNvnpCXCJj25misuMu+50NBkXAdG0ULcm
         0++TqelH2pUYsdtFf2O7BEVBUa5KlcrPwthKvc/Wi7tTIlWeClAHlI8DhYKrRiNGSMO+
         gRCdggl2cIv+QyReJIbts9R2UCykCpTfate6ACxTjRG4Xvi7jggd/qG7fTlPqSdTkE8u
         buLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621488; x=1798226288;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        b=DfBaxBEQtqQrEAh+FjvX5uyrwDGkHAe38FDU8ESznTiPNEW8OlSUimAXSPNeimT8du
         yLU3hr63cF7DXqd3/JF2zoc+d8ATnS4ds+ux9+e+PiLBkMfTrJyignvMY5/XJgA6t1Xx
         J/m/W1c5jYAihWH/j+lSYODMArK4xhQp/lYiq6An4gegNFDTIzLcALX/knSV01rkLL6v
         8F53DtgqNM5tMzTd8XJ/WPuwdPvIdq0Klz0759vwidsTGJyHQ41Nq0bdIuDecllUtkAC
         5Q3+1p41fk1NwAx3wiTyILXlbH9FXog06ipN0u9ELC29Xqyct38qFJCqWlccvKVsMsjJ
         JgEA==
X-Forwarded-Encrypted: i=1; AL+hErH5bPaYZPTahQu7UkqFrMxvQNqvb91SKfI15MBeYwuhGmyUHjfVbqVtz+64YoIl7bpYUsjiQfIS++q5dnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJhDMTJ+CYJ1kRrKM6ZYx48ilBTSh7oSFBSONmJ9Ch7VNeOn1Q
	T6/HRcOPmPfrdepKc+G9T/DMjrLCFGTGjaQf6w4JtWW3LEgLJahSZIkwzWfm7ENnz3cVkeNTFR1
	Z5JD79zxLEWNW7js1bt8ToTq7LieR6N5LHwIRMzpj
X-Gm-Gg: AZFdTZcWrTCcGIPhqNCC4W/BZWWabZbmq1JcbR+rg7EsMyPflln49nwpBze+BhK50gp
	w/vGN14DLA0KZr4SSOWcgGnn0q8e1niNau9zgr7gAlpvovghjTaPGxSwv2FdBALbNANRtQXz3p3
	lQwTnXU301enRfPOERIoAOLFRupt4tpShfyQ3Nbkh3aAzG5JdY4obSaEzwXWNGoCS/FcXj18VNu
	YAvzNAeExZSmtLcUQ1GePBaeQKSPQ5/l9rCnKyoNDsZZQ/5FtYvHW0qhD6lsZP3TWeD6tYHTAI+
	rt0d6zAU1Zd+5LWmDGl5i5fw8fCORHDNciJq7JV30clDxGNc8MO9PJVxruUF70wNo9/ADNXXf/D
	GKffK/E560RXWe/y4hu/92Pbdj+B2tqkOGVoHz41Np2j3chmtg4wg7YegqwIclzTliBjeybvToF
	5sLGBe+e7PDA==
X-Received: by 2002:a05:622a:1ba6:b0:560:3641:fbd7 with SMTP id
 d75a77b69052e-56050abba69mr103719921cf.30.1797621487465; Fri, 18 Dec 2026
 11:18:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:06 -0800
In-Reply-To: <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:06 -0800
X-Gm-Features: Aa3M54pplDKqDpHFZ_W6GZ4_TaxggFV2fwB1xPhgYbJeNLt_sIKGn4dOpupn4BA
Message-ID: <CAC0gqY6oVsvJHng65T5jZe14JbALWcYAjf5xUFSnu6zzpP1Ucw@mail.gmail.com>
Subject: Re: [PATCH v8 28/42] drm/vkms: Introduce back pointer to connector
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

On Fri, Dec 18, 2026 at 19:28:17 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	cfg = vkms_connector->cfg;
> +	if (cfg) {
> +		cfg = vkms_config_connector_get(cfg);
> +		scoped_guard(mutex, &cfg->config->lock)
> +			status = vkms_config_connector_get_status(cfg);
> +		vkms_config_connector_put(cfg);
>  	}

Minor point: vkms_connector already holds its own reference on `cfg` for
the connector's lifetime (dropped in vkms_connector_static_cfg_release()),
so taking an extra get/put inside detect() is redundant.

More broadly, with the snapshot-at-enable model from the cover letter,
vkms_connector can store its own `status` copy protected by
mode_config.mutex (which drm_mode_getconnector() already holds across
detect()), eliminating the need for `vkms_connector->cfg` and config->lock
here.

Thanks,
Mark
