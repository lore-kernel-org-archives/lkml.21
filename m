Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.160.73.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023560;
	b=N8RD+ad4aX30LlSXkSfWzuH8muARWr7fgPTwDjpAx+1PCRiwvC6PnkLqoF+j73YNXB7s
	 CsUIi4pl84NdGEDUiF64GxHiF9L/wNPHk982Y8WIuH/nji6+7EK3PlSzF6LXP8ikwAXcA
	 MjJjgmLiTQfQUBPeTtpWzUNQIrNoOnNnJjd9aBJrFK4mZ2tH31klaruO06aAWG3UCmIMJ
	 9UOaVn/TCY7ZdZrqPyr/dDjwK57v3uW4v6l5UA6eUz4wttfmeo54ykDr/s0/p3br3hVrr
	 xhIJrKPwo53Acw0wzZJFBejSV1zvROGnjg4QQKrFNEuWfDFqA6bXKq2lpeoMlpcd8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023560;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=seuA2WB6BL19fLnITlXZhAIVPUUKOfjb+zaNfYkdxuI=;
	b=lb500e8LjJeNgbYlH6ufjg5Owxj2foeTix9bNT8mUfHk6RmjLBfk/8F100srco3NxA/F
	 vzoKbOZHqSf2FBDGPLG86ApPX7rNQBoV2vcZX/xcop1BJFUTHaURwfcxDSZEj73Pazt/v
	 0pxBE7aAM00fivIc5fagACziNUvTdmvrWJ19QeKAqSxNMH/R9YSwCthKHkuEV8DVlQbLz
	 hOF6BKnxaIZ8hyN/Go6/Mcp39jehCCIGyZItCHagxrf93Uw/O0aaQOFMRo9mpuBM4PHLi
	 P1SxEZJL/+qf+ENv6kddLgQZ2x8NjNrgct1rJubT4/+8T0Pv+/gO+w1gwredFiyQ88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=narfation.org;
	spf=pass smtp.mailfrom=narfation.org;
	dkim=pass header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b="pJ3/Half";
	arc=none smtp.remote-ip=213.160.73.56
Received: from dvalin.narfation.org (dvalin.narfation.org [213.160.73.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C69606A31A;
	Fri, 11 Dec 2026 21:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=narfation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=narfation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=pJ3/Half
Received: by dvalin.narfation.org (Postfix) id A3FE32003E;
	Fri, 11 Dec 2026 21:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797023557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=seuA2WB6BL19fLnITlXZhAIVPUUKOfjb+zaNfYkdxuI=;
	b=pJ3/HalfO1fz2dbe9FF6+9aRzn7cea6Ospk//YX/aGQfMQvCcCN7R0jZm/zHv3FxWvJN/n
	C3jK50gLq6a5GDbAnDfbp/7tdDqbaZmdNIkorGugoYE0PAa8G+djUAUZcYIFNGQF/lrf1q
	xqQXv38oeTPZvGrwYEY5aOLU53hDXYE=
From: Sven Eckelmann <sven@narfation.org>
To: Benjamin Koerner <bk@simonwunderlich.de>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>,
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de,
 Benjamin Koerner <bk@simonwunderlich.de>
Subject:
 Re: [PATCH RFC mt76-next v2 1/2] wifi: make ath spectrum capture format
 reusable
Date: Fri, 11 Dec 2026 22:12:28 +0100
Message-ID: <14627869.RDIVbhacDa@sven-desktop>
In-Reply-To: <20261211-spectrum-scan-v2-1-7026ec84466e@simonwunderlich.de>
References:
 <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
 <20261211-spectrum-scan-v2-1-7026ec84466e@simonwunderlich.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart14167713.dW097sEU6C";
 micalg="pgp-sha512"; protocol="application/pgp-signature"

--nextPart14167713.dW097sEU6C
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
To: Benjamin Koerner <bk@simonwunderlich.de>
Date: Fri, 11 Dec 2026 22:12:28 +0100
Message-ID: <14627869.RDIVbhacDa@sven-desktop>
MIME-Version: 1.0

On Friday, 11 December 2026 13:49:04 CET Benjamin Koerner wrote:
> To be able to reuse the TLV-based spectrum capture format used for the
> spectral scan feature of ath wifi driver family, move definitions to a
> common header file and replace ath-specific naming.

As already mentioned in the reply to Toke's answer mail to the cover
letter:

...
common header file and replace the ath-specific naming with the
following Coccinelle semantic patch:

    @@
    @@
    - struct fft_sample_tlv
    + struct spectrum_capture_tlv

[...]
> diff --git a/drivers/net/wireless/ath/spectral_common.h b/drivers/net/wireless/ath/spectral_common.h
> index fe187c1fbeb0..6b66ecf746df 100644
> --- a/drivers/net/wireless/ath/spectral_common.h
> +++ b/drivers/net/wireless/ath/spectral_common.h
> @@ -14,6 +14,8 @@
>   * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
>   */
>  
> +#include <net/spectrum.h>
> +
>  #ifndef SPECTRAL_COMMON_H
>  #define SPECTRAL_COMMON_H


 #ifndef SPECTRAL_COMMON_H
 #define SPECTRAL_COMMON_H
+
+#include <net/spectrum.h>

> diff --git a/include/net/spectrum.h b/include/net/spectrum.h
> new file mode 100644
> index 000000000000..0ef47d9aa119
> --- /dev/null
> +++ b/include/net/spectrum.h
> @@ -0,0 +1,24 @@
[...]

> +#include <linux/types.h>
> +
> +/* Spectrum capture format given to userspace via debugfs.
> + *
> + * Please keep the type/length at the front position and change
> + * other fields after adding another sample type
> + *
> + * TODO: this might need rework when switching to nl80211-based
> + * interface.
> + */
> +enum spectrum_capture_type {
> +	ATH_FFT_SAMPLE_HT20 = 1,
> +	ATH_FFT_SAMPLE_HT20_40,
> +	ATH_FFT_SAMPLE_ATH10K,
> +	ATH_FFT_SAMPLE_ATH11K,
> +};
> +
> +struct spectrum_capture_tlv {
> +	u8 type;	/* see spectrum_capture_type */
> +	__be16 length;
> +	/* type dependent data follows */
> +} __packed;

Please use an include guard and the correct includes.

#ifndef __NET_SPECTRUM_H
#define __NET_SPECTRUM_H

#include <linux/compiler_attributes.h>
#include <linux/types.h>

...

#endif /* __NET_SPECTRUM_H */


Regards,
	Sven
--nextPart14167713.dW097sEU6C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCaxxnPAAKCRBND3cr0xT1
y2w+AP9o4vIXknpBgBno4Y77XazxVRvWr6Uugq5eZnePkRaZQwEAqRMEXH4rnu3h
EJKqyw5pSCTzFc9cYVQVj1xOX4DvRQk=
=NDYI
-----END PGP SIGNATURE-----

--nextPart14167713.dW097sEU6C--



