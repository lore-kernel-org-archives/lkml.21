Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593428;
	b=qmCaKVrYLc/ZZhkrWTXC6vWKCFlkUKcTHQAHr63h42OoCEpxFgpD/3sljoEx7Nk77oHL
	 cb+58fpdsX/171Ne4CkAuQoQ4+/G/l/YzmYOoFOU2e1r3oorWtZmzLknORzxjzM/rVfiw
	 x2eWvZCqUmVPwXa3PDhHs27RvrF/WwjPBNOhFiL7wtrOtFXFtWe9f1X2ngvp+fYTR5npM
	 3oZ3dRARdTGBLHxaZWsKXvQp0jVI1Kk1lkYydHdP4BNF2OQyu8jiy2runJgpaNWZeVg/B
	 troN/c9z7pv7lNE+AMAL2SLfz0vVYd+XT7XlKYr35p6Ew7xShCsVBXlvvOfKIcBoazA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IvXpCP6GpGnxGLVqgv4ERsUwoGkfCWrhEC59bGUndOo=;
	b=FKLxHoDgLtxEJ9RntV01cvw3k6oZ0lt36bQrt3m02BAtsmxayHoRi2tg82dYQw3OgPVn
	 amiLIdU32SZ+ZxeswK0DgiONoJS4DgC01H86dsciRosq/PO2oRqqhnqo2e4kDkAKPl6f2
	 f8TeDn/s21CXhXSFpM2WsW1sgNGNqaFOMSEEN4S0zGEhaj6MfcQFFGZo7X+tOKMjMbz5X
	 nnQ/qpvFX7CC+OjQELJMu4YdPLyVKs2xq6BpNPUTwBZnNEh9Zy9rlE7IFyZ19Okifte7z
	 bUN9+TTpFaE77cChmAUgJS4hDCHocwTwkYi8uRxk587gWa+yNMgRHdac9JpGQv65hIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Lls53e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C44A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C44A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Lls53e
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-539edfadfa9so386552b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:30:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593426; cv=none;
        d=google.com; s=arc-20260327;
        b=fiUpvK3kg/msDU3PPPeLMf5MdRiQ/sqb+5C2hk/VvuBNEWrDiCDyHTVrcDCt8pgOzw
         +nv776yB+ghB896uWTPTBTIF7OwVuWClQ/dcE3zWy9a9jIoJUFeuSOIsVXmAdRXy/FxM
         dw+5e4qgBhwh1oHZNFqgoWO5vuCA8w/f58vawOlat6ZWt2Peso6SIY+LFwNomE9qSTpl
         Ux4cnlQ0k9K4HMTeP4r+IKHWf2A8LMDCL/QgQS2pR2lF7FO7cv3qQ1oyx6swv1yaPSJ9
         wX6xEtlRf1HysXH4yAYwQVV+GNtPDrfihK7QDMld81BvaHjLBSbceT5M61ns9EvVk6WG
         Jiyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IvXpCP6GpGnxGLVqgv4ERsUwoGkfCWrhEC59bGUndOo=;
        fh=zMTaGaO+CtHWSiDbADaHphAwVnVYgvgvArTR5fE1JsU=;
        b=JRFxnpZfDUxI/ebEpgpnz4Cg1hs17lvbGlSUD3XtMnvgfsXFghZD5qkDfW4o4WPq9D
         pRXUon6XGxSudasJBzzTJkRI2c9DigC2o/cbuGcX8lSk98LhOROwuuHRLzegwoP4fzeF
         Qc2luCHnupnRsXEWOnhrCulI4wMEddwMaTKMrtXjxYU/5ODYTkcb+GY2u+kkGimu6C7Q
         LW00LemVQiYCVfnigM1ikVUZIeybmcST24YASaSzHOCwggNjZeIVBOyrbRA4ZcFDuB/g
         B+8tbFw70SlWR4vmhOLkpgCM20hK4fzPyCQVPl8deagtIgJ1V4wuyyier1XlUsbqy1I8
         6Hug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593426; x=1798198226; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvXpCP6GpGnxGLVqgv4ERsUwoGkfCWrhEC59bGUndOo=;
        b=e5Lls53emk2RT/ReLNf18dj0aRs8GmZrGpU0IGBMcuVJGoj7hR0BLw50D1/cmnZ2cO
         PNhSIpqoY/bsHiVfbefylcFBznhSoOvOFzVfOrWJ/QN4JVJV0hfnWVVbPCKFRM1Fz6cl
         /Ju6+Jz9U3K26H+OI8tHlLL//ycv+NqNKmyGKaBI7R8tpPh1PXmnNLeas24/dLaveve/
         7jIkcA73NzPBwUH2zbXpNIVtOYrUvrWEIZ00aaZ6P/3VWUiFC1uQkvg8VffMn1wQBu7Y
         IaSp7ZriWLrwI389Eu8Bo7lK0cIcEbsXS1mxTR/SRmr7gqGJMqYHkFImtlbTJ3a5Szvu
         u92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593426; x=1798198226;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IvXpCP6GpGnxGLVqgv4ERsUwoGkfCWrhEC59bGUndOo=;
        b=0PLe6qgwhUK2LZyR0kkZWo4F1VRFAvsmxPfh5y7Lfo9vfZh0rgVo83hJU8W8+393FW
         aBXCazGRxiU08iK257gDkun4wWhOb+OokIxDMNq6l6vPg4KXBMys+gPAtXqbJCopqhxM
         r6kx2PueZ2CI3/ZlG/xqAuIqpMD2qR2dHG0apzP4OTR2JxmMXX5oJc1nH93t7R1lx0H3
         f08mkS/NmKwFXB4BnARWSYUHBTpErK0VuA07gKTiaf870Yrzyu2WjoxCDU6zY6REPFqr
         NVwNZC9ZGf7GEdj+5j/B1r8ZZEHckKWvn/D6zCwwFEfuBtntRNd55JQAKMbzw4Zs8Kim
         eMKQ==
