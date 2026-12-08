Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747989;
	b=UwP4y62jkORrkwrB2DEXApX3lRnS80qgtgQbFgkSWxBhGPTEfMBzbULfFa/z8dq50w6T
	 zSQIgBbzKUwyfFXCFZBRx/XANtDRMU/ACRQmrNQF1Ur+lK3/9yRFQeH6tfh4Pzo1ddYv9
	 wovM57DwyEnip61KYCdspJ9X3sLiQYH54qZ4yvfIhwx0KFmY/rVtoXsMrYlF9a6aCGQfR
	 QxCsLAt6Jq52hK565bu8mjjdwd/T/0yhuoUa2jjsu9gHAVuvn+mzIYlDs6oQzQqoXYREO
	 CTEjStJC3Ein+dCoPLnHdXFpyztO2Q6Mo3ZLQqIiI/PmsceI8vkID3Df/rDoWIishqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
	b=rTIKtodVCm1PpTKBwKqS1QOHJDxWH+k0ju9fEm4cscuBONlkgHnNh6OiZeC8F+lKRVUV
	 ofOQVIK33yzUSeSHj2BR5sEeVwOle3lLdRAFsAZ7ydCQcaC8e6gOSs6a0ciEWh/2OPH2T
	 YJIl3osDe0cMb7/vJw07YpHi9hsBJTfnIPJ3CEqPzy73ck4oVOwKExg3qo49gtRYYBNEc
	 EuI4z82oShDC8/GnGBvvL3I4/mMGSQFVxCjWiJLg1Bzo23wL0mWjmfOAEPqtl3v25hVEr
	 RqQWtMRX3DKqRHi6hlNayaTmp9zuf9SauqPv/ZWGeXbT2HQBn1a8LiCWX6GHQm1Rq7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8HILSPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1051D606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1051D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8HILSPw
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db763cec7so18746d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747988; cv=none;
        d=google.com; s=arc-20260327;
        b=sUnkOe7LU17IF+aOtEbT4zNrN+wyrxADr89TgvgEAVVfiS7bB3GiPxQLmP0LgQtNG+
         rdRCr6ws2BjleEJFZwjKZDju9GKrmFIWFVZfukWTj5kQk5m/z+dKAq5uwdshPicJfGVb
         /MWDWnP2SantJr8bBJKZ+5xoYGEJz6+RGUgyoiKRzbzw4cmwRe+qNEmeR8+QPAiAa8qo
         NqSLmV8a4bXUuwdSEI79VKZqInylfh2h8h4j7DtX3LRYKcSEz2sQ5uIQElQy8hUIRzj7
         OhFxYqj+gHgsOKH5C3z2tfdmW6sIn+wx0UvKV1b2aYJFN/7s63Ag9gNEEokxv2EgQowm
         57Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        fh=DGrslmmcf4Oaeqs085egyhzc5W8o8cHrQS5Ql5kgZHs=;
        b=b5pA5R2GP878dWnuN6PkAuxY9d3azFqupn1fRuSrCX+2Ir6cszNw1fQ4enw1PCC68C
         Ymz7Fu14IEHsKpjOnfRssPtVmNwig8P50JMpLqPEmz1UoCWjwVWzlhyQOmR20PJqEYwK
         /7J2Qo750k3gerid+umDjc+sLx0jD4d1ABUBMq5Zqkrf1SpcvacUAn5BMGns5wyMJ1Rs
         2znvJZrYycQZBq3zjNVj1lnNfllRStef7k92ZI65syv3mUtPGUDPTS1l8jRkXqfrnkUP
         IhahPM0dl4dIc4l/6G20VjIUdjPhExtZr3PgPkZDR4+kWVTFHHwhimWbDR0fLDuoUKh8
         HIqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747988; x=1797352788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=Q8HILSPwuFQkIGrfnkZurPZzqaQ5Hlwhv6T3cC2x/zsfhjuWrX6FmRhT58siswFM9O
         EsOacMa3ZDlSYZkue/YSBfcjYEFoRoahrZ4MhRJ7HUErb2s9ql5arpIkQa2iqP9wALFG
         WI4hdaOI3E7h2kHx8ifgweFx/YlCYiYT8c4euk3QfYA3lloifss904/k6pakVvBHnpqw
         tbLc1mgSTQBDRYV/7RqIJS4hiGd/Ax+Ay5ap/wIgBjeo71Of8HQMAdKBPRm6twTNyHk9
         yZov59XWWPiGP7Fbddc7i+VQ/iwyhtyf41h0HzrOFZ8/GMxbDwMXEdavRM9RbLKyezuO
         H75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747988; x=1797352788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=pUPTkfbpQiRkcIDe0aalKm+vTgQ0nY9SQSVi7KVC5i3gFso/I42/2f+VeFgiB+2Frt
         eqz+8UeJz1StVk3oelzySPtBQ9+TrqK3jR3YVBPffZuiUceTBkKesIc+OfAoWFOPw/ad
         YFkei5WcsRf6k1GDXjlfQbR8TgX+B4ztsUzdXjeaHPJ7qxnizOHiO+s9T3s+w988C22b
         T+hC5YdD/8bygmuh8OqyPr7Wj15/GaS7jYP/dhQEOSAjqTA1VkuSWhKml4BBlER5xx76
         Y0tY5cDvg4fxDYfbQStWeSo8gFQMm9GPkvOjVklHESYcc/XjIuhpnzDo0axUO0DVPlqT
         0Fiw==
