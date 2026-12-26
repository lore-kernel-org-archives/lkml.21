Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243237;
	b=YL9o3f70x8BeDOTfCoEw9aqzM8CB0+9ebdVPcrMG3zk5TwEuQZpfdEJ54gsTtUQ/tpf1
	 /d1Jf3k/lRTb77M7fV2UWCayF+wQfGaB8o/xRK0VERynjUIiDEYJ64C/VQKzK+y6xnmpA
	 +Vl8Y+KUuqYaE4L22L0C31YCUIlFmEISSvRatvxbuyNIa9rvmRJPZHbyH4vTTNOCmJtEd
	 TZna2Mly25fWdZaBOEAVy3a/VbIP/9HdZFtnEngCxj4DpwiOup31wJgLOb4Owl4BU68lu
	 +kwBR++GK82CwNxH96gt2fkXPMDq402pgqxroy5lLETRGERCkFITXNt6z21WUtxKX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXvo3osOZ/jkwY9GniOuUrcLCHFkh6GYOODlNWctXGk=;
	b=b3UchmtZACwARBntNEmhT6VYuiBkU0+FjHMQ2TcLGE+f8TqXiiABsnHTTxpGbWDh97Fe
	 pmE8ziHT7Va/F5n5Pe6UmMS53xHqXJOXUxpR8/+ukPI64dkoQfxZVz25bJM8ITsnyweMW
	 zCngxNjdCJh8gg2UORWhUSKuHRX9azM7qZVEBl/yh68dMtJwZtRDu9VGTwiXoCCf1qfrM
	 J2S/Mdjo1ceT0OG0gQr3s4ozCqkK1VnGzMsTA2qda4ROvzB8haaDU9muAOYiD8jxgTMfd
	 VCixehtTbhFedA9pqM8LaXjj8L3JScFH4aRCGEBBF9rIfw6dCAMPH10vfmGJf3+TfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKA6Gko+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE993606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE993606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKA6Gko+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efdb556955so1937100f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243235; x=1798848035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXvo3osOZ/jkwY9GniOuUrcLCHFkh6GYOODlNWctXGk=;
        b=BKA6Gko+vacQcrp2DySuwNf/p2ZAbhQWvD0yYS+gZIs956pSJhsbO5StZk+BMDApyi
         mFz9XI9g1uycu+wZhzb9WyxJ4x/h28aWvWNa2IWJK0OsaHc4yNlGmBpdkiSpXMvkFTG3
         avZkaVbg6wLi0iokcCJuJFx98HD+G4oxHZOtXTPCurruc95Md7tqtR58HJMwDpRlO7aX
         +89E3yfZKAUMg/7crmehZlKB1Imvtqs1qNG0N44vt8rcxbZsXDrM2MCnEZoTyDXIYvHg
         VbHhPOgTld6BTmtJKWdLySucZ2E/5bHJU0FbV/6rzT/+hAI9kAmWKKHcbsxgoP/ts8ND
         bi2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243235; x=1798848035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXvo3osOZ/jkwY9GniOuUrcLCHFkh6GYOODlNWctXGk=;
        b=oi6urhe1mmVw+h5YFrZeesLVuUjiWxs8pGs/mkyDxgGHLeJ0k/NlJzbnvgMhCw/XmZ
         cR2B5BCQh+x9CMddyUBuAcZCdSddaak5RHt9RbVWrN9bNJ6uH6oSyfgShraobYNAGZR4
         DoF3eOucMngdbQVm5XU+NtCMk2MrbfmIe6q0dt8o0kND4oBSNHdQmR6jqzq4tO36nqyR
         weE9ABo9o5P2J5ZJAGs7SFs4bo9o416o1oydyiTP67UmnRQHAjOP1b8yeBGEkRTus2wQ
         HP6afnf6Lnc731W7PF/FoRDMLJu1NNtkyKx1VsMIWygKJF192dd1KovrLLwhTt+BCPM2
         vP9g==
X-Forwarded-Encrypted: i=1; AL+hErE4vD53sN20SN0g83yFpAqY+QPOmRY9ypcvr+E3ffHSUhhn5nCAwOMvg4359HGuwOZCYYcOaWpAMWr3YlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGBGYC5IbSAci+z9YDVEjnO03+DaD5uVdWHFEB53ZJv0LI5k/b
	e3mftV4TH1E8gGDgyxJLa8BX9pIva8l5AkC862C5vzm8ehGB1sPzAKM=
X-Gm-Gg: AZFdTZdkFfMchMzq8b9QAkQnBXBzJ6JHzLZcUltarDJrzLFefdtqr/le0ihpgJRZ0gm
	hQJPeRLuxZUImlTfmMWoOtEpziRcp/StW1LQcF9/2Zhg3Dk0d4W9O66hArRGplvPMNKuwA3I+6B
	BzG9/12X0VOghlqew6Xz6yu4442wpf8CrhYvRSAtu2pEKMiHPHjnYisWYxfHmYj+8WXPurjjECB
	z3PYxcLfRdl1Q/qKYwe9rdhyC3ZeUYic//SiLwz/aulE0RQKwFi6syHpHWiRpX8dr3K1ZCQGf9j
	WgiGfWYmBj7AmgPOFhgsu8P3HyKS0CX4wbxLGnXeqi1TYVj2/4A2ks6BUgcXolBm0z8qnm746uE
	oL9FFkeQm6iVfVMXvKKDjjam5Q7ReD7D6mIEzEuxsyhLdxq5zjPpyECmvX3EhNRgqn89reLiB8v
	qeWg0xGGSIDEQKKgMQWgLnxg+vLDAl75J7vyls0mZeMxReybjwwVDtW4eW7l6b2bJDci6BqhaND
	vEbLJp0lofS2Jha+GMqh1Jnb20hsxZ82WGqxoeqeuBnpy1z6gmdqf3wUNb+DQ+Bo4vw4UcOlBHV
	Hf+Ec9AqowFawg1TZEt3dQSYDsYD28XDkHTa8c+dj53ZqwnZXengnZ/GXF0NQ+DwpXav/rC56WF
	ocA50glJ9Zl10pa44LQ==
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr163498725e9.35.1798243234985;
        Fri, 25 Dec 2026 16:00:34 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm374652275e9.4.2026.12.25.16.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:00:34 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: 26rote@gmail.com
Cc: abelvesa@kernel.org,
	andersson@kernel.org,
	johan@kernel.org,
	konradybcio@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] soc: qcom: pmic_glink_altmode: Report HPD low when leaving DP alt mode
Date: Sat, 26 Dec 2026 01:00:31 +0100
Message-ID: <20261226000031.25006-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129232915.468-1-26rote@gmail.com>
References: <20261129232915.468-1-26rote@gmail.com>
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

Hi Joonhoe,

We hit the same issue on QCS6490 after 5090ac9191a1 -- unplugging a
USB-C DP cable sends a notification with SVID 0x0000, so DRM never sees
the disconnect and keeps the DP controller and QMP PHY on. Tracking the
per-port DP HPD state and reporting disconnected on exit fixes it
cleanly for us.

Thanks,
Gianfranco
