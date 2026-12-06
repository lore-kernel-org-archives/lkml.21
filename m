Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582470;
	b=BdXQSK81pT3DZ34lYmtPsM03btlgcM71nBBDm3MLIrOJFuInRavme5NSCJFAdcNl36d9
	 I6kTUYA5F0cm/Fy0LX/J3vVP+RTUAP2/7SteuK4pQG0e4z/WfPJurYd7v34nJbNvQPtkT
	 zveiccSKWkoJdVVxq/hLDdMfyqAKMp1aJueiySFMDqiw0VErGKPq/zolQynSpnowmNulN
	 gycoP0bnUpeBJfKVnR0nBCt/RjUJNWZ86LKFGN4ea4CEeNB8by+PxgiBc5AAlP16UehEB
	 /wjFEr8eOmeGO46Ror7iZLLC4yGfp8g0nJ2238JC1oPWuVdF+RQKFtu///054GixSVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582470;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kpu3WKyNI6X7R//BZIv3zQUBT5OWdqSmfG/cSGB22hw=;
	b=4RaYRJmHs3ZyVZO24X5ag3a8puHLxJ6LBDLjIKnzruw9P6NAkhzHqVrtgdFA/B+vnv+C
	 HIDPaOjGZrL+rJRLgEc6Xp7IHP6wUfJBIO1p4kall7SYSoFUGBPvTkVqiUgjjh4EcJw7B
	 KLLJ5N8mH49dhlluB9SuCfhvS7zEbxQQ1r48gOX9trGWkZBjPk4b40nsyLbJ4IqQV3yQo
	 F2O3P2Y1hyVnvEaGdY1Wmi8bpqzZq/bmnkMd/W8xlNvvzxXE9YzfS84CqNos3gm2eunQg
	 herJMrbDn08PH5pXH8wkCGgF/7lQYenf3lg+J3eqmfsOgMchE90q5IYJMl4APjGRs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1AB606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1AB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5eaabf28c06so1845676e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:41:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582469; x=1797187269;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kpu3WKyNI6X7R//BZIv3zQUBT5OWdqSmfG/cSGB22hw=;
        b=nImXuvUsmrkLd6Q0aFr0caT5FzcSfgA9pbenOOUWxdA10BB8BhksFUee1vkb2hKP4e
         I0TMiaRDF7qf1BjPYVhPYEY3ci4+0dIuHK4os25C7sz41TOt3YiLd/w8URAvnnzpWqhz
         6oDcsuwO+2GDLlDI8prE0S15xwHd0w8+xxCBSi1bGE36s1M+PezUN4SSzNbhZ4QO+7o5
         T+gMn7Jc4MEggUky9G//Ot1nyupHHx3wCUD/q23ncFm66tJh92rbzsRi/V426lUzQwPo
         z9/t5Bg9Wg3+ev25f+09aOOO6XMSCToCsk778S7+p3mFxP2uovGF8ed0ZniDtDF5lXOi
         ltSw==
X-Forwarded-Encrypted: i=1; AL+hErHynSlEMlhu0K6m0EI2sufR3lVW1J4j7TM4OPs3bO+kuykZ/nNxQwwIJODlNFurjg4e/MEs9R2yE2hniUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVLu9GeRWKoUcZ1/95fjQJqR47/sxTBqjuI/ZZXHQec2WZV3yM
	k0hrwmi3E+8FvpDFbEC7z1H57jJeRff2oKuvToL4yTAUTGQ2ctFP2OapRYzwuWLK
X-Gm-Gg: AZFdTZclA6JrUowN4rgQO3ZRqRCjACkLNkZg8iNaPfa6GCjl8t1SACjZWGnEvM/PrJk
	iSfH0wPZ4jJD+2dT2ZoGnlOvCUc98540OQTOwyaRxIMtSYcq0wlkYh69eAIBI4UTUt2We6vWlGy
	ZMDQSUwiK4Ny0+hCfv00TMuPcstgcSpBQIj+wQFUbepxlztbmxIlNqqgv+oTdBr497j1PzlXVkQ
	Z3OTDKqLcVicm5eYGcgq5LA6EMCH7xCIobTXZfQKg61iIOQUdzFnjzJUmLwq88wrmErOme0A34w
	+HlLcucx2E6V3VBmHK1iyhwqW/biKBjIA4nJhrx+qWSP4mEI7Vyo38Dwc6+9WG1F0PGOZSGQFtr
	FtJ5WeaAHhXDrp2yv7KVassWf049CCZ1ZhqqaMvLLHGSBaOXhjwi9Wr403xAFEkxx8qYvoLIeKH
	X7fWqnLG2iV9dCogvOacqHEhCuwJT8xd/nr9pnGCujzNWQIx2dPADzUrMSVxieN8g10BDEM5Yss
	A3d2LVWVzyGglFsSQCWzmBNn/20c/6oWAbxBfUpoVUvd0RDn1vfXaNz6SN5DRzP1vzWsxAGu+lE
	xQcTK1BiT/ejMo5BJgEvFU6JUagIXG7WC0I5a7pqPQiwl3tiekLfmNFVCFEGPpzoOQ==
X-Received: by 2002:a05:6122:469a:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5f01caf78a1mr8233739e0c.0.1796582469240;
        Sun, 06 Dec 2026 10:41:09 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm1349735e0c.16.2026.12.06.10.41.09
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:41:09 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-990703f817fso1419163241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:41:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzouh8ZwSmAKWX7McVSY5eJ2Z2TN3TRXd8w5OJlrrDNKLBYTooZiXeek1wMlNUZGcvpBOlCTDq6inkuvo=@vger.kernel.org
X-Received: by 2002:a05:6102:4408:b0:7cc:2712:caf2 with SMTP id
 ada2fe7eead31-7daec7ed319mr7127107137.23.1796582468773; Sun, 06 Dec 2026
 10:41:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-fix_deadcode_elimination_for_tt_ram-v1-1-a6aa8e7cb90c@gmx.net>
In-Reply-To: <20261113-fix_deadcode_elimination_for_tt_ram-v1-1-a6aa8e7cb90c@gmx.net>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 19:40:56 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUhme0o7TAGxuyWq7=vQozAUNEsKP5gex0bJp5TtskZww@mail.gmail.com>
X-Gm-Features: Aa3M54qFdrPV6ei_nnfOp8e8vtJHhNWvvX6kTSRpvOdGhE_eqespSzLIfC7jtP0
Message-ID: <CAMuHMdUhme0o7TAGxuyWq7=vQozAUNEsKP5gex0bJp5TtskZww@mail.gmail.com>
Subject: Re: [PATCH] m68k: Preserve fixups during dead code elimination
To: czietz@gmx.net
Cc: Sam Creasey <sammy@sammy.net>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 14 Nov 2026 at 10:16, Christian Zietz via B4 Relay
<devnull+czietz.gmx.net@kernel.org> wrote:
> From: Christian Zietz <czietz@gmx.net>
>
> A kernel built with CONFIG_LD_DEAD_CODE_DATA_ELIMINATION=y panics when
> loaded into TT-RAM (starting at address 0x01000000) on Atari. This is
> due to the .m68k_fixup section being removed by the linker's dead code
> elimination. Thus, the kernel is not fixed up for the TT-RAM address.
>
> KEEP() ensures the fixups are always kept in the kernel binary.
>
> Tested on an Atari TT and under Hatari emulation.
>
> Fixes: 4fbdd56edf1f ("m68k: Enable dead code elimination")
> Signed-off-by: Christian Zietz <czietz@gmx.net>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
