Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276256;
	b=lQHWGu3NIbg0AXoCSs6cpyK8F6kgSd+FG6REiv5XMe/h01HRcxWQfK/zNc9Nw5ni366i
	 wyzd1/TJ24kNJq4K9Le52cWMzGTQoBuY44uJel/So5oXuNpvybPEHN6T6uaje/MhqePVW
	 NZzd7+c6z9YqCN7K2zEkmjHfIvQ9qgQ3B6x+KRl3Kg0w/LoYPF5wY9p6Xkz+x+9gKGx1l
	 M1cebh8/wYLwkbAsyhj1QwMbnCFbY7pr4LSCbLZyUDMaHXFaZzvX2ooiiYP79yq1KgdcK
	 +xjbX4eStdZyWRoerXOYumI8OeF6X+bz9/9nlqo4bl7gbNwOeJaBmEvVE1Vgjjsy1ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
	b=MfDfYneAWU4FPZnbD5ADHGTt24oPII8MIRo8ENBsTqOd53EbaKTf6Ji3R+2yr0pkblK/
	 AGAg3qDnq1yWZiYGNWTH6Yu+vDE68TH2qmiEmHrGKq+SVmabS7k/lkROG57GppfES77zD
	 E7HHYBxP9Y5ZdZM2sTX73m6P3aKOEskQVqsRYHSjZYhPwPUUMH+h0P9XW67gI3AIms4QS
	 4wA6Dx91Ah4nwbyCUzfWS0qucV0xPDlyfVV8JGQGoxgPkjj4ZyKvlqKGR13yyVFjEjvS8
	 XMn7o2dWgY73WcU7lCw7oabHeK+/7hpU31kj1x9dOBKouhmOMHBgl665zLdSlb9JVhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS1WUmnx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08D9606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS1WUmnx
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso2641590f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276254; cv=none;
        d=google.com; s=arc-20260327;
        b=Bkyp7se4gDqeUjiyfxftlx9iF6pZb3xvXTCcRKl9iqmhqvL8h+rY+gdv7gN9fQZvGM
         xG71A4dk2k9ru0pnlma5AEsFZZLgONXmwU097w4X3a2nQBilzX4hnEuHh5Ably2NLmmT
         v6WktQ4B3WZj3ipHUAkXevWuoeSxxDKt3pEPVky8pEENrvEHXX6+p7TeUo/pGzg4NRzi
         yOqdbE4JZjMR0UwV8biIDlipJfGhfXPGnSZfn+Q9GTzK/AMkWnskMplw7huaKNiOwHSw
         vMbQT+e1dLRTAMDAy5h9Yx9pRjIrl3bvsMcTxFuVSVzHl7ZUaIdbEZTPwIC72NJFevpV
         k57Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        fh=1KkpwLW726YzzMqC5LYu9k4V2NpSXS4A4lL5nizMcXw=;
        b=s7NLhUTrfFg6HwCUXVZ+kup1D7VCxBj8gODd2vFkbTME5cJe0wV0fkxARwYqyqBKzv
         Ghk9M5HkkLe1vDJ1F/eZIv31OJ7Ei+T1JM2OzJWjFWZKA4DfT/Yr15upDckzetN00/Et
         zXPR+ejJWAOtjEc9EYMF02dc/jZ80ZZ8ej4yNcixxZOgbs/msaOqXqeeYLMD+BJF3JRj
         s1kWMg0MWWBS8M9o7FoBLPxqDWCljPkmos7BOf+84JFykVcM3150UKVhOLW+kpesIFoQ
         uBgdUYY9IlcdAOg6v9yBicnRZj0Z93M6KL9qufTRH2EpVQJAqAznK/pDNEHH/8TQCbwt
         Ytmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276254; x=1797881054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=AS1WUmnx3mVdYuHlzW9Vz8u8r5kmGuq2DuaF5SAvtHc7fBr76TNKPTjsn3teDGB2o8
         nkSCoqn19l1NrY5mQCzGqSYLihffrRtEK9OhjXxZ5vNP/FMjHpR4K1KY85ZAXhRr82eo
         7HuGb8G/pVgTCX4sZtPRlQB1OUpWBrxlIQg0CiZd4ne9qa+nIb+1mUhxCgCG1r5Uz9wH
         UKUETdq8STdqFbSbzxwoQ3ZY3TmV1k500mL1HNSeJqW95VRA2SvPZCxup6gZdal9geog
         sgkABuEdn55sU58wsTpojNEg3m98wiq9AZd35IjZ2yFiqzc2kheNq8ZTaaPAmfum2opZ
         Kcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=iPWXGucqRTsBl4bhmWHrFGpw/grUUkgYsp0Wla/5pP5zLn+WDEzABtX3Jxg9Pbbl2E
         l4SP+SeZUFj4i0OPMru5ZrtCuTykACajakL3WPsiLw7lXNojRhe2qLDtbvRFjAthJl8m
         YBQz1TxeeqxMm7ucizo7t2ivCq/UWXmc9y31+2/IF5OGpdAcoqyKKIjRe7KCHHTIZy8V
         LkSbArGRvDLJx9pQf6pr6iVuwd0pmJF8X1YNp6PClTEpS/1DCbcHgfzNCCHPWfShBfaQ
         r1w5ZNgA8e932mhMTMEPoiU+BfVIdAWCBnkTw25EKJSYCuZqZilgerCcTwPjOSGHHei4
         DYiA==
