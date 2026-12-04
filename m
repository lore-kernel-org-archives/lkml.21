Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796351138;
	b=ltSEZmxRqbi0SgRe2mmr6sdBRNL21tS12bNFMMP3W9w2FFI4khlAteBDt5osTLbheCVC
	 0KsSvVCSkWgB83sWIOv3GUyTKyy2WCjlo70UJAHzCDzUNdEa4OqenObGiXjgx4qlNohA7
	 +hJqr3ZVNLhIxEpmSU/msmPYAc5Lptz/AM+irtHTOV45h2txywCe7yws40y6YxGbdzMd/
	 GtB55MduwkBXdW7h72wzDUnlwBTiEE9hgc5y9okpuv2b7Bw6mO/p0wZMZ7zfzO1e6ojvR
	 qAF1Z4i46XHzbtDF0T/Dc1shrjJ6axyaNYNFHzwlI1R1Q68+YylTKGlYyoQfeWDQT8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
	b=zv9QdAsQP5oINiWGrGGkHR7PRCeLFwc7gy1I9C9aopaZJAz8RZZWTqhJAeeuavRfe+ik
	 Zyd1UgObd3sDKfcNzrZ1ihQagGFUKJ3as3qsYnxc1aaxfO8vGKD4xr3tBb1zABF07rUy7
	 BbWKpUHc+ZWj+o+MtwkYsDN3KDkekQXn5vTvSGNH0pqlNmwdjUZcrdIvv37rncMaHCu8I
	 GC8eb6hNJGuX4tAy/qtgdBdkfuosy2FXZjMDn7aqV+NFMZLDBMKqlfiA4M+Mz9FHoJg0j
	 tSVNus8j4x6Stj1dQqT6N3Zkt/Fz2e8ggWgVxTllC1d5LMtmn0/jLQqmRaHctTsH42A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUcxfi5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEFA606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUcxfi5c
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso394762e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796351136; cv=none;
        d=google.com; s=arc-20260327;
        b=lR/Tnta6jWraJ2kXCUJVv5ajw0DM+hcy/DxACC4hkBEkBVpyLQVkPuAKocgLqX0y/f
         d6RTyXfmy8nl1cFu8wS7SUvN3gPD5LpIOAE6qvU0LQbzQUBTuC2lXMesMOfmdNSxYOd2
         JYaXOY21gS2oSK+21WGy3P4Lqdnl4hROjv9nxeYrAidGcKVeY5g+Q9hrG38KSnhUcPYY
         9V/30PgAfvjtgqgo6ztPuodW/nbter8uIuP2HnLQ3F+jzKqxK3eFxb1OQT5NuCkl7sbp
         PnCkjSmUTcGsakPxzLv3ov01Fznq1ARoOjgkQA4n7dll8mFNj55yl98foYbt8Kcrz0LD
         FVlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
        fh=ptjoTUjGWwJdhRd7nzVY7s/mTeNSjkfrJcvO7Yob06I=;
        b=F4p/XGRiLqbKdoI4XwzYNLuTIxKXdQwRlVqNqTnWKU54NvQfci5xGH5YZhU92HGdbs
         ktaWA8jGqhgVMToBN+slCTjKfDJwthlqcVn7W3G8sl/F/NCcw266GOTT5xoy/82URqFE
         J/XiyM9v4kHVzGFCKiyJPXiJ7jMgUQ15vvzgxMkexrBdTPBYDmuLO8IQ3sUxAONmKN0W
         3KHubqbPODNGZsabzDpgZuX4r82N4JUuKdVV3vdXr9XeXLERd5wq98ZLdFSq0wDxG9kz
         zK3sWA0wwv9awF5aVSqqqhRJKVUTLALf6SJ4obrUEdwnPaJ4tT1aGiQNaBWG1jvUK3Zp
         raCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796351136; x=1796955936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
        b=iUcxfi5cl7DlRc1XAYvEyZ+c/gqu+KBNHwlEVYtgsCEYhq1IONGsL7OIAkn2AFpCMf
         Drj8XdoOvYT1r+j48EmmBkQ3lY7njQ5qKqrZxv+gGh8v9j5WR4LyxsKTxugniqFYgTKn
         4oKh47T47thLWHgoqHicr0hsrQ7v8Qx6ndC8XS4XxIHqjZkNgYrfH5E2mek1ohFcAJ8f
         a73MfRnfJk+t2+PnMsH3x2UhFnEn9mP+9vKZogoKGkDDsUZ8zqNRGo6H1deZCK8kUF9G
         R5esg4PALloB+m7uE66Qs+y6s7C7icm4d2E1lwjqadNd9/hiW9Ot45JFyzzU2iAUh7ug
         /Xsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351136; x=1796955936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIuSfb9hL3lQnCdNBHEdxOdjmDn0vP60MPobYDRt2K0=;
        b=CbJyytnG6f0nhCgE/9qPtQfLfCozBCOZazmP5X4/hp1Lyn2TDplKZVVnardsCEfI35
         pXctouyeyqeMtFd+1TDG6NI8hDCflNXpUZoqNPAcGExpPGc+Wg/V7fdU9Lz/1nIo7Ix1
         HQuBoUw48OX/1SJZVISxyjkjFUnnZ7w8iTDhiv7VOuDGawVLA5mOvO8XteKfFonrQrO8
         6NAeg8c6ZVKnf+urQ/mnGeJjnIR47jcZydzF86vqLb2ucDQ0n0AqEMPToBl+i5H3pr+6
         AU/QtXfkL2f4WxpRKW11uCzk3oXp21FmdBF467gHiEPF5tgpY+NtLlJw5KMQ+YL/f15q
         qkxQ==
