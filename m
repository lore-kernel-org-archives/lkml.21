Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842652;
	b=MCgyZcC4lmvQEUUWJdcyIIzU/bB58PzOtPCrjlylvdVABxrynanOg9W1XStm3CQUZWA8
	 qSCjI8y174QSJoYGk8FzplZ0Zu7jzxNM/rwnseZT+E3tFp6F97xgAsXNTToLrbllZahjR
	 o5F5u6TKJZPbZd8S1G/xgb+HjUAjAZjp7xf/1kQbeBLe9wnO91yIAGLX+rWDV8r7BVHdg
	 I3XGExT6G4H6MNkilETfCSnvnL1IGpT1N0mWUzExreXfFX24aPYM3q0izFYaKFXPsirs5
	 MCzQ5+l7lvbRyAxw18W1y5yYOb6accvfeuaain5XayYNTRlPqCXiK++R0bvlGV82icA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
	b=StlIOOhnrYi8YTV+P8TU6c/KLzdbWYXFBPEvziF33+043rpJ8bVRyct/dRvyGoJL3MFZ
	 0IjwfSC7IwnS1SkJtFQ14YPEF8zLhu0vCAXBQ53S5qqvzAYreq1fMMmhcfpAIHOm649/m
	 fplQEsQM1AJdrc6IBrktUznTErA4ARRJU+LvJeSG7JT/XNdcvP15E82JE19TFRV/VH8fq
	 gUp72uYY5a55cXiRbhHS+l1naX4si2qEF6zUWSL6aZvtNMq0xRt6J3zEllS+7+a/BR3NK
	 pChmbmZnlf4kwrmtxV03+PUXlQLuqOaj0I4f5swoREBBeKisQIle+W50ezXxkoanRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1IOyzHv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513D1606A329
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1IOyzHv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso761700f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842651; x=1797447451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
        b=d1IOyzHvtbwGOwldqXpBFjvapvebhz8UzQY3f/FJeOQO8ZW82G3iACh3K/eV5OY8y+
         htyu9zuAjuzF1rK5ibf8xNKOzf+0zxa7Wt1CTDSYLF17hyqD9md7h1tvmwIk85qQRHy+
         rwtJhkrypjUVa4ZBUjhmMjqYEDLX6mvgiAxRNsXFn7/XAyYx/2wo92cDFrVkNJXVd6hg
         oDJUNQ+MAdJOAQXuwnBN3YNET/g21rawUzmPh8XdV12f5njJFuSGlWi3jVm3UyAhcRNy
         cvGTspX8quCUFsIBPA1zyV0ThZEwy2De+7VCgDOZccoWfKpDpwn9BipjB9rsojeaMHTT
         hztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842651; x=1797447451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
        b=H6m1lIVKyScFuSQ9s16Yi1bPAdaa0sGnWPRBd1AwTHIVIjfbcR7nW8ND7StvzsEkzx
         2rhQQ1EvENQr/DqpJQiDPwlRHgoPFi4CPTIy4VeivIaGMnOXcrw5E2AgZyKbtztUytX7
         WAPAGUoCXemJ9TVhnE5ywMQS8V80IE6dw0OFHMLSSoiVNPf2jIoBG6Y73SWNThq9Zv4S
         riTwuy/IJM2l+av2lf9F1TVKXmyRsM9qsII7ZLDm/8OLRq6Nm4K7ofc/LvHbsyCiMN89
         t1UZyTd0K5HTaUyi5G2i27k3Ou33P7GJQh7caQxlgnp6AcapJXL/DvjFmTiyVi4KIiu8
         IR/A==
X-Forwarded-Encrypted: i=1; AL+hErGksDDRnijC/Zd7NKT4G10gyb90GtXPsbgXpAi4Hko0U1k2n/687jAeYq7g/LiufLZ1oZaSr17Ux8jHgtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcRvWX7RrKP9QNHmnm+eR26dN8p9Dhnm2sLY2mh7IDJTDwTNdL
	1TBQ9wrgyR+A5yw5KHILMy+lrzljavjNJnioOo+pUjXsR9okX6T9Hna8tSYjr+6TKRg=
X-Gm-Gg: AZFdTZfehsCbrd9114L5rNiRCErSjHMWx3WVbqKRSUv2yCmfZXl7KgQTCWwsQeAI5CK
	Jh39Nz4dupjzfrHNOAzcdQdYNYn4PmgOQWB3QGtO6niJs+6u2S9+qpxX/SvTKl/HihkjCYOq6cZ
	N8a/BiL+uS/Qf7XsrZIP1CnAyItE10T1gomwd3PoPWyBgZpr0wSkUV3H7OTjgqpf9RBzUhXEw1t
	y1x0aZ0/+8RCI3Ki/erBzasmVq6uwGJ9Wa/ajG7uQVfdpdT/XIgBdcoEIBPX3t8qmUVXTC5Mh0h
	LFNcl+gNXuSe0Qld+Mi07q5TWhBNeM+Dtmt83l9zJXagWC0qDJnCA0HKSMdSYw7U2ZB2c1lnLVi
	TJoUK7D63+fglgo5DOJROdlIsvV3rU9oSf0KWk98pqxtIgHf6eP7GQrdl43MwAMNUIfx/j1H9yr
	je9QCJZ5fsepczmpSIulcyy3IlD5i1N82TgjtxmP8Vff45YxciOvqS8HIQ24rIFavF6DP2Gn4rh
	DIlhTi/Jjr4un+VLrbwuYQQoEWQLuPbT8NdXEFkIL+7e6bb9fU8wLjm+A6GJKJDoquaFsM9Ev2e
	l768Gwkg9bFORYswv0Lp8q+35OEgAwUV/6uft2ACZx3BUs/KXzI866UABwR8eg1YXOSHJRCHN0q
	Q0PgTBaAgJWf1Zw9MS/rxRQ3SNQPpjDwplCWH4HPHbYDoNgrL5RYK8LGOiC30dkTghw==
X-Received: by 2002:a5d:5589:0:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4e04912d27fmr5185766f8f.45.1796842650473;
        Wed, 09 Dec 2026 10:57:30 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm7371487f8f.20.2026.12.09.10.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:57:30 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: handle battery event 0x1a
Date: Wed,  9 Dec 2026 19:57:06 +0100
Message-ID: <20261209185708.361698-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
References: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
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

Hi Max,

A quick follow-up on the point I left open: I have now logged the
battery events while plugging and unplugging the charger, two cycles of
each, with the system otherwise idle.

- Each transition gives one 0x17 (adapter), one or two 0x16 (BST) and a
  few 0x53 (DPTF), all within about a second of the change.
- Plugging in and unplugging give the same set.
- 0x1a did not show up in any of the four transitions.

So far 0x1a has only appeared when the system draws more than a weak
charger can supply, as described in my previous mail.

Thanks,
Ramón
