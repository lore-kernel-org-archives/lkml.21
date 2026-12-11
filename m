Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985202;
	b=nezS4SxIFPqNjcv8rWp3Vgu4MolmRouEm459LTHSvqTcQFLc4BRN1g4A/4bYkYW2gs3N
	 /0mavRguSngrqdh+bbXQLko6c8LoneOfrU2WJ1+QWdEYaxygtLBZEh4f2p1adNy6jyjCv
	 dKtziwsh4z/UcGTWmLCtK/se/H3W7LaGwi7rMAh8o8i8tfbdJLUNm7zbrzrQCWdU7Y2Qn
	 y/qLVptZWnJhD/HAVRgsLLrxFaqB94M+HHoF5x1kSu+qN/XvD13lMx83q9hzjRZ9hwxmA
	 aUkjl9ZMXAIwe3fHFZaoSFVsQqvVFRUiBiyR99gI8eKBeb2E0VT66Usy0KNEW5w/DUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
	b=rFDVG1xRngRQgvmtbe+dFy9G5btPFbFShV5BwfUnZua2W0itfBnOrWb44EDrR/4vkX4/
	 qID3L/IKRpnb7PuiyA6kLHYFn6Ev6N3m67bJvKhyWFmYB2IJLtoYOZxIMmpFxR3ygyqt0
	 2zmeW614Of+PS1kvFYcg2p823BgDW+uyuNwJ3QE9Dwqr3uOxYZJVYhjywlx0THTG0rjxe
	 BKW/UThbV7X2zkMMhZLpoIh+x7boq9al1ENOrVjFHAeBHXBWk7uF5cmSMBV/UNODwZVBI
	 Ni9XdopI1sv/i6zWrDklSMyfEwy1DkWAMHNmLLB13tEJDkBMn6ZCOXlfPr+Gh0mnULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUfxFBRm;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE89606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUfxFBRm
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so370688e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985200; x=1797590000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
        b=FUfxFBRmIZDNi7w0yO6BHk3yEKN3/7bVGP8cBoIOSFGEklY+3Yx2sAwMzzCjS3+j7U
         P56KV8LHVMX51POckKZT3Pglyd3dsul6MUXUUPSwxPbisEWU2+9pZ/QY7+6mqf+7moIC
         RwkPYx2DHahIPbHLcY0VX+aaNgje5HdNwkLi4u3TZ3j2foaEwBQ2+LdLSkKjo4u6tfGy
         9ZLGGfbGy0angYmAJtrYoThqPECbxYp1HXW0Rk09PaTywxA/CSozJW77O0Lqpu6WKngi
         tyoAJ2C6VjcWRyk4oHli/gMPutWvQRnNVecdXWoizC7fA/xHjYaYgTKFKDlp9ovDhW8j
         GL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985200; x=1797590000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
        b=BeUORI2iPigdnfeGGzpEoNzeHR2OY20Cn+rbv4GR8jLh8nSDjLRXKAUqmBPht4k8lV
         YyXR/pMlv9UxX2+Ru4n+2OvjMOwPrzncEhgqX6XC6PnntI8+P/FZV7u50w6sFc1XcdVK
         eqikNgGtNAdY3gV0NrrUeqg6jnZY7mTj3KkPoWcnuY4bSk7WmUoG3nT/AKKOrupakNMt
         isDHmvZJk/H3fdaRlJjGwkNT6LRTmrChDp08FeFhV9OoqY5za+MfyDR89VxZB9DsN/RB
         RGvP4wEFkkh9CjklM6YtQlLiICg9ZmA5rTh18/pC7NX2PSubBMfUB7yRKtI5vQnsd5up
         +lBA==
X-Forwarded-Encrypted: i=1; AL+hErGyqqEATgcExbpJ5xyTCaGcyjMK+wzv8fH4eLAxHUHKsrsgBW+pTOCrYV0nNdJrE6uRU5CLACK5PGrt234=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8YS8Gs57S81ZEz22bUmLAvDBoGq73CkKnfiYmcRFoL8zdDqUj
	TUA5NY8lWhbQIICwxYJa+OZ32mOq0cQPEHTUMXQqsPetWpzLyWCPEX8j
