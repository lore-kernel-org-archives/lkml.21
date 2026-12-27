Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377115;
	b=hKqejx2E136i0dExn7F0YWfU5pM8zKUjSzrNsYGsPqQZaIbK4yzUqchRmLKm8H32pzSB
	 OWscDo8HmgQNsusSmU1uvr4YJtkLacVDKCINhv870fTJDYmm+EsZTbcYzTpdM2DnPgFVT
	 M+UudBnejaYj2DOqUKsg1JtxEBr5i3/SlifRmhp/6/BFp2uv5ckD+huu59Q3QyV5Mbijw
	 zEiBcTCDhdUSpKWXojp9xSryGpO2l7BnJgcSF1uLJjFBE3pa362AIAiJnzzt5sLU9ap84
	 8e8aWQpDfAw9aY1b1XOyitvC7bAgfAYmjw3VRdakoHok2y8HC6kg5J/tYpBknMjxVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
	b=CyW4b68dXa3Pt9uwrHItLSHnu6tAoa/rKQlu5we0LGBcDzCoIoRpwnX014LbYksYzjD/
	 Mxbjhz1FJuLYPDDk4YwHDhJwISmFPBxgz0kaJVfz/6GR8FgY7d2AbY6Gd+6OHHJ2PoIAJ
	 lK4GLxG/DSLVrZSN1L4Esk0OeUaKXtBWZ8LMwlJQGv72vh1i1PyI7TrlAQTbjYiLglyFQ
	 CH10FExmOV/Fp9U3PE6ZFH0gP2EuHCSikm64ln2CGMLnVKfnuFQ0EnIINUmWdh6D6lzGC
	 OOvZkiZj5gWTc4+nS/3zoMZxpT6wlkhA0v2kvBmOFUWBifpsB2ILkuYp8XQiA8hYPYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YAlM/8ug";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5C6606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5C6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAlM/8ug
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7689797eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377114; x=1798981914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=YAlM/8ugJOGkDo9cpyDBBRveDYSv/xUCxXjRzDAXVAR0SsWGKcZ/SmIMeoDYlnlTeY
         WcRO5qKPHuFoFRhjEgFEKo1Frr4hbqaW+33uPS8LtEODXbOXdhxzhusYyCv9HVsmTfzN
         fQnbKuJat/hGX3lFv3aUbBCPmEArWglpVrcrGc3RfHLymqF7AsHa8Q8I++ZRKQyhVN7A
         kEa1R5YW6vQgelb0v8pc26rr3gVLkwmMc8XFHDEkl73lVT8mBAY3TnolOKkANrnOvHTj
         iGuWXKfmseiTY+uz0LLftKuCkD+6mYRauxfHaGrEyEsEICebwBESnOnFoCaWdca1GXNb
         Qb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377114; x=1798981914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=TEQkYB5CizSJlhlXLLxHIIY//qgdpG+mzky8po7xXwdDWqgsD+Lzyj55hjYfBA/+0C
         vhglEzPqChike5XVJWJB9k3s2ZwtinRGAoK9m7lYa1tcs67LEj+LJIrGp2jOXdbWFDOB
         c1tXupQcAwFQnpgUned/aKgzbf6nfnxWe2uhm0K6/oWCV9Qo/46SOiuukwpPIGyLM5X/
         hRS6r/qrdmsmYepHNrCQzu2gELgLFfQ4jpSZ7Vh0aLSsS1RbcrRAvmdoJbTSyn2VWB5q
         HBXzxz7QVE74AOYenf1csodAzCyD1ekkGkV/fxDJG78W+eZ4LP0fXJBFqhgbqwv41Zep
         yqjQ==
X-Forwarded-Encrypted: i=1; AL+hErEz+n1RxbvbKNqo3KUq81Avnzjzbk9GJGzNQsb3YBZfB9O4y/dVdh+c5QLyerC4cgqrCiyhFG0miBDPjiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWPTyVUCqrbREjEhRZ3lOQ+x/TKW5tSmqG4BuouRvjfXzVULvQ
	/mkfB3XSJkX9A7Yh1rHy94mm+ci7ACUdykkvdyfHNSRXsc9iRycESY9g
X-Gm-Gg: AZFdTZeWxGW+ei69ZYmA5wu7MXYXsHyR/q3v48tPtrjCgtS46ee5pyh263W6eHx2klx
	b0aK3Q6KnNTplFu5mNfOaGy0BQ+pb+XX1OLW9uE1DEIGtLGybSo4JFZ4sbI42FDtRD71uXehZBK
	E7WnyyLL4FnrNYyiLhcibafhzr7Wx6uEH0OoScxbxBC1hrzJsKyeThoaAi+QaVZLkKY+fDfaO53
	XdNdKsAbXsZIG6XYPzEtFyyNX9YiWYK+lDJc55ZM2MGKjXgJWK0/lfbplIp4Q/ini9I3ftHBy0F
	+4SS4l9C8nLQreg8EsEjOtGnogT6/6iMGhBt9XzgtBpO8ZAfErMDt7nfBtv/9XiDmDw5EuO1EdY
	6mjnEEVafmTbGdCaF8FlIrddjnfpkGkJ2Qv5fhziam1pJrlMNDz37wlhCPQrFikHxMUo+Cwn0XI
	oK9J49P87h8fvQ4JAqrOCMHurdWHOf5AGOhVQQVdH1nojv+zs+dMKMq+Yhq/SH7VAF1EtFMBOms
	DP4tn0skLbZK1l0d2waGLl5k46eFtrZzGHU/QQSBBfFvuYuc19IpfR4XtliMpaVQKxtDjSgUCPP
	ZVR10S8RBtgF6dzwKrh+Ht04302Hx2nUvTpuqSCkG0s1KaJW+sEn+3dshrl3+GyW2dUtAv4JlkE
	wlfdyR/zgI44rjJuh8vAP1ZE99ljkn7Lw1zWxlwkPDbBsLYyEF/ZLsgW2OEdUGwXT7XIEB5paCw
	Y8Hvbab6ZCNA==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr22670265eec.6.1798377114192;
        Sun, 27 Dec 2026 05:11:54 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26402538eec.13.2026.12.27.05.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:53 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable qcom,mahua-iris
Date: Sun, 27 Dec 2026 18:41:47 +0530
Message-ID: <20261227131147.320-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261224163612.294-1-theflyingrahul@gmail.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com> <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com> <20261224163612.294-1-theflyingrahul@gmail.com>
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

Hi Deepa,

Two more findings on the HP OmniBook 5 16 (Mahua, video-firmware.3.6 from
HP), both with local changes on top of qcom-next:

1. vcodec0 works from Linux if HFI_PROP_CORE_ID is 2 before
   HFI_CMD_START and 4 right after it, before any buffer is queued. The
   firmware checks the ID when the property arrives and again at START.
   H.264, HEVC, VP9 and AV1 then decode, with output identical to a
   software decoder. This only goes around the check, so a firmware fix
   would be better.

2. The encoder needs a larger ARP buffer. With HFI_BUFFER_ARP_ENC
   (204800) every encode fails with a session error when the second port
   starts. I tried sizes in between: up to 356352 bytes fail, 360448
   bytes work, for H.264 and HEVC up to 4K.

Does your board encode with 204800 bytes? If not, I can send the ARP
change as a patch on top of your series.

Thanks,
Rahul
