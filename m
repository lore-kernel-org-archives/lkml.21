Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621523;
	b=qx/NicTx0bLx/LSB89I9/lNnTPedS0G2CYxixUR9SvacLnqo1kxt85x3Ns9m49CgaKzT
	 SiwHeeb4rWNqRbMzyHNLz9P5+dIN8GPCCoPVMR+t3ylfGaTZ1QjkdBNSZ+7NUCScDiutT
	 wjsTVKlSJd9kapnC2cnSJFt/IakOTjFBROqf4hP8XLR64pQjYdU/y6u8CHyjYm237o2nP
	 JoaS2udKfHK0LNmTj8cVfUNyJN6tzkCK07PmgGkj3XgA8xhewv1BbpKfgfmAizklQjFib
	 E6PggXFeG1pKUK5G82ESD+QaXk22/ErkQXWM+H0y19z7eD5a8C1pFZcKzi8+5J3iYpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
	b=2JSEaACVZDg4NN1ekt0RktnS3d2aRmDmudQ7Ov5t1eKE0GSVNmS8B8HQh+WMyB7gkEsL
	 poi7MVI7APU3MH0m/5Y4S95mZ6qL1mTttlIqTofugfaNAVgy5WBoRb7BIBF41duoeaibq
	 FQiaoqZ0UaEC2FXtRPWmYHzVUk1g9fWedAbQqgGsdmfbLmW4nsgXQVMsJkUNOzvZV50AV
	 KuXRLZvBUNJkBRW8TloHuEJ6re+P3j88fixr/ZuahbWH/tcGfEAcPZ+0GaKvyO/85wQ6p
	 32o8/UmzyeFWO8u/D9zbZkrNQi4ZFnT7RTcTYv/9q6PzDAnMBZHqYohntJLotSIHR7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SFXE1acq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF772606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF772606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SFXE1acq
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56031b4d70eso18661081cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621522; cv=none;
        d=google.com; s=arc-20260327;
        b=oAFj11C5xS1Cf5cZIBPbK+ehizArB1KwxGJKPchveZ1uEg3Ba4SiSgRywKEKI3lCnN
         JIWFgQ1NboBm1wM2vEEO/i2R7bPa5L3hC4apOMgBPTKyO6+WZaLX8qdGsCaYwQKlccgf
         X4Ar8PSLxTDzCM1652uue7z1AUJSdFVKbb/m0CtS7fuhAotgGoBy6QJbs/3tNCP4t8tN
         ibyriHJtJildek7cE3iNgTvPePCs4duUU2JHPsjivSWp4l527CCTv4sVz97nsKrddOuV
         4TolvBhkhbuSdgnd8MGPh+kEQIPQQjW11Zui73CckHca3CrH81ZvtYMErnID+5s+bEun
         Y0CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
        fh=QQVXDaF1pB/U/OaC9lSuzhJ37kV+j0WPV8fdgv4KxAA=;
        b=k9k8SezEmbI86braByKbGE+FmnqE6kE2H0ajiv7kSsGYZLc1RPegpg5QfRy0j5hNyF
         h2po9wwrRXoVk6LHnpRHBDZOIssdb7afzjX4yjnK1U4b+cpPc7rEWkpGWjf8BMCY9gy2
         61kq1A12BeK4zM+43AXWWrYpge1YrQbYwwhPWaOomssKNUjzQ3rgeG2sTHPDSV7n92ql
         PZqa0ikRfmJ+6V2zkQpWxSBlgONweRzm1R/tnfW44FFElzQWdqu1EGmsm4O1vnIeZonC
         1KcPx6jHVjSbxSDOPAA2zrF6w1oiSpLopitjaNmrXX3luOFlY6nQirSFrZ3yFRre3iUB
         3hmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621522; x=1798226322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
        b=SFXE1acqNf9EPKWdleHnk/GjC6Ey1GLVqlrpo5kC5RiivXer6maWul+xMHG7KvETdA
         eo0ctpx6HBBhtomULd7Dzcw58lw4M4UgNsLVq3B24ijUNffSxoWWA7jva1z+a0Kq2bKd
         +/1jHgCZbQE9CQ2mEfhzoigSYnljQTIzEyWOG0wS2gVzAbRBQI+lirk/ZS+PXGtB4s2e
         SkLjozv4CQDOCWrGAQ4dYuCgUUjI3LjjPtH9jYQrktDbihoeBHSw+KqP/pF3byrc7NUg
         5z3rbVaS9YturGvzEzVmM6wBw/k6Uyh+jZu1Bj8b1sTBPDt2RPMgfDhUsK9XOTGDEauA
         rmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621522; x=1798226322;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
        b=kWBDf0yf+TaE7d7KwudEy3j++jS6IZ43lZGF2v74aZ6ceX6JVhbV0Gk6ZkiJhLltPF
         mHtEO8bOxsdRmoCHkrJNQ10EnewLAtaKlQm+DiBh36v1h41kzuCaySh8uMVmsjC3vzHT
         aQVnHQk208zjD61tIMzC59AC5MJB84KieSvczbxdsUabbCUFc3Uyu6WbKELIBgddQmmd
         AenQSoiUOdTYHF+JjiSGlBmHTa1BKw/9B3mDJurnRyjFuCpG8mD/4ur6PXG0EkEo+t+f
         MSBX7bTJ9O7TupDdu9bv8VpfqWmx2VA43UL6rn9ePLHAxbE1qRXCK7AUsWhOi0pvf5Xw
         RbUQ==
