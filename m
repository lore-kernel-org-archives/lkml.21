Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254496;
	b=J3+jEAaSicgtd2J/b4Fc4YHj4kEiKo9mvZ0Zc0OlsRr+V32PigW9bpq6vvAigvRUDvHa
	 lticrOkKy9ImwqzqxNx6WXAHBeY37u8KgyQo2+77RaHkvBQf1S+Toa91OrZos1pO6ABs1
	 fhUj+D9HM8sjXOvo5NQGkV8o8E3tdsGmcz2JaRPOHpOxzPbqVYO9xKCQenjRP9qmUqP8d
	 32CX1e7WChHNujWgfX5ii8OH3RqerwNCKCbd+gvMM8MTDVEW6E0f8yKxFZX3eK0M40TRe
	 b/jU025ah2pRcx4Vc6Kyqk0JwUYevCVnRwtv7snCQy1RGJomZkgPL/6pSz2nEfR0vHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
	b=0/n/JVGtp8JJpSGA64wnGtK9E8tQzoKIwfsEdYeX46LGz98kCAhVeuVaby20669L8leu
	 CaVYqL5vedY9JO86HJhWyYPNyQprgQGYl6qzzF89OuGd4cFYKFzxNtUiAqQEC1y10ktW+
	 2+OWTyaqgrtTXXeu72tKnThICx3q9wdCLr/fFicnx40qTzlSY81MJ3CLO01YSufGl7I3K
	 tXsX3BrUqzD3M0xSUS47vjlTGLO4qBG1j111p67gxTLZtcdjz/b6NTy4uJhbrUehLiECV
	 k+iOOVfukmzT6lzCl2/MK9p+KRurTZas+af/XTnymStlGtFdedEnsvnAiK+8Mphcg0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54Atl0V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4F9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54Atl0V
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so9174091e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:34:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254495; cv=none;
        d=google.com; s=arc-20260327;
        b=Z6Iw5f4/Zo5f4r7ND8kmM3Emc1Fr0rdqzmhKPYcULCBVTOX+UsGHBvGnNTVlScGLmz
         osll+fBF/0+twwdO16YTUamYEI4mFdmoAd55MM6dMbGSGx0nvlkErn0kjbXXC1oYeMCd
         AKZ2bGdKqk4I/sG17x7KPGT8zIf/DOS0lsbMsr7XAHuUf0KAautzXm2aeha9bbe47d+Y
         sJ9iAtlwd01gfjVK9BPOM0+9pVheTdppSEA9d0gpB9zNe7UlG0lE+Qx60xcOND6BDfy9
         LMbXYYhh0bJbSGeWHoyXeAQPXuyrrp7X+kPVtNiXO2AkuOKDp+G5KmFTKKPvQbi70sV3
         3GMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        fh=Cp2LMs6sqSVtQdk61PV5P6EKRwycFKgTvS7bjrN6nWg=;
        b=dHvT5F8GbBosfzuXNbBwc2tlfQq4zYCNyrRGod7tXSGe/YUuVDyF3XlTWHe7CMDQBb
         LKFM2FUg+CSWdFifhw57gEi1ORAtUVkV2sJNykRraboK9mSNjPtGvXunzcjZ5zsBA1Tk
         NxPZ6/WwCaD5WGJ2Ftyuji2uiP0nc9V6A06b321iCCgA6rcRGpz486rgVCBTnMZggOQT
         vtcL49sjJrboCIDnImRJl4r3lJ4myA71oDQq5idQFhkPqMc9K4xuHPe/uwDRv1ajyLOk
         9cb5y8AlYK+DHCRzI31Y/8g8sQ+C4gVUDkdvZbI4cX7kiPTG04DqSmQN1eXA5pOwXQDK
         worg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254495; x=1796859295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        b=b54Atl0VyNw5BiNNa3Z5IivnhSl4fIsOCNKwrjvKal6Hgs/7TTrr1kbwf9P6JOrGFa
         lnlnGOmZHYtZknBM0Jk7tOHM/BXPe5hk9WnFpsux7qy4l+88X8n8iQMqHzH/1JvYYb7z
         bmUQNtoKNzs5Vtm9EeGhrkgEbgrMV9rAvnnWoCVvEo6w3eP1MIV63LXyYkY+cl6hF0Vy
         OOnniK/U+ypsyqyll+brIW9HtRq5dPpDB3w5bjtbfApOpTfcOdiRc0py5/j/GMA8kDZK
         yGC8ZjhkTJ5O8wZo+zKRSqWlS0N76NX8l259gRfis4wq1g7QjYP6nCbVTgmS/yUkVa8w
         v0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254495; x=1796859295;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        b=gYUUD1AN8BSRFMalKjlz648iRIEon0+NGpwM1IewrLRFNL7+uCc/ZCiIIT0jZjNOpV
         NzlryoAazStKr+L2Ht4ciuEneTXDzMcyGe2kETi2duWjzoKQOhNQc/iimxkItqxjRCqh
         ekQS4dIdjYSQiDbno1QmXNC3/lNguucP3NJC0Or+YltnNcqB2VxIRRTBDVhOxFTi5XUB
         ySJAQ0TQMo/7/9PQvjpwvkiVUL3fdhFVDbCPwK2RIFn7M/3arPsZcyJZoz1SquQd6BqD
         uA5MV+3Wu/kU30DVwohe8JRUMvGa/HNwvMZaWAl9PilZXckLchKXXbc0JpP96XhjxyLg
         D5oA==
