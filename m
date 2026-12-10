Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796885085;
	b=5OuPhF9ESi9B+10ADm+lkJxLcD6zSJgd8vBHCH+rtJLBeUc1hNOQC4zUdpBEKtxFXjiA
	 fbhQ/PuL7ttqp+GxgJ1g2Ghzm1pOKpXcJ02nJtvqHwhD4vRb/InX0/YQvMrjkp3pnXdrA
	 0s2s8izM2Iu1vsxpvMkpB7erQCPhxvJVI+p8KxEIVbN8SEd9umbwXCqARoNzRY9QcGysY
	 anRnnSD8b+iWuWpIBVIO9nEC3gULyOnb1Ffs3pBmdPyDmXLkoddz3bx+8d9ba3IcTmu+H
	 YvlpTRizfbYFh8Jv09vcbV5wgT3RO5QDCJk24sgir9vXypoR5+Ty8LJteLgyqRHZGnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
	b=nS1PWvtfpA4ZCjsY5+2W1XvnESPHbFT+C384WznO/oUK59+DxW/YGPDhxj6ukZRtd3O0
	 DykMsvvdbGXM23/WPahSEz6b6lfRArZdZwypSFahaP7yVoSFQr2cOTPUpwyioInGxEtqd
	 8RQ3TRaW05+RelRQFdpztTai/eqB1gT0HBzAIy+XjT4AVU6GucLNzN+V9Gg8tXHF80Ju3
	 Wwsx/hBXHuCCi/UrD9G46SFo6zAXrlubT/iV5lbrgTbGYW829eBpaWEXeUipyEmbm+B5l
	 +dldt4JFlBjUMnq5HG2SDEkVlMB3IcchxZT4eLs46lHDZPmAPPyxvnjLk1JoKOLavIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=FiH46Hsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCEE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=FiH46Hsh
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55410acdb0so237084066b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:44:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796885083; cv=none;
        d=google.com; s=arc-20260327;
        b=WbaO2HoJZZrhitVsB2e70agGl/ND+b6y56Ng1shvU0D1+nqUdnXW268LxnUCjTHYOB
         S9MCbj3m5CthrRYDkUoCCZG6QDnlBo3NoRqZLAH5GkzAvcSVNQl0TcIeIphuXonfcPlL
         ejwPJaT5bVLohfgBCgnG5V/MDpqVFSzNtJo84JNaZj2bolKA8TRKNHHA9Wz5bGfSpHdQ
         ALwiYE1yQY55oKdWRWowscOZ3oRLtt06RZTcABG9qPXT9xWjfhPUcnOa+fb8OKqTj+kj
         Bl6zK0gy4vgJCZ7P9mI9+Gz9JiR9dogiWUhgKgjpDzg+GLHasquJwnk21sqJ3NSaCEdi
         Wivw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
        fh=Emp8LNTKGT4PwdaT4RLrhqLM08ufuKeO0P4hLgkGgDw=;
        b=SVRMw+9kk7+aAUEhrZy5d7YMeCCtZ0nsXj4UTjqTVlhfk4YpgsFrAnoe+TJGlpn5iJ
         qcjAIZWUWaTGXuidSm/WMlV/GZSRzjzPb6+oB4KnqDqG5QJcpFWB+VmbGRVf7R8SqKzI
         JF4I2gfLrpUx/oVz5HajN+aT/eSDejFmbvgjb9m142brUA6kq5Nefy80nM8LzgaFMH/K
         +4oBb7W+2SV04DQaOijvHdpYOfZ5y1VUTkqdr3EoDoDEL/TjxP/rp9ghEgIQqZTC2OlY
         C9Xr6LpUFPftlMQmsGgoS+q/YD3fmqEICP6gQexVMiTJ6kTDJDkLxqrXeh6vKxddAMeZ
         wjdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796885083; x=1797489883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
        b=FiH46HshDyUC22oYOLAlziUpMHQuMBEFI6SFru91r20j6Zu6iWJuNXu4nyi/a2GKUH
         Z4eArTI0xe3QDc1qbLV74l+zS0qfhbtC1GUMCExYQ1T2VoA99eOfyVJCx21q3SNecg8x
         GDdH6AY5nC5t0+7Qy+qwIDbt6GXcUNgBw2sDnV/80c91O0EP3lBevQKBwu8lwMq9Rofx
         4LmS2C3t7If64xhPEua6d4CIw/KYTZ24hjiOwoVV7AS4Zj7PBmfXsD6EgxkepvjAcmIm
         a38FoDKDWaBTUMK8WqKPuDUSs/acJiEssLRK2DtShfoxFOqOGZcluhiEIUEMiJZklS0N
         Skgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885083; x=1797489883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
        b=TxzBrCcH0gb0rAW/jxipLxnNVddYj675Dzi7M/Dn/J+OwvGIa+pTjmsuqoSEwoIiga
         a1vdp1U6si/47LEx4s0f++4DFmZvWvuBfz67TcvSwFqluYlhgjWVGFqsnN4nDkuhWyv1
         phJPwykFVwb8WQGhL425Z04PS1UJ13HGsBmu121GUYbLkpkby44AquO0YOnQfpUkfWZv
         nxwcOsqKLo4mCklP5u6oNzfumncWEqYPHAjjXKHqveNv3GBZ6XO7Krr7U0d9Ve+79SS/
         VemPkho6P02NFJ2DPUMT4iPtxWwd0bv9079hxpS9Ky2jD3aNYvGnYnMYvaAt7WL00dT/
         ZKwg==
