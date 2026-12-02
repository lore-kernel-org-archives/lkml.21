Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227327;
	b=JillaZRi6SGSkD82LWlrrDqhSih8qhzCfDfWAtCpCo2fZwVL9q7bAYL37KPb++0EOL+g
	 31yhOL6kAWkoFQ7L4xyG/afpKWhvhXZyrbiziIPY7pwLeJcKoFa1C6jf13lVZeGlACJAN
	 q+OzEL5I6R353ltC3JaR1peUZpBZexNgn5urLKe7f8VSK1zjCVaikX++9C/5QcUqoReNB
	 1euQmhATHOJDUI9tZuBrbYUWjbHO6yB3ChimuVkE6g3PCVI6XrSJFCNpvOGJ1yw1Ie90J
	 FQVlBNx35+EVknqwjDoOHH037SLO83OhdMGxP7Gfg/zXc52kbg7SgK7MlthhZvMoohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227327;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ghWMhO1ZM2QgVfUJGs/fgRkurmtUWMB5GODoNmxz5VM=;
	b=41Utw5XBtinOO8C+b+5C9o/1d+/bso09dVi6rae4zAHlM/BJ8SANJvjMIstlBbucie/a
	 rLqf0opDdn6ZfvqoSMxgnpmsQU5JEwaR6hYfAMqf+6BgHadiyC2kYhx7qSua7FMsmNDvs
	 fRYiPO90xxVUaQxYlSEERLpPpIzJT6RfvHMf/J7WEpvK1m6ZRCng3kJSFFTz2CY3eBFiz
	 9XcAbgZjmMe3xSJotqaIk9DKYY4dGi579t+UClFYWk0CtuteOoR6mOMwPeeb2MKGb8eH0
	 i5rmr21X4BMl+b8ZCzW+RkbfKuVkMJY9/c1OlKKHTdpTa30W+J1UDNgO0qy2yjenNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2A9606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b30ed75a1so7585877eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:02:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227325; x=1796832125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ghWMhO1ZM2QgVfUJGs/fgRkurmtUWMB5GODoNmxz5VM=;
        b=m3Gc8+BL9zA8aIyDL5+PRca7jYPI2ZgWTJhh8+97P7L1jxDd/neeH0cL9DxbpM7to7
         y2zJMk1Z6h20ZCNncXW9OwzrayBCHT2RkIHnftfH9NawFG/3KN2kLok0rRwHfyfocfcm
         1aovSUMGRTpUGfXjhX0TQycfksDHw6O8idYJ13b1U+BBUivcHDR9EtqPDlisOglmDVA7
         eFJS6JDKRCJVGE2+4jH/YGKPXtFVj9qj/F48/ZfMrAmoYwRfpjrboQw9xh4YYNh05Ib5
         1Cem6+xLC25DpVrubLgLqWSSQ9D9DWrkxCgNsnXSorgdrJwU1/l6d7tAcF1yS2Qi8C6z
         xTFQ==
X-Forwarded-Encrypted: i=1; AL+hErENZxeJMYmG74668vhq5wu/4VS1ER/srWWvMxIwmhrjGgekfTjvtLAkIZF0pm1j+CxNomTsdqtqcMEFqtM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vwbGI6p3M2E4U6GiWViqCxvIJvhMQw9vkbum4djNi0X+kewJk
	Y0VAgVOhfX98vd3c/y2RxPFrr63WOF5tQrFvRFmLzYweV3bCmUhHsJffkAmT5cAf
X-Gm-Gg: AZFdTZfySasE6aFVAeQoV0pywTpk88VvrKM9fhRqjp6EvcOdcJaTOo0Vnp89SjLmvbs
	3USyQeyx9p2lYYbxC8LEfgXS5EvOyDUcafBGg8q3OmhMJC9hXsqoI/V3PcgD1jrV8e+jckJw46l
	qPPN3E4SYLcyzgyn9Q8KoU1tAHILgqlfM6+cW+ZX6so0qhB2kgQ49t/NjsQx+ZZoIrkIpT3dHYy
	Y/ElBs2X1dhNfC5WkAgd7QsePCuWXg63R6ZNCzX/c4XwVAG9xNRA9F+AUKLILGr3lgof/qulIq9
	BTjzFS58k1/93msy0Syzun/7Jkn+jQPIZ3RZD7c1803gHecnq/jyKmX6r1/yjY+LgNpAI2rvOMJ
	bPCl4vcFqw1GbpQSUQZO+FwAblTMEzf/uIHEBqH8mHdUqHLGdHrsqXluc+OvCYfUnS+3TZjq12z
	9/VIInLW+tMZfjuWfLACYdT45bFdsc1biVvRfqIZLzMfU/hO+TL59vG680AKA20HVqoqdR2vWL8
	EpBw4Gzy1ZM+Y36KiQEIeXQ28Zd9ol1WakYjvBI3bfYKzgWMtek3kowTmFSYctg5V32mSodk43o
	W8YI+0Fmkpzgdcu2FKXcztL5a/dV7ajvlCOFVO9SeTogxLnrDnt+yAjxtfZz4jE/vw==
X-Received: by 2002:a05:6820:808:b0:71b:1653:93cf with SMTP id 006d021491bc7-71b394d5f46mr36730612eaf.51.1796227325452;
        Wed, 02 Dec 2026 08:02:05 -0800 (PST)
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com. [209.85.210.48])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86392f8d28dsm13691991a34.12.2026.12.02.08.02.05
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:02:05 -0800 (PST)
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862b3938d98so6405054a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:02:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGA0dVenkSb6dD3cpS74Qt7gyEmV/UZxJvPTqmFYt6tplubI1B4Qq1zRT/jE2bOx2cRMWh80jayQ1A2few=@vger.kernel.org
X-Received: by 2002:a05:6122:e44b:b0:5ec:b4ec:e93f with SMTP id
 71dfb90a1353d-5ee8aef5b41mr24770578e0c.10.1796227304479; Wed, 02 Dec 2026
 08:01:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:01:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVPU+TOA56+cnSH3SnDjPcdJVCuZocQgMAkh=jkMP2Kow@mail.gmail.com>
X-Gm-Features: Aa3M54o2C-bggEYBfVgdtsjvIwkPY4JRSDGdWrc3Ywo_oNp6j5ErHKhytgAs0y8
Message-ID: <CAMuHMdVPU+TOA56+cnSH3SnDjPcdJVCuZocQgMAkh=jkMP2Kow@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] soc: renesas: rz-sysc: Make power sequencer
 auxiliary device name SoC specific
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 9 Oct 2026 at 18:57, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The SYS driver currently creates the power sequencer auxiliary device with
> a hard-coded name, which prevents SoCs with different power sequencer
> configurations from selecting their own targets and consumer match
> callback.
>
> Make the auxiliary device name part of the SoC-specific initialization
> data and use it when creating the auxiliary device. Set the existing
> RZ/G3L configuration to "pwrseq-pwrrdy".
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
