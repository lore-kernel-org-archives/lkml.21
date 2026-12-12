Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102784;
	b=5mrE64kwy7AgRfk4jtdpC6zyYB2FF/o5ICeunP8e+yubSGx52o1yvljFb7k56QEQ3Cjd
	 QX4CwDW0y70zSF3wGTAwlZs9a4/BLmGm5g7DMtxT9y4dXB110qjduJw2eVXxve5sy7yIM
	 Fqzv21P04cnuhcu2B3RXA0TBWVjATdLYrSl7anXOpysCf6xYjhUAmffY5J8iuE0N8/lgR
	 ETAd8PKBjNPmcfGdz9ganQT1dO49ZIKFE+8r5XX6ZHzaxXMJlZFCAygJsx50i+qLR/RWC
	 djb+sJ10tIKmfSR0db+H3DDdlg+zwwjCrlGFdBSg/hHHaEu1Wt06xt7vC4jkiPWc4Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
	b=EAsFu7s7haOqtcruQVTbDP7B/m+re/eyAzkJKJ2OBAY+VR1aM6s8kAj0aAiWRNv3DiE5
	 /RIcYBO5vh4U0UE/6drwTGwVuQZxaUMJZZkeK1Y67+swwZlCcYKoMkc1AQJSppTssAyVz
	 5UlAGOWtunlZhxVU/V+p0JQ9ym+SFpZc4yrhRQ97+yDgtRJG3lcWgBF4IKYWXsx1MB8Ov
	 0URZYLNc8nfGa9zE9O1Jb6rXscaUz9qCvR1sFu6oQzq32ZIsdCe7rwYAFLIsT6GoUhjtU
	 fFXs40Akos3awnfddpw18XQy56NVDGyOUKfBBVLZCMFlBARISDKjLO8215Pv05zAkxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upUhXZyL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE50606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE50606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upUhXZyL
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso15531357b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102783; cv=none;
        d=google.com; s=arc-20260327;
        b=fz1+LwS48jV/1XL9/SFeAifChskAiC26NLpMHH7KaYWLLzR6MlvA1obGV3SZqxc6j2
         bnGXBDfE0w69LYhtFTT8ofP5a5jHoCT+sv/XwSqyd/eAHyP3YNfzcD0iBEE1hbqSC1EM
         2FP9bjJv5urZLeTpGCWjxaODkIHww+QU14OrPJR9m3aJadVUF/XYfpllw74fYLwpyzPg
         UCm4uOiIPai+Dhxb96EEi+tRthXq+tapNqdyRWVsENCskmtNgIe1NAEbj+AU7L5XXMK2
         ukFLgm5lKdIHs0UIn21O3cK+hrXRHKvlvrGcC09wT/n/0Koa2nBG4ywRbngdXswX+xie
         BORA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
        fh=GxDxYrWhqJcJabZTnhmoz529bbWWr3elFFLbK5q76i4=;
        b=hk9N13+rQ9OugqKUUe/RCxN6QM+TF9b2cdxGBoOvhOgk8plR1Mr48/USDx6BjF6iPM
         JpN8J6fZjkh0VjPmfVa3OQzwbrXyiceupK9+KF4Z213gMxd1CuI2acpubzhlZFz1yxNt
         ZaqkU/zQD21qZEmpVss+Sq14lSmQRtkZbdU21oM/PcDGHRXlR2rBsm8ljGTPaMQVnFn4
         U/uzjaHdrw6yQs7mOC8Xe5uYtq6sUEelsm8e/4hqCVag5pXD0wtd+CuiiXGLM/lUctIi
         OcZwx5+mgKfcX6u5IGudccXvNSZ/QWfAcuHf1ATyzSaXdVXu0i3VcbB7nqNgRXPLiY/1
         E1ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102783; x=1797707583; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
        b=upUhXZyLzGIiK12jQ9UVkaT9XJ+bNOlhOnJynjMG3CT3ZR5tSZxa60NphrP/f4bMhx
         M4g0eC8eHa7HUP55W/Rn3aitFO8D5/aJ7sfstFsqGvKSISxgjpMEzeyGJWyyj27nsA+0
         7xyqIaMz5jQ1gXgX/3Q8GB3G0OWEve733s3qd6s1fvuM5EbMbD/83Y1zH5wSJDenA7sE
         GvkTfSCZOtbkzo4pFLJ2WKSO2nDx8Z62P7RMUQiTDjr7iTb/e3TJrsIhC6mzXSvKHpI+
         OzM+dQpuJj/0htOQRjV490/JQx9UkeesA4dev2oAfYrPJKufQJMXhQxMnWwjGcyd56aK
         y4XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102783; x=1797707583;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
        b=k6pczOU+VDBCXYjBDV1XSYsJuEX7fkhgRe0dwEH9yXdrasJ2+Tb+ojUuch9GNaCJaS
         jTAYuo5DBfdoA5zBWZEic8v0ZHMOZsTdyQ7z32L7fuU0OhQjEuZb8ssy/0BmQMUic5Fs
         82fwfwjKC/93Ympc/2cmcAzf5aShVGCtaObZcEBRW3Il7gakjntp4n6nmPIsL16XRxxX
         Jlu6zRoBHy2kq/6xx5BDFQLdm/zLi84axt7/1aM5xZj0PNA8B67ApoprsJBtICZwjav0
         XAf4ev6ANYqdve6IZb16qNncWg1ZKZhDZGdNNNGtg1f9FXnlDZly/HhZ1QBkbo/Xk5CU
         HAbA==
