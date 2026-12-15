Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354673;
	b=hWq4bNkHsLFfj9Lu8G/C9Nsv3eO6djndO74R89CCogn0I03KvrMvMq1S7xHclZtajV6R
	 Jclo+Fba1T5XRmqWfRt21+hYSGFFZgFhozXGmxe1msrbdN9El0D+3Vyj//EqDF7zj4mfw
	 ksOoVPsVyBjMimEf3ZPmzqAb8EtDhqKYbjRj8t3InY7P/Bc+FlTXzfL3C+N9W5qPQMgzq
	 c/AS0ITnWGNuZgE6Q7DAkYfyqgc6YWD0Ntm8Pk7XSQtNlCsEDkCAruu94gwtZ6GAqFdI6
	 aVYpegtlHNO+X+RcdCRsnaDpu0UVhhOa0I0rIA/PBvYQvhVrgpl5FdIyVHXj32zbHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
	b=i5d4Mn8M7FVs1enuxaPnw8gnTtrGoehHLLxibJHPScS9Im78SEAmhLcIxUcAOGT/Jpiv
	 xUH3B9zCvjnst2GEiKh9NL6XDv1mPP2H+QvfABtCGL/WlhJnBdYB2o9KaGExY/HXuLCIU
	 je2PDbo0DieaMPL7J8b10N7n9Aq8TmLKFnK4phpp7Tm+0Dbr0REGU8AIefv2qPGhY7Csf
	 DR1p4q9epa5Ufkp6vL+gmWjy4VHtRfAc0mI7yUB1i3vBphBofNPl/Sh0D47ahzwmkVDuG
	 YoaZWbQbpviVp3yXVQ95yKhRR5713Wb1EUvsxhT1q96r1AW1EXDk0ZiklGhuz63OGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHBqrRR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106B2606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106B2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHBqrRR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389abda70cbso1610722eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354672; x=1797959472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=jiHBqrRRtVnrmxti13juMV9B1ZYGguYv5p7Rf7th/bGBB10we+gX/jljSLwxtXTNF5
         toHxMbNOhSbbAmQgxXzvEUSdhSEyzsfyANsUMiytLeqU/TDMSmbvc8Fh1mHculx5wttA
         7xgtIMaqL88KwB/4UZEnlXBaxVjXmc7obQv2ejVCihW8iJEkYUYBKJuM7492XNPg6pZK
         J+61iRXjVm66hyY8NfIRGruiTh2ReNrpDdF6FH9TQg04GGt38ePg+U7/kIKV5SvMvIEB
         c+80uuoMIDwKoJ4gL9qIzSIOVZEGtoqiSJxaaKTBxtO29vqKRazc6e/ZG22nXiC0xjYv
         XWqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354672; x=1797959472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=uTMAzidXWc5f/Dbg38/xaDMreV2g/7dKEpAGeP1Fc5/gaJ0o9+mDCx9KUOzJJ20E4R
         Z0sogd2tO4Lh6GFjpBTCLHsMQ63egygl/4BIovvi+7CI1JFt/EHozVbss9UBb3o1pHOK
         skN8w5QRualjtpXth+4VlOBxCM7kjZzx4zU/+dSLfpz6GDmcZdLQ4gZHtKYoolGLO7HW
         h5T/Bvta737ScmLShpQnYBKuGhmqtH6snRD0hb6TTyOOqlRCkx4WOJtngFIa7GS+oyLB
         QVTFMLQlHPdh6NjDBqWYNvNooPzQUb0Aicy+tROZCY8ej/T+2m0/pYEcSTCPYtXl6ifY
         8b5g==
X-Forwarded-Encrypted: i=1; AL+hErHU8Njyaa33Pb4yvHOo3yZTy43aVbYDkVhcZvyhVs/JjcNwV2vtCnCAj3lbGUGcNhl3hHKMaLazjm5l9vM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnceTAGRhqprJphXicbTJTvvIRfdk6xBTUo1BtvnLPGvdyIysN
	HhzkX/5zNST4NEwsECPkCpnZ+jgDn4C77ZgJ4oG4aDuyBKAu35B1F/cB
X-Gm-Gg: AZFdTZcu9NEIPxPEtJNbu2/6uOWCx4NUAuAtmQWMmxep5f/udO3aIK7iGCjjGHjzpGM
	kshv07YIE9UWHsqeI/hDfNLZKU3L+clFWpWioUS39gLgRKgHnjUc7+gKDrCGu/7ZiAGKG/ItkJX
	6OKR0eWn9BZWquCpXJ7yiMMFOia0RSwx1R3SiaEteE9hHihrdKRXiqDmv5Gx0RiAVOd9wxSe2f4
	orri5cxu/OlKvB4woSvBExVwdtuixHyMDr0ANBIQvK1z3GM4CPK9cu16Ccaq9i2Uh1as3yrG5ZF
	4YPhzGNzXxNKnmQQ4jPGvkvFvFmX+GpAvKLX6IQxFvaZw7yOybxZOkhUG5IXRmjoqMrszSCuDfa
	PadxSsMoXfb8nwf91NmLzvVeSG8QrVFn2cfn2VkwwnLkE2JS6JJ42dGA3DwdLInsOohZ2YnQVnR
	r7vsQcGdKYgz3GAG7qIJD27p6GQ9Z+Krm+E5yjUGH+0WNTPpzuEWavFK+bvlzTYcml2GIqzeDfU
	QFo09C/aqOy67vPkHWI7cLtcNrHjggfcN/6Ns9SQ7jUqBR9N9trZvqvkoOXIhpePCj+6e3BAaEn
	nsqPIc8oaisrVjfMRcCe5WmZQiJ522rJRpfwpq86sqp5xgJLbu0LfufAwbN5YtYEIakh+zhFFzE
	=
X-Received: by 2002:a05:7300:72c3:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38a40782aefmr3860065eec.3.1797354672088;
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:10 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 5/5] media: verisilicon: rockchip: Limit the JPEG encoder to 8176x8176
Date: Tue, 15 Dec 2026 17:10:47 +0000
Message-ID: <20261215171051.2074901-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:57PM +0000, Arun Iyengar wrote:
> Limit both dimensions to 511 macroblocks.

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): 8192x8192 on either
queue comes back as 8176x8176, and ENUM_FRAMESIZES gives 96x32 -
8176x8176, step 16. No frame that large was encoded.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
