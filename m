Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231080;
	b=Anc74I4x14mwnFMC6AmBOg6Vopx6K9X67ExrO1Qhf/FxRP1IqOXViA6MvN/+9mZuzAyw
	 kPt0pP21r57Zg7wqPMm8+PbsQ/4v0y+Ew4u2Er5fstBepXWRYjv339sJiXJWQmdWMhXdt
	 tJHX5pcLuvPEjYQxS0aqk0gvuADNlLjGuNxuQ7stDZ6/0tvYRN74SP18ESf8HoQnMrcFk
	 CcCqr8c3S4GEh2wxxyP5NekeCCMVDIKNVBZ9wWaUMOWUOoEv0BpKRKIxNrWruw0UNzVhr
	 ziN+Mjivcn/ujYj9pu/YTmizrAhzTHKYFcku+4yV9K/4cBGfyNqDOryhVjE/2ETkLpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231080;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jr7xkB0WcQ8oPPW/F9TDf0UXXz4tmaAcmQWj+aHt6bE=;
	b=coZI2qkpX2F5D9m71XH+IDTeszO+q+4r3sb0jZgd/vqHjR1Gy4FJ5qrLreVCpQ2t7o3K
	 ord/8DXirvDkuRjT9k3i7RbD9+RsPXRmrD168BxDj45L6691U86CUVq4EKEYspCE/+S4h
	 ZZ630G4DfUtoiz+aRb6dlCYbpNay+z6ZQ7pIuAhKkkIjZ5MXn/AMJKppzIs3u/trCjzQk
	 Qrn3Q0+D0hG9DntOnUFcbwvdOdf5zee42yUnfUCTPN9n0c6XR7KtvnWeLf1oeNKDHgD2N
	 4xx1hv9GSvHVCiOEgaxO6F3LMnaPlrxsWMINuORAYHkYMrLwe6pPrRwJBNeTBNaNz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Wm0A4waD;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9E5606A31D;
	Mon, 14 Dec 2026 06:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Wm0A4waD
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE6p6Qs92867163, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797231066; bh=jr7xkB0WcQ8oPPW/F9TDf0UXXz4tmaAcmQWj+aHt6bE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Wm0A4waDMWVyU6bqeh+IEJe4FcNjk3PPHo1DNaf0CdzIMhVHwfHEiFtGvQkhMbdz+
	 2vSBsZxXUnCv242UwEFAouxl6sZBAor+BPj8GBdKmi7GzP5t7Jyik0rowng8hHQlX7
	 /PpdWXXlVOMOrlTzSFE9NxwmWv2ZufesTWzj/Ym1R1fmH1nUJNaJt0w01Y0BMy7fdn
	 D6cB0bcqGuvvPJS43XYdPkOc0whIGV94Y/icmVkBLUdz1byBlpdl31+zFQxEZRfNqt
	 FUk/+6fxHHysDIZurC6jTi+6btPDYRFkzqPMsXpP/LXDmac8Zc2dP7/LFTFjV6Nm1w
	 kH6xoXAQaMh7Q==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE6p6Qs92867163
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 14:51:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:51:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:51:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 14 Dec 2026 14:51:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Yi Lu <cod2643377464@163.com>
CC: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu
	<cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtlwifi: pci: free ring buffers that are not 0xFF
 aligned
Thread-Topic: [PATCH] wifi: rtlwifi: pci: free ring buffers that are not 0xFF
 aligned
Thread-Index: AQHditYdY3jJygaiOEq/UcAkWayXGLdcGFdw
Date: Mon, 14 Dec 2026 06:51:06 +0000
Message-ID: <687407425fe044cebde1fb46b13978c5@realtek.com>
References: <20261213074634.379-1-cod2643377464@163.com>
In-Reply-To: <20261213074634.379-1-cod2643377464@163.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Yi Lu <cod2643377464@163.com> wrote:
> --- a/drivers/net/wireless/realtek/rtlwifi/pci.c
> +++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
> @@ -1174,6 +1174,11 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_=
hw *hw,
>                 if (!buffer_desc || (unsigned long)buffer_desc & 0xFF) {
>                         pr_err("Cannot allocate TX ring (prio =3D %d)\n",
>                                prio);
> +                       if (buffer_desc)
> +                               dma_free_coherent(&rtlpci->pdev->dev,
> +                                                 sizeof(*buffer_desc) *
> +                                                 entries, buffer_desc,
> +                                                 buffer_desc_dma);
>                         return -ENOMEM;
>                 }
>=20
> @@ -1190,6 +1195,10 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_=
hw *hw,
>=20
>         if (!desc || (unsigned long)desc & 0xFF) {
>                 pr_err("Cannot allocate TX ring (prio =3D %d)\n", prio);
> +               if (desc)
> +                       dma_free_coherent(&rtlpci->pdev->dev,
> +                                         sizeof(*desc) * entries, desc,
> +                                         desc_dma);

If here should free desc, don't you free above buffer_desc too?

Can you free all resources by caller's err_free_rings?

>                 return -ENOMEM;
>         }
>=20

