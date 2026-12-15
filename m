Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353353;
	b=DDiGQUWWAcFqTReEqqk87WS4gx8tlzqx4vk5W0xjW9oTbIzM56JimRiewXM2R+0n41PF
	 2gJR5e4uzlcSmtg+5nCpfRHEPO46WC70tA0g7TZOKAbFub++YEvKY2mwUwAqhVxtR1Hvg
	 qCMEARKhCuZmijai6/JoFPnnDDVWQFiBP51HqcgPPmlqD85HeRAFu3Th/0oyBLr8BqqDD
	 8io+Zo+6H5CeFb2dxIpkrkLp+Ip+J6/P/x+ffs+QbVbKCdP0kIYxl9ON3eGMXOV1nyai8
	 l2M3cozuhjTjhqf6Y0zeSuaGqnOAq8k8VIoODxzSWrmI5tUEktmshlB/GMjASTlvV4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
	b=H7vyxIdMB6/VPExPi5KVjIFBlYyahzh639+/pfu5aPctyS+UTAyzhmh5VKKi1Twswa8p
	 +L//OE7/3noAR4mJ5kP/NoTB9uvf4LqVrEx4i77VSC6TJDBzYME9CW+90QbahpznQatLz
	 5RA3goBqxMXcqWyPJnA8SqIMathdbvlib3r86EBQv/se9q1DsVZU/HK/YBhA7pT6pZFUS
	 mbJWU5NOumprwIGnWM5M/wD+t+v6SXmHJH5Xu7V4rgHCm1hJPNkMF/19g2/t43hLzuwZB
	 ViuRUqLNHbbfiKE8XTIfWf8Jwa4r8tNZvExR1fBFCa+cSJM/5VKQ6EsiWYC7XHbF87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dAhJsh+C;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CD2606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dAhJsh+C
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566eb60272so1960466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797353351; x=1797958151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
        b=dAhJsh+CKqdxt2k4UJKF6DIvwvID3/OhSaWJtluzLtpDTqJDyKfoJzrTci3zTVhwVi
         Ldby9IK2WQEdYa2o8WZ9FPjBMJhDODnQBKc27MUqjmVW7KW3xPWPhvmQr3BkdiPyQtPR
         8xA7ubO33+aF6M1zWv1lwALS9MQe3HQhT1WE8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353351; x=1797958151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSv0vw4p9IDKHjv05ul9VsO2OElvKXZfAda6AaX29X0=;
        b=2pPrZ1MLFqpiBmjUJ7zoNdkXcXkgP4hUMCCX7DqenV/1+JY3l6C9oel/2Iqsl/FXgg
         /cyA92GylsxsawjdI1aOCuStKJwc3h0D8rGKLueQ/yqYXiE0yMr22MtG4jRlKzNDFv6Q
         Tb64d0+9iCu7NMW408EexQ/UOSgJDlHtsnfEbZ0mjgKR/x3YtIzx1avAiVn4YlUZQ66Z
         XQcuppK96L6SK0D+7MSsdqZtrUc8oL5whNRtboIoXrEcQCv3ur1vBPbwxjioBwy765zH
         y8V32ixX+cbSYlZ0zGt7LcUOVqZI+Rimtx/s2s9hi62+1lZKxzJvej1O1pKNe+6lQ2xf
         0/3w==
X-Forwarded-Encrypted: i=1; AL+hErEL2MiO5YSp4/3x5ArWR9eSXgJBSxpZsM2XmXlPi3omvLcXNWtlDyzsovWvRCWASE6onDIk593n/Q1DSBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhSZe1cn5sQovkKEDv+OTiQGeLOLrHwI1ZVnRjvsefNwcHA29a
	8dDqolWYVIBI5r5RgQVOCun52UMg5NdrMW3qHKAQDKcwyVfEbhyV6VA76Q8Ots8ckFsZSd2WahF
	/JqJKp4lv
