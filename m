Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639586;
	b=eV5GtvRKunUVABh506QKCZWVlF0twqCbhbblN8w29k+2cvNrXxseF8KVi377RfoRR97D
	 VJLEzF44+jmgdl49HkK2tPJ6b3TqQ4LKQRvJFNHXaHvNG+ik65PsZAz/bh3ng4C58HiBU
	 d3Vv5Z0bo2E+WazKbA3qpCU2nOzPAgfoK+4RcnMRipj6aVqAQ/TYiOG4PDuxHEp2qUPHy
	 CG0sp1PGVRjNrbgFkGhanUCk1InZFKNdr2LnHfgrTelOxezJBsf1AFtBvlNc/h0IWE7DI
	 2OwpaTq+/CE5J7mlXQ2fMiP5hRa8Pa+Trnuv/G6TIpl+x1o+Y2a9kPStMNZ3B45ThmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DEL4Ivbi1bGAyW2X5x67R6/Muq6lskm2B/kWBrs34UI=;
	b=nyz23S/IIVjwnq7khyXXJbHprsPS1uPEQ1LtjapTNXPgcEvOxlS7JnD4sR1KClBn+gzV
	 qGTkhrBlhpYOeHvtk0kHaSYYcbg/Prq2yn089BUJnZJtiMuM+RmmXZuJnAsZyWHIVwBQO
	 Aaz4qiM+vc24xJV5WpJiEBMbTq4FGiwI0zrhOQHqfJS4wqXSQG/iQD6rEmaHH2DbZojYv
	 1MmU9TqUZfWdqKi94xr/h7aVdFY2fPqupHWgAu9yUUFyNKMGLA9BwTmkPBtNaYlmZNZto
	 3VxOzVpGP1JWS84/u0qMGYULBsFHxww/sv+tUekHV/n6RJYIv5WZWiNQ3NdsYwAfVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEekw20x;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE99606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEekw20x
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso30432645e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639584; x=1797244384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEL4Ivbi1bGAyW2X5x67R6/Muq6lskm2B/kWBrs34UI=;
        b=XEekw20xCGmhE1dp27Feel+fUW4kYWN+iy1Y1X0HyCrsfIkYbuB4AHxqT6flRghhOd
         D9w+k8SnoiuXjHqpporCopwhxxYeMXhzyC0OuxCKD5EBbwktyENbnT5cM3boT6zkYDQV
         oMWwbOs90EO2Mhv/eynnN/8O/nqsP80Q0meonU4cfL+mefLPi11z/5Pd8TfI97h8/8jk
         tfC5gze7LwAaOmxQAM9sPr9WhiptrZV/Pqov46NqZH85G0Wg7jhO6AeZZ1ApVnWxusF4
         MuyFEn9RoCldGrM416FpIESYF3KtBWQALvBBDDZ1UFdJueE46BCiuJ9pKDgfvXALlv//
         g9Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639584; x=1797244384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEL4Ivbi1bGAyW2X5x67R6/Muq6lskm2B/kWBrs34UI=;
        b=dp0RfaC65faMOUU3/fx8CE3rfKxsZRN+Rtz7Newd4df/twJD1tR6UaOhFbnWpxCzsP
         2GQoIB2bz/t0YlLjupij+SYWNL1nJsq21GWYTKoGXWGODI10c1W5vpyRXSuqGMmnztri
         2pyM+z4kwpZCB21cMw7ehIXQk2Fchqrv8gcHnNo8xSXUP+RnLSrwmsQEuR8UPaQBkV2k
         55yHl7BT+TWd+RTAQlfFOS8U0VYvbeRTwospdIjvt0A3O47GJa0cBS7Z8FSEgJoJEeSD
         DnXnajYrldovIdNnr5yD8IgWb5w2NC3AxQvfGY/8Z4tjdI7DXyFfgplGvs6gXt51sG2P
         ka3g==
