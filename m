Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621516;
	b=IHdWZrvCJWYDlCruo+A462WOhCoMU75QNK1yHnE/9kapcUhVt/kA5eN89eTNNObdojOC
	 GT7ceeuqUurNxt10i8gYGo1Sf1LdftdEeggmGfCkZE8WHLVp6s/UHtl0WdW1MUyfgC3Nt
	 NOSopbuaksFTj6Avk+QcF0pSB+oEMteIWpcyh9zKjbv+pBQL1AjheCmjD+IP9wuVMIGLX
	 VxDxqnonlG1tsn8uVduRc2NY+/B0zlng0min3wMqgnzL383KxQBAmLxxCm3kXxzD+eYFw
	 BylWZnluzl3q2lZKTgx4miLbMxiARA3HBT72Kt6vR/Tfp6ge4XcSYB/LqyOcUOTPChA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
	b=3QqqnKBhZXunxSeu0G6qUqeR8sderojGS/x51Fevia3Yv8qrSjCfVxiD/XOPXIna4ZV8
	 RCh2XukYt2eaq9w3Ixb7hktJlZfW+mPaWV8HekmmhDu6mhcezgNZWiLd/8XEYb6UriMeB
	 +zGAoJ2jUI+NlLILUZFFrrBfvqO2t5AfItBdL4aHcEAYsaIdQ+ZzEknhi0lWOoERq3SzO
	 0p7jV3z5GAVAxyKgoK0wxTbPcn5LNYOIA19vw7XNanV9sgGFhnVsZ01euSCD/WZK0t87S
	 SKEVOd2IrUfW9IWSObW+/mUsQ4JOOypb5qv3MxDJIhGP/1jN8EOYKTRk2MzWIIDbNlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KvB/CaRP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C1D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C1D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KvB/CaRP
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5604077255bso25646071cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621515; cv=none;
        d=google.com; s=arc-20260327;
        b=SITvh3bYEGw/avqpFlmkNDkKDwK4xpV1dOHM58+QDus0mHyio1zl+zyNnm4gQaIQ5k
         kFmVtg/t5KbuA07v8ATfzBLQzU3sPvqfeBIz0cfKo+nEV67weVpv668zchbvNtVPQV+e
         cx6yneAAwwYPeABADnF2rpTz9/5F5JJE0uPXiNvcLJT7kbsuYtnN07/A8a3U7Ptfu2DY
         VqbQDyADlKBm8Upa3X2vhmJMyAP5s55aosySAUJNV4Pvxnnta+4HGYw2x0wd8/n0wgby
         sjDgBTSrQszoW2mJW4S5b4mTv0oxK48dmJbLHmwJzgJebRvb9JhamioiQbqPihL7tFXC
         nKlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        fh=+qBF5J0VXduvcl0LIjbTtZudS/AwtneyKR+NuztF/Ok=;
        b=ihWPS2qli6/CTNSszkgTO+7O4TnGP9xL27OAAAKGgCJ0Cb7DEeZ4zcevN4gxuU9+Cx
         GmNqaeTCOgB4BEhYELQdrHmink2ojt4HY0lvs6XU5KxHSc99JGNJ9DZxXBXtVC79famN
         TujmNCpNNRtpq4uBRUa9zf2URIg26deorjL7boTjR0YSpONxs+sA+3dYWCvc5LGac8jq
         Mzyapunpl7KfOkEroTAbai3CsqRDuhVBdUYUBQEzzOxXg8A8/LviqCTnFR1cQI1vV4gg
         iQd4XbaAhK9j2HKJx0mEbmV19mFZVdxypjzxDdDZENA5uqpyCEjus7LsjraU/UqM3OvL
         sipQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621515; x=1798226315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        b=KvB/CaRPhsAX/vV2mVhptgeasNjaNh+ip5+/WKM3YcwUr4sE3tSQpcYYHZNdgsRaUr
         X6BiskYqLmGrA8dvR/810B+T7/QDfVDRuu84H4AARPfCSXUKwXmhdMmp/zu55pfzCaPq
         rw7jhelajly7ixN8nniijTx4dLhLpqa6OWab6Ae+l4rfDdH02GpG5oup5xSfmq6HDUsT
         OW1mXb8h0ogD3Go0Xuz+nKeXpT4pEMsMQWzkD6M8H/1omTK06hrb0LoLEKlqVu9jlve5
         +I2JSuGXUdMn/5ML1sqmPdJaQgT9HS9yFo7Tb3uecOskuXTTEcJBMYrnpyOLR+8VshIt
         FDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621515; x=1798226315;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        b=kBuna1aChoWiQzp62Ti1/d4l++OH87NwQYNpnq80juHeLpBr7KzZeSZwSFDJWD6es5
         /sGqDrY/RAPE1Lt4fQkWl/O5nVkV+0cLoll+AJ6vfnefFQpyyaQSn1rBmK6UUVejDKNl
         UOxxs0SrKSMnbif/e/Y07tKd3X0fnXKBRN09Rt7YvDqTZbwWDbr7ekeTcLIrdGrvd95V
         Y4j91Q+qQ7Ljdxy0q/FQs81XRY1gVhU6pk8Shx1bHQXHSGdBGfey7gRadOssZ9lxRevD
         piDdrupqw3YCzjOBi5AfCK+H1dHbc8KJaeKnzYLgCZfTrPAYzm/gAC1FlJoWlEfsIPKr
         cX4g==
