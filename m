Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675057;
	b=VICEbOPLXjuKaHvkQ5DLFYjI7B23f8Ucu0lxVZ7w2Xqh1BirGMGQZ5Je5Qu+aPMKj4Dp
	 cWM4wh0DBuiX9CSG5LA664bil5LhevLEisTS0sj8dvZuqP8gnu7v3nHY26Bf+ZB/9asz+
	 JIGUEY0qrsN5HqWEeOlgGsjjEAHE+zINPfFv9YSlsCF36ezTi0GNJ2R/ZuM6++wezy06P
	 ufI+2NfwYPURYN0s9iVLhXZS0a15owrlH9vgms1o9s83Djbxj4UGMJLaiDN6gkI4QAmKJ
	 09eA07cCp7IJ2GGXU6fI8otS9cJ2YwMWNBHZefCEm+JpQUHMAJEAT6NU488dAYo2ZtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
	b=T7K2u58a+zZbWyL4pamKsqB+3DfHD6KXndAMnbRrwUo6W7GFKpHDd2JmC1x7JN+b+mwr
	 Cbmj7hXpyk9mrz0p4ODFUDk9gRBmvhfE3OEKcAZHytG3O9FBr3yxmQgPYH94/VoYhNcpO
	 51YkVK8n/k+GEWz4VuqPiyPAPsjfF8DXglMHYm3ploQS7X3Vlwabc5DBpgGlw4Va7Gpiw
	 5w5WwLg48aBltlD6r31hLzlrnT8lzs1qGdnJTRH8z6GACOMWYkvylp0Ff1YDsQkLB8q0v
	 xwpUFb7no8Fk2cyfi67gq+tTmjziiyAuXXoqTbYhCpm5IrcD01WKdkhb+vEat73mWuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDVjQs6f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEDF606A689
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEDF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDVjQs6f
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d5e645d1so20962667b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675055; cv=none;
        d=google.com; s=arc-20260327;
        b=j4WR7r7FK8eHROIP+7Ci1Dcdz5bOLN/B6HKN9XDXwLeHt2P/b1S2jpS/rGLrnf7zec
         WlujrRQFvxtl3+0PP3w/PAc8ijSXtf7x5FcT08YTcvmEnNAIfeavNY4td1Ktu6yCX0B+
         64h7f4lvrSdonRcGi6rn1+smRxtyjwtLA2HZ18q6F5lYrwD7tl+46kYqWSDoTgDCUPfm
         Z20jcY239XfClNmbcHNNgyoZ9gxEbXheBTbFEfv15782Y4y2vVwTVgtIjoHPd8nl0v8p
         KVxXSlng8NbeS85tr5O3DTCpZ7bk9TlFho5dqa4mLRoD+zUCcrfux32FuoVcrN/n00BD
         eBjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        fh=Wt9yCwU5GfbMaFwyhr6KKYU70PsPY/tRGM2gc9+wFuY=;
        b=RDmt6r5xA1MFivp/70feafBJHId3dTCzOf74w+5WR0ji8rAW2dHBPa0C/41Bb/ALcj
         8x8D2yPjXfsnT2adbC7Nn6pC3xfWczSzqPgA93r/VleEQG2RT6/P3j78x3LgGQrK+vu0
         9F+3wJSETxtnWAt2VHS7C0m6NELAjaPNIDW2HTvbGIAxCas0ipWFDzAlk3/+7Z5Ce5Jl
         yIZjMqiTrBivIUm8h8KHjm+O9YhIOTPhVp3E3M4Kzts2LwIcgYsrAsq85Evdy5NpVPwK
         DbF651ZWnSDHSJtyC8VoeMyngTEQlbCHyWjDLWy0VvKb/6GxW/FqtpnhMkCP/kYunTd5
         Huag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675055; x=1797279855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=SDVjQs6feyMNcwegFYHADSFU11RIeEnV9Ct4XsXjErtBTROrkhomdbDyfudTogCRlq
         8zf5qYXzLaGPx5rVrZ73jc8dHaMchY4en5NkJFir1cuyWOxFhT1B2t6blaq8QgozBRw3
         4DfD5NaTbvR1aKO8PSWECUcmoUYVhGFd+XpjtKb8YF1aP9bvDEpiTZ03KTTlwPYdP02Q
         YIurm2TB7Vz11KyqPoNirrPT/6LojdYPqU2vt0131qgfdoeG+IQQpCRysLyZVAcBxedY
         nW1ATuMFXVlaMOz0n8e3zL2mbzScd8PFLYapceUjkJkMQL3Vb/cqr8NQF06sp3Bk9wvi
         lbuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675055; x=1797279855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=PiXSnjc2O5r316X9ykVOu1VF7/EJ0Q5NBOxwEcuqIb0wDXEll6ZQhIzmvJOl2WVFeB
         Y7rxT6k+cyA6Q6N8AK5WDKTqJuuw/3zJWsKVTjyDiDijGSreLkTWEKSF9YUd0FGXWRXH
         lhoMo30GFa19NsG8jyu8fIKXeMssLRrYn7IQiBnp7VYeMFGD4phTYXjDR2yP+d77bv84
         VVd9S+TWshz/Zz0pEOJgjWzdGC9BUDKE3fNuiwOBljXdANpCaE7eRlsPpVCb05Q/WbbG
         FyxI/8Marems2q2ucyc1oqJaUcVIvcFwBFl8FzZQLLD/o4Nqnt7sGQg9d8z3WOz12rGV
         EAZA==
