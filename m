Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696379;
	b=Hi6w7T074sLm+hX92OGpcTHPKazO5oyzqa6ayMFrYRCRngEEPyCvnfMU1RP7ioXh6+su
	 ENlJri1fc7KJylBJ9qT2JJ/m6BgOrEHbmszqvWNbFRt/hwwFzjPlWX8lKazBwctgUziWo
	 Wm0RV6Ji6NY1qzmDD7gPOiXRuqqXshR84P0pjoxNNQzHAM0nrzhMAG/XtLghRtT/37Pmu
	 yeldHHfqW5pcck3u2bIb/UkqJi/m4yN2IzBby1qDlMBdKPuJW56keZFieOZlyPHo4UI+5
	 GIsxGok39BnLZDRT32gVBeQV8vHzpgYoLnH3GpCp7QyyE9JW7Ygpe5KMxGebAajBU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
	b=tgq+WEiXIxKNehNiMbCEoa8ji39xGI4+2xbakWOxOCXdG3YU5EvVxzjvHPLLWpF/BAF4
	 YLHMmSVsM5GzDew72U4BxPpwILKvW42Pppslpa6EI03pauPa/Y/r9yLIX+6EbOTgaH2G/
	 l0Te4BaKFFwpTtkDG0EAJFrqclZdUi3pX6qyTj5ztUlX22sS1I/MPFEMIDO8JX5kiGphg
	 3kYK7zpU2KY3H3N5CGlCE7Hqs+OZDIRZJlq8d66gsZdC5rHiy95fDDFk7guzgmQtBE2iZ
	 4pDQQGF2d4XgXhnOrcvjxwdRgN1Di1wRx3Dj0eiWbrSB1NwbyIdqjVaU+A9q7Vhpd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPPNnItv;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C846606A681
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C846606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPPNnItv
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso387027eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696377; x=1798301177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=vPPNnItvRoxp8l2ICYTvCms6jt6YOKpbUmleyCfyVK5YZ5OAf4sLAxrZBgMXHtVCtN
         5eD0MukHBCGUslD5uFiEuzvZU5+QVjg8jQcFExBoN+QGX/VSQmCSHN0S239+xeQaMzrX
         6mcD5fETp9DIGpkLbsFc6s8y1QpsNE2zINr1LSg2iGt4XhCE2DRrk1Rj4BnGxBeFyyFS
         gopjBc7tXwT7ew6J+zHgd4EtR7tesnWV1/i2iMjgdVtiIKRlwJkTe+CnFEfi7PZqwu3R
         uPha4/y/owIlN4+2IqFuuxRIRUE6Kp/v32AZei3U1oK7orMAwM+7J8WSl2gKnfvGqdhY
         QPkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696377; x=1798301177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=seCfpBOxlk5iRd666RowKjn3KKiTfy3bnmbAFg855i5NbeUOSDIz14MCmzClwtSeXs
         g23/gu/Nq5rCnSWSTf6l4GfmEUR3UatuYPIARotxfMNDiE62MrkgGzDeqYjK3shQdLNT
         LDpxGXCzLAm6nEeqiB45c762gQnMi4W/ay604kVqKQlNAKY/TTM8IYPTB8UjtpRWrVD0
         14wKWg92hfJvAkhrRg1AVWSwnGATLgT4soVNG18PwPLEEtCskiXvsCc2qzLBy327oP4Y
         vOOBzcO961t4w1FzZgs36Xw/43ek4Tc8CYHHYqf4rHaVsXDH3O1/QcRiOYJIUhpEo0Hv
         Zcow==
X-Forwarded-Encrypted: i=1; AL+hErE9X7iraVBsJzYl9+XyMCn0mrInUzEQlC+mptr2akWgOe5i/Rxzxn0GphxMJRR/kxiFBPrOHaU6D/bOP8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXVh9RMmn7Z7BR7q5HsafKWQEEBdM49tAnw+hGx0m0eReRf9Y/
	bze0MHszpW0a/0yljKjug2ulXueOS/wPiWdZpx+9GSTkcg8g/vqwGPV0
X-Gm-Gg: AZFdTZem59k6V/RpcpKb3r1m7wr6UqnaygbTcVMYxXusnZS1H7/oAlU2aW/m1Vyrq2O
	gQmz4slp+xOmSrED8txWVW/E30VHeuAE7su5gkiKUAdYeex6UuM59EI4bb4iCU58xEQkUnoH4ko
	1IAlkNAmwFK1rMzHmXV7YiN28R0v+9jqaPYNRUb3mXgs4CoYXI3I14hecWECy5VeWIcVji7GyTf
	e+kFUxiuJ0hukJKGjUZIimtS2PIUha5O6Kn2syCx+YGNLjAhsyzUkFoXxXFUXCrR1CpiNZLA+wR
	thCem2F1EskI1mX1MgYCDozkASWqmucdbH1DQr5U/TxPjbXfrUmg+TzVsdJIIEaaB06Vu1TNGzG
	eEKX0eel3vvJh8HzZynGBFJ51kGXskzJQxYKE16gSYfEJwKV/rXBH7mi5D2cs34gxcb/MjlvrLD
	ZcfXum6owItmZlsFYw2cBV89W1BxElX/0WkELNDtxGXP8FRWAcFVx38LQurDYDh/CoFIl5ZZGuB
	/71bSBy6fJlliGBLBLOKy7Gfwbs7qdRR2MRJ+optOtmj5eCvt26qbvxVearOPvyeMKAtVSUF4k6
	k3e48c3c1vzCKaWmrllDXGHy0MDcmdvdr/gtdZ3yt6nJCkzparSh+Z2ykfb5A3sK91q71PXDgTk
	WN81PIsl1L6+YdGkxEQie
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1747139eec.28.1797696377073;
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: rk8xx-spi: add system sleep PM ops
Date: Sat, 19 Dec 2026 16:05:47 +0000
Message-ID: <20261219160550.2496966-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Add the same PM ops as rk8xx-i2c.

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