X-Forwarded-Encrypted: i=1; AL+hErHN8/xE18g8tlps37RXdaEpbVbPQoTsDEgwUJBU7sk/GLj2Fartg1dIWJI82yo0i07rHpYQTQihESrg2iA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ns14vH7igvlfsndtTMrPh1jR/UAfRR871o/u4GDzMAs+nfGoS
	gQdBPVzOijichXMyNBO5UxrHlNTHeC2w4V7hbUeCWTXYxldhhmukHDrFP4KmRW0vQ1dID4MVMbM
	ShH1TJ3+0+liTN+LPkSwbBmIbCFFRZX4=
X-Gm-Gg: AZFdTZexk9RYzpWKSsPrj0ujuhRA7/OYMoHHgUwlUxQk4enE99+kKtktAzaxzzPeEyW
	h7dxC933d6gzkYH3l4jmYCaoSlJiF9C0BHBhJGjV1dDhjYPvnDFLSrspDUIgtlDlHj/VRULIqI6
	AFL31i3gw8kHFfcrvNl/HOHfmg9i5M2s1SkI3sgxbtxzZFpId829r3buH1Uv3w6ySWWKQpKrODX
	xEV4wnB6Zj6GU10t6S84JxC619SVdDVnU19GIzS+qmPLdWjijlSoL4OEDFw1LxglwqsFEmZNG7B
	KYlFDh+nuQk40mmFAgljpg+bV1drVa2ualWqa9kHU/pHoz+eUF4ro9LEVCTjMYlGoYnuVskzjIY
	obQQJSgGN3b0LQIuLMYY1srNScJFXonaalVx3+T6y8baG/Jzif6N0xKt8NhtlJWwKScYUdK1qyf
	dhM8GdvDvrhfV7a21aCQ==
X-Received: by 2002:a05:6122:1823:b0:5ec:3e18:a8fa with SMTP id
 71dfb90a1353d-5ee8af737e8mr30541405e0c.20.1796254494861; Wed, 02 Dec 2026
 15:34:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 2 Dec 2026 17:34:44 -0600
X-Gm-Features: Aa3M54qTptSAwpDj1gFVTGiYJr63_iiM3XYmc32XLNglWTnzmm2VBRHdtmN3L9w
Message-ID: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
Subject: Re: [PATCH ath-next 0/6] wifi: ath12k: fix MLO capability
 advertisement and peer association
To: hangtian.zhu@oss.qualcomm.com
Cc: Jeff Johnson <jjohnson@kernel.org>, Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, ath12k@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hangtian,

I tested the series on QCN9274 as a non-AP MLD across chips, which may
be useful since the posted tests are on WCN7850.

Setup: an IPQ9574 access point (Arista C-460) with three QCN9274 hw2.0
cards on PCIe, joined into one hardware group by a WSI ring in the
device tree, so one wiphy with 2.4, 5 and 6 GHz radios. I applied all
six patches to the ath12k in OpenWrt's backports 7.2 (Linux 6.18.60).
Only one hunk did not apply: the wifi7/hw.c hunk of 2/6 for a hw_params
entry that tree does not have. QCN9274 hw2.0 gets
mlo_max_simul_links_by_num_radios = true. The station was an MLD on the
5 GHz and 6 GHz radios (two chips), associated to a third-party Wi-Fi 7
AP MLD over OWE.

Results:

- Advertisement. In the Association Request's Basic Multi-Link element,
the unpatched driver sends MLD Capabilities 0x0000 and no EML
Capabilities. With the series it sends MLD Capabilities 0x0022 (max
simultaneous links 2, from the three radios) and EML Capabilities
0x406b (EMLSR supported). Writing 0 to mlo_max_simultaneous_links
and eml_capa_present takes effect on the next association: MLD
Capabilities 0x0020, no EML. The AP lists the station as STR and
EMLSR capable with the defaults, and as neither with 0/0.

- Throughput, iperf3 TCP, 4 streams, 30 s, both links at 160 MHz. In
the same boot with the same driver, changing only the debugfs values,
uplink was 2.15 and 2.16 Gbit/s with the defaults (two runs) and
1.75 Gbit/s with 0/0. The unpatched driver gave 1.83 Gbit/s in an
earlier boot. Downlink was about the same in all cases: 2.1 to 2.3
Gbit/s average, about 2.5 Gbit/s steady. The AP split its downlink
across both links whatever we advertised, so I read the uplink gain
as coming from 4/6's peer-assoc link counts. With 6 GHz at 320 MHz
and 5 GHz at 160 MHz: 2.50 Gbit/s up and 2.54 down (2.7 to 2.8
steady).

- Stability. Module reload over the running driver, six associations,
eight 30 s runs: no WARN, no oops, no ath12k error.

Side note, not about this series: with the station split over two
chips, device_dp_stats counts "Frame OOR" on both chips during downlink
runs (805 to 3,394 per 30 s run with the series; about 12,900 in one
unpatched run). TCP retransmits follow it. I have not looked further
yet.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

The test runs and this report were done with Claude, an AI coding
assistant, on my hardware.

Thanks,
Christopher
