Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987061;
	b=dAjcqwr2xciKZYfI/k4W+5iR85lJl2+gNIcft7yS42N8pyvpbt2lUbf3Bd/kDhjeVZuv
	 fkfpoamVjJlIjOo86SGRhaM8epSm9MtHDpBek1yKOobYUsSNopuL+V+Z26MnEXOsaIYs2
	 FmQQb6Kj0T3oMTe08D7ixN5T7XEeh4EtdP9uW7dxaIoVQFr5CpVoq4OzcWQg2shoQFbL3
	 BC/ohxL66hwbK0rX131KG7UiVWw9HcWJJ/HXt5JAks//6xxUnSAfPDa7/nuGyayb4kMFU
	 w62ULHOyaeemdgscQt9v9wd4BmbxsDhtt2AS484MDC0xl/WIQ+NJR8fKHviVEnuHqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
	b=TL3Rqe3glTXroCeBpBV35rkv6AABpNR2JpA8hSCdNsasCgu0gcN3yud6295mVOibGScg
	 fyy5SAF5FPCb8h2pP5wqF7WNZk8TWsa9VvNzxD1cSzSdMJR8sLof8VRSpJmpswqR1uApj
	 A60Ziu8bI0eHoTKozt/ZDBVJdsNwhXAGBdvAe+yyvzeJIrZByOJCYxHblXAFPC9ILQrV3
	 Yu5AiMPISTOlGvwmsyrcKKK0g2RmqNjOklyP1Z4pAk6GmvE9ivnPJvixX2cB0cVahTmbj
	 /8wVG3O/kWBlKAOR63Ku8mRkgjxaxwFuEvR8QYVb33pIfEjpZMtvCgCG4ZN+FbZtUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C16606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C16606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QI9jeM5v
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1492032166b.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987060; x=1796591860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=QI9jeM5v9Xx4YGUkESmjsv2K7oJaQPHH451DOH/TZu/XYgLzFfMw+LN5/FeozUIcPE
         h/8EnAOO2j6sJxFEKW9CamKk3+MYWKMKa3dgyyb+iCJBJ2/lefT8wA4AiQwebSn3gGiU
         napaX7czDKhIMjtP4xdfZp6ifFe3zuu5D4xq+7JIgSBcmyab+Oo+NKWPCKutc+hDMzzR
         3UCjY0cLyIthquu1LPQ9lM9JNtr1k8/yRRAcgqg2yTAKYzfm5yBQOnyQaFU9RYD41f6q
         PSK2MgfoZVEa9hIMgKrFWwjkMbDifGp3nV4s10Z1u78GhcC8nLHWBIxOlmbMl7ROxStU
         GOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987060; x=1796591860;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aCZUGHg24Yom94hlnszRW9QVWqZSS0CHruNfoZybR0=;
        b=wV3w78Tl0grFiyW4LhmRSeN/yBawlTsRJwy1xrSneT8VF65AWmBBjZK0jMHXVRI8xI
         Yhe/Huk61/QMeufdRDGyagybBn6H4k4I4EYzJVVyfPa7l7FToIqtrhFLU0T2gKX2gWpG
         OYMZmbRZg5r07c70kc4lmCU5i2QXj/TioVLijJVJGsp4l6sEC2esshmyrj92JMAHVL7N
         CGjETiTWtA1oXbZM2/EBly2f3GLHMJ+fBz4ikOsIQZSAbCuXzrqQ4tkbKDTUDlN30KaK
         1ZmN6i4xXblq1/rIq2X3eFnIMiLd5Ip3TBK7+XfU3O+ttEch2pE8uIxsFQQL6zz0Rnbk
         8omw==
X-Forwarded-Encrypted: i=1; AL+hErHtJpngOD8D0xisYSYpy/NwigTSVN++xBvW4OfhDeDINhoVYuUQcXLejuBAqKTF8qbes64MobeAN9BIkdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eYjj6OAanF/saI+EXJV6c/Wa+LmBy1n7K+XUTm5FdUzbh88pY
	QeJZGMqI383FL6zegknKlSZ+iSqv4yDeD6GnyOIHM0ibc/SYNC7vyWh2N/BVNzkMuQ==
