Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621501;
	b=cE7oN5b93iM58gVpjtEcC/mQOY9neboXYSqqoSbYon4gc5MmJbUDzGywMSWi1wW0SvnK
	 6sZRCK9FR9bU8a7MUbzBjuIoMOo7a2nYe0hJfPLRznJEJfEsAhGeTNsWbjcyH+aon/3jQ
	 HhLAgWdUci4QJimu4IfMK/GqIiePKAwga7fUYV0qvP4/7B19KiBNANwzvX0O/MQo/09c6
	 wH4nbSrngIjIGApnrJ98dNdMwCmrbi0+oupC6n/0OjXqenKr19qG1W4jTzwRp/ySAawE3
	 QK3j6p5/QhyU8uylTcAzWC6dvUgXQpkIreAFZ9hZ2K5RTF0adC+A7eHmZsZV+7UQ7jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
	b=Ghw3s4P9QDf3V/OhwxK+gbCQG9OJI3YCiYyeHJ1SPMeMoPx+h2z61Hq2YJwmoqkF7taI
	 1fdtPOQKRmzRUFiSaCrypo94BfEHkqYeEfmAtiFB18EB6zalT/x5sD+IRFiDcQxl0Jpil
	 sM0l+7HIdGWroN4MhbLaLcTd58NL6lo30tvM4DFxE5q64jK0dqfKD2sOZjhM1X9n06HDv
	 LFT2ACuOddigVHhZdiogtMRGj6VFUsuKPW89JRtMXzLUtOIR7JI6MB4bha/4QVLKoSjPp
	 T+7hhxZKPArtXndw3LW86gq3FvwKlOj+9GDOMIDcsob01Dk3VokwYX1I/aaf8mLzNng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7RNqOKA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B979D606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B979D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7RNqOKA
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53644b28706so26272351cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621500; cv=none;
        d=google.com; s=arc-20260327;
        b=hcE7Qer5ErlzyVOYBeKEiRRBvjF9QUu3Z+UOCKvpGGtNRzb/LkwwE817cgqZrJdM1O
         oskz5dZ/z9r7tx4BOhUhW5ejtLRT2Qa80TVN/Z0qgqcpV74cwU+uXyWM1ipXAA222+ke
         yj6fI/ikaBKWc/DaOBa8MTwdeRZHrS02XmcMbQv24R0C22wueec48Xf9WRDPkqwzBIvs
         mQalj5uyLmZQYedO4eMMhIylvKupCbbrMWQoWwL03lzKs3yDT7qRyEXyeMdaxlzkwUOr
         76OP0Dt/eD2PPHbelcrT4tiOVTZIy8ad/OxW9srV5GBxFx9O7lSBWdZ0YLUHoz8vjb1Y
         NPOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        fh=GiQYuueG1ITfiF7Tq9KrH7iZcvvM+uLbWvQ7P1lDWHU=;
        b=r0GoUTARmbeOhhFod4/eklYbqodk4jT/XbTR6QryrmUk8vmF5yhw0Sf5KZ8XaoaajB
         axANfHJoIXZAzXVwEbMmsjS2aeRvcOYU2hx621IWbbsBYRL6+LM1iUQW/TalbLa8Er9n
         ide/PP775XKNj57lCEe1QCA3zdND7IJo9CawZ1ORl6dHW2B7hGltB/XeH0jdx3LARbik
         BAo/hmUp6UE2luFPBeWkS2KrJAkcL6USyB0RplNHvpD6ssi64SqWyhCIdqtPo0S8IkF6
         N8RJP321eID/5BZceDdjIKz6k+2W2D572r7cc1si7UcEGSmo3n8XT+WZUhkYHl9eNt23
         rzXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621500; x=1798226300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        b=J7RNqOKA+G2/g7vtiatmpUvjlqM+zgUPTQvnUHG/5ukXgwKiSAFgKz9D70dvqoObks
         KFi/QZGoOxiAZXfAWbV4Ru3mBN2Smrc9Bc9tjjkDek8UOdHyaUO3FgRECbEMb8o8GEfe
         OWMMNVfgFLTPohWWShPeOjAHe9yuQgGu2nAcuLqX4Qxu2Zhr118kmmS6l5lombTB1nFE
         iFg2CZ4LiH5bmaiKpkTK98e9fYBoR2+Rx+TItv1L1SssvDMKWbcEgBh98m7M87P0Md76
         5AkRY5P7pPjFMNCrX/BYTUdAJDUhEFyHXovPWh+nBRJRexAUzZGe42RgcWu5hfBaaWiP
         dDdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621500; x=1798226300;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        b=tvyCsYIY/ik1ZeKd+MrSp1qJakUI7RWlhpEfPvltvwwXLD4c3e/vu3lpoztksEaypW
         22CuWD6LC15BOEmmD75BZNCg5JcawgEuYpU1xYZbn1wp6tv7Lgjm/sO1n9VZoVbplp+K
         An0hSOz0RLMAFMcG3iEPGEZKQDEkWPwdAfk+VG/Fx/JIq46RMEqf1GT3ZckS63MFO0r8
         5ukmZiwUcYuvDXfB+GNW0CcDvdlT11+L+1WWOcIycw2ia2751B1aurNWEHOPOWvvmHPM
         E/8KSsAvjM+0iwmU7Pp59dVcB61ExjiMMj1OL6lyCaLmyGAjSA4dg5uv37CeqZjEwzEr
         OsLg==
