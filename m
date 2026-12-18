Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621377;
	b=LdKvLnw3Hje0hyewMpiRLjBzDDsF3I9EbopcOdCExbS70K/7LazuUZSxZTR6Ws6GrpGj
	 VO06x2+SJu3Bi/PjLlnkqQ17dLSRNDV/CWcvKAuz/ZXzaFPb/Mm+FKMkR4sRxiJDcNtyU
	 8wZ9s66vyLR9nVEqoNsV1dCGAuRs5twx8EQgk+qOc1mp/4u7Ia03Blzh1bK0nSrnUxJa8
	 j62qvCCUjfUrcb/UzfWpdR+q5nKX0Jf4lOiNfMnXTYWO1OfmTjsQl0CRkuytc+LxafsXe
	 Yxy6hlIh8bcbR8XM9dSpp4DuPXZ5JVLoQFo9d3PkX69IxckYURQycN2Q2dLMpJgvFcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
	b=hovPzCfOmeXhehvaJ1YXxrRQXBubbf12w1/20JXiBY+ovGxfHSEUO8YwVHqPgA5A339S
	 GTVgaR9W+iZG0TdOeUnm8WPkEfMqEsi9Z7oIN5Gbkx2fzB886jbLa6HbYrjJ0ESmzdqxF
	 P31QDj+FYiBabJkjTihZfjvFARoaPSRgzGJd4c3QbwwLXB04nx6H2LIIDgWcmOmFAcWrL
	 a7oKxKpR3bep2tCwY/GMgyDd1HxkhmXF6mJ5PRu0whtMx3XYJCO9idgvrHuTSacpAYQYF
	 ERiEnreAC43p5kcY5DwXubkZdcpLvqxhQ+nP8YnCv28Ank0w2+SViDFOL4phCXFK9Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U71UtkrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC94606A69F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC94606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U71UtkrV
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9497a167a6aso113808685a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621376; cv=none;
        d=google.com; s=arc-20260327;
        b=a+hTzr9B0+If15xM9/DhfwBsHxBqHH2qhYpKtlylD47fV1ITcEJc56ShdlSnrqx58H
         eGx17yBigrjj6qdhHt4wRryG/+2NHXZlT2iiCxfUJQ9Z0u8HUz3JuRyQ/XVNz9Vmkxm7
         K+9/+wByp2zmxIXtp1B7jgTg9ubdGezel+I9FU+57OVckGwMVtqy1vCO1wGKldDh9BEP
         ZwreGhMeJi+GslJYAMmf8HI+tTw8GvozAx/vo7VhQonZzVM87zmtRpVhbw18Qurqvrdq
         Efrpcbo+hitNZX98rulq0eQmqwReD+Xk61FmCp93FhtKJv+4bCMpeUnkPGaKpAjWR72v
         EN2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        fh=ZIVDwKJtYziG0N5JjyF3gtp60W8rsrju9trCn+jK+8o=;
        b=jbvF9DEEb5H+H/5ycfiJiFDMX1thAyLY3GBHMclgsJRYDCCk/zI2dqu5lywjipUhbB
         h8vTudA4HsU0Sujt114cxY56CYnh5cgAb1ieAQQLnJIlINAIzPt2Bnob90ei3/o1mfZQ
         BNrSg1+D/pSNQwB8el9o22wGTz1sj402oi4vUa25xeeBClicFsJj4MnUmgFK6HBIT5C3
         tdqrEfp52+9gC7cexB7T3blEx9grxLOuR50ByNItUSpsjzAxd8ObaMGafTXo/QHCucba
         oc6bG4HWSjTxbwtZvwPVil+vmylj2p8RQCWout/iYzg+GQjzOrHfnX3oSoKhcd4iiF3C
         gMHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621376; x=1798226176; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        b=U71UtkrVj8lL4BcoNnOWEj8odiE66eP1KMQSYQ+gnwS1SBRzlV9r/pEard0dxqIQs6
         +fZ2DDcKRDOcxgmIgV7qE1Z5W/V5Rd4+7hTXnjlrZlqTF0HlWU3qp6wabQM1VhIoobAa
         X0zDfFYG4uO9e3w8rqD4kKv267DySGLxUyaJ8KLmsW0E29FRh0YpL5v9w4awmUkXix1K
         4E8x/uQDr+DRsWzgVnCqNzOcVuk8BFiWBSXH6tBsB2CvZPjNHZVJRbiS/PB3r6OWvZVq
         S/ItEAMPvUmC1Pl3MfEztsbS7Wwv5iG0Kwx73TbkhBwIr9LVkGjRSlV204+cIHRfBNsN
         sogg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621376; x=1798226176;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        b=SkJRrUWIgkQNzBeH+NHm8THKIoSkMUPWWmtRP5RUiWVnRrhgF53T/w5K7Dee7X8zaD
         PGk5/4+PB3enD6bDYtGp9fwRNACTon4meWnBw8Xy7MVL0vvC2DtICBRXNChepKsJMSM6
         Cz7PavDv45RfBQ/gsrtIM8d+QhmkkTQoQ8yI/oygU9gJXdaYvJ65X8e6beMkC5b81teT
         IVM4wVhIxvYRvD4BCH0Dn70OfSQd1qvWUkM1WI6492kjAieNVNGw6nUTAZc4m9q2vB8b
         RPIIRGGuVbyHXQBh1m1ybrnFbkfhY/lYjesq50sFgAUxz5Yp9tfRh79y7d6yf/Np8oBg
         bBag==