X-Forwarded-Encrypted: i=1; AL+hErEh9gnE0wHgTkvpMEwgTZkEUu+eX2Dl2T4zweQ3264yzCe1EOH1KDC50U3+UNjHOSFt7F2HDyTp4JVeRVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PZDyMeSES7UJUt59xCGM2iofYfg8I3btARSWKFhT3VvP6zRrO
	yKNwevcmtian6OtbuheDDv6v+kixykU8BWpOVwAk9ivzqDIFWvRXdndMf6vvHWUQYdivukc9PsT
	6ooVZJRAy8TADq7lZpK6SzpMbDRjFBiYkFLkRjM0Y+U9zFU8kc1O0Fv0+j0ivEw==
X-Gm-Gg: AZFdTZfuUt77hRN6nQc28UA5lmmLTN7TJKKFsUV77kz9bCsFLLeA67iLVt9qohYxX17
	i6F1Y8XAEZl/0dd0dRwCeAS/b1NzhpDu47roACkrgz+sb+GD6noL7aAOg4xBHHmr8JAOdvOuFSE
	ZMclNG39PTxzPtDrjP3YnEuNtzoSxKLxnzzZE8BdrYNlVbs9UWPxTCgSI9UgiePaCYz8fROi5ef
	1GM4IjlUykDQ9mKxD297sm34aZ/5qMuFN3tWBM7VUtNBgkVu2x9pvt/ims3lzDszbM6agCAtc15
	mrKfixsuatvekXrZm3cNpv6E1Uqb1oVYVaaox6QLC7wT4V6y5ws0vBHz2P5sRP5NNkmXRW05Mos
	m82/4IwvUzIJO5GE4i8aG30hdSrcEvSeMwdibeP7EoENi4ERbTCptP7cSLozBGgEqx1Ha0d6BH3
	kSB2nV3i4baSiznK/24sl+d59C0uV3bOJuznxtV7Hh63LgC/3ADbPAjYJ6g3YwHJR1QSBEJmcAE
	EGUpC0523yrhF0sSOg00sb1nN5SnruR75rfTw==
