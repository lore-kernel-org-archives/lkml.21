Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354684;
	b=eovvzMFofNXD6OLWCC2D1XbVNhsjYDPatYjZl5g5G3n+WV66cucoWAq6VboKf3U8zhIw
	 2eLbqCtYzkyNhn6rbUTYKSErhWHtwSxJ9MSgEn8wA4/IZ/NTW9wABf4hCGtIV8IuE85gL
	 xEI1Vy0HBCukR4Il6SYbVhXHBHxKMvmXZysIpVcc7nCEe6Njg+RiCvqeSGarglGSZaky5
	 1kYvPI3DwaWX61cDGJ28AjTB4HcpuuGa29fhZuh9OoZuOqidkpmfJ9XLMuBPX8Zg4tfvw
	 cRgSBVQKqixe0gID5DvL7vJcm1U4EBcDqhAv6604zyojFAeF6tbHsg34mJ85B39dKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
	b=tFimAF1rD+SV7Zx5w04X32HjOZUaYp9OBdBqGklR7dGs5iHt7mJN21c45hMiKkWmus1z
	 1oJQ/SZEgWCFGHaeHAYcO8o9NHEzphb0IH1gUc5P93Wd15GbFMmR66/r9yBXxCP/QFbJ5
	 H4nn69yBraOYFGs9XuqzJoR0anbJchOa13ISjxQ+c+QWWAAK6UEN/SG+qK2hkeJY1YXzj
	 4oyw2X7FQzVeoWkIhGNkfW8Nq2W2vu/HangkbUXUqNaGAlcw6Dd9I0WPeZPInBe0kc5NV
	 4WvReguUcM9vsy71pEXZGPRiNGygNBMcAcXFlnqBhKMmBU9gojQzh2d+4ctgQeTjAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdVx46h2;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1130606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1130606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdVx46h2
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso1200094eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354683; x=1797959483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=AdVx46h2yUpLZwRfmXsr5jyvfUCPWwix55sdHLFmSX59QGJ/0ToTnGhEH8fO2P5iiW
         YXrKJskboBojmMTZBE8vpZLFyR3rmp4fD5HEiSMjYzWdpD5JpUHw9MNpWp+JOwmFkMdt
         zPaxew7UGBL1LbXD5IgeQh2X4nW1Uqhn7ooNe3UkEOa2fvM2OB9REqzoMiVhLe6FlqKv
         QdsL7y4f8Kznuk7WesHB18bOJBp/vmfS804+CGTqJLI+g+H2qGSKYMzELNr03ULQoJe7
         DiNQKfFLs65imSteV+NPCPwcO7iSLrFEnfmtpz4gi3EWkl7zSCN7HkZVw1mdU1WznfgK
         JZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354683; x=1797959483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=ku9GKQX6/ozzGV9/RXINaBtjoqs9YkFVfiHJjN75Y+UcgjH2XfSiGlZLNQT1NA78PG
         KkKqflMeGLcnGJ7VRk5BnpVqf9jjakorU6X77uKP0cWEs4SYn2I3CJqJpAY7ngDzlj3w
         ocFwI1oXch5pLb2Cikmqtb1W86v983l+Y9G8vanGKBW0X4iHzGbTgS3u55D8xJxy24M6
         1+QpNsDKSf5Uh4Vk35Pgig7D+WT7WV+ZXfnIrjizw75u+d/ympfmTBBfZOMuBW7ixy8Z
         IpJoCQEjf+FjOw7xC0VwWTceaj1h2ykQCjv6D3PZMGIUDy3zwMTj8R10xP+GeYyt0m3D
         kv/Q==
X-Forwarded-Encrypted: i=1; AL+hErFnENDhg85mzR/wUL3n5y4cFnDwEzwjV02vT+uVUiWWhRIg0LBvFj/41p+vT7PqspIi4x21fTjEf10QyOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSsmDsdwOQDZmbHmTE6IeEGiHsbUjw+lpAOXqVnIngvAhFTpiN
	jHhdGj5aWmSGEWVANVZsaiP+A5ieI17R6ea2gX4jwL5HAHCP+bjg/Ijj
X-Gm-Gg: AZFdTZcZHg4PH5rrISN6OcOyo6HmdoS3pROQbG9OGYQfuGkvFSjAIPy15p0LzuZDw/e
	K5rDlOJInSZIuLZ1HcQ5MP3rmT8RMc3xBI5iT2hB76w2jFfVSV5lZ9mAplA7ymsiEAKeqilFnZU
	+VmcXHqPnsSp7xYUOMn3avwXOGr5/IGnLv71Rg1KLtx8qAFlYKBU8jyTqDNgNlQpIWoiF4xBph1
	RpMnVPMpFonUBTkO0HYZfL1NGYyy7RN84P3R3c89mz7U+y+cSqu8VNQ8SVPqK35huTI/fYsalsB
	/dbDbjo3RGIXFm7rmWiChmRVSNhGtUyY82QDjONr2wccV+sy9zb5wk/aLs5islpETLzB/x27jGv
	yFSmQvxlfepQ3s4gh4xqaBhZQn3A7JrT/x4GFP2Qc+0ZCMp0bt7Tg5I+dCVrC+GruMzhx17Shi8
	ZOTD0Ij2Dkhl0zQcDulzj7crk9RQoKRJr2OuxsCMXEE3d8yPqhXWHjkGPg2KaEDsksuEmymmiqr
	YPfrxZK5g/RsrsuykWyEbjKZJFv6AV7Dm/xvflujGHPj+LXrWRFgLJZWnlOf+ot+M2dbPtmoMuz
	DhSVygBZZXcgAMh9fLxn7O0SO9slg++CGrkzoA28+vo3Mljk0noB5O0MNXXYq5CdIj5eTaoryOf
	v
X-Received: by 2002:a05:7301:4705:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a3ea82985mr3037831eec.1.1797354683011;
        Tue, 15 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: verisilicon: leave room for the JPEG header and one stream burst
Date: Tue, 15 Dec 2026 17:10:49 +0000
Message-ID: <20261215171051.2074901-6-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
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

On Tue, Nov 24, 2026 at 04:40:19PM +0300, Sergei Khomenkov wrote:
> Add a minimum plane size to struct hantro_fmt, set it to header_size +
> 64 in the JPEG encoder formats of the Rockchip and STM32MP25 variants,
> and raise a smaller coded sizeimage to it in hantro_try_fmt().

Hi Sergei,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, then
your v3 and Arun Iyengar's "Fix the JPEG encoder format handling" v3): a
sizeimage of 100, 600 and 700 reads back 688, 688 and 700. Three jobs
into the 688-byte plane ended empty, with no fault.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
