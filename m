Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617144;
	b=CJO7ACb7tG54FGSLi6tlpJ93uWL+TwXihvL6/WZOxTLQk0NIYj4rQiCK4AS50sMQiGM1
	 bqh/zxi+eyvb5pCgQDKNMhMJt3EOn8/YNvvy7faMQkz+4bTgsdnhwvkDVjBXIs6At3rXQ
	 TYCvC97lxKT6Bkt9dTrw99/cazP2koz/SqOQGoUUVxfby/S20IpjVyEKMB2EKS48f5xH3
	 ehY4drBJFFIcxcXf22bMAnXcJ2kaL78FBsJVJ4O4sw9S/hmsadU1/bFZKuGOeNMjOg5BU
	 6xdwAARxW8M7pYoe+0IiZ0mCYG1weFUuu1Kbo10wjuul9hjJi7O1UHKIOzv0IKrCQ7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
	b=LTH+opczuH2FErdfOh6gPQw51+KeQe8otSy1PAP6BrST1staBhGD/8nliEZPHfFJrqmQ
	 VxCWbFxfZlajkEbbrfAz6kfqtQJBT+nz4S/BO9ErwRWCAzkKFpEWNHKxQ+TXD6JCL5UF/
	 fcNexc8Zlwszi0Fxpc8L2/Cqn53H4b0eSCzj5nqSC83eyJbRhomPu271QwZ2xlU1R15pD
	 sLpPxpR7KUXXF/6+Q62N2hdwouYTABfAoB7+5HANhuMk+BgIP61FdyJZ5IEwCNF+r3wDS
	 MPUJnOtWSECltlccTdIz3AL7qZr8eWTNdiiKu2EvIyLZuBJHukdhhsuKMi0+hSsdrCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Etw5dkI5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AA4606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Etw5dkI5
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b502b9b702so26937727b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:19:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617143; cv=none;
        d=google.com; s=arc-20260327;
        b=DKyMsDQmW7WYuIwKK4L5qLnMTT1YwsDirG37CyYfzhRGXZWJOVkODv/WFnOg9irfTY
         oQ1ep0e9rl6k9PBibV5n4SQI1yviNyBq8kBgQCzOE3+WjdL9hR6/IJt/xS6MGnispJ2E
         +eL9pi282HVPDFU8nyYUFYK7Nk0Zrxd3eCahGn7grJWDop5Euzdqwc8bEhLNr+aTbOQV
         i8i6BGPBw+HNcD7guHsJaVHVRsZMMtZpjevuYnv3DRY9kav7ZQwG6tT+zqqTB6BMxfuu
         vP5oH9jmXPWm5V+F2cEAtMgbcqvZHGoCzMZ+T7GBBF+3gCdJMlU170CkX/Yq1OH4Alit
         9DvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
        fh=mxYC/vhuVpd2eOOCptcR1DZghwThBxYKZJy2qAN5R0I=;
        b=T52TONVNg74aN0nb96jF/P7wWLS4UwfIDvlYbH6VyvpdqPyzdC/J0L69GuHNCGcGlv
         nXVCTtt40H8q94ZZXNIuf1S87uhsKwx6llAt0ZVkimAwCoMc6OSj5uWRwLxmEHWdMMSz
         j0SE361MH6kLw4W5py4FfQ2Nqhh8ajYxQQTUO5t09GAPEgxxcMSxwW5pc68EUFkZJ6Wm
         wvWDx/EsQhbLhs4EiY7877qliMWkEAyRUFtmg04ClcgdylHc5rw82+dRVpI8S17mSf0Y
         +iUTDDo8gxokAHfNi5LSj/TTxmcOfX/6Sa2pjhGkfgxxEeHDV1QG5MI+/Tt5mSP5xUXc
         EcCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617143; x=1797221943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
        b=Etw5dkI576ctfDTn+C/9erTjxXmf5QXffmp2kKHlgRAewVCpm30bpZVrLXCzwQKIiI
         IUNw0ZyQek78ZQ7s87QXY7imnbXHvwbOhELjEj4m/CTQsYN9BzAFShax19320w7hYyxP
         QVEVnW65hqAJj+22ZvqeUV0Y04dR7gyKZWPr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617143; x=1797221943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
        b=TAn9KGT0ZdJJnT9B3cugYfepkp+karxv93bLIdMzjbgIpc91rft5k/5R2d7CpkAFim
         XphMDdmy3FhkaofI7kDl23iC1y9O0yZUavkW63AvIAhTHN5JvbzJXAQatB5lbPladV24
         3/y2tm+KMc+B1nk3SQ1kLiBtZlWFLIVjW0P3E/B2fZG9TH4B27h28NUOwp9CrFHSyDhi
         o/b87EDueT7aNxG+wgTZx4pd/xqarbygah9KlfTZpgp2lFmh8DUde0z+bC0xESZIy3hL
         2JBcx6lo6VBr+I/XvRzjTlcW3C2PdCkLv7CPlIx68qxk0II/K3k0GfX0nziSV021x14j
         m2JQ==