X-Received: by 2002:a05:6512:3e03:b0:5c1:4793:bf31 with SMTP id
 2adb3069b0e04-5c3861d4d13mr99408e87.58.1796351135623; Thu, 03 Dec 2026
 18:25:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126061756.1856-1-chenaibing@cmss.chinamobile.com>
In-Reply-To: <20261126061756.1856-1-chenaibing@cmss.chinamobile.com>
From: Willem de Bruijn <willemb@google.com>
Date: Thu, 3 Dec 2026 21:24:56 -0500
X-Gm-Features: Aa3M54pmXClPGZT04b_LOKE_8Bt9FMptEuIZOWeGKeXygNm3Mc5aqDPs2lqVIXs
Message-ID: <CA+FuTSc6T06V01c0VO5hkL1VAy0Cedk2s8JV0dO6x7O_NkKrdg@mail.gmail.com>
Subject: Re: [PATCH net-next] cxgb4: avoid truncating the MSI-X interrupt names
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 1:19=E2=80=AFAM Aibing Chen
<chenaibing@cmss.chinamobile.com> wrote:
>
> The MSI-X interrupt names are assembled with snprintf() into
> adap->msix_info[].desc[IFNAMSIZ + 10], from adap->port[0]->name (up to
> IFNAMSIZ - 1 characters) plus a suffix and a queue index:
>
>   "%s-Rx%d"         needs up to 30 bytes
>   "%s-mirrorrxq%d"  needs up to 37 bytes
>   "%s-%s%d"         needs up to 43 bytes

    In cxgb4_port_mirror_alloc_queues(), i is u16 (range 0..65534, up to 5
    digits, as noted in the GCC message below), so "%s-mirrorrxq%d" needs u=
p
    to 31 bytes (15 + 10 + 5 + 1), not 37; similarly "%s-%s%d" has i in
    [0, nrxq + nciq - 1] (<=3D 131069, 38 bytes under GCC VRP, or 43 bytes =
if
    allowing full 32-bit int).

> The last one also formats the ULD queue name, which is copied from the
> ULD with memcpy(rxq_info->name, uld_info->name, IFNAMSIZ) into a
> char[IFNAMSIZ] field, so it can be up to IFNAMSIZ - 1 characters as well.
>
> Because -Wformat-truncation is enabled for W=3D1 builds and COMPILE_TEST
> configurations turn it into an error through CONFIG_WERROR, the driver
> does not build today:
>
>   cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
>     writing between 1 and 11 bytes into a region of size between 8 and
>     23 [-Werror=3Dformat-truncation=3D]
>   cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
>     writing between 1 and 5 bytes into a region of size between 1 and 16
>   cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
>     writing up to 15 bytes into a region of size between 10 and 25
>
> Size desc[] for the worst case, 42 characters plus the terminator, which
> is IFNAMSIZ + 27 bytes.
>
> Compile tested only, with W=3D1 before and after the change; no Chelsio
> hardware was available to exercise the driver.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@i=
ntel.com/

    This lkp report is for an unrelated thermal link error
    (devm_thermal_of_cooling_device_register) that only happened to capture
    cxgb4 W=3D1 warnings incidentally (and cxgb4_ethtool.c:209 remains open=
);
    Link: would be more accurate than Closes:.

> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> ---
>  drivers/net/ethernet/chelsio/cxgb4/cxgb4.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h b/drivers/net/eth=
ernet/chelsio/cxgb4/cxgb4.h
> index f20f4bc58..dda787b8d 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
> @@ -1049,7 +1049,7 @@ struct msix_bmap {
>
>  struct msix_info {
>         unsigned short vec;
> -       char desc[IFNAMSIZ + 10];
> +       char desc[IFNAMSIZ + 27];

    The + 27 silently hardcodes a second IFNAMSIZ - 1 (for rxq_info->name)
    plus '-' and 11 bytes for %d. Writing 2 * IFNAMSIZ + 11 (same 43 bytes)
    makes the bound self-documenting and tracks IFNAMSIZ automatically.

>         unsigned int idx;
>         cpumask_var_t aff_mask;
>  };
>
>
>
