Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723847;
	b=Z5w7jrQwv7tb6chvBgz/XSYqpyljz21J/HTLY8EIoxpI4dvAu6yUC/xr+8Z281D1dRes
	 OAJ082Zzxncf/UCPOVSnX4j8HJV8VcCY6DEAw+CgYW2ds8w0OXaXlYCqxcIJU7fQMPVEV
	 3QASyMuyItc1R0BtQnvzFz1F2VSM1cTZpHXkuMCDERgHfEOKbkwii38I6zwo6l9J0ycwW
	 pnoA0LfEPkVfQFQwvTkmb5PPoKWNIkbHEusgoEaSXAKYOog0fPC38UMa79HeBf7wB/Dj8
	 CRe26qjnwCFG4xuEJccOgMnvLxyNjGieIeT9c63YKcY8b0KXE2+gi8iAB1qfDyfNYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723847;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tHSjbtj1WeUZpJ8zDhmoIm29NlmUB3LntixX5f1OllU=;
	b=mrVqXT1CaSF2OtqlQ9JM1rebznXv8Zk1nf66B4vAHNhWz1wIiSTFQg/YWjHGLoQFU3xK
	 wQku85h9YohVLwbEtEk8tdBBeYefHph/vcfYgpODgFBFpKNFoNgUkoKximgeAgZfDxQ2m
	 Qf2xRmfdzty8rMXwxCW/a0mSnnKs6fJAjG+nWzzFn0VPGER+bN7MXt+k8/gvXArN3/H5P
	 Yt0+v38bSGsqqyzJhIVVNl2+73ORcs5T1x5a4nyOh8skTo5v/Df3Hr1bqxEZRVbi3JzeM
	 qfpusjyPlvoZmeqlOiKwJetrw+vHVRSTKpINlGz3sBf6j14urcew780/rnNPnr2tupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13C0606A685
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13C0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2b25786d9so2249214137.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:57:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723846; x=1797328646;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tHSjbtj1WeUZpJ8zDhmoIm29NlmUB3LntixX5f1OllU=;
        b=Xe0/jKe+tYmKpmrlUZSUgIibBvcuuuJLH3F+Cj5DVtzZam6G+WfJKWDb5AUDnhY+Yg
         kLpBw9DwEAV+AVFDdaT65ODxb9OjB0uI6IvLkLp+5O1cfKVvH/Wm6Qshx5RFs25GmWdR
         XI6raAXh0VebpDIEsglmAPcm1jujx34Hh7Pokehtxbb9fkuKOZ/SvrXzrnKx2T3RzqKA
         4m5fK8kKToCowu7dRSLxZcbF3A7ZtmhlA2m1tuca/2OW7H8PSmmXeuw3l4BNzt3r4Z1E
         WFdggUvRfsJNEX3TzGaeCEugqVqXjKaquC++bCOWj4GqYqA/24Nb8qjd76LyIMEMWhNt
         cn8g==
X-Forwarded-Encrypted: i=1; AL+hErG4mjHQ2GH7hO+1Nu10F2lr8Vpa8/Vgsd4QGRPX/3z9x0DN+/6xVJr9mhDKmv91Ago4F4bz9pluU2h8q0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uERPXMQ143x3SaFMioRAehgJ0AV3FwIAxGuAGqVVu67X9tSMkIW
	Ss5HZ++sdU33by0AoyvE++jy8Ersz1poB+qg7xtBTQ79ekTBeVm2z9f13MULivyE