X-Gm-Gg: AZFdTZc36sG0msJuZsP9dU4jRcR/PvK5bfAiT3FjsCEijr3JVCtrsaQvsy2iBUN40XZ
	gbwdtgLgxqvvJEkTiLVxzQM/cAmJHm2YuPhzmkkn209Nuu8YOON45xcaxmOvUuG10mOKlSoe5Aq
	U44ryxUQjI+DzWvVb/f4BeW7EkezW3S46KIXOtkTszTNV0uC6KuG8mM5imFsRa5HFaXLVRVgQ1x
	H4F/M4MZu5ZEXMdOuxjYbagdyVnQiNjV77ieI8go/xf9wotLmuEivA86uCCNrY3TXqFOL/DZYmT
	3wkieItmzTWQqn3sha3xBGu+F6o6g0H/LwdFxLrhBm87I6yEfgdOHsceM/sv6tOkMwoyMIHXeas
	5iMvJUirAirBzI3FcTBFt3PwJzoagB40912dJXch90LYFHhMGvyFxpKcnKdulEO7j4nYj5s5/++
	kZv4Xr0EGJ9pvAmFmOzu8J6WOMNiRQAKAI739vLVJwpCBUO4xlf1YPqYbH7TE5tUazgIY2l7GcD
	tBYbBG9tQezbdwDNKr1VQDkZGsKVzJ0kXKaXQ1t0h/Js1rp0dxIvZQOq1KeY2fU6q09PhbfYbyA
	hXnt+Nso+be3DqN1O7RDOM433mmFSam7uePBex13PBFzuIaqPvtaJ/60/IxskftWK4g1Fj4fQh6
	nObj9CYszjeXfBvuCa/cGZOKafcuV/K0RxQDng69cP2C/bskvUKqhK+oRC42tPu2aEae2xofpmp
	IWLFxzgv2EtJu8IZokwtfcRiDhJ6dXtJUDvZxh1deZx6K5Hb0uhzAG/a0TN7iuLzm4Ho6lfmLSM
	FQEDgUcjcfT5eVpYwsUOB9FpV3mXHfxEzkpxKsXWFv1OS5TiddHE7w5aYnUT2ejMoBVh7ZZ1TKO
	zDYJTyvCIrwP
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2571198466b.34.1795987059515;
        Sun, 29 Nov 2026 13:17:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1070869266b.81.2026.11.29.13.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:17:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: george.moussalem@outlook.com
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jjohnson@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	varadarajan.narayanan@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH ath-next 15/16] wifi: ath11k: define userPDs for QCN6122
Date: Sun, 29 Nov 2026 22:17:37 +0100
Message-ID: <20261129211737.3072047-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
References: <20260923-ipq5018-qcn6122-mpd-v1-0-86729521a75c@outlook.com> <20260923-ipq5018-qcn6122-mpd-v1-15-86729521a75c@outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 23, 2026 at 04:05:21PM +0400, George Moussalem wrote:
> On IPQ5018/QCN6122 boards, the default mapping is as follows:
[ ... ]
> Root PD +---> User PD 2 ----> QCN6122 5G/6G Radio on PCIe rail 1
[ ... ]
>           +-> User PD 3 ----> QCN6122 5G/6G Radio on PCIe rail 0

This is only the firmware's fallback, with reset GPIO 18 for userPD 2
and GPIO 15 for userPD 3, used when the host writes no userPD boot info
(SMEM item 507) before the rootPD starts. Nothing in this series writes
it, so a QCN6122 wired differently cannot be described by any userPD
choice. In OpenWrt's qualcommax DTS, CMCC RAX3000Q, Mercusys MR80X v2
and TP-Link RE700X have it on PCIe rail 1 with reset GPIO 27, and the
RE700X DTS notes that without the record its QCN6122 userPD stalls in
the firmware watchdog.

> +	case ATH11K_HW_QCN6122_HW10:
> +		if (userpd_id != ATH11K_AHB_USERPD_ID_2 &&
> +		    userpd_id != ATH11K_AHB_USERPD_ID_3)
> +			return -EINVAL;

OpenWrt writes the version 1 record from qcom_q6v5_mpd's ->load() op
out of a boot-args array (your "remoteproc: qcom_q6v5_mpd: add support
for passing v1 bootargs"). Here the rootPD is booted on the first wifi
probe (ath11k_ahb_configure_rproc(), patch 3) and the record covers all
userPDs, so a fix needs each QCN6122's PCIe rail and reset GPIO in the
binding and one writer of the record before that rproc_boot().

Julius