X-Forwarded-Encrypted: i=1; AL+hErHGmDKQx+fy9L3khF/pr18nnGKr2mIt3iwI6wH8yTcdCbyV6sF57Fsg2yKBKHJVZ6XBjZTTTDXq4Fm6HuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpmPTKVw1DPokjHqUz/P8W98tGDfqaNFg02WWkIiVPH51hlPui
	2Pb8F8++pEU2yUax6uUYSpvUJ0aaz6psMIuqmMvizs8USg6Bpb8ef89KOW6AzIt0M6xImzwW4j7
	huIgcbvV+ZKILptOZs/35L7PDfRb6VsILF68QhH7i
X-Gm-Gg: AZFdTZdKHAAhyQqmF+8jZgcwkT0BJY8N/8j9WgPgXavnH0tgTOhx1mQ8hZoN3IVJk43
	GpXpWCJpiN9qwcc2ENs0lyrLunsbsC03jHdOJHTfEFRCkmtTdhI90zj8+xBGrVSnzsG4+ON7C5u
	klycidvMdRfpopTxusmBmjK/Fesyrhh5KdKrlu390iFFm/nz7hdbguAR4IfHeN3wHzL8iOxSDHO
	XZ1pvfkNnRQVPNdGtl7ogPcxzDM6+o0Z6EeUhk7l+QWGgm93Rtagiod9rKWpGeZsCJRS0AL4DM6
	cOyBy2ia/z/AL3pQg38ZdZ+ylQdOlYwR0Ivvk+qdiOV4Bs5g87Q97Ahly1BQlWXEY4tKHv0G2BK
	bav6zV8oseX7JeeHdspONrnE+ex3yYVXfqrPDgYcafRcPTdQ2kw0BAPHLzYEU9wlWXpVw44L1v+
	/l62KrVIPrmMl+1pcc8rP26XV3iPIug96i2vkd5uDkYyX0ksB6c06r1w==
X-Received: by 2002:a17:907:2d06:b0:c55:5775:2705 with SMTP id
 a640c23a62f3a-c55961e45bcmr372814366b.49.1796885082912; Wed, 09 Dec 2026
 22:44:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com>
 <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz> <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
 <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
In-Reply-To: <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Thu, 10 Dec 2026 15:44:16 +0900
X-Gm-Features: Aa3M54qm6vr7OdrFd83LbCEHNkwuAItNR4Ge1hAiIOf1SdCAbUBIT5KEfQVCWbs
Message-ID: <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: David Heidelberg <david@ixit.cz>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Fabricio Akio <fabricioakio@gmail.com>, Tawheed Makhdoomi <_@tawheed.cc>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Thu, Dec 10, 2026 at 12:54 AM David Heidelberg wrote:
> I can confirm WPA2/WPA3 working well with:
> [...]
> # SHIFT 6MQ
> qmi fw_version 0x2009856b fw_build_timestamp 2018-07-19 12:28
> fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL.2.0-01387-QCAHLSWMTPLZ-1
> [...]
> Didn't do the mfp firmware-5 mod yet, but generally the code now goes
> mfp path with this patch, so I would assume it's good.
>
> I did the testing with mfp firmware on one of these phones and effect
> seemed to be same.

