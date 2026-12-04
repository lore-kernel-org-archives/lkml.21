Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373478;
	b=WJwUpabbdMPQxXj9hpBKvPE5jO7G2Nly64D2ttqjdLcO49kvxk4GiXQjgrIXesWG7nMv
	 HHHPMcB7p6/PO+iD74DWoaJUGWEBCynk3XD7s6szH+23r45YyZksig43dKYAxerx7REx/
	 hf+WXpC1U8AMPHpq+aNq0Ey0iB1BoTD9IfsYjOF6fZfEW+40rJMgYn2Uu2S2V8H5o9hG5
	 GjswKrUzsi1Y3qbcGRxi5CDZPuwvCWnHUCAcbPcgc6lHQpUp1h7+wz25BV42EhX2xqJfW
	 Jt8xQKiXeg+racSpbMl587Nnd6i3Pylwgd6in+cJypCv/JdNunJnTRKYbICyCL8RJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373478;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
	b=MuYPKk7ahaeFl0TlHX3t2SmQsCB6UIAJnrGZRPamVgIk5oKLr/RNZ0LyxsOpLvAkkW/F
	 2QUbiUV1CQExB28ee6B9yjzOtDl4+ioYzkHOc9BtU80zllJHQJBZsr01yWCeJDLotgndE
	 sx6dclU7cJC0SVCG0nVFpsz8k7ry8t0NSJ350K8MJoUprCeTiGzeNp99ThbQ/7ZrXDwnr
	 +lC6wSJTiWx7w5cx4gEK+LW4mIJoR620MooGs07oUZ6E42JABM3/JuwSXIg3bkvhJHvCH
	 HyoHzsLDQP0DJLlBRGtlpTncnL+jGjCQXgo0DulAyz5pTFQ/k7DkdVdvcZgyDEw0PHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC4A606A6A5
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC4A606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso5122605e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:37:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373476; x=1796978276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
        b=kqrscUop3/maO4aShVDn+9fXMFPdZ2PPSMmLy2D29P37/51H3jBkzKKkWlL72XkoDC
         MWcIBdpDC2C44XzUKf3dhXkCxKDq4WRwN0UXIXchPm/UQouLEF7Z0951gQmAUIOF6HoO
         cFvkQaXklm2JDgsnIo3jbAxpZKPcA0WVs3FlrdbQtcamg3h6ebTC/ATN2X8/jSd/ciJz
         A+v6dSRp4zo97RJZ0I08b2MBIgL9uzz52bRrfa2GImt0lNR7gYXpMDaHWN0Iw0mHTB5L
         +K+HtjwAmrN0MbADjBaUMNmHDYA/br2kE//mo/hgBYYeiTKeio9Ff6SneI5xpN67tqpj
         eagQ==
X-Forwarded-Encrypted: i=1; AL+hErHwuwNBUB+ySGe79IP6UXtUv/fdTaGNCCsn+xLFm4ZE4Fs+vLoi6PXjSDgsB9JIlWzxnevJRDwnWxxqR4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e0e6mjoXyzOCtgfb206rAIKLOuZLrK2wUZ9+XEFvwbae/TRcF
	WRhAwwfXPCL4REuXRHnWKhgDY5/TtXeBtQXcAQLSMfAEwzQnsz0r6J+i7iRLDhsmli4=
X-Gm-Gg: AZFdTZd0cseszb7dO8fYsecaZU/9TLZoHuWJjTShdR/8ghUsiJUWHIQ1X5FT/QvAffj
	0ZgDXYkkcyhzhPEtxADSzTHxyz6p6mjI6Q3ML7hLUlLa3Y/blvkKBR24MKP5uEFzpuoxx7VU3rn
	Ci64wsaec6HcpqGtW079zE05PB20FCeAyn7qnMiya6XAQbtTKQ3gO5dVCFBPhFG18tbKzYvDiEq
	WNby/sScH7ve+it12PXqOAgChG91W0N4WntdJIjNFeKhPFFFaIHj9Bv2CFK23Fc4ego2KtOxZTy
	j01vM3I9UhV3ALtfOt4ezFLA/voO+wX5TXUjXZRVvamREEmSAxNBxu8/uVRF7WwaJLuN1IFt+cz
	he+z/ePFLVP8CHdW5Na4vt6GdRek6VPRi/6Lx/RfLronURJJEZKr3xiBqsvGrCKUr3Nk4LIyqd2
	1/uIPOedd7FMZyfBvaZBlQmpUtuqehQ/6b7R+dPPOWUTzvCuAP2WfCpedzz2WqjCu3ADcOLHpGe
	gDh7eEYB4LhngbZLRdrSKGrGy5coDmoKdZhAXuarnjTHcoUmFdfDBRGXJxX8xegrpBHr46AhDiM
	p8ZUtH24CQW0SdyS5YCtFk4hzVeUPCBjXuHqfMgCRYFl/knDLa+9Gn/W1w6AIU5p/g==
X-Received: by 2002:a05:600c:3b8a:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bbeb8de4c3mr22429135e9.35.1796373475916;
        Fri, 04 Dec 2026 00:37:55 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm130335045e9.15.2026.12.04.00.37.54
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso797507a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:37:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/Ol87DXQumtmUA406o0pyW6Dq3dzcl9RtyLY49xjqp5n3mdAjKmYcTUIkY/gOFJAunJz7LViWu07VZ+c=@vger.kernel.org
X-Received: by 2002:a05:6402:5d0:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6bcc1141f15mr721560a12.37.1796373473756; Fri, 04 Dec 2026
 00:37:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Fri, 4 Dec 2026 09:37:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
X-Gm-Features: Aa3M54pMPzzqhLh_FSsEcRHh0M4NjR5zzN-GrgS7tapIVB9BDYwlR4AGFe88JJA
Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:06, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improve
> the situation by printing the name and the unit address for the supplier's
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

E.g. on Salvator-XS with R-Car H3 ES2.0:

-genpd_provider ca57-cpu0: sync_state() pending due to ee000000.usb
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee000000.usb
-genpd_provider ca57-cpu0: sync_state() pending due to fe000000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe000000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to ee800000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee800000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to fe860000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe860000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe870000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe870000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe880000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe880000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe890000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe890000.imr-lx4
+system-controller@e6180000: sync_state() pending due to ee000000.usb
+clock-controller@e6150000: sync_state() pending due to ee000000.usb
+system-controller@e6180000: sync_state() pending due to fe000000.pcie
+clock-controller@e6150000: sync_state() pending due to fe000000.pcie
+system-controller@e6180000: sync_state() pending due to ee800000.pcie
+clock-controller@e6150000: sync_state() pending due to ee800000.pcie
+system-controller@e6180000: sync_state() pending due to fe860000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe860000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe870000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe870000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe880000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe880000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe890000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe890000.imr-lx4

which looks much better, as the Cortex-A57 CPU nodes don't have anything
to do with this, thus confusing the user.

Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
