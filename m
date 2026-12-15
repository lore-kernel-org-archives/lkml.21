Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341593;
	b=SU6aFNrCPtV8NWlTbYVqfE6YXvSlHhrKP7bbiS0gvbsVoh0FWCbItkVeLDZTY5RI82BY
	 VARyStsAaXbvNs699QICIVs8/LRNkZoIoy+ZlKColKaWal24fRTVpENU1s17IOYf1NmFe
	 E4DthLxUDeQeD6H26NdTYO0n5UQzGrCD2L3OuwJPT3jR6SOXR24MtSSGbT25uh1QYoX95
	 ELNhxjne/SbLBoFlJfJLwv7rH0UI39/5Ufot/6+tl6TO1FklqiTZ+ah5KVdnPeGhqvojg
	 DCHvqW4KJSpEF+1cntrKrxJYULJSWVimnpKZZBvdTiHU5GPdAElxXLAR/Iau+3RsioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341593;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=67ffmkad0KaJQQuUMR1TXz1WYtZ8lj3Qg3hY0SI9zGA=;
	b=3ifGIIBpJSDZ3BrITbpyNeYrQHYzJWo41yPrQW0Bavx8fMAMBEQXHcvmRDaWAsbSJIfx
	 2zRdAFZ99SWPX47yJ+ckJQUKoB1s6HYdl2hWnrcdLUhw/Rg/abCIg1LkUKxYeGISi939Q
	 5B/5E7QAL/0IOz/eFwvMMzAtG6WDxs4NLR7LkOTgoQetDgYx3uWqwPAxdDUt3LI2Bq3hC
	 gLOArw53Nt2twVIdSYiTsW/rnldaWR3iBv7sqPFshzV5Zbl22qY6MRd0O67w2OOmmZV25
	 XAAQCPMKuWb2oz3Uqj7izrjtCUlYh0ioHKMFQJZK51xaGSW8reDn3Gq+MGzSHJ3rfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9319A606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9319A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99e0082c434so134403241.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341591; x=1797946391;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=67ffmkad0KaJQQuUMR1TXz1WYtZ8lj3Qg3hY0SI9zGA=;
        b=H3s1CnPoubSN4Ubctv1x/EWOmdjx9DJcKblAZj7XEqiCbsDGQk0TGkOmJgR/18dFW1
         a33NwGXEw04uO2oSpw5A4UrWKksAnTnP1WC6co+PMZhOH6KJ8RfTJQpiFxx8PodVTVqH
         mCroYxkpmFFvTRg0FMz7zNPUuNDU1DHPepesfLuiG1+c+Ye3kVw0cBfext5ceFwffFNt
         e/78fCc6o99/gdUUihsZtxpXCRCp/dgKS4kj0e5pcAwfFev4qroOO+OAjuzmDSFjJtRH
         eelavVaUc8YqeSqqVtl8dSQarr1Req6ovPKXm5CJ9uti0fkN+2dnlYAVMtqNCG8MYAqa
         9+pg==
X-Gm-Message-State: AB4q+uEnyyLgaADub53bm4SWB52FsRc7QWJfB2iTSEudGHb9Q4L9Kw+t
	CTm4x3VKjHYK54kNgbvo7hyWi75vhTQH/ReofkBo3f341TfS8KgIZuYBQKYdc15K
X-Gm-Gg: AZFdTZeX4no0uhjPAyvd9wWDInNJjJuw9RcugXYq5c6ep0kmW0Tt1XcHRSj9Gmsh8PR
	FyGKoxpM7xcB8MY8FSUVMdASOkeEX8Bkccak6LeDamQmiurgGAZnbCcCRUvotHG0jvnhgyDmBbE
	Q2WMncFGp1J21v6Ih4sAPx0oYf3A0Nn/PVDTyI1592unfIns+ynerkSzKJR1zNfgSKMfEwgyM8s
	bhxGspZGGPAvNSpCJTNfKpDQhnl6DpRKeGHta3TBAZ1PfIA4b0vBDYcP9VMDxBSiEEt9IPD5XsY
	yDYdrGn85NUfD/ExojGLpMThAF5FUtPcZFub/GH5/VdgW6O8gnBZW8nxCT0LGGhYOc8GUO7xxCJ
	gz3icLz6TXQDzbKI2c7hC69BUau6p1eKsq+i2aJxyJKWtsBOSkBEFNDt2r17Zi7mdT40Sim5/bx
	AH1CxezbFKJNSu6jJZ4uduMKgYjGZor4h33zuzHvWc6T+eS0kZtB71YY9vXnyEliwkS6d/G73TI
	lGroBf/tjxokxiFCGYHpzGmo3IVLHyrY5Nk5OZZ6ukyZjzK6n/Hfvi6yN5O/jBe5tY9PRBaezOy
	ED8TocEg7Oce31vj26cta+zysJeCn920qHqTvPhNmqniH/JXgTcoXkpbRz7uY4XfS3yT7jXvBT9
	0l/DqYigVHLTOQTGhC2nlpJSJVzu5CNYnmg==
X-Received: by 2002:a05:6122:20a6:b0:5f0:4b0b:d822 with SMTP id 71dfb90a1353d-5f180213bfamr4244836e0c.4.1797341591325;
        Tue, 15 Dec 2026 05:33:11 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm526563e0c.0.2026.12.15.05.33.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:33:11 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso150112137.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:10 -0800 (PST)
X-Received: by 2002:a05:6102:3746:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7db8e1c3c59mr3883705137.23.1797341590687; Tue, 15 Dec 2026
 05:33:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 14:32:59 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
X-Gm-Features: Aa3M54pAjlbmXppDry-2_SKWfMHg48czYlQUjlGFxsywedBPinR-NcD4VQyF-C0
Message-ID: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES
 with missing latency
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	arm-scmi@vger.kernel.org, sudeep.holla@kernel.org, philip.radford@arm.com, 
	tanure@linux.com
Content-Type: text/plain; charset="UTF-8"

Hi Cristian,

On Sun, 29 Nov 2026 at 20:38, Cristian Marussi <cristian.marussi@arm.com> wrote:
> Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.
>
> Reported-by: Lucas Tanure <tanure@linux.com>
> Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks for your patch, which is now commit 37032253839ac81f ("firmware:
arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency")
in scmi/for-linux-next.

> --- a/drivers/firmware/arm/scmi/quirks.c
> +++ b/drivers/firmware/arm/scmi/quirks.c
> @@ -172,6 +172,7 @@ struct scmi_quirk {
>  /* Global Quirks Definitions */
>  DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
>  DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> +DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
>
>  /*
>   * Quirks Pointers Array
> @@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
>  static struct scmi_quirk *scmi_quirks_table[] = {
>         __DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
>         __DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
> +       __DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
>         NULL
>  };
>
> diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
> index d8ba60b95652..11b57ffb2d4d 100644
> --- a/drivers/firmware/arm/scmi/quirks.h
> +++ b/drivers/firmware/arm/scmi/quirks.h
> @@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
>  /* Quirk delarations */
>  DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
>  DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
> +DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
>
>  #endif /* _SCMI_QUIRKS_H */

Is there any sorting policy w.r.t. adding new entries?
E.g. imposing alphabetical sort order can avoid the typical conflicts
arising from always appending at the end.

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
