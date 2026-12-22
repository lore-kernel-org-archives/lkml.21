Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977545;
	b=kSS210TM0o5ZL7sAmWnPlSJGKmXGd+6Sx4SaQqTS/0rSuxgLcGH3s3F4fO9lyid85adl
	 Ckt2ASm36ph/eSFdOZ8DeTON9YjdPVY1ef6ysd3uWu6J2K1lJry7SjeHFJ1oSUptxfa/B
	 Nk91BpzQTKh2ReyXAhAkQy3+N8OmPMwWBU9cJyog648cqA8DxUmVGMTFQvjkXhM+KnIUH
	 +9FCOVuTc5MOeWxOj09k4Tswz6aR7LO3XGSOjOVK6PchFNfZ9YWYgvjnFz2trAqJ0WZj1
	 +Ev20POc5Q9OiJT9E0iGNvpGluppDMZFjTyUOaDIL6o+GuCos1nxfv8kUxpulkMwijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
	b=tg7V4wKIji8mrb77aCEIRrgPSYCT9v0iikgTGAZDsS+9X/FFzOWN4C1/+j8dQeYp4xyY
	 Y6cr8ybYqrBPe1w9J/14vWJCqsYFyI7M1JqAsMgnEhZiAf24ndlPWGFu213eOv5Pj1Pir
	 2ZXSZiHE0rIqPXWYd5mdbqkjtBugFoMdme6x0/0yVBBRuXue1mzwmikmOukgkj5hioRZA
	 bLDSooB+WOBd1nosYyXSKiOZnHrba3UHJplUmzyt2avlBwYTAOmHHY4eWxWRHb7hleWZP
	 ZH693/r31t+XVN12bhhClEpJdXJz3yY+cY2sVRe4c//TBehLaMnMemZcpl5vdqNmf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CSWuJLKr;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ACA606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4ACA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CSWuJLKr
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55995a9ca3so152966266b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977543; x=1798582343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=CSWuJLKrQk+oJwYKSvHxLoE9uhwfU1LKKS4wLwtD8bsum3InMT7fiieKTjD8dBsm1I
         EqrW0/tKq0RXoUIl0WBve65amCNEGp5CYvDqiTwL1U8kRpI0cOEizYS3eXG4+RSBwRVf
         t9rC/ZVk8a0JdTS7hRJB7PJjmTuUzqVt71gGdt7wfeFNc/AFPlsOdyI2nh9Ty3+5ZrTJ
         05mPMsWn0RbJ/nyNlU0NUYSfVqqUeZS0qtwNdbf/xNA3SSRIU9NRJJ2usTL6izAYeDxG
         /AYoG5huwEUI8ElvwwBoeF9+nol8m2nDuy7WrATCy6j3ovLD8FUIu9CXH3cx5Bp2KpuQ
         iBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977543; x=1798582343;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=wzPc+7RdhDi60OCAcoiGCXJ+fVgS2BtGaydV0XGtQXsUDFA7gNcuVhihERikx1xCu+
         bgB15PnzswnxxZb/yMx5br8bJnzRdxMCbKTocR1kOgQoyW8rGs8P5creHi4wKa4JRjpP
         0M7/VJedmoRN9A1cyVeefPAR/vaK6qr9fkRlGdwjyQ+RSpra26pK7x7fvOKKTtGiZ7+n
         TmvdirYZ8eX3NShbw46bWfsg5cczMgbUDv1Qdh8A0SbAXhU6SWOvo6zM7+TOcVDoeDoB
         TrZRPkM11wufBFU+aq5+tKFSseGB4Shx56GMdDoRrDOYgEsK9YIQM0JZev6VwNbouitc
         UHjA==
X-Forwarded-Encrypted: i=1; AL+hErHX5GKVGAi6BTpe9b4K3zVHZi9v3otsFjY+wdse22lmujaIFwaImCRPm0gioUmrUFiGuxssumyM9VRITkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnhvQDcPoq6RrJZqO1sEFWADXs5fWcR+YNcBJzxuzMSx0il99s
	15YTEo/ErngDloniJqx/pN9UM/XvBopWRahVP67JGNBgLroHyDSfN9yLxdVOd7Y/Mg==
X-Gm-Gg: AZFdTZfmw4TE0SDq1uzn39pinhbUKUrwp6EqTMJfMWoneq5MYcRmWRYs+VQVzORE0Tj
	XOwTi/ly+/1VvUpmz3OUvDxiAa5+Lf+qIqlrSlPTnVgIXXR3HPsJpyxpmKl5al1HPpnRnHiMYZa
	25quxMToRbChxHeRhIYMC3yxBzQi+bnyL+8kuv22w+BW3+aqRHYNz/gIjQkYeqINI1bbwRxaraF
	sUyRMk+KorUPux+kROaJ4opdoDnFSe2l89u7Y/dZDUNzcyyHZcMR92O7XuTigUqyBA53Tbafbpb
	PQNpSALrhukzTHGXUHeMg6uRw1U7cVKyk8H6xP1Wr1sTZzgGe0yXsfMp2SDyGQVuDlWDSGjp3tG
	2bxcI7zfkrp17fK6Bhnm0Fq6pPJWYg6LLle54UQW2vGycENaPnj2q4zbH86JLyhuXLvLEXdPIOZ
	FMifjbsEujRCSjJy/rlZDmsCEN4U/LD7A3xjRvXK6p5oh0V1R9W8eMnIgzIvrky7BPkkky3aXp3
	laT0KDtaCEZVsqs+5CLVPXfd8wYaWnzPcnY+6Nq2bjg8qqF5UtVrjfE1/ZpoFQPSCeVlwbr5DBJ
	8dgF1ut1eOk3/wuzs5hWK6pSytOZ3cAKG3hEZ7C6HgruIX6vMCemMmyVNvKgaLizuOlZReAN2u+
	SfVdc5KSTO2x3FZCN21mQ30nbaZmuFU4URK+8qrqp8S80ZiSihFCa91EjSzXGDTKjwHqFTr9CAY
	N0lOrXuzInIMtlTWC87inHLYbEpie/RyHwjAJsBzROCtkDMuxhxThZfgcT1/y45als7J1pObQFS
	3vNZEH0u2ob6cPXf0UU40eWlRZcohUsWZqsvO22pejicz94FFXo7KpKXoW9lmsGv6YlpW9IlgEJ
	rLTa0YZXKWjR84hYD5phzeZdcy07CbU=
X-Received: by 2002:a17:907:3f8d:b0:c55:d76e:92be with SMTP id a640c23a62f3a-c59ea807713mr233614066b.19.1797977543249;
        Tue, 22 Dec 2026 14:12:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f593dsm280877166b.43.2026.12.22.14.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:12:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robimarko@gmail.com,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 23:12:21 +0100
Message-ID: <20261222221221.3299031-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-3-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de> <20261222212954.1594349-3-julius@bairaktaris.de>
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

On Tue, 22 Dec 2026 22:29:54 +0100, Julius Bairaktaris wrote:
> +	if (cell_len > ab->hw_params.fw.board_size) {

Please skip this version. Sashiko is right on all four points. On targets
with a fixed board data address the calibration data starts at cal_offset,
so this limit lets a cell above 128 KiB run past the mapping. The limit for
calibration files has the same bug today, and v2 fixes that first.

v2 also reads the cell once in probe, where a provider that is not ready
can defer it. A firmware restart then uses the same buffer, and an empty
cell falls back to the file.

Julius
