Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=Y3pwMynsNI/wIa4/udmVMggPwkveflQhqY/DgyvRvqaofu2F8U2SiLyGrVh5Zb9h9Mmu
	 KNfN9qG5BP7xKpA8CP3u0HH7Ry9df6fQQCjW4gkchlF1f00iCfNkjezjP20HmxZN4cdwk
	 8p0t36NkIWcS52RTmLZCC9t95Oa13nYCOyj6EEe6kgZBZxwFs/8HPrODqJu7ZrPguwAkZ
	 bYMpbfBK1tWys/e7Sc+IeG62Heps9Tn5qXpTzLgVa/66+hOelGmmGYhmGBcfWqVT6CaLn
	 /rqSPTIjL8MYM2PZwvB6lVAtM+WPdLzgQ6iEM6nZb3EecAENg2VlzvfVXN/IwGEB+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=Mj1OSOObrTA1cpxAiKxyUvHAQkgxaN8wyBCX3RG+Z7r/r7y062N2rGwdxtkDLQpuFok1
	 JkYLZLxLOy80ohDs9GXWVT0R52xeUjv5LMWSbnvckA9aLarum0fF84BSz0ri4wx+cSVyi
	 1ZWpk4mPVS9t1f1KCc95DgDGi91GtY/qgYsLkU6Zv0UCgYHyix1YIEFTljvlBPKuE7AcT
	 Zv5oV3/uiJDWOmivVn/uhoZAtVJqnslVAz6RxnJozWqXygtQw+uvRck1mxOaanQWjt3MZ
	 vB8Jg3qWN60g/iG3To3IYt6ZRM29xe7VAU9kKU4QEaIZNtrxdgRAeP7/orR5mci1mCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729B2606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729B2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4ada9579947so1713243fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=T7O0VFEw9MP/B9gXCHz83gTrZ886TR0Ach1NMz1egjup5Exte1v8HZEtyCSmAo17wi
         SAfSdGroymMTDX9w+/PD6hcB/QfqifvyTHn5PixQvY+SWSTzzS71vaTfZaaYKoWtvxYE
         qGKRqt0M/hk17qvFgZzWOs8eaNt0ayfQhEbaciiUAgR8j7/DpuYGxQha5vZP54cGYiEV
         vIGnSBStVlBEMSsS3zUJVcVERktKzSVK/VU6Rgz1C2DFUV8sc7J3lfqgY0jrCPblkYzu
         rxOVQA5TFMjJVRt9SJf5jfR22RzvdoPA8I/b14bHG9Ti6JTEPeM53egN316DgYhawND0
         e9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=eDVmJLeU7EmtINv/GpwCJM3eEqloP6ymz92N1xmRBUxbkhrV2LSF1NJr2e/HhSSAc4
         FGrmK7L6DkL9yAzQtYoMR2igzPosjmtdPqyzZR4tKX23VtD2Rc240doCYPeW/MycmmOQ
         d01qt8mqp/VGGeucujPwetoTCcObnnyfzQNr11GkjO5g/J2tgskyiNnUCDG82cmQkTZ1
         53ThaJoV3v24lNYi18aCWnus9BzN/TAXGCWhGlDJvtx+I2hTEGj0o9h0kS8AyJPsfF3h
         z1tTj6RdDht+zp5hUj9DBQIt1RPRouuS5hj0BwqKB00x3D+Sq3+h7mh8BaApSOmMj7y/
         7Owg==
X-Forwarded-Encrypted: i=1; AL+hErEr7z1GojIcdKi1K7nc+D259Cf4Xl/Vm44YALD/AqSENARGvgpZBWZPkEPi3cYrIa+bo2OUBwmwVuLa6cQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kLbNhS2Z56OnhBKdcNhNj3hjzczmNymFgB+pxYtS5m5PAIyhS
	BbtVFvUrYYm05L24Knwdtv96YEIv8Fi2TtzpLXX6xneaElzSkqsFhRc2
X-Gm-Gg: AZFdTZfK35/siR1niyQzXWVGXa2P60Nhke9dGit+d0fwY2i3brlSC67JR8R/HUNJ/sW
	LpyQfSMk5DR04xvDbSJosqhVgN07wqe4l+cDzPPMI6Rq60sv7qDU0SBXe8uxB2PJI9ZPJrd/jwi
	Lgf/oktT/6cz3MwOIOHFPv5m3ejXzBZEt157eC7JqumKhFV3A3uvnDyTPoMIDEZ8n9sqwjh03ED
	Xc2V1LQYKvaw9ZpFri93s5bhzVV7XDa3goYanAuojoFMXj38MznnzkPjiL7ov+T1uYgBCQ+guCI
	yeVJ9OQD47/XOvkotLLMFVQP3MBlBzBzvTOPnYKq46otMeRyyEgwLULA4sWXMZJSkBn9Q//SVUq
	iAyY6CgtPc5cECVMauZpjwRyY11OlysDGWTE8S6404bKEA7/D2FddSbJvtj3eqlw8cv/eUCJKY2
	Dtjye2oh7ryLPeRaCwqs68PuPZVenL0NP3EgSOmI5i8LDbcmLwDVxQ39QmMOOI2OINBKlOR3yMf
	mpE1vHaNCt2qIuirHBgLXvd61uWhg9QTyN6pX9dlOnzfnn3Lxt9C17QhR/8r327osA0sSprxi8Y
	lYkmbNTJpyXR2SX39zAL4de3oK+MhK41a4tz1KqdZMWgnFXUlExN8r7tDTWTaoSiOOr3MFEwOEQ
	cM0fqfJZDksBhZjwqXLpxpWG/4/rUd/etlEQ2wC71J2c+ZpH6eIY=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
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

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
