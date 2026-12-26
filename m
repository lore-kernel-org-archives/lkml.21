Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273546;
	b=y1M3ADdZZ9lD/71RAvpS9Kb3P3mOTNElteil+otzA6AXcriKpeD+iXCqrE4nGgTDXXi3
	 0lJsPaw5n4BLoTh7R17OFyKuC7L7+c4Uv8QS5ebnATUq/GvkDagMOsPBBSVi2ZsfDf6q1
	 q3lSK0Hc5t3U7mfj++acGHX0m5jZpYypZo2sYSb3tJcrqz90Vl2n/vQfa5aWKVxTaNxSt
	 JKYlkKQh8RrFyvb6tmZ4xiHdzVNzWEz0+Lo/h4jPfaZDA+O7WN3EEDV4FdSDHy5OdOndF
	 C06KUbqTs1snuAP10FPhu+H3h9drg9vkD1F1H0wvDjXl2fvDE4O0TBgVspCCmH+Wz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
	b=4mQRIXHN6rsVHz6PMaXm3kplxCx19bC4AHA87bmi6ugDJ8xYU+WjbsEdp0f3gq1EwvpB
	 zjHkKeCWvh7u5w/mRKFmLSGDjZfg0oDEu5PJOlO3c655YFFWX0v20LMaFskNrCgYbKGeo
	 OOTWLDaNyCfQc/qaVELP6Yco2V0cnWmQsoppuERv7+U4v7CMYLm+LIjbWSnb2CMFFQeyN
	 tEpu1neTn+VeE1oMSpkq8q1Ht9ne1lg1w4Krqhcb2BtyEHGwjuf00+heuNo7/4sg4LnZ0
	 oonbLKx460zxvrY0MDyyyIshqJIx865DWcLrgUj2/pQ+C2h7lltrXmzAie/UUmc1i6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F7E606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f715e64388so24504045ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273545; x=1798878345; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=vdo7RB755b+fHo7DPbRpTWsAoW6yVLkEHNYRv3mo0wA5+LI1tBCFJO5AmdIwH3Wqk8
         rv1ZzwPQXIdidoFAtbQX9IdyL6mXu6v9VlFxh0t+PoS+wL4x6X6t8NkI/M7iGV/z99J6
         4g0aRsSxzxcZ3fpSY449+8FBvZVjy0gbisExnJQLYczA6G15ACLIYCAcas5z9/D/P/TA
         17mBTq0naelbr6y6V/a+oDYgP9o9ftztxWjK0kJyDBkC+Y/K6pfC2e31iI1ojT6r+l4f
         D0+UaYbu/0QUe2Dpxgkp2Wg9ld3+6fLaHoy+rjmWaFI/Y/cTK+xwmQXY2vMbQZUp2BKM
         f3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273545; x=1798878345;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=wnbaGJsmT1br752eDwHShuKXMf19G96QF2rjMj5O6UbfCFWsg6DlHrs2JBVb1cZimj
         FoXkUZ0YbEnVTlOtwfUBMBpCySektyJj+jw7sqlRjuU0g0kYKls8gRxv7c8P046BmvcR
         ThX/aOcsl97sL9EtbfrEWTdD9iURJTFT+iBDGUJiWYufnZHnfi53K6/zZ+e2kYCF1R/s
         Mz9gBcdETOXVSMrg+nV2p7u8hhmWKjZ9N5xdZWhDr5ylgaXkNXDIymAFDedgEa5/mP/g
         +0PuGRNyz/hUIAeLbJEBDo2luLdwLNg/lW0Fr8tDBVNfMYsjpvGnsjbA+oZaBCZS0Itl
         uK/A==
X-Forwarded-Encrypted: i=1; AL+hErFwY3VR5n0O3Rj2OBhq1bHFZWkYR+jjAUsAw5hmbU1V7VCIW7YRwsQQlXzJE0KI0xlnFKGpxv1+v8Nr4/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRqAC0HLs36zJ1q8WZ/6+uhPc4FyLTo8asQjXsgp/IM8LjTjaL
	o/CUQrYF8XOfZDAa16Vtn0dLz8Jz0tLb/X11Z5Yu1pes1KCvYq7yy1+P
X-Gm-Gg: AZFdTZeP+LsGR9mxzyjq/ZpkZxRZ5YFqjTXAe6cWosW2RPferB6/vZWTwbO+24/jedn
	Lvip23EPlUsZgJ5YQvqbXd6dPCV5uRXPd9BJrziaQovaxTUiRFvKPVjSKc8RgXdmkkznope22Fp
	5uEzA9EOXhb9LzfX3HtNwWfVWQhMd7uUn4ty1gC2JV9uaWA/v4houQ53o1+z92nLB10IQJHjMwB
	XjuE0kLSSTBg3vOK5H/aUT0ezHN4H4OYfvHdvgDZtvXPEFDGTYjLU/In58IiGx/xnwSAFynNBaM
	aTBTX+yvyb+nAmoJg4G0K05w4KWeT3mUJ3DrPSVz8HeeGEcyL+zKFBPhCuXKuNzW4iLlhm+OHYr
	BoV/cv+o52RmCzhq367+wmBhpppvRhklDBF+NzNDG6+IVvyoHhxjktFTr2DO9EZ4uq8ASQG3pBZ
	G3LjBtgP5WuIYNADEvKHQh+5ZnqjrZo6TmcWAXNKVB96H3rjP0xnoqXfqHje+aYHlLgb5gmpK3s
	NDLE3ya7yLvFpfKTOcQgqzD2Vvsmt0wBCQ8m7DizA232j0iy8DvyRb9jpyRhMTu5Cyu0z4bxKDN
	SGZmmciGb2h0Hyi0a0IENTMEIHNXu8U3FZXqPsQlk4Zi2878pYTiuHoqK2b6Kjlr+cywl/hvC1/
	i5aeCW6Ou8HKPNEbK/zidbvWCddwFzfKfS4jRRCaHcLBl5Eb8RgqDX0XUkx17gZcmn+M2kJ6B1T
	Hr5ilG3xbhqrd1rBVI+3lrpnwUZst6LtJA6fuyQ95j
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f77228eb5cmr126087005ad.10.1798273545324;
        Sat, 26 Dec 2026 00:25:45 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (cm-110-169-31-154.revip16.asianet.co.th. [110.169.31.154])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm69622685ad.5.2026.12.26.00.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:44 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
In-Reply-To: <179805380349.962067.12850616260889876947.b4-review@b4>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
 <179805380349.962067.12850616260889876947.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:25:38 +0700
Message-ID: <179827353827.71063.3096957111192100203@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Wed, Dec 23, 2026 at 07:23:23PM +0000, Mark Brown wrote:
> 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
> 	bt_stream->substream = NULL;
> 	return 0;
> }
>
> What stops control writes scheduling more work between the sync and the
> stream reset?

Nothing at the moment. btcvsd_loopback_set() calls
mtk_btcvsd_snd_set_state() without locking against open/close, and
clearing loopback puts both tx and rx into BT_SCO_STATE_RUNNING even if
a stream is closing or already closed.

I already sent v2 [1] dropping patch 1/2, though this close() change
stayed the same as v2 3/3 and still has that race. In v3 I'll serialize
open/close/prepare and btcvsd_loopback_set() with a mutex, keep closed
streams idle when loopback is cleared, and update state directly in
trigger() instead of calling mtk_btcvsd_snd_set_state().

[1] https://lore.kernel.org/r/20261217140017.38344-1-iasnezhkov@gmail.com

Thanks,
Ilia