X-Forwarded-Encrypted: i=1; AL+hErGVDfvMdbnjd2BqxmEzstUyfqmvAY3qOG9SVwCITzyQXgD7f62IymKHpamaT/Ac4r7wjPxJ7uzEjIPSD6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvcym9X4hZodnOl60wAPa3F7dfb4q7SR+qLMNbFCPk7LnzvB9F
	phE9rfYMgSL+ZqwmHwf3WDnqjBuZ9uPltPCoHOr+5L2udJ+FS3EACn42c2plhL9hH1U1VSRIaie
	1R3CTDWLC/pdodYsSCIKWPYLJCtOr1Ne5HL2z0fJj
X-Gm-Gg: AZFdTZekcKuwmirLm0Y3Bt7zaIXxB5OW0E8fr2EpbLONTNBeauKNhJ1Wh+P9Qambvzg
	D32nXq0Lqw0Vob5gRmPesj5VtrjVVQjcYPnhGNEc4BVfprUC4PkBu5ZeE8AIY5GCsZ3OUDHpAmr
	lMG6mbeYHsW2R5SuSbFcgayY+V2e8hcnF3R/uCX/qljtpd+4LsfcS5TORs6PpQSlHqA+jolZ1n8
	TiZOUCUW8arg0d6UJRLrBKylJ9e8uf91MaHDyp5p9Sza49w9o0gV3DKdb5qaDy47Sg1VhIrB0M/
	sOXx6LGYmmimDMVVqMC24HvPWTlKnctNE0M/6GQlzTG6u+/rcWN03gUwuVmRbbSHhOLABnI3nMJ
	P2zPbnfmgB/JDzSIrh0OGYh8yGnj/q3f4tHhOAVWZlZIhoC4nnwpwWiZ1LWxQFIk1GsCBY4g4tY
	V4jkVAr+9MfA==
X-Received: by 2002:ac8:5e0a:0:b0:55e:b046:c6a9 with SMTP id
 d75a77b69052e-56050b270dfmr110280171cf.77.1797621520937; Fri, 18 Dec 2026
 11:18:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:39 -0800
In-Reply-To: <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:39 -0800
X-Gm-Features: Aa3M54r4mp33SvQ_3F1AjxqFzFv06lK5FV2ww5FRH7obl3t4lZD_UuYPsMDzvJE
Message-ID: <CAC0gqY4UTu-8tnRA+T39RLC=qh-VPYVW8mdr=VHhdhnrDAgrNg@mail.gmail.com>
Subject: Re: [PATCH v8 37/42] drm/vkms: Store the enabled/disabled status for connector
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

On Fri, Dec 18, 2026 at 19:28:26 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline bool
> +vkms_config_connector_is_enabled(const struct vkms_config_connector *connector_cfg)
> +{
> +	return connector_cfg->enabled;
> +}

Notice that patch 40 adds a separate `connector_is_enabled()` helper
returning `!dynamic || (dynamic && enabled)`, because static connectors are
supposed to always be enabled, while other callers still check raw
`connector_cfg->enabled` or `vkms_config_connector_is_enabled()`.

Defining `vkms_config_connector_is_enabled()` itself as
`!connector_cfg->dynamic || connector_cfg->enabled` (or forbidding
`enabled=0` when `!dynamic`) prevents those two meanings from drifting
apart in patches 40 and 41.

Thanks,
Mark
