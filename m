Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467613;
	b=wm0jWvN1X+4jjNlW6SGWVCa/bmifhtYyB0unOB+tA2nXypF/N1XYNHJ4nZ/JNo0vFIhQ
	 HX4z/ejY65h7THttIhsudEP4dft9UOn1tVwb6FQyj2uDG5jX/5n7mVG8PWa0yt3L8keS7
	 L2TUq9tKdEHBbiSOc8NDnbOUj7UWKvNoqesCJgBH06LZ9hKJpXlm8L36Q7AscYGAY/1sy
	 dAfNS9iYZ263V0s5iUkpLtq5NMq45MRhl0qbRL/5EjrX8IVN9kWzPexQvgZ8GO53MpvR9
	 iXf8TRu3fwezmCC3EZZnyQRBExE11VkPzYgWxKjaIRlaylI22OkrW4M37mhIfyLBYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
	b=1CL1iNwvZw3JkRh3jl1Dg5z0NoazzCWH9BZRcGHweeJgCb9br5XeDbwwRllBbu0DWnOy
	 jBV/0YgIgKOH8Ge4BbIsHxAWKBXqH1+9N2x8Z83DV/NupxNCazICDrqh1lh5NNtHgNaoT
	 YxMiwFKSFQN8k19DLdXtxioTZ7WxVzjWyxrZgyn6kNghand4uWoGf6dVT9t/MtspEYSMI
	 YIA+KGTNDyir8Iwn7+m9dPssMPHDEIyuSIgFHJfa01iyCdwB6nNxgVfSBlp828a9bwDiZ
	 wA/1IrtxJqfFfOYukNsTvAJ1u7PLdRqMASYYVbTXGiPrwDG8eir6LUN6nCqxlVy/68g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyRzq2+i;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241BE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyRzq2+i
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eba406428so2770521cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467612; x=1798072412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
        b=JyRzq2+ifjQsmMCHSkSnMI0bPEhF2aL6ln+IZq9XhWev67hfGlpwQrTKkgOv+O6WfU
         tWnvgFFPengrMYmY+JmCAWcnKcjD+XCkI8bX+/nKxcwYLsxENsT33+yfrZrBnQVID3LN
         29jd/kYP/OXbQ9itK+v8dHWC6gMDjbT5qeE7qb//efNKrs+mpcvW43pOLPNNmNN0WG50
         /yIHKL77EPzCg8pARBZqQx4vS+Ns09HtImUo8FKqHWOr554H3A4Ueu4PhB04KwYZW4o3
         m4m8+mj3IX+F3JHvn5Aa0lRIG97+a2FDAPHBAvY3Kw9RwhnZH42lIoeoFTUV+BMmPq4h
         Bp+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467612; x=1798072412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLughovD7rDyV5NKYYUubvRF9XYcy3qmaiFVfYqc1FA=;
        b=RGwvBHeRJglIlYahpdFXowDz6bCbQfW55doHDugq8rjNGL/kaEdvFA9xGxeAoKDrA0
         IkY08QWOGCblrceiLUKzb091pOHzJncA2L+qQS50nBVVTXvikd0T8Yk9D4fzc6TEattp
         pvD4YpwJkkM2RsmR4VoAnxXX0oICShu9M3Mvp2uUOpOQIB7MG1a96VH1ChC1hbwCdAkp
         QStFl/Ec8x/FRS2fVoJ+/PHvvhu+ZQwZVPgfsNMjBW2hYgM880tEOwceYPfSca4/EwNY
         OTbWdU5RtMvvGYy6jNc0YFf17wtAIEkFTRmf9BP9s7D/skCiqcuB8fXrHyPJW/dxhBIb
         L5SQ==
X-Forwarded-Encrypted: i=1; AL+hErGlxFzB41m5vdOXPgHMzEzSTp/GZ447uaxdL/27JA2RiuXk9cN92f4bx0ftaLVGWUnXs1etgRG1v9vkBTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbplOpGyD9AYI9Zyv9NzWn8TAV71wAtKKxYHd02x6+bKng5qKa
	+vlH7n+gAK9367WanbNRSIyR6EJ6u1l3jrHscfH0AujnDFr9CNeFUpV7
X-Gm-Gg: AZFdTZeKtibfGVCvWTQtd4igRBbngUeROQe3iC1HxmpMEoZIFt+GROmqeo7agIiwAXE
	NPtht/6RmtYjUXZUP4xHgKSomVhabEEjiQWwxUd3RqOvBY4BtsQNApAyIJTJIX/wV5xUavwAOIF
	JOkb2zjtJSMSStvkYxegmq15zgG5phmfglx0hp8JUsXdXXHhTLDCvA0pXka2SuvW7WsoBFOSlrw
	Bp17W6Yg/vXWmvwZMp950zxplxbqQjhI+jRyIMKAJygtEddD875hFMIT0IERq7Pw+heUnen34HC
	mCTkG2sQVZFeCefVSpve6d3XXNIVKOxmJoFnFmtyMiQ4k0aVAXwLPMkIWAGqSqSXBOOAOKQ6eHQ
	bcaYcVbawUcyQ6KO5a/JlkEq4C6JsZBvpXYDkkNdvzoNGTJJxeyPlr4GU2TzmN81fSY0+DTWoJa
	BYW4UqMnVNswA05IPyYoDOWqIuDWi2B1eM9LX6dLkge/d8uvI0XIHHHKy599FTqABL46IVBDgj6
	Elq/M/M3eVbD19edBPs7zGxp97S6TMN1wE/BSUb4XZ1VxlpCh8hLJIFH888izYgp1QZjtaUzfJt
	PzMPykbUK0BXrHhwHqtaNQM6CBwkl0WBl1/5ekctzAftt0MTx/iaA7DDir//3tUplAHhfmeUj9B
	Dno/moaeFJjAQwJVhOfYYfFAtel1jH/nTGip682o+pvue/2qoM1grIcCA8RX1MHVJUbjbBwyfLc
	8TOAINrr98RFYsYGvUdbRj5IfzLdWGtibcAxCjJ7JkQ14s4CUn/P5UE7SGBwfoZmYfnPcdUh3IV
	sMJVWkHnwfClWG0o7BXU1Bu8tAU/l9r3zy4dAD9Ns+UuKPL6teF0+2gozhAS1nG2g==
X-Received: by 2002:a05:622a:8408:10b0:535:84e7:5a76 with SMTP id d75a77b69052e-5603ffaf11emr48322241cf.59.1797467611983;
        Wed, 16 Dec 2026 16:33:31 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm32235071cf.8.2026.12.16.16.33.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:33:31 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration fails
Date: Wed, 16 Dec 2026 19:33:30 -0500
Message-ID: <20261217003330.87031-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
References: <20261110173354.41274-1-jesse.casco@gmail.com> <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com> <CAEaxeoQz1XGU3QUsPyYiS2XwsVcwfGtnvP_8FCTOnYya=6RJgg@mail.gmail.com> <0e91b18e-c0bb-4813-8bf2-af0e8e540b0b@oss.qualcomm.com>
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

On 12/16/26 11:06 AM, Konrad Dybcio wrote:
> Stable kernels are more or less a thing of the past given the LLM
> advancements, so I don't think we should spend time on that.

Makes sense. I'll drop the stable angle and send a v2 using
devm_pm_genpd_init().
