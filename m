Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908066;
	b=XVPNlPkYuhEzqOrrElypb7//S1XmkAGVywzZw7egyPnVX+A9ZPYw8EDrSaYOYGD6iNj0
	 qhtrElNJBjKHTvBVnJ0kTvpdigqBbXBY9og+yrNfVYE6hEz1ugPelDI1UEkauMCRI5fjC
	 lEAcDWiEE0HNVKxfAiGLzr4jnY5WJ8yvQQhZnDWu0IAzNUASzHckJW9Y/PHNS4dGCnpxv
	 SC3KkVOsn41+EWY5hwBMYGIV4yfCqv8/bZQVtakHlad+qT1vGA/6yj2BeE09kmf4ozDVu
	 M2l+sEWZ+wNLBjlkQf0ZRRFafwVcD6+yO6WXz2xboJ29PuSCW1WqLXqmo4l2mEh4zWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
	b=Wl6YhyCfX0rxu5h5x/sl4tU/t3lMGAGYC8gsHyXeZ6G+y+SVHvbIxAcanhsfzgp2cb9S
	 1kqTnFb+JwiBwZCSHR2auQ+bmJ835q5rZYHNFIvYMP3jn/1JWrzAMRxn/NCsPphLFfeu/
	 zjYHYfteYZZpzT6dgS5cuuyoxA0kSorStZeVcpaeYhUErq8Naex30kXNoJd1y+xDzik/l
	 5KHy0n1/QVWGgeYva+/GPAaj29sN55RCNaaZLPefRj/cz8Fc0RlYG7OHujdJSdOVP87K5
	 WOGpGRG3/cpSTXuJObD21QSUJcdH1OneRV5CWcrdebAjvmDv0/da5OhC5dsQhOAG5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAl2Qqr4;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57114606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57114606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAl2Qqr4
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1339995f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908065; x=1797512865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=DAl2Qqr48mm9SX3DzGlacgapSleZocpuzAyiuXE99YnkRzLjFLZs/E7njif4HsnFSc
         GBxf8mf/DXUu+9YxHpoOPab5KoYeVyHrlLfl3TDPX7hT2uzDt8aLr1xVLMuajt3/8f6G
         JAjvXcxbMZVAO2UOg4XgIpeF7E9Vso11KHu/zHpRHbOqAOxGv24KVB7zIEC/eNMzimam
         tak4DjwYNnFU6RQwnN+kAnYhf+tt+aopLTr66OV0x0EN0GRxhaMj+Ldt/udPhSmmo4uN
         YKss37SCFnDI2eZXR7t3nyWGc5YdoHVwwH7Y+SEH56TnlESZxsOw7z91G1fAx+eh7TNN
         OoGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908065; x=1797512865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=oxYjvkv+ghEInQA6laqiGi/xqX5lw45LIP0mR8v9W5YTolKV+OMdMMsl3hDLC9eucj
         9RDrtgmgtExa0S1cgeT/uAXL9Jh/u1Q7qunATL2gZdh7shVz6bxFe+ZBmnKDhJ9hj0BP
         JJ2H635okLSfLZ1ky32zfHOi6ztl5axBqMk+qn0aIc9wrLYtZpJDo4JiLQ17Tbk0FQa0
         vUGKk9myYBcJayab0IuB9feCueS38fsbNVTgOOPXj7brmuhauNH9P0dtVfnywL5UY18i
         cLRPslwH9qYl8F/0xOxZPNBbzNwhnx1MlCkAFFzuujhye8JoaysdVySLU/RoTGLe2CeC
         ccpg==
X-Forwarded-Encrypted: i=1; AL+hErGgx7dEtcLMQRva6auiVnP3nan3HPwXtD1spTFMva5nbG+ECloA/o3hUcne1El9aVnvQ6etox2DLxOO2wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnzsXtC6t1G5XbjO7czIhYduBpkVPgFI0vfaLaXxmQlEw9VesH
	wUbwmX7a++mPWcTAYeNOdMbTwCNO96IY0I0rHl2f/y3uP9GEAfXXW8Kr
X-Gm-Gg: AZFdTZf6CnZBPekAEqTvSGapMirjAiReCTW/USDERUYmn1iOr50JHz9CEqmgW4d5r45
	6wwgZbd5VeDxndV3r4jtQVbTqqukK3rgfiuBDbMOQgjokVaoZMVQGgouqy/gAvUz71jzBF2M69E
	8uoQRyYWHj60tPdBbE1bm51jKR6bMlfcUTgH3vJ5BT0JYZ2SRw9hvgNn6nw4faG0+UedKRMLFef
	bGVCpOR9QryjcJiDyhzd9IX/yx3CaZWROfdm++3szTWIxCo9m0lhLzXCkPRDQmKjA++Y6ZNrA33
	SF8tGYcs8FLO843KWV6EVrgC/Vkv9ZUk1dC7C5nAZfADUXIFTdbmyE40p/zxMGzfgEiGj53ENlY
	xggbSMWamGMK/V1Wg44CoPGeZCWBXTr4orXPMvXirqSy1RIHmIp/BkiRpN77r/WQJTJeta+Lcx4
	Cc1i9onYoVmWlG+MTKKJQNurqYikcuLiCID6ALNH4gZzLhWF9vvHNxnCAkt3+AgnHD01dRw8UD2
	KQFGQmTi1kADpyuDZbddw+AFZQyorX593eEB+eCZ9uGuHRNQGoSNWdh10cBqUGevy7LccUCgdqO
	fRQs9qFuWSJdmITxeYmI9jdh4c0yN387iJQ5OTD7Smwe/aIEJnE=
X-Received: by 2002:a05:6000:26d0:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4e045d60485mr10848408f8f.21.1796908064599;
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] ARM: dts: rockchip: Add support for RV1106 and RV1103
Date: Thu, 10 Dec 2026 14:07:41 +0100
Message-ID: <20261210130742.2028484-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-3-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-3-weihong.guan@gmail.com>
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

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> From: Simon Glass <sjg@chromium.org>
>
> Add support for the Rockchip RV1106 and RV1103

Tested on v7.4-rc6, on a Luckfox Pico Mini B and on the same board
used as a Pico Mini A, both booted by U-Boot from the RFC I sent
today [1].

The Mini B boots from the SPI NAND with the root on UBIFS, the Mini A
from the microSD card with the root on ext4. On both the root is read
and write and a file survives a reboot, reboot restarts the board, and
the arch timer runs from the virtual counter:

  arch_timer: cp15 timer running at 24.00MHz (virt).

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

[1] https://patchwork.ozlabs.org/project/uboot/cover/cover.1796900951.git.angelo.compagnucci@gmail.com/
