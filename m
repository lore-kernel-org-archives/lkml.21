Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586232;
	b=B/uXqxVO3t+XEujLjO47GGenHIc8U2rl+ze6utREMYxtVueMpyhfVEJ6W1k4DBLnE/jz
	 fSkmVv06W7I2bFDRtAP+1IK+QFg0HAgz3kCFkfTQiP9zDt9LFjg7lqNulM/PKhPBX7COV
	 mklqMZloEWMN/owictI7y4iYZAUB1kKn0jkWEYoISbIGN8ym8DbZ9vOBY7QL+yv/7FV1B
	 BRFxNQJJskH7c6kb0Y3VKQKJsnE5H8NgT7VQ3s/pPZhHhM6JW1/e1gReVanMSTQunm4WM
	 5JR0dRJ/3AUVv7Cf1V5QG7hDRzwNKnojj0NdEUL/8igNuD+7LOZwqXRtoIBzNwegNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586232;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=NGuLqfS7ZDGHgL6v9VU9TG0exAi5KUo2DnZtwvVQTME=;
	b=p3STwRwLhnWIWxM2Ua329W+dBpbFhD9zS191u0ZnNfQkc7TzNeNMhChyhyu/+15slWLS
	 fTjSkarnLl7T5SgzWhD4fp4A+t6P9twZDiz4dfeKeOvPZHSpSILyli1uYP7SvBh9QBBWt
	 jZHjfzYdktFz/m3dPrRd8CeIr7elal3kIiNLiUnGlzqNUcBtJqQwKeZnGG1YwD1bUcTvx
	 jBsSHzQZ1p8nrWxDxncZrUvALHWBTNcgh+dTdEM073gKQMG2xiLBecIolSgVCb3lbLvLj
	 WoLIgsCT2Jui4njQ3lyaYOV+5DeJAMstaunpActkTcWOWBfS6D2vQhz6Ur3og62i7Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B33D606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B33D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f0230648f1so609498e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:43:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586231; x=1797191031;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NGuLqfS7ZDGHgL6v9VU9TG0exAi5KUo2DnZtwvVQTME=;
        b=Fyvj9sg2pUk2vcQQMWhc1iY2mQMR12ez+pJEHInZzD2Cj0/9isvDAessjv3OsMjswR
         ts3XM7TqqhxnE9awo28J/MPZT2+gR6JRZotIazeA+zgWE5X36JKpRqU536Wed47PG9MI
         powIUideeekXvbaJjSSkNg90p8HYYO/PUW0Dli8gj4WyppEkOmO6wexY9zRZwWyZIOY0
         rCnaSpwfHBiGLKzAzEbWfLI4Ys/Udn4mnVq9hyNRWSDYlDJjn3oeBKIJh9N3YO/9ayZp
         ZgrxeRqL34ySXML9b/xmU11jeIBZUlVACCoccONIsOBG/uQSwYQhkLphwH8oX8oOCwdz
         F/ZA==
X-Forwarded-Encrypted: i=1; AL+hErElkOyCDf/iluB+5pIQCyA89QCuBUAxM2A6Vsj01RLPjWU2TyQJxInjgWn+hDU+K+Ktv+79NjeYen5Jmbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuqU1STkSpXfda0DvSgEGVmoRO5ogwn4G+pmMIwnX7FQW6aI1H
	+Vyv5gdzORci83OWK7ZSk/Cyp3A+Hy3J9EJaG1Kihi2SmoX3nkHT+NAkNARU+TGq
