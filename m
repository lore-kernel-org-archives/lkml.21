Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251566;
	b=3nUiG5ApRM1L39z3gTCizmvrf3S3+D7olksOSj1TM1gkb5Pv37R2dLA4bpJ8KwdO1xdT
	 cJ1VIxwJOAyL9DDffi4DyO2AWnUH73T1P4r9/14femz9xQhxjiIyvkhWZjYzQn2pXFFek
	 KaA3lpUNQBXVVd2Eu44pyiVJO5Il8XNvC2tYyGsBT2f0+x2D9OKwOAhCqCK7a4gzPtMEA
	 4qbd7TsNSavy9JoQ76FCRin1iJThCQM8vP0nfqoSGlYj5Sv5hAp6CFvs+kq6auz17e0ZM
	 1Y2//IAjA7RZVbvEmHBRzlVMtkm1UZtJPinz3/FJeiGJkU09rBG4QlH8M0Mbii+6DxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
	b=e6P5S+7ROQWUtlcMoLk7O9xXa/rpfF5tqCBrrL42Xe2G/FZBOXpw8pttc2p3o5L4bjBA
	 Jq/uHAfaZO6dW/iicRKetnoFJH4owmlLFbMYecRxDOQsa2bLx6/Io/VS66vi1ueL3bSSI
	 NEgkhH65vEtjYEQyrVp9wcc7totbNH0P473gLry3U/CA4FvbpIagk1YsgVL+tm5JE+7uW
	 i8LBewyb5Nw68U7KqwNGcxXMNKl8fm5+kvfJTJkQJhAGB4204VJ3TgNu65jZW/oOdural
	 X+O1BvBsx0SaquXc6yHyTfAF1cXshUu+D1AhN/AZNjd9FOcCqHPXrNO0w3Twd5AgvwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qEUba/Rl";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50D3606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEUba/Rl
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so8162790eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251565; x=1797856365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=qEUba/RljwTCMvGajGfcd8/obeYnihLVwl2ZqkNxCoUl4brx4h8sA8oYaOMQxf3+wT
         qTnC/J/B8y9PIs+Fy/n+Jz++PsIGg4xbJnSPKgFGEP5LhBbaqidGWhEaACnjzawvRcYE
         jyVpJr97JEu1VwTPjJh0geKB8Op2ocPwUTZCWAjHHgdBNpKAzEved/tRHlsexIu0Egr9
         0wm4TACSismfL5cujeH1mHWh2xs8pTaOmnEdn9P/7BkcxhRcatbo5n1PovlzeIpnJj1M
         NFhs3QoUUn3FJtZ00M2ppKihRCSnyZ4AQFxYryBQDWgaGcvKIMm85bZN+0fb4PRq1rqC
         QI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251565; x=1797856365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=Vnoru5wY/GLP3AFMa/ZMHFUTDCuV8fYHyxJ5ACVWnFQz7MKSgRU6rCPKuqrdctFd6T
         M27gRDD1oMnMYzr0VIySWuGav+rtZ5wuH/SpP5Ib6ZehixBF0YIdOVOhvZ7ZpUJKBpEC
         lJisxBkdtpUcCT+VpxSNJWZOJ+fjue8r2ulJMJMXLAI3CF7DCxClQdX67yM2M1eA/vqZ
         x0iX06G0HMi/mkYBBtHI1E2ouGe6cyErO5oIrW/3ett/mwLbq8046sBAY6cY/mpnnb4M
         DkVWH/sZhd6pwdd+sX2BjzyAoI9x390FQtpljhZqwioEXE/RLJ/PNjkuVAno8OyZ8p4U
         LUFg==
X-Forwarded-Encrypted: i=1; AL+hErGKQylmoWJEEAm8E1SYNT8Jeykg5eq35FDDBaVHJCaz5wX75s1gKrb93+xP/L/fkXmQ5TLgVGNrSSX7BQY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P6VHlCEWVoTVLThYXm6xeLeeDK+oXVZnoOqJnClLLoiIMWD+t
	DE534Jt0q7y6UBsLUIYyweqls7V+Bvhoxk66jPxZnEdOip/Jl0KKfogU
X-Gm-Gg: AZFdTZdI8Ee4qqkQjxokNZBz+HOuyGd94AWp/gqJ+QQ74BcpgUa4LmRMSOkXBQVzarj
	mwPqGcqyeE2hFpe2j9/lwYJDIhsxwRgAClsajYkSdmeJeFzWkzJojHV2+XuwCwvt+CY7u/TFEdh
	YSFAcXmzMIHbwnb2Z8K5lvJ6sc+86yNuDxJviW5xpaXA/4C6M40dfeoTJKEfTCTENRnXpDt36jc
	ktwYhErmf9zGJscoGYHEQIAFuuoIBH/iPRV/1WUkDsp03IboSieKesoI9Zfz8mfFVh+t3QKwUiK
	mDIZphvE0/FB7qC8HV5P4IgwF9Hts912s6UVkPb865P7ynUPd30SJ4PjWaxxxb1selfxO7k7Er0
	v8JmF/F7m46CTJwZobVMP3SdDok49BXaWYBnDVYXOqVUWX1f5feu0M33L84o1V/FzZ/v4Inb3eG
	ZantnBQRjekFfzpBtoDWXpcRVKCckrhjbnSgItly2jxW3wrO5eNj1rqVFRPm4iyFSE9EvCROSpR
	ZJst/yNKU28MM0gpyMJ4TS6z2FSC0SNRX8qFz5lSKK4iRLtH4Wdw+Y5jM1q1ryHT52AA5+fxS2W
	/K3vnG961MmpuEcjYiIA8OUe8zhpWpH4VLx1ipyTiGgqP57kuYETKeKr/nBSp4bMd+GIEZcnKJY
	IDruG7JGZWWrmMXf/C3xo
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr7280914eec.25.1797251564757;
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 08/11] accel/rocket: restore the NPU clock boot rate before powering the cores down
Date: Mon, 14 Dec 2026 12:32:27 +0000
Message-ID: <20261214123230.1896182-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-9-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-9-royalnet026@gmail.com>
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

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (report in reply to the cover): five governor cycles of raise,
drop and power-off with three processes, and rmmod at 800 MHz, all
ended on GPLL at 200 MHz with no reset. In those paths devfreq had
already brought the clock down before the last core suspended, so the
restore here found it at the boot rate; I couldn't make it do the
lowering itself. With another driver that didn't restore the rate, a
power-off at 400 MHz reset this board (in the cover reply). The
shutdown hook wasn't tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong
