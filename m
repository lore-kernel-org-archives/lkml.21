Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919153;
	b=n/jbL7B1ud3DFUsPZSE5gNL/6f8oXFT8YBSxSpUX9XoUvvFodyUSjNSUtiO4/tAHGH6z
	 L5lpfTNYRTwo79WdpsriHgJ7NQsqQwH1kpCDZKBorSXZYujQSnIi1qqJiO5Sa8p0qJhUL
	 QLezXKUl5ykfTFjF0LtO8988bsJ15ECrqqtIOdR1AKOk6UZ5/flIyl0g9DbXVbvFk5tyo
	 8PqqJkL7zlS9OUDyohS2rkUx7wTwk7Hl+tx1EwA9WNGnXUtmlNpbz6FYA8t+hX8A1IacI
	 fb4W69l2FhLvyPClI8MLvpnyBHVf85DZ+BX3/AU0RKokxHMAEhqcDlq093AVGyHhNCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
	b=u5tutxDvHId6OJ1yaCIrjfnjayNNJD1IzQKYVuGiqYlIVsojnUMq1vJ/z1gpfhZEM+M2
	 CMgFhRT7mlhbVkFW/jIPDWu4Z0fA3cW9VmLshr8wWQkPHjn9yoA2yyTRpKfHADdOIVgvu
	 lad1jIiwzTQBSYzSybMudXzSchL2/o7G9+sk8wLAqycS/vh3QZTPT/TucW50lH+bMgRb+
	 vwlNtQsJykXQ938LYyTC3K+JOJ6nrrLSAgT3qHh/umX1dRexjR145U1YtiUIRL6etQSLS
	 SCFbzL8U7rtG5A5MRPhudtFQcpBarw7BdvJdXUuQavg7egKHrX8wVu8JGrKSB/E5dAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nv3Gt/o3";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7274F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7274F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv3Gt/o3
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e09aa5264so488396f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919152; x=1797523952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=nv3Gt/o3ahUbNR67BSrjwUIYmSiDcSCCuNTwikOmdgT9PoPd3jhb7D0HvV46/Qhzfk
         MkT2kA1btx9lsGLwPpPScZcDqe6wWtTMUyrncuYgOkrGyjyjt2Br2jOxorTlywB432de
         hX6do79TIIenaRDSNXWQLZnF9urzp1C4C37f3CTEB3hvMqCTJ1OGQubTPS3IIfp51OuX
         bop0cH0fysK1mn/r2yL7EnutDwhzxJwH6egY/R83JBm8zbbTOSSWHKzKw7F5I5YnyJVv
         AEn0PvX0NmsHCefSi0mboCo489IXn73/wY1WQNNUaDYqKVR9e5IJ+nVY8EkARbT7pd+3
         l6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919152; x=1797523952;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=eQsmx1znsvVqemAxGeOV6bcLFRaiyKFsufYPMtUTbCVGs7CTm3CGKFH7hNjHMKcH3i
         nRmToefsr0kMoIf41SGo0yPyXF96Qi7I6yp/Zb4kW1NIaLnPB/DecX+PjhxqF5YFwtMy
         kTOiOpbBFNZSv/o69lIui91rGSnmP76dfWJLPcq+Rnj7dAgSMubZtYeZlK1D+hnT+3fT
         0lKpf0tSewE0ENfVF9yaxfyQJzdUeyK0S5pmCJ+gsDdemcrw35MyNzzoMBm5DC4KkmEE
         ybdLCVj0l3e9XM9Dax8+IWX3ldhHPbzdezmmAvu9ZICaAAOj2PPVeu4XIgzImyumE4BO
         9Jqg==
X-Forwarded-Encrypted: i=1; AL+hErFDP8svhbFSThlzd/cesGSKmyWqLJk09jJ8SpdkY3eU7SwhcUlENwWXu6gRaLDdM3jY1CzIvwO+R1OffIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaKEjFk5Mnx7Rx2wwPvhG7gwbVWa3mnMpLVYplcwhrYSNby537
	6e10kY/oRNiEcq8C1nYHCgyELPfWL4l0DUBTMDB2FKC3i3xbzznPMi11
X-Gm-Gg: AZFdTZf+XOXvQr7B2g1vwHi6cTkgchQPUnt3vg+Uua48r6waz/hg0sOwUp2iLYlb191
	NLPKTH/Fy6rjsSuHuYAmbc5ha9yJoFDzP49aJR7U5nn5FRHnbzPnzo5mmVyyRtU5pY5P35cep5p
	8uu149s3iV6TjJA/7FdBLk2ZHlR/fbqKRCAtj7In+jNShN5QHstcb86Tskwp8nd+jpwr/6piZSy
	ipXpV8EeZTJB+81s+tEmSNsKBBzrEy+ZEFLhFz4uqzv7wh9D7DX4UIQkqjFF3z2BMuDs3IsvuZp
	2AApxU+bE5KSib2Nia8T9n1dp5fL73Lw7105hagi5KcM0G4Nqn77nVHPzxGdJLuNSoaTaRcJVGU
	N1ujMI0SH0qgtdJFQ4HxJk9zdSPxcileNIajBArllUpg1JnNkDKDDVp9BdmVGlMOb8RDeUiOLA7
	fZWXMh05qimDEbGTKAM/nvxhFCujgGabOs0Y/awt60dFh/XBggr7kXhnNfmSa0YFYliwGK34O3G
	K5Hm0sxeEnSWt4X9mC+R6zvxUXST67aT12PbK8MYpiOondO6S1SY3VrDwBejfaav6GT5T/xIwvN
	ZT5wfnYc42i6JvJEl2DkGmgDenin1+HrL/Y=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr9097973f8f.15.1796919151688;
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
Received: from hp-z640.fritz.box ([165.65.54.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm13019773f8f.20.2026.12.10.08.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
From: OOHehir <oo.hehir@gmail.com>
To: Hal Feng <hal.feng@starfivetech.com>
Cc: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Thu, 10 Dec 2026 16:12:28 +0000
Message-ID: <20261210161228.4067042-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com> <20261109154501.63762-4-oo.hehir@gmail.com> <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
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

From: Owen O'Hehir <oo.hehir@gmail.com>

On Thu, Dec 10, 2026 at 10:02:10AM +0000, Hal Feng wrote:
> Thank you for upstreaming the JH7110 RTC driver.
> Could you please also add me as a maintainer? Thanks for your great work.
>
> M:	Hal Feng <hal.feng@starfivetech.com>

Thanks, Hal. I'll add you in v4, with your Reviewed-by on 1/4 and 4/4.

Owen
