Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621325;
	b=Rcr9HsoWPUrhRFsgM9LTNVESkR2eCF3P5XugslzMgLKtBCuE9DZrCCYRZxrpsLVGM4od
	 iZsfX6DExyulFZDiJw4NCUFGgV/DTRVYpq0Ow8WpC8iOCaBhsr35/eCzqAXCLqwUG89rA
	 PZKB0PDesVHcPdTgs0+oOtEiGSw803xTPxd12D5RMHlZ+hbCg8lIto8YTp1ijOg1WCMWd
	 zROR1A3gMcx/hY0tPHiNtxeUb7u5rebMZcmzXw/IShJcd1cr0+Kmoni+GLiEx7g9vFvG2
	 +dJp6tAzqdQF6gn2M8Ne7U5m1tZVqgyNLkdAnmZ7ickBijhfEQixoLOxKNKozKRE8sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
	b=MB5b5NkzC6jXTBl3gb+4bLbIw7ue+3nkcfk5iQHxhFvQdXAO/AgFve8ZoSZFaCVUsxTi
	 EIibTIguznlVnO0dDrWZRMw+hqU3b3jsj2peJ1tMkRun3DMGl00YRUQ+OnoaSjveLJjgh
	 7HYqbgpnMwSI7Iy7Lr66P/FU+a92rccWLTA0TMpjgO+SK+z53wGT3WusEGPUWh41Hl7s7
	 Zcv1qLG3KRJNVifk380EAmeNoGEm1fhXMuvghPEU/GjBevCrPcPPXMIphSBQAl0201Ekq
	 peckb0YzgLJOhIQ6pd9GYP5z6Nr+Uz8IKF7IxZQQCehE4TCdXKgB1YTDfE4ixUd7wTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQv4BYB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C028F606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C028F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQv4BYB4
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-930c0f9c1b1so305903685a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621324; cv=none;
        d=google.com; s=arc-20260327;
        b=UJ6WubI9Qi3WLvAMmLSXZbKFdBKUMBKzrqLNx5tq73Pm0c0l4vr0RrIPo48wfE/crd
         lZpZNoS5TnL6OJmUTRGtqFIMT3Bql2aq3yDoG6Qa/1fU2m9xnvM3T05luOYchklxhJRN
         0FY+SvUti26uDPy+HdE3vEwmBZhBJSQsovNxzeAyc/ezJhPlvx8ZIsI1bVkV8Yc4u+cN
         wtUKJODZb9n5CxuHh+aqPGdIJvli8ixpJCvSKMnUPY1cnmm8f0ct/TYTHa6sx5/IRvRL
         0o1IHtGjbFJHFE0HoFmB6ceoC/o4nGcpxNsoCI1SMBo/TsIZ3XD+1tSck+mGis3/+q3P
         au+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        fh=l3i+Ao7prcATUZR6NwOVf6vZ4flmxycxkbR+8NQPW64=;
        b=PFdaieZhO90BSL0cT4uSZtuXiP6+LNvjZt2AUQM9eCNN7dtbw2vwlwEx0gkw633ukh
         EQne0lbhPcS7Xc/wxlPcz9f7gAQefjPTfvBjXQZpNQ0oylp3nuhPs1H9PEa0+QudbxT+
         ewUOb9gVxeykP+kFMwd8kPkW/xss20xAzH2W3vODv1JVY9p+AsPnm9o1A+vJQajNns8C
         4okZeTaDU6u+G3zCxG8MMfQOZNyJlwwjZRFHOh9H7QXbL5QrxVJyCUiLtDFEd+kka381
         WVhOB2T7M9Y37AOMjseYsYLYqPMyMj4duh1PdPSd4a8xThH7QzOATykkJUmAu89XEsVg
         ZdRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621324; x=1798226124; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        b=FQv4BYB4o54LQio/u5qwRdOGpmNhlhyPI3+HSmZUqYtIkalCeH3ixvZtnm37gnVs2K
         ShLp390xl5BKbnr8O3nyQFR2PCW3qyc5SuLp84M9bt6/e7cFrhw4OPyRCObAU7GRJ2QL
         k2g6exYTEqewIWlVXdT9FTLj3UDMpOmyj4ePfpH5SuPPbMOmRF73BOYwINwGYUPgwsYD
         iF4b46oT+1m5hS7pkaP+p00ev17Dt93M/LTEiUiw5URk/McHPUMF1KMCegxXoAW4yjEh
         a1n4qCUQe4UAKP6hxZjtetTfK9fu97k1ZryBdFRched4VguIux2CWYUDkWB31IwaKXmK
         PITw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621324; x=1798226124;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        b=J6L5xdZCcUjIGk17eN6qxvpoj/B5bDrggQMCH6cChP9f2XUrM/03Vng0tOobvaxT9f
         yYbPKd3DhSd1gUOcakr+zvPdK5f9TqtIJxorxtmDZWVbvMuY6D7qsqoCXMqsrdf0FJvm
         31zXhGeUhPk1UWswcyy0fU07ZhZ65nJ9LyNmJ1a6CPm66UbdSFvMq4uaxbbBtUnahyBx
         /Vruq+JmnS44TD4kpkkmV4WiFTqIwKOVzdXMlWxoMnybQg0BMWy3o4722zMH5aNWFE5M
         XQY7m2s5X4Na4O11lAC/rzNFt/XjFjLw46o12B+cGb8TaUg2zFO9m5ei90dhvM7dbXko
         P6Vg==