X-Forwarded-Encrypted: i=1; AL+hErGczBgyWZKFoUFYmfpHy5TTCNBWESOdwieGcmaoa9x1ZvTdV86ThZOA0OtjBA/6IZek2ZwSk8Od4e0MEnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uERIPf59PInsMLeYsC0e0lC1rgwHJ9VREt+LXal39Qb1QEUhwPw
	3Wx3qw/kI+wgiuCRJRpUs9+PdSiu6+1c5WrFgJIuAO36DOKjDlLM8Z85xpnhwYS6LhFnrxPChHf
	DDe2QqL9fwrrKajsDnL0yCMOTTlFBG0k=
X-Gm-Gg: AZFdTZceGmp+dIBEZZERFO4zO6jDQs5oZgHJeSksweSj6DCWE604QODXjfEKT0sZ42I
	KJKtNpSCgFm1TVedCEqleJMkoWeVMs5wpSWgkKmFSgK5pvtClb3QAGw/L91ookp2EZAEbVAXzyd
	BLtmFWq+W60G0line02ZJXBHFS6zRp3sz0IGd9lEwP2MHSW0x9+ls7XK0ZHG97aSszzd/mR40t/
	jpDqgnbPj0qHxnSrkEsxBKmdQnkFs5Dlz5zdXHVnyeP8Nvk2hOUSEADsQa4yrnKHhtvZn+JRLJd
	FskvWXUeTHB0grMQvvtRU8QWs367rlqUoWDIhq5wkzbKhdZotPbL4e3g25+wGrdADHUpcgXkUMD
	IvlL9XOmp8yFoLpHInJdYClKxbsnxHoNJ8tf9MwEMhG5ZyLpUMwAfaimYCktnyFkZWhAr2+YYkk
	cZuwbwkg0tBzPOg20=
X-Received: by 2002:a05:6000:299c:20b0:4aa:f8a3:3cf6 with SMTP id
 ffacd0b85a97d-4e4e6010926mr10676377f8f.30.1797276253966; Mon, 14 Dec 2026
 11:24:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com> <179725897422.3136.14641696732595368036@kernel.org>
