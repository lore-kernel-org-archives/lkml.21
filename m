Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795922868;
	b=onDIKfYWt4pfpiuf0Ocjg1rDx3aRn4AQoCU069vaZzdc1mxoHpYLYp9X5iG1RGNhOPV8
	 CBOcHOIFL35k+HOHMUwER95edpw9Xsdslvi6+USPWcG98vlJm7UJzlV0uYMDEjqALwyY3
	 o/S6wvjkll6MW5CIh6YoJQLnIT2ycXk86oGJLrimeATE7gG6GvOdz8SOADz6uV0SogCB1
	 BwJuBiILovx8hbujLfpKE0WgffkGcyKP8WkyHega8UMTNS4KmQI8O8G9Nq5B1eKQVx8UZ
	 jzZ59TJ171A966rvHjFNBmf4iwl53tT1J6fXEuuCAa906fKUmxvybepF1KMkCwRMioQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
	b=5ezAoXSOIdHnvtS9qkC3Ut+ltSYIFJKFG7z64aTzJ6ZilLoaCwYZeEOSMUXi2a8fB7mb
	 537wnx6DEYvztZH8HKRFb0Etzt1wB45YZRIHoND8cWFgCkhjFuqIdbGcE5Tfc7clvprcL
	 MIvedRo5eJh/RPs42B7Xfhcv3zOMmXlN1TYrzkt4JwqfqsE5VxCHD1Rnw8hLduciswT0d
	 koG+1Oui20C4miMxKitpqNyHG9c2FmLnrl8/MCGXewx66/GiV3kxVT5Ncs76DuAjiXaSm
	 gYyaLLT3s7+KB2eSpsL/WspxmfYPkenUd4NVpoNDoID1RzChZXzuTgajSWmT9YPp3ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=thdt124e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31FE606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31FE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=thdt124e
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso3904661f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:27:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795922866; cv=none;
        d=google.com; s=arc-20260327;
        b=lGiUQWTAR2uCXbZ93D5528luXsLy/ax+MO+A2h7Bbg7ZyaAYdPZeQ2B970sWBq5q4O
         /rJb1+wCiwv2aRcKhEMQzyoO8Khnh7886J7QhVXHV3X+hvnxt9rKBJhOPu32lFguVxtl
         nKB1l+r6SeT5d3BSGXTAy7c50WRjm8MeZrwIH/O6wCpqaJrsXT83xZlBRCWjSTnGW1CK
         J9XGjfU43z0v2XLQl5W8vHqJk3/cRVidtoWXP7SQLOSMw7JWi6YY+ezRSDtBJygsm16w
         CqyEC+mk+y73Y2poyhV5Q1Xk90KImeMnUpchcr0fmp5aU3JbPeOQJuDozzVS/63K/ANx
         g8hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
        fh=00mEpKLU6QGDX5UxkJDYzC7IJWszmIljYXaJ6mTmizs=;
        b=PG7h3lzfvv4EhJyswcBHs7A2StDbntQ2eBHDvVsCTpEyyhwsjrVnApIhKumQgmE5Tm
         kqdRRlIVid0s3agWDWU77nfrbXJXXnm/Gl/vZzLMaf0RgtXyww6CG3aOK7VIDg35kjWh
         btc6+W/Pi+V7Jbv8zbZmofOu4DuJ9NwCnRpV6qX7yF1GRcO3RJAh24UMJ8peS56qb0Ce
         U+VtEtg4Nukgwr7uP17w22GclMTZXt827NUornyrz9enZfyq5Y8v67ph5IaK5uVR4Kix
         zNnp+fzoO4mE2OOOhOgkeWcM5mvtVgsKkis7WdCj/B+QmHNeN1DEfxqwyIVjH9Okubh2
         Vh7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795922866; x=1796527666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
        b=thdt124ezXvQNFgO6R3h6b17w1YI98OsvIV8TvXh0twHOS7oTARyVhzm3qklVwYqC2
         V2lQM2mZlpqVnZglY6aj0Jrq3lFZ8Yd9GFdAK0N7EVWbbXNdXCXjFd0FJmCmFKUJhGlW
         5YkidankoODxJXAm7xIlM+doyjp+rUm8/R1dwP/vKH+jQedjc6J4jV/JmvaP3UqxK4Ez
         HHjObcqnYLQYQnrA6apEO75ZL2DODF6dJV85PHUQLcauQl6Y3tQZzrdizQd8m66BD8dA
         Tp7OqsMfDrcC16dwpiOi6X4LU9TaZMFERNwwQ+neSve/bncxOsRyNaeFNtncIKFbpcTQ
         0E/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795922866; x=1796527666;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=noSxcHYEuGkMfD53R+3SHUsS40EiE6SHfEe29Fb5q3A=;
        b=nQfJc02Cv8Q12yz3EqzdkOF2Cd9gtbEi11hsogvPtj9nRoijTtXFO31yIQ1lLOzxNz
         VWvPrNRR/RtwhsgQguV2qxjpvP8Zm204Miz3PFThNkziuwFUCPs8YXxk4RR4pVq+i7Ba
         iXviYa2QDUHv+NU8K2qdcIVhO4LxLpBqUDmJu7rxnMaVQiWZDtUVS1bHZfDgB6SLX6++
         mzmatO1rH4el4F42nPoCc5Zj6rT9IOzdhoiSHdU/UHt3JkEvV9Mm8+1fx3vVXV9LeijO
         zDvq35gLgAAFJcc0w+z0tqlCXy3QEPHw4tLT8M0MHP0MphJ8j9OyWQaFFQqlCpzrL1HF
         iEng==