X-Forwarded-Encrypted: i=1; AL+hErE/t1/oQlovNzlB1kb24gKoHJ/vwIFK8C/kAT40/8rpYmBjxd0lefqEQfk+X4MzVA4Y5Tg+jRXjCSTgyQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FUDB8HeFY2Oh8iV8k29k2HuALkaZYhdLsvhfK3ltdbozcB5Lk
	DCIgT+KAq5PULFChpgvBN1dOS4XLLQcJWvNdx00izlujp2pN4vibQZJS+aPfG5HA
X-Gm-Gg: AZFdTZdGkvsHBlohIK7bde6MmzN0vnO73Onl/EY27XqqbNhbDRJXKdEq4ArFHNnw4n7
	UGd3jxzeDu4QfgiuGhdRbiTm0XBmoagpSC3D/lPeUOMRu0IWCZXgOiuxIP/1RFv1n7oDAn8zQuY
	9ytdRkpDDvVERpc8M2WSb6GSsq14J2KlcDsHkEOZCR8GWoREtlzTufECZrVyYU1BMZoKx7DqYqw
	9iWjgIsZG2gu/RF/xrfR1Bejo0+QMu865A69O1ahcba5N05MLaM4mpjPreDb72XdJsmpQYkQuin
	2Bakd3yWquEkjaEX6yl+wqdjKXP0tMOr9MyJgVLlt/DS5y1CIBvi9vmLi95uwtzZRKchUrMEztx
	Jmopb3ZtR1TbzW5eDBr1FhTeDm2oPdOTwkyM/rsVK5t9LLw1N41A1pVS0qnFHhkm+Mh3uDwyu4s
	if2ePwAdrum9WkV1o45vrx8fxXG6p/Su+SRpnTrNhcM0sr5U79pqG3RIg0Vbwdf08X22Vqaz0VI
	qMe0cxQ1tIJVBKuxbHsA28uoOjungIWH1FJjpQBNfvJ2GekdEPHbCTdxgSrmk/nwH9TL0kt3lvH
	aFi56fBDdTyb0GsT8lmnf6lUksQMeJ0Nf1DfU8/ZjTsyoTaAVEJL/tlDCESBANWkbrNJjLAEyF+
	ukcBoTaFmpSthccqqDqfCbOS8M4TEyXJDrClfdu8CoZ8dZY/2eNFrr288fDSOl6hQ7MT+ibzTJm
	1CV2GgqBAlE7pVkOXhmWdbJzf1p/S1c8iGBvjjo4Ui+JVpF+pbRH1HJWGvXApjIlXQ8yLhTbPyw
	RpaVDPkz9bCD1QI5EzUrBh9jtdNfKvk7VQtfEY=
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bbeb8512c9mr196116975e9.5.1796639583866;
        Mon, 07 Dec 2026 02:33:03 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-1522-cbbd-1bcd-6dbe.rev.sfr.net. [2a02:8434:fda5:4201:1522:cbbd:1bcd:6dbe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm24841047f8f.44.2026.12.07.02.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:33:03 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] tools/bootconfig: Fix command exit statuses
Date: Mon,  7 Dec 2026 11:32:47 +0100
Message-ID: <cover.1796639569.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796599025.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com>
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

Hi Masami,

Thanks for reviewing the earlier bootconfig fixes. The Sashiko review
pointed out that v1 still reported success for -h when writing the help
text failed. I reproduced that with stdout redirected to /dev/full.

In v2, patch 2 uses the same stdout check as the display modes. It also
adds a test for redirecting help to /dev/full. Patch 1 is unchanged.

The new check failed on v1, and all 112 CLI checks passed on v2.

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (2):
  tools/bootconfig: Report stdout write failures
  tools/bootconfig: Return success for -h

 tools/bootconfig/main.c             | 21 +++++++++++++++++++--
 tools/bootconfig/test-bootconfig.sh | 18 ++++++++++++++++++
 2 files changed, 37 insertions(+), 2 deletions(-)


base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
-- 
2.53.0