X-Forwarded-Encrypted: i=1; AL+hErEdFytTnZ8gCt7aUpkwTdO/WEfHsEpBRE2RaHEGZT8u+YqMyJfsHVPtuJYFHhi9FQN8Nxp0Ld2x/1lNF1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe602b/E2j28gPbfa4KRWLDg2guqG0fRyibRnEBiKoD1uTVccr
	Waj574k4/wk9RcjUoFxAPW4xplK53HdqXijRFsyPO3NuOnZlT+M8qX0/gtbDZR2YWVeeSpPO100
	00ay8/0XHYnSYV/zvfVYGfbDavcCgdhURQClg5VPW
X-Gm-Gg: AZFdTZfXBRlnipX+mCPMl9LVfYZCKGhudH3CPMMUgEN4KoKiJm+XBsydTgJVdi4lztv
	txVRdS0Q/uswJ54JQ1UDEBswJw3vUqOhXkC2lXkEPpNomng6b2enGnCp1Q4aFspMKOVUWxgXu3G
	6Z3jP1syjOQHRmWisikwu8BFQQJvdokUEbzn84egA4Rme2JUEH/BW7P20blFMpgF7nCHK5Y2iPI
	86uGx8hiDIE4jpQpdRKyKumG8zkciPuf25a0MDmoJmYi2NVikfSrNCrTNiE+BEh7FgkxyElqhZe
	y7hJkwagGAebf8/ul/DFsqg7pnyfRDaTJDk6STZab9FtMrPQFf9a3FMwVpzSAhPeqQy3fZigwyK
	g9/i/xwYbKZeKru5t8tfAd0gdQoNyF3vHescIn6wmLCjs0XMqXaMZ5NqWO7Dj9dyz5Yn+zoNWz/
	BgjgRqgJEPTQ==
X-Received: by 2002:a05:620a:a0cb:20b0:94e:2bab:2ef4 with SMTP id
 af79cd13be357-9515a54e281mr133483585a.17.1797621375784; Fri, 18 Dec 2026
 11:16:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:15 -0800
X-Gm-Features: Aa3M54q45anR-xFXRk8PF0UQg5zVhJngx3jdSOTNW2tAs9ELM4pE4glEEHH2IMg
Message-ID: <CAC0gqY7P4-n07C00NJ4V3xV2gm9svq_yJBKmtik0_0FHnBKjQQ@mail.gmail.com>
Subject: Re: [PATCH v8 10/42] list: Pass const pointer to list_count_node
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

On Fri, Dec 18, 2026 at 19:27:59 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 10/42] list: Pass const pointer to list_count_node

`list_count_nodes()` already takes `const struct list_head *head` in
linux-next, so this patch can likely be dropped when rebasing.

Nit: if you still need it on an older base, `list_count_node` in the
subject is missing an `s`.

Thanks,
Mark