X-Forwarded-Encrypted: i=1; AL+hErGI9uxEeNM8/fr0rpTP3NKl1p00j1oTcrFYGwg+Gl1ZGbhdUNQ0nblP/nbXU819TVx0EpdTcfvLWb9NEAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5/3lr/T23letH/Yu4LZVgmWJKw2tVp3JB64qXbctHGvcYs8fE
	XhxWKdS02tWdibMHjmpPvt+fwE4w/c/g9PDKThPmyxv72ng12J8wXnRfjABrdIz/B0umAv5ZxRk
	Kmu2vwMk/J4T/z0VDV86NXkcXje+7cb/W/z6nGH8+KA==
X-Gm-Gg: AZFdTZeczakK3MVBi3qG/P/vum/i5R7wyUqIl+sf+7JUFjhrBCXyUhlGvvvHrbRSrND
	zuu43uuLwIzjpZVtKpmBJwJSFVvpIDfDfzzfMOL8i+qLFEHQTq8pNMcvb4V9B9kggGyVctwC9hG
	RZQRX4iyfmru36nMi8l6ArglVRdZ/axn5pMC86vPVuePDEXsF6BCzg5/q2w9kbtpqzNsUusfRYx
	y3uzgNi9Vb3eBOx1pR+kNJ3ZrTPX3vP0YNcK4dEH1f6+o/vxyEgt56XZMVswHnIRX3PuSUuUnwf
	zNldyzaR62Cr25+tIiOy8trTQxwR1Xk9kOmKLwIdoKX0IFMEQUULWXdzXGOS2mYr4OgiPxOL/qv
	dmCs/tpzrtARPsv9hdw5dkBZIjDYCW1+Lx4fRrIPuVuqFcRdyV//0+26ux9pL2My5RKRYyqgsaO
	vk77VN3eczeL/lq6dgpEy55u6RlHYcRpyjq6DqQ/VKuty0iqg9UNW93pdy
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id
 ffacd0b85a97d-4aa4e01e2e6mr70714563f8f.2.1795922865701; Sat, 28 Nov 2026
 19:27:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145530.634759-1-shankar.c@oss.qualcomm.com>
In-Reply-To: <20261126145530.634759-1-shankar.c@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 08:57:34 +0530
X-Gm-Features: Aa3M54pzGcOEIAS0AjHbMXdr-S-dm-0pHYGnBTop6o6VQGko2na9P7-vc3kDB94
Message-ID: <CAAhSdy38a1gJ5z3OsO=Utmt3Ny-=G5yHwb68aOCszTpyeAEM1Q@mail.gmail.com>
Subject: Re: [PATCH] irqchip/riscv-imsic: Use the global config for ACPI
 fwnode lookup
To: Shankar C <shankar.c@oss.qualcomm.com>
Cc: tglx@kernel.org, radu@rendec.net, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, sunilvl@oss.qualcomm.com, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	shankar@fw64.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 8:25=E2=80=AFPM Shankar C <shankar.c@oss.qualcomm.c=
om> wrote:
>
> The IMSIC firmware node is already available through the global
> configuration, so the separate ACPI fwnode pointer duplicates that
> state.
>
> Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
> ---
>  drivers/irqchip/irq-riscv-imsic-early.c | 9 +--------
>  include/linux/irqchip/riscv-imsic.h     | 9 ++++++++-
>  2 files changed, 9 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/ir=
q-riscv-imsic-early.c
> index 06726a062b75..0fb5484d0cd7 100644
> --- a/drivers/irqchip/irq-riscv-imsic-early.c
> +++ b/drivers/irqchip/irq-riscv-imsic-early.c
> @@ -248,17 +248,10 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_=
early_dt_init);
>
>  #ifdef CONFIG_ACPI
>
> -static struct fwnode_handle *imsic_acpi_fwnode;
> -
> -struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
> -{
> -       return imsic_acpi_fwnode;
> -}
> -EXPORT_SYMBOL_GPL(imsic_acpi_get_fwnode);
> -
>  static int __init imsic_early_acpi_init(union acpi_subtable_headers *hea=
der,
>                                         const unsigned long end)
>  {
> +       struct fwnode_handle *imsic_acpi_fwnode;
>         struct acpi_madt_imsic *imsic =3D (struct acpi_madt_imsic *)heade=
r;
>         int rc;
>
> diff --git a/include/linux/irqchip/riscv-imsic.h b/include/linux/irqchip/=
riscv-imsic.h
> index b7be1aad7774..692be2321046 100644
> --- a/include/linux/irqchip/riscv-imsic.h
> +++ b/include/linux/irqchip/riscv-imsic.h
> @@ -96,7 +96,14 @@ static inline const struct imsic_global_config *imsic_=
get_global_config(void)
>
>  #if IS_ENABLED(CONFIG_ACPI) && IS_ENABLED(CONFIG_RISCV_IMSIC)
>  int imsic_platform_acpi_probe(struct fwnode_handle *fwnode);
> -struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev);
> +
> +static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device =
*dev)
> +{
> +       if (imsic_get_global_config())
> +               return imsic_get_global_config()->fwnode;
> +
> +       return NULL;
> +}

Instead of calling imsic_get_global_config() two times, how about the follo=
wing:

static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *de=
v)
{
    struct imsic_global_config *global =3D imsic_get_global_config();

    return (global) ? global->fwnode : NULL;
}

>  #else
>  static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device =
*dev) { return NULL; }
>  #endif
> --
> 2.47.3
>

Regards,
Anup