Thank you. The SHIFT 6MQ line matches the 01387 wlanmdsp in
linux-firmware (same fw_version and build timestamp). As I understand
it, these results were on sdm845-next, which carries 1/3, so PMF came
from the driver flag. Which phone did you try the mfp firmware on, and
could you tell me the file's md5sum and the kernel it ran?

Meanwhile I tested the shared file with the bit on WLAN.HL.2.0-01387
myself, on a kernel without 1/3. This is meant as the 01387 test Loic
asked for [1]. It ran on my comma four, not on the db845c or axolotl
I mentioned in [2]. Setup (10 December), steps 1, 3 and 4 of [2]:

- comma four (SDM845, WCN3990 hw1.0), with the board data vamOS ships
  for it (board-2.bin unchanged).
- Kernel: the vamOS LD-7.2 release kernel (7.2.0-vamos-7626c37).
  vamOS 7626c37 is Linux v7.2 (8d3ae59288f1) plus the 29 patches in
  its kernel/patches. Three touch ath10k (MAC address from the SoC
  serial, in-order rx A-MSDU, SET_KEY wait); none touches firmware
  loading, and 1/3 is not among them.
- wlanmdsp: WLAN.HL.2.0-01387 from linux-firmware
  (ath10k/WCN3990/hw1.0/wlanmdsp.mbn, git blob e044d8c2); dmesg showed
  fw_build_id WLAN.HL.2.0-01387. As a control, the device's own
  WLAN.HL.2.0.c10-00459 (not in linux-firmware), in the boots before
  and after the 01387 boot. The wlanmdsp was changed only by reboot.
- firmware-5.bin: the stock shared file (crc32 b3d4b790; the device
  ships the linux-firmware file), then the same file with mfp-support
  (md5sum 7218bcced78fedb354472ea6c6510539, crc32 eda01cc5). Instead
  of the reboot in step 3, I swapped the file within each boot and
  unbound and rebound ath10k_snoc.
- 5 GHz channel 44: a WPA3-only network (SAE, MFP required) and a
  WPA2-PSK network on the same channel. iperf3 to a wired host, one
  TCP stream, 20 s per direction: two runs on SAE, one on WPA2. Then
  10 SAE reconnects, each timed until "nmcli con up" returned.

Results in Mbit/s, in boot order. SAE is the WPA3-only network (PMF
required); reconnects are the mean of 10.

  boot  wlanmdsp   firmware-5  SAE down      SAE up        reconnects
  1     c10-00459  stock       12.6, 12.8    24.1, 19.8    10/10, 4.7 s
  1     c10-00459  mfp         237.0, 242.9  243.6, 251.5  10/10, 2.7 s
  2     01387      stock       13.7, 14.0    20.4, 20.4    10/10, 5.1 s
  2     01387      mfp         250.0, 242.7  248.8, 248.5  10/10, 2.3 s
  3     c10-00459  stock       14.5, 12.8    25.4, 19.7    10/10, 4.7 s
  3     c10-00459  mfp         242.6, 243.3  251.0, 256.7  10/10, 2.3 s

WPA2-PSK was 236-256 Mbit/s in every row, both directions. No
"firmware crashed" and no WARNING in any row. dmesg had "status=30" 9
times in each stock-file row and none in the mfp-file rows. After the
rebind to the mfp file the regulatory domain was global 98 (phy US
where I checked) instead of country JP; WPA2 was in the same range in
both states.

So on this device the bit works with 01387 as it does with c10-00459.

Tawheed, thank you for testing the same file on SC8180X with
WLAN.HL.3.2.0.c8, and for the Tested-by [3]. With that, the file with
the bit has run on 01387, c10-00459 and HL.3.2.0.c8.

Loic, Jeff: is this enough for the shared hw1.0 firmware-5.bin, or
would you rather see a result from a db845c or an axolotl first?

[1] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html
[3] https://lists.infradead.org/pipermail/ath10k/2026-December/017643.html

I worked this out with Claude (AI), and AI helped me write the English.
I did the device tests myself.

Thanks,
Shunsuke Nagashima