X-Forwarded-Encrypted: i=1; AL+hErEpqJmBhjC9cNiB1P03+tSVEzdX6/Qn7ppdOwiWEC0c6QquAIt9SVsEqy4nleiXwmqxkk2pfsLF25MqEok=@vger.kernel.org
X-Gm-Message-State: AB4q+uENE+Ju5L7EQTndUC1BjCXmdceAMlOw6BvGLFoIm9+uO8ZtD+lH
	DCXO3l3oX7PUlCWoSjkluCq466LaBAX2PfhQ2ZkDYb7MkveBIRL5b6t1v5sqlqVQCa6w4d6Qjmf
	Lxypy2a5C/c+fYzDegOlUQKDQM8tLFy0=
X-Gm-Gg: AZFdTZdGllgggyDGiO0aFHKlHtFJAO9fCDaI0EfPFVN/+X8U8G5/yBavWlx0sXr4OcY
	F1ksJxjgjHV9twMw0nE/fQPLqJtmmz591qCh6jekiunas0cvz6JD4DdQg5r294bbvXyHTP1sbg0
	wFRuv2suIgoUHRoevwcmkzDZAAJos/IwdUPHomUhqxSFnbtwJ21zHNcm9IO37gVsx0nDsEzGkU8
	yFyhST5br6BjO10mFV2M6kWjBmITjm2ts4LfDTgeEem6qVS6lE2LhUOh38rY9o7HAb+Ns8wOIKk
	jumly2BHIeEzGAKXVWhMuwhCW/DlJuU544gKsB67XNJhhipYMqrc9TPBIEq9U5GeJxf5doEdk7u
	sDDGNRMjF/bLYD4O3Cnz4LcNCiBD/KK9Ky8HpdYmQfqS7Drssb/cV7ps79/GwZvDhgWu64XTVO7
	XThTi47Dk2UM4S7pItNG9aClxT7Ku3+QoomJvooPxTAHgBF1s9tPGT5E3TXkaATJuumAglGUg0g
	Cv35g==
X-Received: by 2002:a05:690c:d17:b0:8b5:ede3:ef27 with SMTP id
 00721157ae682-8b660dd8f27mr43063607b3.62.1796675055270; Mon, 07 Dec 2026
 12:24:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:03 -0500
X-Gm-Features: Aa3M54qkipqkbWHTd-ps54JdUG6Wnuy5siaonkeP3lECBg8DhbhykoTcXC9YnhI
Message-ID: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee.

On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
>
> Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> Cc: Alexander Aring <alex.aring@gmail.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> Cc: Chris Lu <chris.lu@mediatek.com>
> Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Ho-Jeong An <tedd.an@intel.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> Cc: Kiran K <kiran.k@intel.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-bluetooth@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> Cc: Sean Wang <sean.wang@mediatek.com>
> Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
>
> Lee Jones (10):
>   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
>   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
>   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
>   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
>   Bluetooth: 6lowpan: Unlink devices without allocation in
>     disconnect_devices()
>   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
>   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
>   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
>   Bluetooth: hci_bcm: Avoid dereferencing freed device in
>     bcm_device_exists()
>   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
>
>  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
>  drivers/bluetooth/btmtkuart.c    |   3 +-
>  drivers/bluetooth/hci_bcm.c      |  22 +++--
>  drivers/bluetooth/hci_qca.c      |   2 +
>  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
>  5 files changed, 120 insertions(+), 86 deletions(-)
>
> --
> 2.56.1.915.g69d5ec7298-goog

Sashiko flagged 2 problem with this set:


--=20
Luiz Augusto von Dentz