In-Reply-To: <179725897422.3136.14641696732595368036@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Tue, 15 Dec 2026 03:24:01 +0800
X-Gm-Features: Aa3M54pCBRuyRZZ0MNdV8lzUzNz82jN-YUH-EtatlXZzHbcS_lIHk2_lOaoJTIY
Message-ID: <CA+X8SdjBrYJECsOYyEyEu6xU09UYHyjNQTxjqbb=JCKZijxvKw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, edumazet@kernel.org, andrew+netdev@lunn.ch, 
	p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com, 
	kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org, 
	davem@davemloft.net, alexandre.torgue@foss.st.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	james.hilliard1@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi,

  Please do not apply this patch.

  Sashiko pointed out a problem on v1 that also applies to v2. When the
  system resume callback fails, the device is still treated as resumed,
  so the next tegra_mgbe_suspend() or tegra_mgbe_remove() disables the
  clocks again. Without this patch, the clock counts stay balanced on
  this path.

  Sorry for the noise.


  Best regards,
  Suyuan

<netdev-bot+sashiko@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8814=E6=97=
=A5=E5=91=A8=E4=B8=80 22:36=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch adds clk_bulk_disable_unprepare() to the
>   reset_control_deassert() failure path of tegra_mgbe_resume()=E2=80=A6
>
> --
>
> net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resum=
e
>
> This patch adds a clk_bulk_disable_unprepare() call to the error path in
> tegra_mgbe_resume() that runs when reset_control_deassert() fails. It
> follows the cleanup already done on the TX lane timeout and
> stmmac_resume() failure paths.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > index f786b6ce4480a..102faa960d0ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct d=
evice *dev)
> >               return err;
> >
> >       err =3D reset_control_deassert(mgbe->rst_mac);
> > -     if (err < 0)
> > +     if (err < 0) {
> > +             clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->c=
lks);
>
> [Severity: Medium]
> Can this cause the MGBE clocks to be disabled twice?
>
> If the resume callback fails, device_resume() in drivers/base/power/main.=
c
> has already cleared dev->power.is_suspended. It logs the error, and the
> device stays bound and is treated as resumed. Nothing in the driver
> records that the clocks are now off.
>
> On the next system suspend, tegra_mgbe_suspend() disables the clocks
> again without checking their state:
>
> tegra_mgbe_suspend() {
>         err =3D stmmac_suspend(dev);
>         if (err)
>                 return err;
>
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>         ...
> }
>
> tegra_mgbe_remove() does the same on unbind:
>
> tegra_mgbe_remove() {
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>
>         stmmac_pltfr_remove(pdev);
> }
>
> Before this patch, a failed deassert left the enable and prepare counts
> at 1. The next suspend or remove() brought them back to 0, so the counts
> stayed balanced.
>
> With this patch, the error path already drops the counts to 0. The later
> suspend or remove() would then hit these warnings in drivers/clk/clk.c
> for every entry in mgbe_clks:
>
> clk_core_disable():
>         if (WARN(core->enable_count =3D=3D 0, "%s already disabled\n", co=
re->name))
>                 return;
>
> clk_core_unprepare():
>         if (WARN(core->prepare_count =3D=3D 0, "%s already unprepared\n",=
 core->name))
>                 return;
>
> netif_running() is also still true at that point. So the next
> tegra_mgbe_suspend()->stmmac_suspend() would access MAC and DMA registers
> (stmmac_stop_all_dma(), stmmac_mac_set() or stmmac_pmt()) while the clock=
s
> are gated.
>
> The commit message says:
>
>     The later error paths in the same function (the TX lane timeout and a
>     failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
>     the clocks stay enabled only on this one path.
>
> Don't those two paths have the same problem with tegra_mgbe_suspend() and
> tegra_mgbe_remove()? If so, this patch copies that pattern and adds a
> third path into it.
>
> Would it make sense to track whether the clocks are enabled? Another
> option would be for suspend() and remove() to skip the disable after a
> failed resume.
>
> >               return err;
> > +     }
> >
> >       /* Enable common interrupt at wrapper level */
> >       writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210-dwmac-tegra-v1-1-59cafddab58b%40gmail.com
