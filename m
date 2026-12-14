Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797220018;
	b=xlkVm2/o9h/cgQjaDbb3cMJvy/CFmJs2i1ePh5bmqj3w8MWdMgGX+tBHMcJp1eDayYRA
	 oT2BHCMn1At9M5v5HccBpzg2Cyy2yz5dU71S+KpxXV2l/lVYeT5qpdb3R2M+lVgN1D/r0
	 hEjK8Q4B/Sx1E/TRDd2ypjEuFhVmQ+aoPcNwoAcU/uYtdmNPYzAPGcKZtiuIXKsJbRBKq
	 WISUYoyn8qR8zLV1zKDjtymmZCDQ56fsKQq5Mdhdn8K0BuyZWSdQASodKa6Pf9lze2y+i
	 yfLORpztKb2VOgHoPen4974ejsI5CnzScW7WDXrMzJ8X9dYkX+AEcFGeUwM4mrppo6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
	b=YxN5pQBprg0i4fNxGDBBxcvD7dUn6zWrBxFlCrXwroBsvxkCyEXmvxy7miJwzudc39ZG
	 u0x18QsLONjBkFbWTKRi0qUXj5CI1Fe5droHH5uq7iBlkq17gju7CHUhHEFatUlSq5aJn
	 KhHQrgK99oa6uHOXpZ6S5oU3Ra4lGvfEEjn5XX8cw2FA+W0YHZ7xYP4cHKFwIw4ZxntWv
	 8JvaSuk2j8O0ENpnfwTM9MawugysN1mdhMFpEPvTJ52X+M7CYhbm72Bh2iD7NsnT6S4aL
	 qYTBgaHttEzNV4Y+ccdSHZDJBVDBDa+uJZi+ZIkCpAFYs+i3ocSHp7b/1tLCM7cZu5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbJOoys8;
	arc=fail smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5A8606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5A8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbJOoys8
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0803169eso122187185a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797220017; cv=none;
        d=google.com; s=arc-20260327;
        b=aCK692pxoPE86s9Glh6HBK+xc1YZnP8hjGmmbXM6vo1ziy2yN+bqap2UPsrTyUmuwl
         QRmPccDyFIbyRyNyxZb9PRH0+/TmQpPxqWmgZq6QOOM4KjDRbM9ZbQCutzr7kyvNXKVX
         0c8sQWuy1WhiZGLTQ/bOqw3yssdczrlDFaET1ZLdxgMQH03xTuAY7ES7JT6913/hBALe
         nR4OSKI0FYABRph4k+41VTpFxsVBHXtVGmnPS16l1HqeHHDdvKfUNdLcurwNCN+0Jo1i
         PDUSNGn8LsVN1fgWPSiIr/0igdD679F9k404TxEl8xd1ZDmnb1EP5ZbKJb3P9TCg+1Bn
         0kuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        fh=OAfM0va39MfVKZPbyNBv0ky6EJPrv8DZI8m5cnwddl4=;
        b=Ba/bgxoXP4YRPTghoH050kDscCUyq1GY6rpmX4+y3rCMi4Tpc0MZyVTx6w95Z5DzRe
         /J1amZkS0NDRkH5o8ce/7sl6UJPTtiYxCybIy6xqbVFVrYcSH68YvmpYDieTyUeyhIBN
         sZ6VpJIQb0j6tgNPtLvc+wAjVsWtDpGjYl+Pgq1iFqGXTxmS/F9GjU9mp2wKcJFpjbkw
         uxfpXmBwGfFu7Bi+JywicAXzsSXuKlkArCM+IAQRdHeT1qYwbUazRgeVZlJk3D6cb3ZP
         bT+qQahniJF4pzzXJxW26EsBIYav+nFWHXLjjA0BkeW8Kvh9DwkJqwcnAP9m1Y+7Osvn
         sQXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220017; x=1797824817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        b=fbJOoys8QMKG+de6d3Bcp/H9wBNlSslW7NR5qiJ2PJPZ8elhbzdSApIlZEyBLILSpJ
         QreSh03Oq5zXGfRaRn8rIgOKZ4t/6qdXjTERRCrmSMvcg8Vk6U/8hteB/9cjV6Kjk6t1
         AiExw76QvJ3qXQDmBFz1nev0xL8QgoCc9gP8p1ShNY5tZ2wpiNS0TjhkSdY6lrr/EfhR
         6mUiV26h736urYNQ7K10w8h7YOIRk83POgptom80aICbcOlKZWtmGeMzlS6mqD7aFrPi
         bZLVqIvcw1EiumF7fXrf4B5Cc0aS7KJmgagU2IQR1q0VrSjkJMl7Qcfe/IaSzZN1NQXZ
         gNpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220017; x=1797824817;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6+mw0gufv701vsL+xDqvdftg1Y2p9oMZcOY7mMRfOE=;
        b=dQolHD49GUT7miQEjgMzRu5YHkHVTnnWm2aRf6vDmBKm7V7V7jEkUUJ4BnGPSRCYsx
         dVrCw96IvypbMHa4kI9SJvXXRvHDFUFpc/0/KU+8JDj1lFkh3oVsHw7++wiNDRaSVTAA
         lxOi3rdSmmTuWqaHlJHBpB5azTnrbRNCTeKSh2M8fomQlZBfsPfbj/OMhRh0PF0jvkGx
         qOPQwCcuQWoT2i+baxN4clqXJzb0q06ImM7uK8VrJdKU8RS5Jcos4qel54t+KuDyzctG
         LN8MuLf3q4bLla3uN22ktFqfhCGjUIErPLJXCNeXlQsV1V0x94SwkcpCCZgSo0KyioNq
         bnjg==