X-Forwarded-Encrypted: i=1; AL+hErEZDWwqNkT8gyKxc9Rau4dqtHRDfB89/MQ54ilvZq7o7j3r0+DANfMQBfaurldctoOp/dyhpSQAslUBFWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFucGq6ydgxADWxa/0t1WS6nXsWDS4qF3lto4D2rRAh2I2LChGL
	4xvXXf5t1KTbIjB43SSjiDAxpUB+u7P4R7kkn3lsHsySPstBrwOLH26TUSzuKrzslGho2rcTwWf
	cyJ0JeaQR2AZyHrfZTbUVLEpiG3o4vaI=
X-Gm-Gg: AZFdTZdktD0rdV/SlaK+azC6jSlYr3nuZPrL44p19msGH/WeUKIRRK9qOFG6ssFeSGr
	g/Pf0jKyRGXpxNtwXlN8j4dLC4xqdF1vIYYbTO9jiqi2G6+xPJ2XHGyhzHiZu8mrYE/iE1YuAjS
	OKsr2ui1Y0v8Ig9ooLEIQdWsgdXOQPD6x+q40o5i9vEaT7GCvrpKcuSrLgdqF+kmpdR3p71WC5E
	6r0QNilU1evOvQ7gvVltMVYfTMkyAo2qS8+7LYrxThaBOKjYJ+mVIMq7oWHSaLzEZFpIBpSWM82
	4uJMGtach6WZowSfndpeiGiF54B+UWjoCaLxEDhfloNo2sh2N3Fipw7oxWYDrLLwi1pva4jL8iQ
	JRj5R+9HtchhcGyasV+lGijyP4OJU34baP2CEoYGguCnqGioQotAGpNtkG6a8Db1is6nbHuMgD4
	L6QdZi3xJPlJJ6G8M8A54odv3HZcHUufyRzawNHkbxIffdR1rqLUXrFXd+ghAiTwHgJJ0UAxWT
X-Received: by 2002:a05:6808:190a:b0:571:846e:6f09 with SMTP id
 5614622812f47-58272861275mr3688171b6e.10.1797593426536; Fri, 18 Dec 2026
 03:30:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102214201.55330-1-dennylin0707@gmail.com>
In-Reply-To: <20261102214201.55330-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:30:15 -0800
X-Gm-Features: Aa3M54rF0neUiGyKWAgnWy1mt6MLK3DJ9fg8EB2BUVPCMME88KBdlU28k7dSaI4
Message-ID: <CAGEkeHcOA2pcN4hpb+MZHUSuN8AXfMEsOi3KPFMGObJqUSwvNg@mail.gmail.com>
Subject: Re: [PATCH] jfs: allow xattr values of USHRT_MAX bytes
To: Dave Kleikamp <shaggy@kernel.org>
Cc: Jie Liu <jeff.liu@oracle.com>, jfs-discussion@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 2, 2026 at 1:42 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> The on-disk EA value length is __le16, which can represent 65535 bytes.
> However, __jfs_setxattr() rejects values whose length is equal to
> USHRT_MAX as well as values that exceed it. This prevents setfattr from
> storing a 65535-byte value and cp --preserve=xattr from preserving such
> an attribute when copying a file to JFS.

Dave, gentle ping. It still applies to next-20261217.

Could this be picked up?

Thanks,
Hungyu
