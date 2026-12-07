Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687409;
	b=2DvzlILD0rJUG684QCOIVdB4IsKDpb+rh5hhGhzDSUTftAAi4YnHHxFHsCyKmAQ5mNSN
	 AhUcaMn/YIiepI9fasQTsoT4/Wg/eEZMwr5VqRB6p6WUj7hxc3d7MysdlOK2+51Px2z0L
	 c/qw+0+6jbjsMJK0RmnXqCT6s/qlfhsgVQgC9UBG2S8SpFSIbX/mhSN8M8VSXGfBFRtZY
	 UTW+Z93ElB/DRDwDFAiPxVB/EfUXG5M9T+RlZDOfT8h8FMReYVZDDLiySH6r8D5pmI7tA
	 ufM1vKe8ValB2nyLu6gVcIfq/U8FNBewgqsuZ6LCfOqAOfIWclm+j6z3WYrzFaSgnZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
	b=tg9HMEdOZAp5PEnYz5zTiZ8SdR0M7P/vRmjIqJ6I4VZU0Rnyg/EywrfRYSZ2h9PahDHO
	 K0z3gDyHXiUG2fmZT4DX8EEuLtkmY5ZBQhWBYvf1TellX154Te2zgGr0FeVsCta4kk/xT
	 US2m6wWm0VRWkglGtSe/6NqKjff5VW7dWIiw+VOCjUO1G48Pc9DC+gzdF7nlCTKiJFBPd
	 XexoaL6BsQxsJQ/M9f+QQbSOxm1rrQrWCOEI6Lk2dmYYH3fa2I8kN2Q3HtMYAv28+qe+i
	 ecWsJFC9rBWVkr6hKrDXAsOhwrDuVKjYoYey8WEXeKmQkC/6i2AJ5JT/V3OMrpLa/QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIQUDEeF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75D3606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIQUDEeF
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71bec1453ddso3789516eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:50:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687408; cv=none;
        d=google.com; s=arc-20260327;
        b=pq3noiiVt7EP8sW2X5BgGOwTrakZHO3aJYXAWfN525A3r9UFzl5aGI2pdljlVpORzX
         Xz6/OrSUZgx8mzR1H2zXmI6jFnhskjw4MtNgcVqe5jLg5b4tXM1V1/FzS45B9FDzYU7o
         8sXvRvLbywT02/p2usuaOp0/tfF3D3OzwVXROdeLfH2SA4wdRZA0B4+TnZX4d0nkoQs2
         uA2RpaH4R9aqdlacrKi/PrUn4rC80B26zggc0TreIaZb2P46D9GB55JsTTL1/KA89Zlq
         P/H3Ir+PY0V7xux949aFEA/O0GgQ1MJod8CKhQYba5n+wJ3rgxx0nkpiSZkdp7Rqeuvr
         rgeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        fh=RhW81SgRzD/E9RiOsFqFj8PdulTNVjTGh3FXhCZYwVU=;
        b=IWu6pIpZAfb5FzshBl23Zltrb2wlFUfQy/1WFbhTzWAyFrvdlBHt5XureiZWAMVJLZ
         52QHJQFVtx/v13MtSVNIbBOfDnrbfW6J2Rewtw0n9yDY6qgdD059Ifd3JY+mN5HJnUbf
         dubf7PUT5947pi/2mVVPvPIek9rBmVDuZJoJ/Z2qeLvZUGdP+BdrQ2Fxfs/V75WHocAP
         24N7aM3od41p4s0TvdzTwrUoVjop4MZ45yUrE2WrrdfArVpXIYOdYFHowOSRhj2K1gu3
         YJW7ZR3XGLVCsV8LMqRMrQyQKnmPTiumqiVNdVMMsH+pM8EvtAPo6QauEfGNX4kwU9kf
         26RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687408; x=1797292208; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        b=kIQUDEeFQtGz6D4w0vxNCniLX/OUXgGG5vNJoHO3FmvwJO3A14l/jWFV2m55jFB4Pc
         ByrekK4d8jDqGgNYyLNKMaIPzplEvNjBhWBayEXfomv9kgrGyfa0P1SZLe3ZfKOePumO
         ZYtMdOV79WqgPu4a6yaFPOmI3OiLKgPWKm5Ac3XtYv7EmPKQ19IH0bZM+FZ0HOMUH6Mu
         1TPxRVquzW+SeLy7XZuV8nPNedB67Hwa172EZsDWrEv2Wl5GymxRRYmn2F+TWMPiVR3K
         tg6dzxxnE0oCkRD8qD1AB+zxmKqj15wOUXntBOtaJ27zNQlKmBnsFuANG+HI3gcVKS5s
         vhJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687408; x=1797292208;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        b=j0dJllKxmX1vfYhfAKvfjpcwvsIt34j4UQiYAQHl3+9qRAf8y6QyWa7DyVV0Vvtfln
         aeaQgK9p+hhUp/yIZrN6ptXEZDli7CkthMBPpTaE1C9+Ouqov1o5avW6l2+hI5rgsgt/
         AaTGRUF4Nn2xu73RxJIzTsX+xnDTQ7Agy7YBWuWKFpeCw81FQ5Kww/CjsDV3hofLye+4
         To8b+yYpOXMY6JB74DQiOg12v3OxkWWEVbCpyCb1fUrjdSPlmqPNtQgEp/g/0xsjT/QG
         csDqxRwbgmcMsmgv5i7vx3VPd/Kvcp5+qCdF9BgzrJRC9XzBpdfydSMfnPbIBBF+4nl9
         UOdg==
