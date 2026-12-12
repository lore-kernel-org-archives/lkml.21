Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061540;
	b=BtBP+EGFI816JrRy7w+0dkjHBq8GfnO8jel1xy+CuTGFsDxocSV01pJH7zo97Omm0EvZ
	 0CHdzmOQZoB1t67sPaXcHBFdU9U27DVBWai1QX01w1Emg/KMudB+IhIam3Wsn3mBa83Ma
	 NiqAMLL8rHBLS4ZV7xIQ5mpVURIq+kN6oKzzdoAWWEwV7dD37LIIYqBcFykGAMJqYDKNY
	 hHEiM/ka/Ia8WZskbC4pWjo+0yfkCsdBbDI8+1yLCZyirdJIY9SBHtKMOjM0glvnQJZRc
	 R/2ifVeaii1JWK9iIgKni9Bz+hRz1CAgmal0caip4y0goITChIqBAqSW3zeLgUJjjrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
	b=b8mVyNDpkeTswv73gD2T89tX9mmmPw1qJIDZ+BDSUms4u7rqtU3CM+Akvfc8msZ1pSvD
	 fwr23KlyRiW43jSqAdbEkyEgtTk+9S/GA+hqVf+KJQ+TfluamMyqSCpLBLrLlzSvhRUuM
	 BoQTugA1os8kPAvcf1DoxGBpeVzX4lALqQPU+HGp7VgpHVyFcFRQUEqqHnPngGkxznPZu
	 R5tXm6aJgI60M7XAyab7f1RjHdnGabvC7gAjC7c1sDsIBdVMeiE8WX/rfPiLiEUccTKt0
	 9rch35dML0wqQStlOWmexVaiYOHMzcoLS8YxidTplsS1/f1s9w1aLjj+8BcrwtKWOYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swb3ooHs;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C092606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C092606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Swb3ooHs
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3557102c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797061539; x=1797666339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
        b=Swb3ooHsC6JS2jCNnFW3MrsrZLDMSDmZbnVTfq5NwaNoQR35USbTZ4PSGxOhI40q7b
         G9PknPrUuXuTpg9ooU7IZ3PBl8HPWnSvk/xen/RwM0amQ/RnZnDb5IhQG1XJ07VEiq2G
         p3jkNGNc2Um9B32HfhXM5k75N3EVHpap+0IY8JAUOFWtEoONwpLNbCej/NZvq268bvcQ
         V0RaVLVpc/zoFYgRfgvqevaWylKNjIH6oV6uoNpLGGwLoOkkM9d1pmpZdG6BwTkEtNNF
         lZFNaN1KnC8OVJ3RA66bS6YPK0h0GKY64mg9xADxz0+JPaMcgkJrYtVxegpMZzjdLEQw
         7FWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061540; x=1797666340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kyrn7Gl7lWvVIErFP6/vN5EeqL+FvTKo038LwHdsltY=;
        b=ARyq3mM1pOf+Fc58sH3aK0cPx/96sGtyqz50S6MUBo5BIajFg18iRelkTWhfTXRbRf
         kD/LLcPJ4IT8PMiaFeQdRCVN/JrgUEyyVz3PZt/gzPrVhVpUgdMHN2EppXRdOqLAUg8h
         lRUg+Kw/MJ0GBzbU+xLjeqTsUA0AirwsCrVFhq3A2Ux0SO17CJuRH5tFicpn4HUKDkkX
         L40pxWoHWICAKb0dEssg1YB7mKGHAz5nmgNR1AuUL+BBcp45Py1Z3qsjEs5Yg5rtkWB6
         E0VSC93ovDQuamkKFBoVFxDrB341bV+9vzVRvxAz+/7vcR1mKP7p3xoWNgV5EUZ7APgW
         XQUQ==
X-Forwarded-Encrypted: i=1; AL+hErEX3J/7YEQiKFxVxKXhLNTYPHTjMpfVkDd1DTUNbChz7/wEunDqGZK5k9Yp9OoikXF4TAD7oQ8QFI5h+bk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+C/KfPjtEWrQLV7WNlfiX0/JIjt9nWwmzs2FhxrPlg+sGEl1c
	3calW5tAW5M1dbb10fByNNxG9BukA14+1XokadrnP8jApC3f+mEZrU+Z4iPCP4pM
X-Gm-Gg: AZFdTZcT2lewSJ66l8+F3D3JuJCkKlmUAvcOL7QwmNzOW3aRk5fElDXF+qN8WNYMeIe
	MmeV2E7NYXeO7UIL8E31ijHR3NpoNxFGiRBza95PFu6afK8A0gJZs6IQaU4vHyIMY86XLJ9wq6Q
	65991MUehyEF3O12tEAVCn7mpkh3rEKIzJZ4blbcDo4piOVj8daqejyjF+aYfPco3YeOjm1O/tT
	DrAtjZngUhanD48Y/3cYUnsihoZqO0fNFu7ep31iAKoYNTdhd4TqzkmlPyFh4/gcDd8h89QLCyh
	ATHp2B7beetIgs2pSBTCrsxacmRr2O4u8pOQwkH9F/+PjXrRBYXu3EfQsEUMTH1IlKdxVlYCAds
	SFWkA6YZ+sBGoVjH1IzwloeTBRQzh75OVPGKOZxHNpYJZmls367NtmczUARWCV53Sssguow/7uh
	K2juSX7wQGqdvEbhwoxD1d0C2KrnvwCsZJK2KQrJtbKU21mRutVH5wNxbL5L6cz63CgnKaGhtZH
	gYFOZjMeiBXCbh8IDJmJr3pMXUlfkZFXbHhHS6UDkmpLMh8pb5iEizlHz4Zu1lv6iIgZHUTloZv
	4qxGNN9FV3JIllOUtsdfiM+Tyi8B8EMpQK2iwx3kT+2OW3YKUVn9CdhoCwRcroPBO/nrImzLt/n
	06mrRjss=
X-Received: by 2002:a05:701a:cc90:20b0:1b5:342a:e4f0 with SMTP id a92af1059eb24-1b621b875bbmr800732c88.6.1797061539545;
        Fri, 11 Dec 2026 23:45:39 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm3579469c88.1.2026.12.11.23.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:45:38 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: sophon@radxa.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	abelvesa@kernel.org,
	dragon@radxa.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
Date: Sat, 12 Dec 2026 16:45:24 +0900
Message-ID: <20261212074524.3544285-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> -		video_mem: video@88e00000 {
> -			reg = <0x0 0x88e00000 0x0 0x700000>;
...
> +		video_mem: video@8fe00000 {
> +			reg = <0x0 0x8fe00000 0x0 0x500000>;

This patch reduced video_mem from 7 MB to 5 MB.
The iris Gen2 firmware (vpu20_p1_gen2_s6.mbn) requires 7 MB; since this
is no longer available, the process fails with the error
"firmware download failed -22."

If the Gen2 file is present, the system does not fall back to the Gen1
version.

Removing the Gen2 file allowed iris to boot using the Gen1 firmware
(vpu20_p1.mbn, 5 MB).

I tested the above three points on a Radxa Dragon Q6A (QCS6490) with
Kodi on a 7.4-rc6 kernel with this patch series and the linux-firmware
20261124 version files.

The problem was investigated with the help of Claude (AI).