X-Forwarded-Encrypted: i=1; AL+hErHJ+bKIh2ZlqwJJMFkflXeVAXBKH7tek1giow0qn7izWWj/z3sy9CyDl7adUiiOA/vgVzNWF7NM289dzpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJnkFNexusW3giDyNgfjOXThc1BdCXDE3L+cH7UMVD6uEpYSu1
	vT9/uwuSLSxcnR8U496Mqe+0tuD2WHY2uHAvT3W3+DhQuHH6hi4ZHQ/eGsUPIJ6O3+FQu5TtdCo
	z5b2L2FGM36izMIr8kdx1A8Zt9BhT1vtSpxCLhHM4
X-Gm-Gg: AZFdTZecZp5nv0SvBcwZQkEqMiU2enHfeZWI7VbZfvtpfZ6bjShfkpyaVc6kIxdZwoB
	uZU313htL7GTBlUHPYdjHqxaJYuQEk6TQmZYUVJ8CRx1MI7AZOmvFxefm7HLpgpnjIAzRRSvJ1M
	9sxjVUrzSBvulSK/o47m4tRyvNqtSjwdYnWK21ERLPPsDR4konHKFTiC7takuGTPqfSyCnTJaRd
	pyRq751mua0c5rgGIr4GAJwtmxpXPF2eQvxxFd44Fkk8MZ/n93l0WUk67WNBL0Ezk/DVIMfKdh2
	anqPAkB4xiFoiHxmkW7RyeAmI7/PsuvttwZV7bZqdlC3RwjorpfXvAtsi+DzZ/VmtcUVZRkvcMq
	/kPjNwr1uF1TD6Q8V/x5F0bkq3RAj9IeQGJ3hBkEGzFUsfk6w26w1Q0haLE/YqZjFNQAN/5nBtq
	O7NT/ghqF+/34q5E/osESSno1XNBCJpTnz
X-Received: by 2002:a05:620a:a8d5:20b0:94a:a844:6481 with SMTP id
 af79cd13be357-94f11d04effmr932818785a.26.1797621323023; Fri, 18 Dec 2026
 11:15:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:22 -0800
X-Gm-Features: Aa3M54oftJkTs53t1PSSRqK1dvXJ4k_wH4NuzqY_7-Z_vGzzyglNtnw_1W5RMDY
Message-ID: <CAC0gqY4UNqJGVV72pfDRLvBBMG0KmGGhpQter0KeB_aXdLWM9A@mail.gmail.com>
Subject: Re: [PATCH v8 03/42] drm/vkms: Protect configurations lists under RCU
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

On Fri, Dec 18, 2026 at 19:27:52 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		if (connector_cfg->connector == vkms_connector)
> -			status = vkms_config_connector_get_status(connector_cfg);
> +		if (connector_cfg->connector == vkms_connector) {
> +			scoped_guard(mutex, &vkmsdev->config->lock)
> +				status = vkms_config_connector_get_status(connector_cfg);
> +		}
>  	}

vkms_config_for_each_connector() is now list_for_each_entry_rcu(), so
walking it here without rcu_read_lock() or config->lock held will trigger
RCU list lockdep warnings across patches 03-27 until patch 28 removes this
loop. Also note that taking a mutex inside an RCU read-side section is not
allowed if we wrapped the loop in rcu_read_lock().

>  	vkms_destroy(default_config);
>  	vkms_config_destroy(default_config);
> +	rcu_barrier();
>  }

vkms_exit() still returns early on `if (!default_config) return;` above
this, so with create_default_dev=0 any queued call_rcu() callbacks from
ConfigFS (added in patches 15 and 35) can run after module unload.

Beyond that, RCU on the list heads only protects list membership, not the
strings and dynamically reallocated arrays added inside each item in
patches 15 and 23. Switching to the snapshot-at-enable model lets us drop
all of the RCU list handling and rcu_barrier() completely.

Thanks,
Mark
