Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354679;
	b=n5WI2h025bT2F+1FW+oJfptm0KxB3+Nv+Z1O66rK+5NaEMW55A7B4jrM0o0QswMGLC+k
	 qbIVeV7GW5JgA+4gXq5GKmW9Q3WBrEv+SskdLGGpCRtO0l9kUgBritI+VKUavGpquXHVc
	 pgy03vjTWbM+akGt/zff6FsLcPlMnOmFQlB1isESm4V3r6k8PQGl6+0QlspBQyGsFXzW3
	 QlysFjHWkCxHcxqIN1D4DXGbk/bfwHRPGK1/lTvFu6aFqfufMhvE0zaJ5KQZihY35nmgE
	 rd4Exr09n7xHH36ztTZs/vUM2lQ1yavf7w7tdBSI+6O3QTI2sKQS8UjTdYNnzJhKYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
	b=pXckNNnSEMLqhnu5DLsmjSK6ythcxN+iX5OjwNttl/L7dxxsh4jz+vh6T6KSknWav4k1
	 WCjJuJOnrcqmW3Zlw48tVDHBkoCN+SJnKxtMJ3IogqmaNZSEqIacDizP/QFJSFK7vZ+eO
	 fDAilqHFBqp63RdTYjhB6+cRWOp8VSzmT73AtB2SBzz+qRVjLO7YTo93BvipVF+PgDl6f
	 P57CeZuxB7toUCOOxWLCLZW5V6SedQlFBFISsKC0MD+0rSj9mehGOc5EbQYfeNPsbPhlR
	 b0KUZ0imWQDTBvFz3imH8BWq/2qNRoP23Dfis93xcFMDS8HQSuAbiuOhR13sJztuwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabRWekw;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B3B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabRWekw
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1473764eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354678; x=1797959478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=fabRWekwkPyOqYTshdeNZxZFdB+Dusdzwhxj0jOzpgOidEdgzuzTI6V7hxynGYuEoE
         JXqlt6vEXeP22bmB55JSY9D2MxuGNv4YntnY6pzwPGtoK9JDhlQ88ODXtccD77vx0E5j
         Z2bX4F0v1OhHKCDgBgYre2KJoNc0zy6rlCIZRKf/WeczqFmV0Qc2ukFcP6HoFQvKLzZg
         RYLCJesEhZqn/bs7PEK3mgdc1IMCXQKV8Lp+6mL9+X3w3U/G2u92RAKDAXLsDStTKL7b
         PKEq88FjsCVrhI/2Gv2RFfMo0NxRX46m+LFjCxvlY9xW14ZQcVNQyPEGCxCEpe0jSbSJ
         dbrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354678; x=1797959478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=aW0Oohik+Spl2/3Im/WGpGJ+lVDN7vs115Yyq5Zq3gQImi6V3sj+ZNS/+XcCgHnCKT
         lOrN97SF3ylGjeMqE/IfRYRrfUb+hV2qGQNaZRgURwnqbiWet6fSUb8HGnUNJx64P1D/
         HuxWsY/xRNXz9U0329ap7ElAS5TKEQmzGmvGahBMSwEXiPME7NCqGZn/Hpmw60cuo+LM
         VEhpYIZVIqFbwK3/vV60hG6b1Euv2Y0HekJqZqxk/v+lgCCgDreC1hFMYYoLl6CS3bs5
         gsJ3SwWnCxlc49ijSs1AWW0CzW7PBPckA7x4483WEJPya3IySXt4qbGbNc6JTttpCI2K
         wYeQ==
X-Forwarded-Encrypted: i=1; AL+hErE28wOnVoLmvwWi7YJHQ/sQJkwKHfLOYyzBOKeNvG+/Ps4Cg8mB1az38/yDykW/ZVoiRvq2z50Kn1JxM6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgWmQhCkudD7vFiEyGz7tRURFmP6gcFVEC/JnHMiAXrJMiaOHZ
	AGxjjl/kzK38bgrhtZKLTrS6RZ25sWwVvZuBLzvjGjuUmb2rg+D+1aIH
X-Gm-Gg: AZFdTZfE+8YqAj/DoCy2wU2I0ebbX8wheZZfAdk5611Q7wxeQ7MPhlhycZaQfbn1tQ7
	Xetc7IoOIHpuqfS+ZiTUJCVBd6KQm9lYttyBfRf1l7lnOpv5n6GeU0svDdkAcNUgv8XZhxprjOO
	hLvSSybmavWnaZ8U7uHFYKq0fShgnsQV1g0q/CncxUGI2M5DBkeBIcuz+9s0m2e5ucbKbemGxBT
	Q3egBGXSGDSig7+nJ90OmbR7P2kzy3esGaftBr//y55r0SGOB0osvEAHYuks+Wa0NnKbTC57yI6
	P+y/Z5oMw+PSepag52ohoGDKr3xdF8lId7W6rk6wQxOC3VwKPg0uD4YDQz2DL2BSeEcu3fvxpTF
	CV/+QkDZqN5Na3TsgR3k7lWLrPe7eIXHNVHR//qZRfYtUjOjJ2BX1kfIvI7AvEE6SrBkpmXcBuy
	Yg3gtRffyCCOpDNActUMQjzPbvghDtF1GTBmW+gYY/NvXNDqmnENSceLQ0U2y1jtuub5JLGjnQN
	Us34Yfe+hR1sVkqe06IQVmIG0VVZ0tGRoGsCYGnsG6Ig1EzYGFwiB2ZMcny7CNHsCotGYsUcp/L
	/HBj0TOxA6cMwUK7oUolxMzaFJMpsJ/OfL87jg+4cpZyIApcyiQCc87Pjkjtj24pdop2mYRbu8U
	=
X-Received: by 2002:a05:7300:80d6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-389fc94be6bmr12701346eec.17.1797354678004;
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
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
Subject: Re: [PATCH v3 2/3] media: verisilicon: program the JPEG encoder stream limit in 64-bit words
Date: Tue, 15 Dec 2026 17:10:48 +0000
Message-ID: <20261215171051.2074901-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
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

On Tue, Nov 24, 2026 at 04:40:18PM +0300, Sergei Khomenkov wrote:
> it write up to 56 bytes past it. rockchip_vpu2_jpeg_enc_set_buffers()
> has the same bug with VEPU_REG_STR_BUF_LIMIT, which
> rockchip_vpu2_jpeg_enc_done() reads back as a bit count; give the VEPU2
> the same limit.

Hi Sergei,

The VEPU2 side, which your cover says you couldn't test: an RK3588
laptop (VEPU121, the VEPU2 JPEG code), v7.4-rc6 plus the laptop's own
patches, then your v3 and Arun Iyengar's "Fix the JPEG encoder format
handling" v3.

Without the series, a second YM12 job once faulted in the IOMMU with a
write past its CAPTURE buffer.

With it, a quality 100 noise frame (1.85 MB when it fits) into 1 MB,
100 kB and 8 kB planes ends with an empty buffer, no IOMMU fault and no
timeout. 35 jobs into the default 6768-byte plane ended the same way,
and the encodes that followed in the same boot were good (1, 10 and
50-frame runs). So on the VEPU121 the unchanged VEPU2 interrupt handler
seems to need no stop like 1/3's: the next job doesn't time out.

1/3 is VEPU1 only and the RK3588 has none, so no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
