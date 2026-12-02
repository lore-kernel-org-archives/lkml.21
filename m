Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211166;
	b=M92Pro/TPpwoq4ngxkB6yed8x/KSQLFM3KjcJ5wYIvRTvJotfnqXNim2xBiPZveJq9P4
	 8SrULf6tMkP6CUrVeK+H/99K9CmiwFpQawKDFEQEz6Q9Rx4HhIhaskPnQCmpHAx+jU26e
	 P6BMJkk3+zOVV9GFAEpQU1JDNmSvZoy8JjW+DlV+I5YRbpik67FptUV8xV9fQylXfok9U
	 jMjuzK9fzjK+xtlTLFU65ljPGOan/2pXxbpG3uBrinBgkZM5obAkJdtLqE+qXn9ECFYyQ
	 U36hw+iQXDp1v3nMzdET5PelWmt38ZdjyFxuEKDolORTDxaHpsyOw7pWQbPdg/iGl9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
	b=xBYEHA9Q8eG9Pgx2f+18jvRGoXoqyHUEiz5OH1J9tSPAf0obfi1TkB1XR3G0GwMDzHU+
	 pN/WCMErDkT9+urGkd7itcuFQS6gP4QFb9A+tb2JyxpwCwyNIb/RgcEvbiaQ8cFFwXubv
	 yWnHI4kBvBWFa1IJD7Burnfv8TSmtKpmJbOO0JDLuL8Rju9JNWDOUeVZVqzcsQsYt2jnI
	 vfRSY7ib5SbKBKMxttktWw+UCY4G5OlTIw/vUq1avvKMLifyn315qCqor0MZIXgokvi/T
	 GrXqpRJoPDA/IvTOBTx7WwYiXzmGwfgnQf10QE+u4F5y9jhbnqYyIX7t7bKnRucePfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xiSmSXFr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55ECE606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55ECE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xiSmSXFr
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so8301183a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:32:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211165; cv=none;
        d=google.com; s=arc-20260327;
        b=lmGL0sx5aaX+ECpZGw26xEikeBiRha6v9FQlwLrqk+8d24NGFcBK3Em64PGo31tGin
         Vw+z4OJ0G3NQPQDV8sUOBgRiSbUYPKvj5uK71syPyW/zxWM2Qdvz09ebeNlUbUp8nwsS
         YCrJkYCPaT2hFgFVtYmR1sfnL1ed2yDgCTVNHw+YznBUc2jHO7Csibmvk/NfyErLr82m
         NVC9KzAGo7Tm/j55aQLiNyTi08OQg91TXqSaugec3+CflQPFLcVEv5vEvCllxVYYQ8bW
         aKa7aANQFavf5DucA0V8qtJgbgAvYiD+H/xdtWl+TIOuZAKGzlRFKgIetz5YPmvN9OjZ
         a5SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        fh=NzaDqTv6HnwwcsTiB7oi8POVuYy65hknp1wnQd9l1fg=;
        b=PrBlfyGCIT7vn203vGMtN3kKBEOPYwbxR0BY8KvJvnvdm1Dz1u0EVDK75ddv96QuJ3
         V6bWkrYnqIY+SyAT1ddHlFNXzsprv7Nht6Lbb2JbDF99FNdO5/z8gIWAVKDvf/9892+n
         80E1NEcbb3mhgbtp3L4uTtkTrnr/LC4psklo8kpSI7CDrtT4I39ldTJPeynODJHjnS0c
         hoPjPvtGyoRaeLkxp3U6bD/na045LWdXjN6Z9oM/cabeQYz5tj78TzdSSN8kFDw2/Ick
         64B5IE7Vt0V98axpOkmG5Kl5AyziSbXV+0OTIngo40EEiTinCJEaeYsBP075rQfW/Kes
         hcAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796211165; x=1796815965; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=xiSmSXFro/HLwLzB3JlwqiYXcJg4e15g8NRRi+SmBOLRx/v5kxacfmQ8ldoHJcNpSi
         9GIlt0R529deeamFvvWY/85BL1YmoM3EPC61QWZ/JpNytiGJ1CaUNZqNYJvmECpQzcpi
         HiSNjaD78/DpS7yZVkQJI7b6Ld3pspvug6XodDK4Fnh25bK95fpY19d7H/OdSJmR85sV
         oHgcEdY85K4euiHMKu4WWGLIm5ngY3XWBtRPzRxGyauUsskgG6Tm9BkMBnHX8qDNwAj+
         Vcly2Tao/SitLviymNmjll80Dns4Zvve8JfWY2U0HNbGCTHUoaoXaQBnGslNaOmKUo7A
         zyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211165; x=1796815965;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=uSji2hQwlJI+EKa/KS1oaAeffcMEcbg7XwvUJeTfcZPKzHDntgD5oHrKe2WR6WFkNx
         W5ZTPzdZGmHcOWFBGXDV00aHYkHgUn5kj/emawOO3vfdAURjeMgEnSQNxF52cmFV17Rb
         P4M5dW3NzKLgVHecbEbvezr6LjYxUyNzVd/ewUtk1EgIXS27mL9yN0eN3liDPpV9nkMY
         ylUjv67zfuhc1iir1Wqqu38dootS1SpOqaznfVY96UnJGRh62aBHnSf/xNPQGxYRSxWl
         QBFgCUvtHCOjpR9xknuX8188jsuNg25ZakRQMU5y/fkHs1PHZ1ep05Htac2KbUfeAKmB
         LDwg==
