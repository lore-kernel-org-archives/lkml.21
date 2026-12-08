Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746592;
	b=KKQMXQ2KAL/DxAnKiNZBid08IyjprYtmymRtv4WL2jAOLrvz0cXhKYR7HQWJ989lSg8K
	 s5jvKiAcI2bQCZnu/ynG6OUM1szmrS077N7JnQTbqAFzt+Yxz6Xh6eRqCaWevp2ID1/Nr
	 ukUW8yhjojkOIClN9e6Av5gUlc0VGE4tuYz2C1kSJHalZwDhM6BdIPPbygYthVJoU6oSV
	 Tocwr1W5LFUTWNHQjc0RSMm3zXg/pORIo/Jr5ghzNb1vk0/guZmZB4IHhEQOv6D/tyhVt
	 6SCqZA3KCeKVEnaAnCITM7mOfykLErx0iSUmf1VLutwiP5f70nBxoXsXJOQvNduiRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
	b=QSTLyrBCZrBPlpzSdBUJ5S8P7GimpEUcYFF/b0qXQ36pZkvC3mhTu3cd3QN/VTdSd//G
	 UWw24c6+hRxfkkLv9IukfZc+9yQILZrbApjNmEOXBcMsFMGop8Sss10QjCv+YquVZrrpD
	 90j13OlQkax8s0ACvEamxXz7gT2OSNjD22aQ+nM7QDzGAoE8Os6+RJwjQNLgZuze5z99w
	 S+km597yLq5nr77TbZJkFYdcBAwuH1gizDOCk7fBvoonK2Ry7Jv7ImRPDYt/G1H0+y67u
	 YplQbA9/AdobDN30sL/5L/un0RjBQTpm59SBIKqZuGptvqZKS+b9uD0oe08nPpWWZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxsYMrjn;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32746606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32746606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxsYMrjn
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921d4d38913so51417046d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796746591; x=1797351391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
        b=UxsYMrjnInLXIs2ceedzjaJDBPRyxhl4N6ACivAj5gMsRNuxwal/k+5X0jdB0Xe3bQ
         6m5BUsKHK5KBbapZScUDfoya/FIcepQRMQIJvFsrLKEJN4jbRl5nmZujijxm4wA7cfC/
         gWhXncSDZz4vgBKMSpkdVQ4kzDl2i/6onGnQQ3f9R+AGqAtF4TB3Zsk28XmenXzsNllV
         YIaDTVgc5fPWJDH/KrjLN38sc/lBKrJJl/wHRHEowRxNeKmprcPxSkGPBVen4h2bFyhP
         Bh4mxL1ghzQqBIPiSpjuKviuiTWxySKyVASFFUpeqnzw8QzTfB361nq9YDYt4ix2M0yD
         gpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746591; x=1797351391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
        b=DjWZ8vxQtvx/EYaEA+MTcFeUIlAIfkaXh6UaeKS/Z6Je1/4FGIgzRo7zbtTQLdpD+4
         JnPdNhDn0NZDxQLUaixdgfo7pNikLFqyu9R/7OIEY8AL7kRcTkkKC4iuwXMNy7qKvmaw
         qOmD8ygRWPD9pxh9U0nPHKmbJyyysJhxVDSsKVQWdZH7DGm3AQfZHMouLrViTOpIFTjR
         V9X9NhMhgjoHWtZ/eakcu4Kvm2zZTGBJt+HZFvN9RyX2vhmFwg5J1QgBflRZLAi4aQGG
         VnjqJiaXzsmmGBuq0SUR0yL1o7US1MNyKB7+19p1rTd7VsbeqIuQNliVR1tFySabw72u
         66KQ==
X-Forwarded-Encrypted: i=1; AL+hErHEfI+zi7haowoXbjakDReqeECun0H8pRsSAHmKVN+jSBJ5eCDWd/OkyBMvN+F+Bq/X5jyhave42g/v3eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGktYvuMzK6VKvX3743CCHgFwuX2Wwwkkh+WjlWbzpGW3eslWXr
	9bW/q5w+dN6FxVRpVqKIT6LTQpUNSeSsrMblpiPB2O/I8paq+eDsG+cjHBKOfoRO2zTHvrIypeo
	28xPv1H0=
X-Gm-Gg: AZFdTZc/frPUrZq2TQC0ed3uxfXgMsaGQymwD+kO1ftFttaH/Lf/dR364N6JUZtGcG3
	bowVGywAyOHsYZopZfA+r/0ENea4wjEi9UTbxsZyLulnnWha6o9GSfHOkzDBx4T76m/Dily7S60
	uvc220IKf47JQBOjUT9f/FPfft8hiZbxGJWDOMYnWbgnq/HDqPbyx01B/TN+4FHyTijT4NCC7wv
	pzCEOWIw7Q7BwgtexgMApuIKw95kBcPoUFVA9PNjqgHgtLztpDwhPUIMcccC44eyowt1S2M8MSP
	F5zwATlGmP5sdqiY82qcNEo1Zxmj/8VbzemdG7T7L4ipBQQp5TCin+9s5wl6QgwpAHCFdvyd3Yd
	wqDv6aGy6JAbgKRh9WW0ixwgxLBHRpczPTDTpENnRTxRiSZmX9nwYPSuFW2zb2nmdBJ5R1iI//6
	gIsZQGpltrAlbjejjFe0wnBjCYzCsPB+LJ9/jilc67TSb911pwWPKhz4KYHLxJplSNECAvUdJR6
	BkzbPM6THi4bU0cdS8w8wx9xu2ImFesgd9eLCzJm8SGL6laiSCduepv/GmixncQefg/1++YvwOR
	Tm38UkFoXw==
X-Received: by 2002:a05:6214:2241:b0:921:d494:4a96 with SMTP id 6a1803df08f44-921e244e60bmr218701716d6.14.1796746591161;
        Tue, 08 Dec 2026 08:16:31 -0800 (PST)
Received: from behemoth ([2605:a601:9b7d:cc00::b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm118286016d6.32.2026.12.08.08.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:16:30 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Lloyd Hazlett <lloyd.hazlett@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block definition
Date: Tue,  8 Dec 2026 11:16:29 -0500
Message-ID: <20261208161629.14434-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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

On Tue, 08 Dec 2026 18:23:52 +0800, Wenmeng Liu wrote:
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]

Re-tested on a Dell XPS 13 9345 on 7.4-rc5 with the board DT [1] and
csiphy4 switched to RPMHPD_MX: two consecutive 10-frame RAW10 captures
via CAMSS and a 30-frame capture at ~30 fps through libcamera's
software ISP succeeded with no CAMSS, CSIPHY, or rpmhpd errors, and the
sensor's 2.8 V supply and privacy LED returned to idle afterward. The
carried Tested-by still holds.

[1] https://lore.kernel.org/all/20261011204125.8357-1-lnicoara@thinkoid.org/

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