X-Forwarded-Encrypted: i=1; AL+hErFqyyMSPPfQ4kESFigvGnOcSZ5mPwjrLZX+y7e+ULDnvNII3Zwq+L+7M64SPXJdCbHJ5pR1raOirrPWstw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iDrWpyv4ONIAjQkXXb+zkWEhReLZAr2FwhItzJdkpTwk2ru2A
	MSuVMCFgBDwgtthcufhz5zRnUn/4jpZQ56reC+Ve0W16g5lr4bk2Vcez2nKqPjBTDaUgGhvEyrz
	43sRPJ+z33t9lI3gTr3Zg8BCqrzhsCuE=
X-Gm-Gg: AZFdTZdOz9XUNW3K5KdwsYiedi/Z+A0f8yVUhbDBvIR/aCHfdln2Ojd2GIrKq2OgDky
	THQ5/CRgVfhn+jG6POFvjUZH3qp3hYYVfMhj+qrVcfLIQw3c140TSunTiAbWr+ifaMZJSkNc5qT
	/emvPT8Hqpbux30hkU22bBexS8GzNY9/pincNweqvWIkpS7I2ycshgzKI9AwTZDXuN8+DOnUQUE
	clIMUCeIAXFD9DU9aUU0dPPSGf/RCsYoq0fHLVlHVY/H8xmU4dC0yHez4lWYexEC0MJirjAREl4
	FfQhkOQNLbrsEO2Q2Fx0iExsWeIc4fsznDFibSi7EqKOiwVfq8JmgtYWwS806McxtuqeedyKVSh
	ThyRuFPGDJPPdsoJHszA2sWzKuB0Ins5EmjkT4XeKZb+Qvo9Yrxq93pDn8BD+GnqBrpEcZ/n8cF
	c=
X-Received: by 2002:a05:620a:7081:b0:94c:985f:d64b with SMTP id
 af79cd13be357-94c985fe92cmr185677385a.62.1797220017351; Sun, 13 Dec 2026
 19:46:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
 <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
In-Reply-To: <9C524CA4-FE97-46C7-B497-52C16317A028@gmail.com>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 04:46:46 +0100
X-Gm-Features: Aa3M54pfE8PpCQufWfq4_IPd0EhnPf3sKZjRZ0k4XstceRlGkGjtDHIYyhnu4i8
Message-ID: <CALemegGHab37HuaOQbYy20j-7KQfYt4KYx54FpNCmo-fmJa37w@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dsi/phy: Unprepare iface clock across system suspend
To: Adam Azuddin <azuddinadam@gmail.com>
Cc: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Adam. I tested 5d803e181196 on the OnePlus Pad 3 with my patch
removed. The DSI AHB clock and bi_tcxo were both unprepared during all
three s2idle cycles, and the display resumed normally after both
longer cycles. I=E2=80=99m withdrawing my patch.