X-Forwarded-Encrypted: i=1; AL+hErE77TopjH6i/TgNhLhz1ip75B3sBP6FNgUZQLQxSgRBXoe7ayGe2dbJwFkz9rRuiaLmG/ZFVu4/HX7axvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvwqcfxOnYA+T0v0h6PbXvf4XpT8H0BYtzxQ1Zi1bAMpWIF73F
	JWMuJlAvK8+ZZoP+W7CPIvbL4n+YKY8VjGDgOgtREw19zY+1bFmwV7nX/dTGmiO/Y/9nVHFS1D9
	ZrsbUE7T3E6uWSXM0pyQXpcBHWUuzCsU4afo80Fkq
X-Gm-Gg: AZFdTZdVj4+yNGla2cSPdMlRnBP4yKjlLbVRvgiIfsCugT7MyxqBsXVomgdFs7CdM3J
	vHJY093oEcBeFlQMCrKWoVu30WQAFK/rF7iCPO7HFLlo5vF0kzMjp49uzFmM43gWq1hQBJC9Pyh
	qMtDh9hjIxMUeOs+IXQY2Ris8oV8yS8P8RBcNZlyMRTpC985DSU+ufQRK9u7Majw8dAED5MwnJ0
	PazhPiS9LSqR+WlH0/k7JCX3WdeLLIc6MFh8WMhMk64cVpNelnp2GEIBqugVQpiKQyJ/ReEUDS2
	HKSeGjyrJY8vfLHZnxs12H+kSkuzBTkKmxIuF2m4tEHHolOn3uQTet+oZdhaE3Fh/wNh0Nd+mvK
	6jDjNws4Sl+Tx+qvXr75zVrP/d+BONHgluC3i6M4rwtUo4ivPaqJEVnPyRL0FTqIHr28ekhv80N
	yyA2Hvn33IjA==
X-Received: by 2002:a05:622a:a20f:b0:55c:cfe6:80c0 with SMTP id
 d75a77b69052e-56050a1eaf5mr93237841cf.26.1797621498868; Fri, 18 Dec 2026
 11:18:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:17 -0800
X-Gm-Features: Aa3M54qJzBrVJQNBz4YQZUM5P710oOvDHX9PGEq1nk1UtI1j3vjjlfTGFpbuA70
Message-ID: <CAC0gqY7myLW2WBTLfyjW98J-ptQcBk=t-SG83h=_d3e9_5Wshw@mail.gmail.com>
Subject: Re: [PATCH v8 31/42] drm/vkms: Rename vkms_connector_init to vkms_connector_init_static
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

On Fri, Dec 18, 2026 at 19:28:20 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> With the introduction of dynamic connectors we will have two way of
> initializing a VKMS connector. Rename the current function to clarify
> the case.

Clean rename, looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