X-Gm-Gg: AZFdTZdaD5NnlDOZmfhexEYTihfkOc0uhJVDhiNCr9hUgNTjyGcyFM5XtsXeM0zZQGY
	dFBZwH0EzYCePlC+92sanFPw8aYv6154VSButbPnPYRsS48BEKbRCZzsfSDLQIPYr5Kzosu6chc
	Ow4BMz/+XXqDY0oC09CFxv2yloe/4TQ3/4gM7AdNgq/ZXrAmCpP/j1ApKm0nMlj4+PON5ZcPUnQ
	CyRf/TkUu6lHtuiYR0TJKh5SZFc4JqG8G2kg9XunpRFEAdPCcHZ9aIVVlN6YoXVnbsOQdfjVSuE
	KVqsRbO2/P3wJns3jCbo0BXeWYfxgwY73rIg8OxQ7DkSuJlBnf26sdPZ36nOJkGtjxXNoTdRG2I
	401MEwfKWSdBa/zCr+OogRbF0tXhXa+EXd14pUlDe+64S9MKYF/z2E0PPa6SxBjKfk2trnZNend
	xxmwSXnrG0kZ37orQAeWQYLFMFEvFofwjQ5tn7LjHHbgxqq17U9ixmB4WxJjHrjUf79sjNKB3E0
	LZkH3lgqJs8scpw2G7a+hAWRLtALeZSCxQy3DGMIVaIsJtbwZP9vtCQLy624EN0ojnS7lRLJzmQ
	0lm9IXlkXwYHB4YkGEvemdxr1Tkvqb8uMJWZY5o0Ds1ASt+kdvUDX/sCXdsXxdXJzg==
X-Received: by 2002:a05:6122:e22e:b0:5f0:1391:72f1 with SMTP id 71dfb90a1353d-5f01cfaddd8mr7444316e0c.9.1796586231020;
        Sun, 06 Dec 2026 11:43:51 -0800 (PST)
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com. [209.85.217.42])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf5d0sm4931137e0c.8.2026.12.06.11.43.50
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:43:50 -0800 (PST)
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2dbe5c4b0so810698137.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:43:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXg4R5SY0p7lGVdytMEuHz4sO4cbLWM2BUvy6Kr80sXi2ppvmAGEAVlwno+ZW0iiuKe2foREOpP1Tm+Bk=@vger.kernel.org
X-Received: by 2002:a05:6102:290c:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7daec773610mr6507155137.16.1796586230506; Sun, 06 Dec 2026
 11:43:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113143731.167962-1-graeme.harker@gmail.com>
In-Reply-To: <20261113143731.167962-1-graeme.harker@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:43:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX5apA51+C5NxPHSBA4e+iQzoky38y7o8jrohkgSxVRrA@mail.gmail.com>
X-Gm-Features: Aa3M54qxCjrPcEqMndZHOgzXv4xnARdgNjW4cfOJJb1zDIhd6L-K8wqUDSpxJXY
Message-ID: <CAMuHMdX5apA51+C5NxPHSBA4e+iQzoky38y7o8jrohkgSxVRrA@mail.gmail.com>
Subject: Re: [PATCH] m68k: irq: Fix irq numbering in m68k_setup_user_interrupt()
To: Graeme Harker <graeme.harker@gmail.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
	tsbogend@alpha.franken.de
Content-Type: text/plain; charset="UTF-8"

On Fri, 13 Nov 2026 at 15:37, Graeme Harker <graeme.harker@gmail.com> wrote:
> m68k_setup_user_interrupt() is meant to set up the user vector
> interrupts IRQ_USER to IRQ_USER + cnt - 1, as its BUG_ON() check
> assumes.  Since the change to irq_set_chip_and_handler(), however, it
> sets up interrupts 0 to cnt - 1 instead, having lost the IRQ_USER
> offset on the way.
>
> The VME boards pass a count of 192, so the user vector interrupts they
> use are still covered.  Sun-3 passes 128 but requests IRQ_USER + 127,
> interrupt 135, which has been left without a chip, so its vec255
> handler has failed to register ever since.  All of them have also had
> user_irq_chip put on the autovector interrupts 1 to 7.  A machine with
> only a few user vectors, such as one with a single vectored interrupt
> source and cnt = 1, is left with its interrupt on handle_bad_irq().
>
> Restore the offset.  Only tested on a machine that calls this with
> cnt = 1; the VME, Sun-3, Atari and Apollo callers have not been
> tested.
>
> Fixes: 378f7ca6aa22 ("m68k/irq: Vector ints need a valid interrupt handler")
> Signed-off-by: Graeme Harker <graeme.harker@gmail.com>
> Assisted-by: Claude:claude-opus-5.5

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