X-Forwarded-Encrypted: i=1; AL+hErGSdH3pHJvHhEvWFNA8NIAMVH4fCE8hiYIS0I/dfyWHa1ssQat6XHMxbxVsIbMP287Oq0DhhWoJjIUXeKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEag/y9b+ozCO0lIU4g+G8FOyOfk79v6oRtKyb1JjhYPsPuIMam
	1y807RTa1ofi7UQyGFySKkudSW5fZsUGJFfpjl8tXRh1hIn97uq0RIBHT0ZOPOzFTiNwDQ9+Jsn
	6JHbEurwrTN65WAdDbA5gctCHBfXdZXbZxOwV
X-Gm-Gg: AZFdTZdlxZd0QTIge8/kqDwLlN3JhZR2XezMdLiVudJOMuUPcGOVgqC1fPUYhfg83c1
	1E0jj+PK8Rgb4R/xY3REmWmihV72gpnl9DhGhGb1elwD/LG4/tSsue55l9CaSY+VdP1its0eddK
	XpKDuDdi2qX9deKb2gkIZz/hQR5xN1zyT7RzVpwAyxRpBDp93wTt1+TF+ij0OoMYX8oT17XxQoL
	nA2NXt31xFxyDVGoSPz4usO9lA8Q6j8zYdBmK+2FHAXosLNciA2Yx5d7wLovoAw96kz1uIpNQcG
	njmXdd38/Uf3mjDzzCjKPvXX0GCNYk0xYTeLqyNxxhMJz1yQOiCvjq5TFJ1ndTUTpUCbZ7f3WR/
	nM6jajFhi5sX9qqZVb+JftHFqrH+dQeCnlz9Ez3PgSIJUtp0ttBQUeJNJU24SlIaL6X5l+wgXaF
	Go6hFnUnGa3Kwnkpjsk/QFR3zXiqRv+VgvBdepqZ9nyResWuSCJPQqqoP6
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id
 956f58d0204a3-67f724cb681mr5276219d50.119.1796747987892; Tue, 08 Dec 2026
 08:39:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
In-Reply-To: <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:39:34 -0500
X-Gm-Features: Aa3M54oQHuKU0cLuGCMZFHMd-oBpSzqXXRDVd_g3iDof8lgiZfMehe3TjsdIRAA
Message-ID: <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: DeQ <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 8, 2026 at 11:28=E2=80=AFAM DeQ <dev@deq.rocks> wrote:
>
> > Sashiko flagged several problems with this set
>
> Hi Luiz,
>
> I am pretty sure we can ignore this mostly
> as Sachiko has no idea about the particularities
> of T2 Macs. Like hibernation will never work on these
> because of the T2 Bridge etc. Not sure about one
> or two things it points out though. Will
> check.

That is fair point, but you should address it with code comments so
nobody attempts to fix them later since sashiko will record them as
bugs if I merge without addressing them. Also, typically I only agree
to ignore low-severity issues; you must try to clear everything else
with Sashiko.

--=20
Luiz Augusto von Dentz
