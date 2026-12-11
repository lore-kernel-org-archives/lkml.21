Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960597;
	b=gdAn1UFiQ6ooTLo/VETqNB9CJU4mqx/wvMX85ulZr+Xr3ZMqOum2FGr9ch78brLg+18e
	 Ps1mcLe8mSSlb7552O2TCUf1P5khU+Mqkhi+m81Q0Y9kcsuquXDFroppAC+eVNXPaCcZB
	 GFJVMOQlHlcaWopRYxWOnvPqAx+vD2zyUl4n7PPC4xVcfyXSzhHB0rF+j6W6RSdUwL1fq
	 7+JcUIW+ef97oQAMzIKRiuFsho4N4y9fTXEeczou6PmobvR0qd9409eaoJgTMXWkF5/rP
	 HPYw8+UISbVvdEjd4UlQQAKm9P/vyJDSutUUvT2zykLuQiqnPGcv3Clrn0KHaZNq6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960597;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iA4+0y+F03EFoSKu4AdNl5XYscNBBKmQpcshAKjmi5M=;
	b=1AI3Oo3d2D/ijg9unJd0sR13NWibAV5zpB4ATJ0naRKuGZQyih/inmO0bHzSmlczcWQG
	 6/SdkpjfPzQV+7YAKA9p5/6drqgceFvHanjUhJj0qL3TBJD7mvyOUemUZzb+zx3/iyrQY
	 ecX6W2wJw6Qhmscorf0I5DoqTdSd7h3SO+KzMvClUIZuJ6PG3c9g4mbxSP2V5ZRquQ1Ko
	 dDkbJS5b3e8iEPVWYCa8hldk65xV4gB15g8STgNXSh836gKCQbiq+Rk4h3pW540mdO2Z5
	 QFsx82ye7VeEFHcfWZiNsDSc5fjUm4EQ1CHSOZ6qVAYY2/ut8S37X9VVUwVqxn0b4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1B2606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1B2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389b2887035so481430eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:43:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960596; x=1797565396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA4+0y+F03EFoSKu4AdNl5XYscNBBKmQpcshAKjmi5M=;
        b=O2Kg4/7kSVf9jvgy5dpfyweN7sQQAuJ7rppN3tRm+kPMGObKZvsIj8b+YC1AyZozDf
         LtgaoygNuXIlAKYdALjHOaM+nq4+YwDHVneJhlU7NLH3xsUnJpSMKuFmN8SRoM1400eJ
         6RpTwc9OFANxmN8xsS0gUk/R0Ho7Kmrx+MLJVW1jBAA9iP4XP1Ly2W3S739FqHXNojM8
         ksEsoRdLSHe6VHtlW1oPbVNY1bYOxBoRWkMRfEityI1JeJOlqILYHTNfjLN3LcTK60zj
         /JX+F8jffvOU5vWg77opjoNfdseJuQH37aeWc4BAFtvSs8jLhPkRskZLkVZr06wUkZFE
         iAhQ==
X-Forwarded-Encrypted: i=1; AL+hErFUG5b0egehSxqd6SsxGdCEDm/IgvZN/a7zxhee63PSY1x5CWtvwMX/MN/PlmUe+Js1wfSzwKruai4/fGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY++TL+NRHH/w1HBPhSeBqbnnxm42J7hskrru66J47hWfSuJLD
	XAZeXPTgNdTBBZivXkWYzEwtw8z1uSPRxb6Jag1tvTd3Ex72ScxHxEMk67LAV+77
X-Gm-Gg: AZFdTZdDn5NfXlKzr4+y0nu45DZeNZMO5vysIlsuw8GUQxkfue4SqhMRapM/5EkZjw+
	ErVQCyyFTmQOC/I31JWF2mlECvm7EpUNSpV0ckB45Mu0pWuqNiVT9dYwFyux9mxT7U5uKlCIiWN
	99Sm0syuIWq98b1MZ9Tro3MPop2tdjB29LanjaeKGlA17JU/i55PX6yMmPq6WPGqlt6eSvjhR/c
	HRXJcE/Vb6nHd88T/QGNP/slFcO3waczsdApyeqNGm7opG6yPKp3vUzd8sXHP6OOhlEY+HA/oZt
	JoBkf97CrFfRu94PU4zKZaPWp/D+/Apq0U8UlwJtSi0nAdvW6nkiM1uARh2E/ybGY9pfivnMQO/
	nQo0URxCnNoX/58rD5eV2YcCp4dstbXauwvddI5E6DrDgB48P/A/tfV/bO09P9lAZFJQsfLgBo5
	Sf9R6V7R1BmO09tZ3t9p/zXtHZZv2/fI+q/QstXiYVzHSgb5L9ROYr9T/UnxhFEdiImY8MkVis/
	u/jd8TM0bRBxAbRS1L6Ig6oPhiG4v8K2uBkn5AmLgHyD2wiRbcDs83+SB1FkFoPk6U1O/hr3nLM
	4jhx8MR/RFcclfIpj0YRZEWeUWBk+9QuqolC/HaLPjx/rujAY9c0Sg==
X-Received: by 2002:a05:7300:7b8c:b0:389:d38e:935 with SMTP id 5a478bee46e88-389e3660e6bmr1402744eec.29.1796960595480;
        Thu, 10 Dec 2026 19:43:15 -0800 (PST)
Received: from localhost.localdomain ([2602:feda:f39d:23f0:b577:60ce:924f:a91a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1174320eec.11.2026.12.10.19.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:43:15 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: shuah@kernel.org,
	valentina.manea.m@gmail.com,
	gregkh@linuxfoundation.org,
	i@zenithal.me,
	bgmerrell@novell.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+b6f11035e572f08bc20f@syzkaller.appspotmail.com,
	syzbot+a7edecbf389d11a369d4@syzkaller.appspotmail.com,
	syzbot+bfa320b67fcbe2583c6f@syzkaller.appspotmail.com
Subject: Re: [PATCH v4] usbip: vhci_hcd: time out unanswered unlink requests
Date: Fri, 11 Dec 2026 11:43:07 +0800
Message-Id: <20261211034307.1066316-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <555db0a4-16db-49b1-a1c7-389aa1d73686@linuxfoundation.org>
References: <179618252653.6035.16935625331395123264@kylinos.cn> <555db0a4-16db-49b1-a1c7-389aa1d73686@linuxfoundation.org>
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

Hi Shuah,

> Is peer usbip host in this case? The device needs to be detahced
> from the client before another attach is possible.

Yes, the peer is the exporting USB/IP host. The client still has
to detach the device before it can attach that same device again.

> Can you describe the problem in your own words and why this needs
> fixing keeping usbip use-cases in mind, especially when you are
> proposing substantial changes and now you are up to v4.

If the TCP connection stays open but neither RET_UNLINK nor
RET_SUBMIT arrives, usb_kill_urb() can wait indefinitely. During
enumeration, hub_port_init() can hold address0_mutex while it waits.
A different device sharing that mutex needs it before it can use
USB address 0, so its enumeration can get stuck too.

I reproduced the hang while deauthorizing an imported g_serial
device. If an unlink is still pending after 5 seconds, v4 tears
down that connection so the client can give back the pending URBs.
The v4 race fixes cover URBs still queued for submission or being
handled by the receive path when cleanup starts.

Thanks,
Hongyu