X-Gm-Gg: AZFdTZdtlxlhs3RS9rTZ2R8t+McJG1PyH8Ymix3CVszmaL5Sp4t5b7rl442tEzX4QSc
	tLjlQeSQiMrmUXvE5ny4abbyWw6qusggl26pJnXgn0FHN34Nx3FsGCaxhV/mBcIF63fA/WBIOLr
	8YeICQovohJ8S5XFoccKycuZ9Z0owTkFgYMwMpWWhpz7Ojutt+zExMbSimay66WrZPITyzSuT36
	hfzq/EJi17sdplanaQXXnJHe+CRDzu4mgnrvCWz9PIG8eL1O/G7b3oh1fVVYFAz1mmG8ndmgJgI
	ZTYzOPDxe42rnnrNR7HZEdVHGRI/uzPry08g7eSR8hJzuA0X/zppqvZX7dbU8SK0JpdAepUUgI+
	IR9m2Cxvc1EbmzAT3mfkCkkirxDHC0sXBZAPUsVl+cjHCnVy+MyidJ5ZM35iN8+5xi/4nHT3xjS
	gJnP2cy2zZUHRy11fBfKy5X9CfFI5i/9ipN7DNomvS/wF87UuO/CEpvMa4TZwkmykSc92/btCwk
	LVG+qnZjOmDZYnxP9P+Orl5085IY2P9sHTwBvpFlHz6Kom31vdIgkGbFUWTU0BQaoL5L5vNcQJV
	28vebmQnFpoCcy2C8xsXCpsdZYL0nIhr5AnzdO5DOh1ZZ5KZYwJSlLHmYoGdQeOa15CiPg==
X-Received: by 2002:a05:6102:3ec7:b0:7db:299c:3a61 with SMTP id ada2fe7eead31-7db299c3e2emr3672736137.32.1796723845708;
        Tue, 08 Dec 2026 01:57:25 -0800 (PST)
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com. [209.85.221.176])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db0eacd19esm3894576137.5.2026.12.08.01.57.25
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:57:25 -0800 (PST)
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f04c29b1aaso173165e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:57:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFk38FRsqsUyvWv/aHowtY4c0qYJqJDzu5xa3LAzLQ+ru3uAcrZpjrBeH+HMr+cHtJGNYTI3zvjggdeYw=@vger.kernel.org
X-Received: by 2002:a05:6122:1d4f:b0:5ec:4653:2431 with SMTP id
 71dfb90a1353d-5f01d0dcc72mr12915086e0c.15.1796723845271; Tue, 08 Dec 2026
 01:57:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203094248.DcCJc6HG-lkp@intel.com>
In-Reply-To: <20261203094248.DcCJc6HG-lkp@intel.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 8 Dec 2026 10:57:14 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
X-Gm-Features: Aa3M54rxSNxFWHie2ullaON0bKrsQSffD2M0cav6m4cqTDF8I50b6w2WmEnaEe0
Message-ID: <CAMuHMdVKPxRiNJLDj31wUxDTgsTRxkXwp0nsB+cagpQ+S6G_YA@mail.gmail.com>
Subject: Re: sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer
 entry defined twice
To: kernel test robot <lkp@intel.com>
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Takashi Iwai <tiwai@suse.de>, Chris Li <sparse@chrisli.org>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

CC sparse

On Thu, 3 Dec 2026 at 09:47, kernel test robot <lkp@intel.com> wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> commit: 191a27faf53edf9e9101901e402bfee49c44073c ASoC: cs35l56: Create debugfs files for factory calibration
> date:   1 year, 1 month ago
> config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/config)
> compiler: m68k-linux-gcc (GCC) 10.5.0
> sparse: v0.6.5-rc1-94-g0d159c10
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/reproduce)
>
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 191a27faf53e ("ASoC: cs35l56: Create debugfs files for factory calibration")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261203094248.DcCJc6HG-lkp@intel.com/
>
> sparse warnings: (new ones prefixed by >>)
> >> sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer entry defined twice
>    sound/soc/codecs/cs35l56.c:1021:10: sparse:   also defined here
>
> vim +1018 sound/soc/codecs/cs35l56.c
>
>   1013
>   1014  static const struct cs35l56_cal_debugfs_fops cs35l56_cal_debugfs_fops = {
>   1015          .calibrate = {
>   1016                  .write = cs35l56_debugfs_calibrate_write,
>   1017          },
> > 1018          .cal_temperature = {
>   1019                  .write = cs35l56_debugfs_cal_temperature_write,
>   1020          },
>   1021          .cal_data = {
>   1022                  .read = cs35l56_debugfs_cal_data_read,
>   1023                  .write = cs35l56_debugfs_cal_data_write,
>   1024          },
>   1025  };
>   1026

Recently I've seen several report of this kind. All of them look bogus
to me.

I tried to reproduce this one, but couldn't.
My sparse is v0.6.5-rc1 (Ubuntu 24.04LTS), while the reproducer script
says v0.6.5-rc1-94-g0d159c10.

Is this a sparse bug? Something else?
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
