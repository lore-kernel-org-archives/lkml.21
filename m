Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055412;
	b=K7kimTDdyybpHrASkEFR8czy7LkDKhfdO7gYNhdzsKCsyjhraN68vlO7SuQBz6cRmAWz
	 Q+O/pzyc0eUxK8UV+s7W/0W6rRD3cCB13d0wjbkzw0/EcR03ARSb1+Y28XJTmnTr3U6lo
	 Y3oDQH3fXh4TQ0dhbNjCporDuHjjl9tjvCZr3krrv1n6BEtuj5GKv7mfUEsKbhfsgRVqj
	 gN3ED+cnNeWpehiB+i+e+7GUDsm7X9I+Px2SxVfLu/kB72eclNPC4ycUNUrPxKC6vMyz3
	 /ocpo5CVTE2zGZX9gVRHaCybu2Tru/15IS4m1omtUZz+dqkTVDFkRbK+HASxSU3qzaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
	b=v2jgJF7rD54AXyBKHiMfqNn81t7WyGp/BGFycepc2UQuxp0nAwLwY10KS0vjXOGNsHxY
	 yRc4XI5iobGIA3cVqANbk8MyLhsWsbEIkJRHcsbuHhn+y9qQ65HnmPFZb+QPX6Ztwx6R8
	 cjfFFjyOQfQXBmQ1y66JH2RsVsA0CVVeNAGK6ybrp4l13t0nerjOLUb+CGV0c+GTWpXmh
	 l4Yf5gBcCPAGuESQbLnnsvGRZLx+7Mdiwl+V3bsbpb5AiP2JVHqair1oJlM/QUxJpZTK7
	 VZgPaBiczSS6x90I/oRGSm2qOevSuGW9cLix0d4z3AKiGRBpu5XFiBMOnioFlMnMpBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFD7606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFD7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmytAgLG
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adfed9a887so98190021fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055410; x=1796660210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=NmytAgLGADC/q0IDQP7ttOY0C31K2vtMtj//525xL/AICxxhWWs4rsAG/atQ2SLM0D
         CpDmVc5ditz+n9pA6NN3ut/yp9cAqS4hcgb7cxYvg3R4H+gHWoXeO7jSXN3MHaJGimxz
         ucr+AOG+Y/iwnU6HaPKlt6MKyAPWqee90mX9CFjpunxSV4+cYZADbRQ6n5mNmIYn28fS
         567l4aDC2gcVdi5O5RibT9a4eUIA/Avrho8oeWbTuPrGjVKff5MUVDX9dn40r5hAeGm3
         yqo8m1xd7vM0TKh18+KVwkyHuAVMVkHELIhDdFNSns/TAol9/tJBexMnzdmYCc0vAv1q
         3jEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055410; x=1796660210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=dKYTg2G75O4RespKnVV17bED62S/ZK5patL0G/G+30QLemeng1PyCIBy2XU6fxy1Zd
         hhnjtWdbOCv6zmGpgl9/WY/a+5tHFo/clxFpzzJdsGg8kVRHoEM4vWg1uj6NZpdRYtLt
         4jOKJsq5O+mtigD88lOb9uBzYHmJ058jZOR2imJRL0YA9J5Fq0wP3Y2+uBPXBwiN0PGo
         af+nq/83q4P7P05S1SWJelwrGpZ3oygb+1aQ7/eLbMjs6s5Fw4jGu96hJqq3f/2uaN1n
         8DuuRHA1582RyXjqopHxsiDs66K3eCP/ypOE/X78chAWOj69fgy/7Yc5slkJSSNhHJQ1
         Rqjg==
X-Forwarded-Encrypted: i=1; AL+hErEc31fYp4O3848qwJgwky4VjkTxwLUwYcvSB1opQEkqlnEIqkb7r9PNgORNWSgMEm4PpLyOH713GUSwO4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OOazdrrMjHcjteqiPTz6sTcELPvna3KomozIXVq2hd4FLy+QK
	rksnzAe++PCpOtPpOcy0TWtcSlFdskUcMdwmMcDzuLendS2cP4Jc4Sc7
X-Gm-Gg: AZFdTZczowtRGrs66+o3qVOJBlE3hvwnMEOEEbUpzGDiGVwU/XMrSp3XQp+TiaChWhs
	AFSFX4flZ7FU/1R0L3+o5RcjVqeQ6soqy8wJiARGLijsK4a1m6eybmCd8MdAfBxpOgal0Ks/DrM
	b74dSD1fV5jbkKxoNFzVTOLkY42nPvHljo4IDPs7dZE+tl3dUhGm5XvsSoZx+5u0S1WSFFpYXoz
	EbTU9iZN8cJBdYLfy6JujYw8b0eIs9NdOsz7TX793jfUiPqlqMf+lsvWMPXzZFyfEXzHTPkH7RP
	/GwA0rNqUud/Y3eIyen0pgWdixr8yNKDDyNeIDAMH/2arVKbeezZq7V+5g9RQvQu+Wg5aefAqwR
	OzHahLMB9kWLxfFtrQ2VmyJE4pNveVcVAjEensD35+rxF3gmv2Hriu+s5Z01g1W6uJbHZm16oC8
	AoHsn/UrtCthB0E9Ml3QbRkbwK2NcbXkC9rLyba9CDmtKW7ARBKSEzCITGliOJtgf2GwussG/tr
	8nrtkoWue0UO26kxFykMyRcLWmo5LLxQlLTOXKsTYgkL8veabU//gTK3w59Vqw9uzMrcYvUIMoh
	YDq+iOZU3CIosrv8OGjUJDOxPb7TpWdBb6S19Xo2NnirclZTo2xw/fJseLizXJrKlj46Rj/p1ec
	IU2JRYvUo20n/90poDVDfv2DxSvueS1BXfZIz7I87KA7bNawdnt/Z55N+4LzmeneZ79dRVc7tz4
	C5ADtSkBM2GBHsw6iR4X1w4qTvUnwcMFI=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83739731fa.5.1796055410290;
        Mon, 30 Nov 2026 08:16:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee572sm85462171fa.10.2026.11.30.08.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:16:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:16:34 +0200
Message-ID: <20261130161634.1162156-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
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

On Mon, 30 Nov 2026 17:11:33 +0100, David Heidelberg wrote:
> but maybe that applies only to the pmi8998? [1]

On PM660 that bit does not exist. The driver writes 2, but the
register reads back 0. When I write 3, it reads back 1. So PM660 can
only do 400 or 800 mA.

I don't have a PMI8998 phone. Someone with one can check it by reading
0xc052 after the driver loads.