X-Forwarded-Encrypted: i=1; AL+hErGPx6wnWqWgjU2xXp1I1zfDKJ97bBUCnBcyc2t9gJtn/XYcPPYxlEy+kXu6KX74ghX2d29MM1F1F8NyaRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUVkRqVJHkLE/75GsXDAQgFyJEwqsDV8i8+xPlYQe0pcaj1+OR
	Ey3+be5VM3y+9eTz/3/q5SO63PdIdvxubJF0/vzstfI0Z1j2MlBi9Cp/TcC2zu2mdcPnb3v93k1
	oez95Wgkih7RV5zlASui0UW29EACKrhw=
X-Gm-Gg: AZFdTZeoWTaUYGk70C8K4p69vpppXxy6T1JKYfRgiFpZSWHLV46kz9QNGSD1llR7o1+
	eVfBW7DuPwHEtDUx1PwNwEvudzJRZvw6vtC25IYrllD0yjrVsCOULeoCL+iHUFOCYAvdwNx/iSF
	nWB+Mdy6nVmdSX8KVZe2BS62KaSfTvemAQukL+qKVGqkzDT9kNUb41U5sLShqBeDjB56rkDNkwH
	18ELuK6XU9rMTvKOF0zuBw1Ky6k9TE+iNHVrk8TbBMXPLkhrT3foaH7LasaPpEMXu6CjurPduEA
	mZfA1pc6soVZNktYjy03ahOd0MBggJzlYnSwcwbl2i/1VFRiusFHFOZeXnxZ6TLvPtfuOPl+EYt
	gwyeVsedZNj3aLE9XTV9vQJW7F56zIeNXoi1yU/XuuxWfqGoh3vFp1LziD+fw1HWw6EUtoHnGMw
	==
X-Received: by 2002:a05:690e:16a1:b0:67d:bdcc:423a with SMTP id
 956f58d0204a3-680644e0a8bmr729300d50.58.1797102782999; Sat, 12 Dec 2026
 11:13:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
In-Reply-To: <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:12:50 -0300
X-Gm-Features: Aa3M54qX6uqzDmhrOCcUVcoA0bP9NXebu5zHA8i0YHfQdX18gql9SNqs0OB6mtc
Message-ID: <CAK+kzgxFwuweUiKEj1MrZcwO1ZK8B6kh6eU+KtEoVmyA0m=Zog@mail.gmail.com>
Subject: Re: [PATCH net-next v23 09/15] net: dsa: realtek: rtl8365mb: use raw
 VID for PVID on family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:32, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> Family D has no working VLAN member config (MC) table. Its PVID is a raw
> 12-bit VID in a per-port register at 0x0700 + port, [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

The PVID registers read back the raw VID (0x0064 for VID 100; 0x0064 and
0x0002 with two PVIDs in one bridge). Deleting a VLAN that is not the
PVID kept the PVID. On a member port without a PVID, untagged and
priority-tagged frames were dropped, and they passed again once the PVID
was back; priority-tagged frames took the PVID. The error paths were not
exercised.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
