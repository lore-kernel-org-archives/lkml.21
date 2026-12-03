Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323031;
	b=PApYzjz+61C5Hi4DZ91U27T4Mh1ZOSDjg5zlXlgRquvtq2laVNm8I1ve/VaZQ/HEWrVn
	 mfOmRrqNx5Z88UGDX1eV2CU86tfY6aad+Damkusm3p9KZWEAwXbVjJLtKdfpNLIE2Q0mn
	 N1uWKV6RBJWCOl9zvmgQF2Ld8jX5CL4aKwMpgKEOwpnDXe0OEP+hz1HRyKx3QCjx1iYTz
	 nvsa4zgWRrRdL8uSJ6EQ/XIs+d97cNWP8tpafJGh9nMjLCPtMRU5FE6794Gzwn7wcaQ0G
	 wVK37SWGXaT7zjRYaYWS4Hc2p1ywHDP94fu45GFs+ngsYNnbunwHy9+U9gtB3NJaryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=T03s1OrjxfeGdOhGfWcBGZ6DfFubd/KGEWalfer7XEPrqu1oVcfNzf7uitMda6XPywP3
	 jkP8/eVvdkNjKJE//WHEl5dIL7cWvmxnYkdAHbfGc6bfUlbDm2703y4UkZq51EUJHnnfu
	 zMfKts3MljrG4umFXVHfICMdu9Pw3F9Y0wcgp1nnZBu3z/z9TuIDq4uQSkDgy/HD+BGvK
	 v0WG91JAyYLq4kdWAdthuvjI7Cw1bdQh30lCP5LZIpRJ0C44a6yVtmNQr7gEeJgls6Yuf
	 Rgh6QTninXIInQrsFwH4tByw3TOP3aRRwESbUwB7e+dKYeyzN+KcKZT7GoKIu5C5fJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1f2aCFo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6232606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6232606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1f2aCFo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so62724eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323030; x=1796927830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Y1f2aCFoDtpXHJPt+qHd5d8/R7Y9SyvwA2QK5rXw++kqcZeNghgwjrnL09S1kwiXnS
         g4cfTR7wYVouU3am+D5mxRAUfjsOkR45SyqggB6VXZ0Xdj+uCL70rYxSfBTcvKyk57eM
         OqkP0qffdqic4H3zIL2AYjeu82pnlxpg4uisH8jQQciHZsH0YvRdSi5J6w5PYYpNUuyV
         jzx/0C9dLKtlR6hiNGxyOGYtuTsv3OBrEgjA6NDZnGHapWRdaf17WfXpjTwUYvs5JoWw
         4elnK+Wup60DnYwYOhGzrn7iJp7rRG1SPPiHlb63OHnYPsOA9TypeL/T+amj4ejbyoOR
         ez6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323030; x=1796927830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=l2ZDzvfxOMgQTjbeVfV3ry06q8f7wzwX8mTa8cTB1u/TN7PQheQmWVMQFUR7DVoMY3
         aHU7kKM4uWqJztZlw0fvi7jibe5/F4+22XxwjEH76qLIE3MMB34+uG5cHC61VDcICfFV
         goEQtzoqRnt4oha3E6jwNFGsYnmHGeIg/maRk0ckSv7G23ysYmZnOchD1sy2bOUN3rLL
         0Nl7q4Iluu2FoKg8ISq4BDqJptPedX6AWo189ekjOpu+eJcygNT+QlSz2EjVKD//eM4c
         iNmY3v4mJJUpG4GHFlzgo1jZL8XR9WwuJR+SOCg4qva9UvHngMq+Ca043/QnK2hsbRac
         9FPA==
X-Gm-Message-State: APuU4Z+f1JP0IK/KUE88NwDtszuIWBHd2KsxkuOJbRKPZVgZGwWiy9jw
	LbpNJ51OzwRkkt+RgnbMIqIRhKLsannBPfAsI5wLGiJf9yThmR4gXgFa
X-Gm-Gg: AZFdTZc78KWAjDHeQrGPQxddi9UruFJJkiggcCmIEzt0OOpNmvV2ZMMcChZXO4hAU/h
	NxSYl0Elq3IKclnBxnyxJZp8UjAM7C8jhcukpzR9cyfxFzkOWBcu1cu2hRSwlaKHBXUjOG9yfvz
	1rvRG8VU9HhL/90EanpJx5VH3zhnWgsewtu8zrojPKoXISE/5DGJnw4TYvzuf4l/RaBiNTSJO3t
	yim43e+SJmQv7tWD9mE8x+IFOBShEnyowuiFpTl0HpIlQIbN1hPD/yuNr0vqiQA15QALBJClrF1
	455Y2YVH4wNz2xml2SauQfLXBFcl620FI/hbOJCk42TKqMRTvKlkGKrw0SKDvKp/I2zpmbTuxKr
	9cGQY5UTStUn+ETWM7VY4sRImv4PU9aCxDW0bw45dWPLSfbedWqgooEPoYVg2mE6r4Uex1Iqo+q
	uWVYyGdm/tn8pHIkzIfIVEbTYSw2ZO228lL+lOsRiI2x+6o//aNMMMqC9peujZFJA+rHan+8iQ5
	6lRqdZQKz5CEUIAMvuvrZB9edQBqCTsV2NXK7GZrpOgOceEmCmEVDvdDMAHAS+eTFhfAF6FDb82
	ni6UEKtD/f1/Nd7eTQJhCU7wlZcr7TE3CUBwrZcXL8Ev2uOt5UayG+NnbEE/S3MRrwhN5UYTSA=
	=
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38707d6aaecmr15925823eec.6.1796323029975;
        Thu, 03 Dec 2026 10:37:09 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90732628eec.0.2026.12.03.10.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:37:09 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: hda: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:36:47 +0000
Message-ID: <20261203183647.6140-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87a4mnwto7.wl-tiwai@suse.de>
References: <87a4mnwto7.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