X-Forwarded-Encrypted: i=1; AL+hErGQb1UorvIqf6/wUstmP+18Mc5IBgA5rfzqT+IAI1LbTqR3EyuKXoPP34ksIjzfUqsdv7pYJ5QnFH1wttI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU2XdzQlKZbCWTI3l2bF2KBgk6B77t7REVFWcAuWlW/vF1vnwS
	oVNnbtSLNqOvzXWyCRfBy3AR+3JahgNLRl6AkzCtqcmfdiyfaUuoOygYJQ7S7mp8RfAbZ5RrBNA
	N3cCAQHGqYPo8yK8Df+mv8/Sa56lGSB5bDEa/WhY2
X-Gm-Gg: AZFdTZdPsaQLcFQsRSWgTyQYeSWr2OEC2gU9eKowmufTpYupiwBWJ+sm5X/VJJx0WfK
	h+VK1j/e+mYpPPTjR6UMKMDOG5+DQ/Tl9giD3028QKtfX78acrQi0DRWz136nA5GidSbzTDoMkF
	Xe9BroUED+XGvYqegWi7QOZQHdC2/fYioW0mPEroje6DHXNCxrM6Sm0nu2UQkAASsZqgmMJW59q
	RY0Xfoxrbbauc/gDanYBCCekCvNPF49KHVhcqtwoeJGv6ApIl7CQmWE9ZWFGy0NIuCxjAXDmD+m
	ca90udUwjDo4nhaYsjIc0HZMrffImgp1JkOYTgp3VK38MbAM4W3kDPYQH5SD6RD44z0qo7yFnHy
	Xy6J1hy1i3lYEpTxGteI3ZBnmGJzkh3+fXcgkkA==
X-Received: by 2002:a05:690e:807:20b0:67d:afae:b056 with SMTP id
 956f58d0204a3-67f72479943mr1895385d50.72.1796617142794; Sun, 06 Dec 2026
 20:19:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-1-404b8d26fdcc@chromium.org> <2627cb5a-a67f-4d85-8c7b-d8f8382ebda1@intel.com>
In-Reply-To: <2627cb5a-a67f-4d85-8c7b-d8f8382ebda1@intel.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:48:50 +0530
X-Gm-Features: Aa3M54p_k1RXfoV2BrhhSXpMWgcvKrtymFl6b23W2JNGUZMC3jzMBSQJMfEDL8w
Message-ID: <CAMdUbCOQvaVYSAGHgn6yraL-bWx-kPHxt8vjp5wzK_cYxjDt4Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] mmc: cqhci: Log error IRQ details and card R1 status
 on recovery
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Asutosh Das <quic_asutoshd@quicinc.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending in plain text for the mailing lists.)

Hi Adrian,

Thanks for the review!

On Fri, Dec 4, 2026 at 4:23 PM Adrian Hunter <adrian.hunter@intel.com> wrot=
e:
> On 01/12/2026 19:20, Athira Palliprath via B4 Relay wrote:
> > Currently cqhci_error_irq() only logs the error IRQ status, cmd_error,
> > data_error, and TERRI at pr_debug() level and never reads CQHCI_CRI or
> > CQHCI_CRA (the eMMC R1 card response status on Response Error Detected)=
.
> > As a result, production kernel logs on CQE-enabled devices only record
> > "running CQE recovery" without indicating whether recovery was triggere=
d
> > by an uncorrectable NAND ECC error (R1_CARD_ECC_FAILED), a bus CRC erro=
r
> > (-EILSEQ), or a host timeout (-ETIMEDOUT).
>
> What about making more use of mmc_debugfs_err_stats_inc() instead?

Two reasons debugfs err_stats isn't sufficient for our crash diagnostics:
1. When a rootfs eMMC error exhausts retries and triggers a panic (e.g.,
   dm-verity panic), only the kernel log (pstore/console-ramoops) survives;
   in-memory debugfs counters are lost across the reboot and debugfs is
   not collected or enabled on production builds.
2. cqhci_irq() already increments MMC_ERR_CMDQ_RED/GCE/ICCE, but aggregate
   counters don't capture the actual R1 status bits in CQHCI_CRA (e.g.,
   distinguishing R1_CARD_ECC_FAILED NAND wear from other RED causes) or
   the CRI/TERRI context correlated with the recovery event.

> > +     if (status & CQHCI_IS_RED) {
> > +             u32 cri =3D cqhci_readl(cq_host, CQHCI_CRI);
> > +             u32 cra =3D cqhci_readl(cq_host, CQHCI_CRA);
> > +
> > +             pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x c=
md error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
> > +                                mmc_hostname(mmc), status, cmd_error,
> > +                                data_error, terri, cri, cra);
>
> Might just as well put cqhci_readl(cq_host, CQHCI_CRI) and
> cqhci_readl(cq_host, CQHCI_CRA) into the arguments list.
>
> Also, we probably don't need to optimize the error path,
> so could have only this version of the print, and drop
> the 'if'
>
> And it feels a bit redundant to keep the pr_debug() as well.

Makes sense =E2=80=94 I will drop the redundant pr_debug() and the `if` bra=
nch,
and emit a single pr_err_ratelimited() with cqhci_readl(cq_host, CQHCI_CRI)
and cqhci_readl(cq_host, CQHCI_CRA) inline in the arguments list in v2.

Best regards,
Athira