X-Forwarded-Encrypted: i=1; AL+hErHzS34Bzzvqz7Lepz/6Xv/bmZLIyViXWjhqxCa2bwA5BkqvbpHHyPOmSvy33rPat+sGRwoXT8lvIb3AmlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z97s459AE+QmZPF3qEWhjl5xzRN/rk6W1hEjDIUTxXb2UX5833H
	HpwGgvfBVd0sxXfPnqY2wloSnffZCo5qrvPrIDIwRbUFZ+fac93ktoimw0kqiJ+sVwzR+YOQN7r
	/sZDEC2Pn9hCX5/vGwU/7sEEF0xizVw==
X-Gm-Gg: AZFdTZfMAlFgrCtWmDrvX3xlbLhmN/ZCgvdEPpbKYlWd0LdleyrIQ/SggsvHgMl7719
	zuGF9Q7Gz2sLg4U9H49kb09Hxpay6mMGABJGG0N3pa2W/5PqJCXbWUF8almZAVm/9idpbGFJWdK
	HzI+xArbUyfoFOPngXP8pRsWEwe0bJ5UX48c2OMPUi5AwKElHUwp+RnfG9hzLBVzDEZK1bSt1/7
	rbaAYqkuzCIcuQ6g9iS8O5wrT7+D0XzND7EjUD0/9GnFnU4QQ69SIA/lCDqhIOrVmLfgJb9c8AM
	i7ISOI2xhFQPNlNiQyxgKSVw2a1ucrDvXhbLwIZPdDZWKonTN10x+FHz+6aKQnfTwcup5PFcyF7
	3TxoNQsd3dUCgpCrDBPm8tEFV8XGdAQxmcDQ=
X-Received: by 2002:a05:6820:3416:20b0:71b:8345:c243 with SMTP id
 006d021491bc7-71bf2087e8bmr6425853eaf.41.1796687407591; Mon, 07 Dec 2026
 15:50:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David Stringfellow <macg4dave@gmail.com>
Date: Mon, 7 Dec 2026 23:50:08 +0000
X-Gm-Features: Aa3M54qm1xdYMkA1LIeRxyeiIMRfjm04lGwKUIzEDozKWfXTXJZb2k02H3eAShs
Message-ID: <CAHgqfrUmoWBOMgo_V4mcDp7regeq=C7CWej-oDBcmzvpjN_pEA@mail.gmail.com>
Subject: [BUG] soc: mediatek: MT8186 SVS probe fails due to thermal-zone name mismatch
To: linux-mediatek@lists.infradead.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

While testing TillyOS (Debian-based) on a Lenovo Magneton Chromebook
with an MT8186 SoC and Linux 7.3.4, we found that the stock mtk-svs
driver fails to probe with -ENODEV during thermal-zone lookup.

The driver constructs thermal-zone names by appending "-thermal" to
cpu-big, cpu-little and cci. The MT8186 device tree uses numbered CPU
thermal zones (cpu-big0-thermal, cpu-big1-thermal, etc.) and does not
define a CCI thermal zone.

Our downstream workaround maps the big bank to cpu-big0 and the
little and CCI banks to cpu-little0, following the equivalent mapping
in the ChromeOS 5.15 driver. With this change, the CPU and CCI banks
initialise on Magneton.

The downstream build also disables the GPU SVS bank due to a separate
calibration problem, which is not proposed as part of this fix. After
a clean boot with both downstream changes, 13 of 16 big-core OPPs
were reduced by a mean of 19.1 mV (as recorded in our test notes),
the GPU OPP voltages were unchanged, and a 10-minute all-core stress
test completed.

The source mismatch was also identified by inspection of upstream
commit 292ac9b693fa0ccb541abb54c60a8507507ce364. We have not
independently confirmed reproduction on a clean build of that commit.

Tracking issue:
https://github.com/macg4dave/TillyOS/issues/31

Driver:
https://github.com/torvalds/linux/blob/292ac9b693fa0ccb541abb54c60a8507507ce364/drivers/soc/mediatek/mtk-svs.c

Device tree:
https://github.com/torvalds/linux/blob/292ac9b693fa0ccb541abb54c60a8507507ce364/arch/arm64/boot/dts/mediatek/mt8186.dtsi

Downstream test notes:
https://github.com/macg4dave/TillyOS/blob/0e29cf15362bee536fdcbe3d5310f75f66d33014/docs/MAGNETON-FIRST-BOOT.md#prioritised-findings

Downstream patches:
https://github.com/macg4dave/TillyOS/tree/960f59fa/systems/chromebook_corsola/installer/overlay/usr/share/tillyos/dkms/tillyos-mtk-svs-7.3.4%2Bcpu1/patches

Would this thermal-zone mapping be appropriate for an upstream fix?
We can provide further hardware testing if needed.

Thanks,
Dave
TillyOS
