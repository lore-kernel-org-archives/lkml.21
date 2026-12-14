Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214224;
	b=zsendBveMESS2FOS54asOvBaHCSINPP/MK7UEfeLQkd4dH1eGtsOFACDVE81Zin13Gsd
	 VJzBnLPpxeGqMa2kQp/nf/ysrR0A8zPshRO8GxbsuOHxYQLQQ+PFXv9XZh5379T2XNc/N
	 inkqRP/s8vXxPT8+38jsTLXBDTDp4mjb81PskDZL/2Pc3KnKNKuPcMYCkqVRivzzeLUBF
	 K6cQJTfdKLLEG2HHgYN7Np6ek1UTR8WPL5ZqW4ZNnShF+vDs/yPd78iLZt5vBObZ7SR+E
	 FFiB7sy1J1ezwIEzE3yesajh87+0tsmvzxYDcRo9Vo8F2W+tdA1Bx8i3OmD6mc5u73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
	b=q81WtAHuciiPcZWSBHimG+H7zHSRxqfZIAnju+6SKyVtbVmWO26gbf101J83PrJw/rCg
	 EH+G3jEp71JF2lml5RilP9UfOnLtSwZLJyIvm9MQJ1pidFY/VTHBuSyMhb5LRQ/9KAghE
	 ff2+UDCh/s4HuwEipE3kmkiZ3Rpku2X4EkeL4MhH7HUVngqx/aYw5wkzGJa9+t6p20E85
	 ivfjY2wnEMuC12DzAdHuLYvOisBJPw3ic/eEUed8JGGuo6T0LgeaZUUND0s4JKYdLZDfb
	 liDCG78NAlcuRllEor+1bAZ7eYZB9m4R3WZH5XBy3I4ASb6fFy6rCsre8/V+AciyqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BvwHY/mz";
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D8B606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvwHY/mz
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso847676fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214223; x=1797819023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=BvwHY/mzyRVIJuJsOdNZpHucvtuCGA/IaePXBbsna0hQETRVahkzK2WcwGXEm+GD0J
         N/JUFdVdirArRYuwYgoXSDEy74DvCC02XuRBmP2gndUvr9HJIDAAim2OK6HIt7655PrS
         3EUkePQuZ1Xp+nbFZgaET8MpwNo/YTHxQURw54lTj6lrbut82Evvq0cyDofIlgn/OWEm
         pOaEmfZZZ5kyGq5ePFmcjwIPZZhyt7qvtpkSTPkoInba9hcVLWSEa5IB0H0v+JKo2haC
         cf5xxo6NcSDenSdgVJx3nVXh8XJz4jQVloz7EyipbuDgEzvlTPL8PRoAfJL1y9k5D0Z9
         ktGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214223; x=1797819023;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=qobdjdAetRxaEXV3g+VQG5cMT77WirCYus9jXipHphwRCv6ouKpe8YN61QzLnLA03R
         SSCBKZPrN/n4/4H8rGL8DkZj2ZTA09uHcJdt3jGgCX+NgxwtBwOxwyqh2MUxU6bilcqc
         7xGVPA1Qy1/ta0d1l+zvD3z4yGGMokAQF9AZ9hp66rHrtQ+3EwiS0uTCW3osADq5wmlB
         nvFPj0YusCU7TZjYimAUKMD3lXCeNygkYchdxd+w36hQc3egd1sKtCEh5JsUV3Ujc15z
         Qh08maLhD2f+dOoIaGOmU7UPw8rF99j7o3gunzHn+wxSPev22zrJufgD6Pk0e13Gm9Vu
         PO8A==
X-Forwarded-Encrypted: i=1; AL+hErFAW5U/v/vMZANxxZVwn5tET6BbQmul4Ptv7xOZllawlOoza+falIUIWmJx9CBkU0fvzU3CuVqaSieE9aM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JEQHDaqmVAOIL2LF5kL+iuEE9njuR62nua96LIkNX2aTAuAvU
	ugjZd5aFeH+r2nHFBbFtzgWSahla7XSUYYmP35kTMtMAE7LWrQxLhZyo
X-Gm-Gg: AZFdTZeOuc5ox1o4LWToga55H2utMv1DLyrhmbstdWlDpB8GzJwWLqwHyp52KpqPDMY
	bQTeyfs1fozDABALxTBXPC0dlq6SwmorImKDX+suPv0TwK5h3tjwjESAWDobHcv09SjlTNLbAgK
	6Bp65jNLFFIkbWuSOJy3ND/l1BRfP2EYDxXiEbWeqNtVebci53PO/bS5563kO3OjcqJIUoRAUsD
	oIql7+bYFubRPovTp8TLoxjiDxyZgICYfFK1HQHHbKlnBtTA/qp2X7Z3kcktTnvidePw229Z523
	2WTMliCp+HBB9oe+8XsfQVpqUx9H0VAwz2r3UWyxkKnbPIcArlIOnXSmV2I5PnhCd3erqLPRlFq
	10M9j2/5sX6yGB3nJRukCxTmvHVlKTAJxAxLInPFo/A2pb38/OflMLH6dk6zoOCxeJA8MoDr8aw
	hI3FkV/m1VCcslP5DKhafwtaaz/jwTKSO7erOmgzrX6Gp7okI6MxiYmNit5zXqyGAFMz7DLAS5C
	jEGWrgHHLVaRBP8Ij2E+SKZuNpft34pJ7SO+/wW2iSu05IrPPUz6bXsSXmB3KR6ZQYjRYITW/W/
	nKuzxudgdetDZuTN8jmIz69E5mPl8bVkYN0kNR5CCl4CQSwhowPsUgxo/oKL4/kT0+kObiQJCkz
	NkoUxT8rGHTlSTaFU7OBv6ihjLT0NjQ==
X-Received: by 2002:a05:6820:2903:b0:71c:58fc:2a83 with SMTP id 006d021491bc7-71c5fbc2110mr5669252eaf.17.1797214223079;
        Sun, 13 Dec 2026 18:10:23 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4304905a34.11.2026.12.13.18.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:22 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/4] Add AMD PL Mailbox and RPMsg support for the AMD BRAM remoteproc
Date: Sun, 13 Dec 2026 21:10:19 -0500
Message-ID: <20261214021019.2367551-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203175731.661503-1-ben.levinsky@amd.com>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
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

Applied to for-next branch, thanks.

[1/4] dt-bindings: mailbox: Add AMD PL Mailbox IP
      commit: 7e476485a652
[2/4] mailbox: Add AMD PL Mailbox soft IP controller
      commit: 002eaebc5cbd

Best regards,
Jassi
