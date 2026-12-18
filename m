Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621365;
	b=s4//upvTUYtlcgdPft5IPwgayerXU9MoXVvJjbPF/GfL2E7sI2Vv94Y+AYFco/9QlfuY
	 WYum/qU4LN8DZIa31cCRKp8bdMPEUaBtlgbkSMsS+6q7IslGvfaL9CFsZIhp1/HDenxBi
	 7t3voQHhxxEnMG3daOFn+48fWlAyQgQ1mUOcG0lovhOIsXwidClo9nNISOcNODOwVO+FA
	 +2IZjKNJWf69ZAguIFhg1ZQSCzy208WP9/r3SJUqGqKJBp4E1D7PwHTDcjhpp3A/UF1mj
	 AFxMcT9Lgyu4kDGMwQ162ILdMj2g8SewTUIu5pAsAI76JEjkfk2gX+pAkN9wADq41Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
	b=ACG5X7G0Jny5iFPxBM21ERR8/v/7YXCAiztYPY9+pv+/sqYWqXo0ZMdJVgGnwhhFb6cP
	 ctDouvP+x3jQ+MgU9s+W3eoNkQ3gRYzNUH9IWgpLbutXIx07FSonuAXKhckS05m/ALAPW
	 j2rpts94PwyBS9wlHK+Cg+cODSSSC56l9PtHx8APhHSg0sDBe63Abk6dSdOU1jDFLhp7A
	 Rn+wLRHNl+GLf6PfmRhoeYLpF5ufVl2SeljAHqUP13ZdPppHRVwbTkZa/leqfPFPzW4yc
	 +z755gl/TIyHnxiiNk3UoWRuwYk/aEEplIW/OMrpulZuPICmYSHV+e911nI0cvhBlGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oh/1kQjm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5BE606A69A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5BE606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oh/1kQjm
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93a40a9a01aso125151085a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621364; cv=none;
        d=google.com; s=arc-20260327;
        b=SCOcQuErORglKp1jkAQVECFIg2GTNaJmVhrlsIv1Sca2ulZsqzvPzSrLnaHaj6qW6F
         74FtGyjGI9CnQ05D5MfA/xtdTezmmrZjHY5FVaUOkCozZpImNavh0SORhGTmX903NZ7l
         hK84fAKBc8UhHmVim1FZWUJhX73RKAat0npgi+fdGpor90XK1wYwQ/fwEuH9lyf2E0kX
         FSM/AhWgwBmao7qne1Nttk05CDNq/JUZQpNRuONvv36ZUE1o5Km8s/UU9ShvXSBfXXOq
         m7W/zjQzG/YMx/PihEjyFkhbqSNyXJBPjM3DoCT41wnUOZ7tCcE8RJview1RGqxLac+z
         VXaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        fh=YZCBgRS811/fDxYeOGfe2uWJbJU4G8U1t9yIN+Wnodw=;
        b=FgpLd1EQPGOBFhoLYcf4M889XLciW8wKi+BmaGyADpYe22fa80bRvMX5m6EblhYrO8
         jHaBmCCypbu2Q+zC6e9iezK//jEKOyDsno7So35HS67P3p2cZrQQJC0UNiVxUAWSGPTT
         gvaJ0dvrx+Z/T6IMmsNu8U+ZkEs7yCyh3P4+jrKn38yplF1525TRV+dH9dIKQPIO3Dgc
         qGBothabBPVmM+EIfvWjaQSEIsJjzrqfHDdd7Rnz9Fg4JTT9JJMxd/PBzgPiwZQxCT2h
         vaRP7I97S+Pr2gPRVMRJUeCz/TYtdOOel2EbjdpTADWm5FxE/Fx4Ga4+nOPWUadlJWl4
         Dp6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621364; x=1798226164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        b=oh/1kQjmjPC2q2QzyDwgAguWrYtzubPAh+FpbYZdUgDozy5It4i8p6xaxrC91A1efQ
         qKtHzDdxIzxA+vXvvrVNRhqhek9znlkOMZ7dpvr7IXYKsTUFPVOFo/i9ad0qGb/R77BB
         2zVSYsye2ZtFzHaesJBtwNgXdFRtaoggnDTOXhyZZoXxzaI8m+HxUeEvRCYy5kwFqvoG
         07uelbPRC+5o/pzE/BvFAcW7G+GQWVP95ms3RlR1nopmokjA0wrQfYucinJ26URnbs1c
         FM4vycAbWpAqP0UBlSCHgjFs5ob7OHOuJuWM6awUMcZaTWQyOyh6CgLeLp/mdAuMj1KC
         TVzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621364; x=1798226164;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        b=cDn3WXJ04cWLWP9JNN7O2td4oQG11McrE6vKIcV01zsn58BJy82GSTKkHWw2OSUy+C
         xdhQ52JeDThx2bkXTlgxDkbeU8//inpFBvRFTpCuHhQ8q+bxBWl06JCmU3FoGGVUKnf7
         N3qGvDfCW9K/FTJdljCwjFrlOt1/ALJkr6L4d4hhOpjPdBnVKBHrm9da/hApZ4lNWJkL
         xQvGUC9SH7tgSB0+l540qQGJWTz/l/VNcnjgeoYgmw1/jVf011AnF995EM9vR+ebFHdY
         iJADeWn2G/+eBO9/g0jsHTaDHz4mQPOvbp/aKd5FsNpc/n7yUOlYxgrvYWqtJmjkReA+
         oy6A==
X-Forwarded-Encrypted: i=1; AL+hErHmDBk8nYgBUWoLll7ruGUODQgELpA+7YrQoY4plgN2XEJcSHU4v2csaUAhvRee0onA9gUqDtT6Q3XwVRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uELJUuZB+ZqZTn8cHTNYyVDAJ0FuuEx5LEH+X9lgXjPsF0/w49E
	Bxc8EvQrmHar2dw7/OycDdaTynGWwtrZcBmltGyrKtrHQmGTWGr5HWaYPQF9LHz4lqoo+hys4sP
	2ZgGwN41af8vEsgSdwEn6z7oZPGVuVnwPe9PKsQgF
X-Gm-Gg: AZFdTZcFXxIUQCgDV8U1IQsBpjtr+NFRj4YyWLyxv2ah+hjZkRWipRNmklHxx9a4NQ0
	2pnUghBB8RWOKW9YGxcLQmcnvh661ArU32Hdm3kFlWGzKTFkb6Ylt5vtXpxFLTUggyC1ZGlGMRW
	LFzykFg/ps39mC7N6AGGwWs9Qxw9DoFyZtIFWcnC8jpABfVh15gn/oP7iFyZVZTP4Hn0tk0hX5k
	TdMKhdAiQ4VJ/w0Sx4q4M4ZsrWacZ2x9CH1B8lMIr9Y1qxQii9kKV5ZX71GpJGwTnn9slUlR7uh
	eH4j66t5F8HUcN54JgKOxkMM0hg8zjjh0T5n21KatiK+v6pdHsZ6x5hoXZMKtlFPY1GWhX/eJ30
	Z2LghW1PJeYvGVJywwvOTTs0SknO/vO+kaMdZ+D1Itie/UnznH+z/Bt3pch8tJNS3CDiyWef25b
	7uqa3QDq9YIdv1z19ga8oGIBAYjaHdi5Wb
X-Received: by 2002:a05:620a:2106:b0:94c:4b62:e70 with SMTP id
 af79cd13be357-95156b97496mr146437785a.0.1797621363397; Fri, 18 Dec 2026
 11:16:03 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:02 -0800
In-Reply-To: <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:02 -0800
X-Gm-Features: Aa3M54osjmX5uOA1ibfvM29rxypjfMoVkm-acRKaqRwbOdkaZnFEhUveUDIXnd4
Message-ID: <CAC0gqY4rgMJvVAQoj81VMTzp8rVymEn8L+nTrJf5wXrqD4SoVg@mail.gmail.com>
Subject: Re: [PATCH v8 07/42] drm/color-mgmt: Expose drm_get_color_range_name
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

On Fri, Dec 18, 2026 at 19:27:56 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_range_name can be useful to print debugging information.
> Export it so it could be used from VKMS.

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