X-Forwarded-Encrypted: i=1; AL+hErHvvxmcCPP5WZswsbKRe6POuC8Pw/u5HQZwz1L0GtlSLSiKy1R9lK6rJPDhK2w0nAQ5ZSwWZSC2sVU1/4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l/4RpNyS3KN0lrCeGZydDs5UGGQLZDH6G3RVMqdQtzxLg+O1n
	oJZ280LcHYv/B0bBxOjDqG2Zg6vlyUhca4nFHZeVEOj4XvpedBC3qjNWiX4W3eoBf6XF5/D29IX
	Gzxwcyz5D5psEfE0xub4sp2piBavWsKXSkJKKWex3mA==
X-Gm-Gg: AZFdTZe8IpLf0SIpSvPNt3JbE7thvhE2rVxJmztb7rioMzNDAEnP7sLcdsBUlriYwY9
	W0xoXNvV7flaj3TrIxPdMyfssZ+OJ4rHSn54gnAX/0X9v7AOIpsxY8t7Tt8ApmwlVe6TC0LAZOY
	IAM4PeCaFr6cDDMfo19KznoJkLrDQ9H1h754Q+Ne1SEeazN+350hYKKMwSCryY//iO+h+Ps7bcm
	+gtTzADvSnyx8yVtK+wNTM/zYENINxRKYV8EY4IhswWjITp4Eg8/d9e1gumzFAiSjMlPTYltX5i
	jFt4dQrvH3yfW5GcuF1bJzJo6GhbbGrnzqM5XpkthjMx94lbSqmGMoAsCmzFDoHhpRGihb9gatf
	igEFjg2Kl/52cDgQUsHJ2R5P+D8ftKcqhZqdTe89gPTZa6qXQ19XRT/9MWNo5U9xjrPRHPpQ=
X-Received: by 2002:a05:6402:2422:b0:6bc:6c6b:350e with SMTP id
 4fb4d7f45d1cf-6bc6c6b3638mr1007642a12.19.1796211164704; Wed, 02 Dec 2026
 03:32:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com> <20261130225428.99361-6-irogers@google.com>
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 11:32:33 +0000
X-Gm-Features: Aa3M54pSm28VwOm1mK0wBRDpbKsj1PSTRmhIP6OIaNEZZdTxpiW2WmIpnOz-m3A
Message-ID: <CADrjBPrJu-yUZgV9M0Cv6Ppbedd=Wcb50Za11TJgxZFPCz8pTg@mail.gmail.com>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, 
	Joy Chakraborty <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, 
	RD Babiera <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 22:54, Ian Rogers <irogers@google.com> wrote:
>
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>
> Set .owner = THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops,
> found with Clang's require_explicit_initialization attribute.
>
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/phy-google-usb.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..b820b1e34ad9 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
>  static const struct phy_ops google_usb2_phy_ops = {
>         .init           = google_usb2_phy_init,
>         .exit           = google_usb2_phy_exit,
> +       .owner          = THIS_MODULE,
>  };
>
>  static int google_usb3_phy_init(struct phy *_phy)
> @@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
>         .init           = google_usb3_phy_init,
>         .exit           = google_usb3_phy_exit,
>         .power_on       = google_usb3_phy_power_on,
> +       .owner          = THIS_MODULE,
>  };
>
>  static struct phy *google_usb_phy_xlate(struct device *dev,
> --
> 2.56.1.839.g22a8290db9-goog
>