X-Forwarded-Encrypted: i=1; AL+hErHgr6S0b3FDqxywoJFPR/RFoYo6FJOF5ftINFkqyJkussS2E3xsFwHERLbCJJ25EV1MjHQpGOGH/XemvSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5kjo2BJ/TFwMrd+ACi5s9pKTRIPGqrHol+X4q++VIhHO3JssV
	yKtQmqkpfVQCqStujSfYLCBMmGH5RSxjIQp8SVTWN2VnpGghinduXxHoFqRaYKCwoefJ3H2jVIL
	YW/w3kyid9BfV5NIuOGxG5BR18neSxwGRFHfIUVWl
X-Gm-Gg: AZFdTZepQua0/fMreODIyAqlXu8QB/jKTKyi+lpEXprtmLjD0gD63nZYGkKjWNMJxWI
	PVsomWVTRzga70Gr26BAldDLT2eMVeh8Gs29vrEkXRZRzApwjxx1PAbOmZej1EgYfY1KPa9YV1+
	XDmLw2qVjePMiIlO3d2vWN78yEA9U14m5ZE/lj7x0bZ9783cQ7ZS2lGrbI7j4rsDtMzy+x2qyqJ
	ZT1dU4JkbI4FIFlxggV2DnXA6MG2RkBC4tdiFhEoU52qcBBqTxGpbpkvapzSaQKJf3YqSkDhjKA
	XdYfUcLTWL7kfF/++boII7DCLbtvVI0+p9Ow7EHssbQA2UJZMGecmBTX6vY3WbXXStRjkedS6g5
	p53kepmF3fSWuDggthgZMOSVZlDYtnaHpgneYzUzqvaPZUUDYz/QMTrgJ/vXsJQuU+QsbcRt83m
	nMbzm+Fk/r2A==
X-Received: by 2002:ac8:5dd1:0:b0:560:288f:bacd with SMTP id
 d75a77b69052e-56050b125eamr117821971cf.61.1797621513951; Fri, 18 Dec 2026
 11:18:33 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:32 -0800
In-Reply-To: <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:32 -0800
X-Gm-Features: Aa3M54p1LbgZfx5qT2--85gKgYcz5jhMwYT44pBBSFUvgUqNZBYDyNzHQyphY34
Message-ID: <CAC0gqY6hXx+4LfvH91_ZPQ0SWOGDbFs+p7ctxA=E7jv_PxZMpw@mail.gmail.com>
Subject: Re: [PATCH v8 35/42] drm/vkms: Introduce config for connector EDID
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

On Fri, Dec 18, 2026 at 19:28:24 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (connector_cfg->edid)
> +		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, vkms_config_edid_rcu_cb);

A few things to flag here:
1. Queueing `call_rcu(..., vkms_config_edid_rcu_cb)` from ConfigFS
   depends on `rcu_barrier()` in `vkms_exit()`, which is currently skipped
   when `create_default_dev=0` (see patch 03).
2. `if (connector_cfg->edid)` accesses an `__rcu` pointer directly, which
   will trigger a sparse warning; use `rcu_access_pointer()` or assign
   `rcu_dereference_protected()` once before the `if`.
3. `vkms_conn_get_modes()` takes an extra `vkms_config_connector_get(cfg)`/
   `put(cfg)` even though `vkms_connector` already holds a reference for
   its entire lifetime.
4. The commit message still describes the previous raw-RCU design
   ("readers must hold rcu_read_lock() while using the returned pointer"),
   whereas the v8 code pins the blob with a `kref`.

Nit: in `vkms_config_show()`, `(int)edid->edid_len` with `%d` can be `%u`
with `edid->edid_len`. Also, under the snapshot-at-enable model,
`vkms_connector` could just own a `const struct drm_edid *` under
`mode_config.mutex` with no RCU or `kref`.

Thanks,
Mark