X-Gm-Gg: AZFdTZd/TkBcw7rJxQFKUBBm+OJMA4ZhdKDtmm6PGfk2auWMxaCqPXdnmtHQaEf2aWa
	8fGL+5kd24jwR5miNtYjUVXhVK5tKCxNFedAZ2r+V/+CC2UPFl+mFWoeM2Twg17B5Ev8NHpNlzk
	qPLCMVdAegtqZYSwEnFJoUbZ8eBI01TUndHj7i0iRJe0n1f0PQ5J/jWI3Su8QgNvSmlpmIAHstz
	7G+/FkCwpotOX7cxjXqHOa1D2QcYebQgLqsEUCKGVrbveJRqTSiuT84LZr5QT+YKNX+3kV9fcdC
	BpsZpOZka+L3bdd+sN7xCC1COnfJ/z4cpaiik52j+Gmmt7ryO3icQ5E1WYtkOjoxVrZgvAJAD1k
	KMsYXWHpTbVY4BnY9kVXh8of1TurOnTC/c9VX2vXiXO263Mc4GkPtHKbw53SxO987F3jF8hrfSP
	Ws+/4R/sSHNSDpqbpNfoPDthM3V1+chHGCF9HzeBJegg4+Il0hFBXTwHU5q2Gn76G/EB9j4/4p8
	0sBYIV2vpZqzByODR3D8u+pLZ5V4hYh0CjIppE9PBl3tIRkEsxMB/45jsL2eLKf46wmBXE7xZjK
	V8/RP6Q0QBH9cJJ/NYMqt+88GVA=
X-Received: by 2002:ac2:5685:0:b0:5c3:9bc4:366f with SMTP id 2adb3069b0e04-5c5055c7393mr579540e87.57.1796985200297;
        Fri, 11 Dec 2026 02:33:20 -0800 (PST)
Received: from fedora ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754b3csm465566e87.10.2026.12.11.02.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:33:19 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Al Cooper <alcooperx@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: sdhci-brcmstb: wait for forced card detect before power-on on BCM2712
Date: Fri, 11 Dec 2026 12:33:16 +0200
Message-ID: <20261211103317.215117-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
References: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Stefan,

thanks for the review.

On 08.12.26 20:02, Stefan Wahren wrote:
> Try to make it easier to read for reviewers by dropping unnecessary
> informations (e.g. timings, magic hex values, downstream stuff, AI note).

Will do in v2: the commit message keeps only the mechanism and the fix,
and the test results move below the --- line. I'd like to keep one
sentence about the AI assistance, though, because
Documentation/process/generated-content.rst asks for a tool that helped
find the problem to be noted in the changelog. If Ulf prefers it below
the --- line, I'll move it.

>> +		dev_warn(mmc_dev(host->mmc),
> Is this safe against a possible log flood?

No. It needs card detect to stay unsettled for 50 ms although presence
is forced, which never happened in 100 test boots, but on a polled slot
the core retries the power-up on every poll, so it could repeat. v2
uses dev_warn_once().

> This approach looks similar to SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE.
> Should we move the SDIO_CFG_CTRL_SDCD_N_TEST_LEV handling into a reset
> callback like sdhci_arasan_reset() ?

The wait is the same idea as that quirk; v2 mentions it in the commit
message.

For the override itself, I don't think moving it would fix this bug. On
Arasan the CDTEST bits are in the standard SDHCI_HOST_CONTROL register,
and sdhci_arasan_reset() sets them again after every reset. On BCM2712
the override is in the SDIO_CFG block, and a reset-all leaves it alone:
on the CM5, SDIO_CFG_CTRL reads the same value before and after both
reset-alls during probe. Card detect starts debouncing when cfginit
first enables the override, and the first power-on follows within a
millisecond or two, so the wait would still be needed if the override
were written from .reset. Because the wait sits in .set_power, it also
covers a reset that restarts debouncing, as the Arasan commit describes
for its controller.

Where a .reset hook would help is resume. On 2712, mainline's
sdhci_brcmstb_resume() neither runs cfginit again nor restores the
SDIO_CFG registers, so if they lose their state in suspend, the
override is gone; the Raspberry Pi kernel calls cfginit again on
resume. I'd rather handle that in a separate patch, with a .reset hook
or by calling cfginit from resume. Would that work for you?

I tried resume on the CM5 with the Raspberry Pi kernel. It offers no
sleep states unless the bootloader advertises suspend-to-RAM, which the
bootloader on my CM5 doesn't, so I removed that check locally. In ten
pm_test=devices cycles each with and without this patch, card detect
was already stable when the eMMC was powered up again, and with the
patch the wait returned at once. pm_test does not power the SoC down,
though, so this doesn't show whether SDIO_CFG keeps its state over a
real suspend, and without a mainline device tree for the CM5 I can't
test mainline.

Best regards,
Artem