X-Gm-Gg: AZFdTZdFZ4cwSyCTAxOAUWaY9tb4+lIr9LJEodvuenMgHbdUBfaVfp5mPVLsmjHgIt4
	SqYPWpzaeWIba4/iUEZs6cHeqG/WIeCSgVZQndbRII54E6IdK+uhEHrODVgwBo339bIdNNLHI3L
	8ivLW/ggtgEoifSa8nC+8JhTu8ipZUQvrUaZCKVRFzFyi2RHuagdRMjvtjPNjhlijDLPsW5rgnq
	trhQHZh6jxihiLwOFocqN0opCF+5ykn/6gPVevIt2zxWuiylQT7JsdAVXZ5KONNaUPuGbTaKexo
	AyIdweOWRNs12ECBM13SOyWop/rZNSBC4OXKYnUnuzjWzcicD9miGK3DXzJTgFJUOhy1v9YAkPh
	AfD654N1iS1Rj0AoQTzNbXtaa6/s8W8XcrmlawAEmty7d+zm/SSBFQLfWKb+SG5sSQEcf0MuDaJ
	cMNhz1Ro4SUAbfwYQZSe27Qjq50OIIaLsJuvChQK9ZjmJahzd1RWHmipsvOYjqDzYAwJPAflCDY
	yUee/SNcuMluq+otGRl9XzbYD1Bl7HvFjHoXXPsdd3gRdT9c8IGgBeZpjYIE2u8kiWBG0Qorfwm
	uk0XMEVg8dvRVvtQLRxi0TWdeSAuLw9nn8SOlBma5UcexS1ZaCtX4/t9TuCJTnLpWKP0Cv/7NgV
	FXlm0+mg+FmaIwA==
X-Received: by 2002:a17:906:f1ca:b0:c55:53cc:a871 with SMTP id a640c23a62f3a-c566e741148mr6020366b.35.1797353351135;
        Tue, 15 Dec 2026 08:49:11 -0800 (PST)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com. [209.85.128.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm78054266b.34.2026.12.15.08.49.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:49:10 -0800 (PST)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7681555e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:49:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH4wF8beRhImaZlVR3wmtlUlLkymoTRguv6Mz02yE3UJj5DeRXC9uK8YCaCbse+MDdr2dB+67jLnCMzwKA=@vger.kernel.org
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id
 5b1f17b1804b1-4bd8aea1633mr56184345e9.4.1797353346910; Tue, 15 Dec 2026
 08:49:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org> <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
 <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
In-Reply-To: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 15 Dec 2026 08:48:55 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Gm-Features: Aa3M54rePuDUFnveRRTQXiQ7wybvqvfrHqFB6dsyuU89CzT06m7tLDCBOZUtDq4
Message-ID: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: yuanjiey <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm <linux-arm-msm@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	tingwei.zhang@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM yuanjiey <yuanjie.yang@oss.qualcomm=
.com> wrote:
>
> Sashiko is right, and I'll drop this patch in v2.
>
> I went back and checked the board schematics:
>
> On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
> not by the CH7513, so the panel-edp delays directly sequence the
> LVDS panel.
>
> The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
> from Chrontel's default Boot ROM image ("CH7513A000"), so it says
> nothing about which panel is behind the bridge.
>
> So v2 will just be the DT patch, using the default conservative
> timings.

FWIW, this might be OK for a short term solution, but it means you'll
always be booting with a WARN_ON and with very conservative timings.
It sounded as if Sashiko was suggesting that you actually model the
bridge chip as a driver. I haven't looked at doing this, but maybe
it's right?

BTW: I sorta have to believe that the bridge chip has some type of
storage on it that holds the EDID. If it didn't have this, how could
the display resolution / display size / refresh rate / etc be correct?
If the EDID can be programmed, it seems like you could actually put a
proper panel ID here? Of course, then it would come down to how those
panel IDs are allocated...

-Doug
