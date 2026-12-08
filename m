Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734808;
	b=z/UVuwwKsQmQR4MGBlwW/w2Ljw7IQ+Ho3nHb/j6kfSxm6RSDFbhiLYE3Eucm1a6YhLiw
	 6X0FkrF+CKQs2RBir+JM1k8GkQ6Ywtws6uPoli+NBmwaoPAReqY+BSSRtublzO1lTjpDx
	 7SiHelyEZyOuWt+MdNbsZZKdZJeNGtW/TcP03RwdHqzIf3+XM9UYLNSqaf8EsEDVlMweQ
	 I5vSR6EV6F3rIRLkML2g6G5I8JGX/7+KZxwAtMS+KjW7M8jhcNN1XR9OUdxYGLZGGQjkF
	 xOZE3KRsQ8h6nf8z1Uz0MgAAJ0xICN2wcr7PAuFW4HYr4Sm5kcE7D08IThQIhiPJJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=mUZIJc7SAqFE268lLoXoNvbbX0pV5Fumy8DJvZEdPVXQGbdAP2bpkgY7olRJnVhFnoPk
	 vb9R4ZxI4QM7BYFEO+qrRhkyhQ7sNW8FFKlD6WzQtLw2oP1c1kXxSpzewQmXMCmR4XVpi
	 VTi67nn1HOL9njTWN1Z+y4WMXmkOgleJxiEkU0nW5o/Yzpn3rF1jM3OZbNhixiAlBwksT
	 ocgne7qLUaDtkIkdb5bu7YzvU4JVT3NM2fXB+IMbpt/aXCBnOkyrLsBbuqEHPjwXKG6+n
	 FzKQtW2c4TCeNyEjkRoRTI46AG270u0RxUfj8pzeLR8MAAWHfRFQ/l5fa/24KZAYxhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhka+12P;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816F1606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816F1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhka+12P
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so967448eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734808; x=1797339608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Mhka+12PLz2wvWTpS5HadoqrIaHv+So/mNsv/GhYJRgXRwgDMGrIUT2UJfaE4Zpss6
         mciCijt1xMahbJCpxnkeagH+tx5bXilkVMrH3JYsWLy+EgoAN+vOzcc9Nz/I2gv7ur6q
         1hOKvvaLEhGlv+4EN/lnM2dp+eBUNYe+/t6CYEKiT5IPChxXSoNbElBJuHIV92OWalPn
         rKqINzBAKbbe2HKfHYjh7XWEBDpj9GTYUBxjOaiUGMswBB3b0hrBEZPNuDjwVisnlmwC
         4Vabu3jFIniu2dLoBZdg7Tw8JU+kdSsjIHWFSREE5GOkMaxEB5x3NmtIiIj+6Ol3NCMO
         x5bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734808; x=1797339608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=g1RdBZf/RyBjQBLyYrmW1Jyqxf3NNLxNv9YR1zKBvjQE7utegEs0dcJvZnNwBPqkh3
         q56w7TcSUUazppfyHsITGf33GxzvYdfqmdqtxQ/9LU9fTJ1Wyhwn6TGDRjUDtFzu4Cnh
         UHR1ymQjTIkZiCDqy7/Ve5umecjPJJT6yyYqHCIe4GamvZpV4uKiJ4sgUNEfcJamXPSZ
         +7EzrlM8iZ1YGVhK/C4vsgIiuFrjBv58lHRL/ZB59LrcyW5fyED1BT6QhNUsv2LEwUip
         FUMYhsuAIrOeUaPs/eYdGDq1Rj4lkkbizgkAI4cYDxLHksqB0YpCKs9mToj8zIS59emz
         9AGA==
X-Gm-Message-State: AB4q+uGIuovTebOCTnoCbIsaXW14gZqGglUIhC2FhItG1yVe8IrK76pI
	a6XzW0bXC//4E8IIV27u43gVzjX6ALXA7uBhF3vSefnEa1p360iO7xV2
X-Gm-Gg: AZFdTZeLc1A3s1RzcocO1oNkZrZn9bJCkHF8J3zbUjyP9JuExbT/jlyoe4d8xgnmNZE
	8NPk1QNYZVExVUTB++qZ1HX0tpa0+iaHkM1zmsf8CTQw9k/dy3wYm8khl1EIsvLRDFPgYlzppSj
	+NB6hcHgRE/bkzkg6vsU/4/w5W18OisgjtIFzGwT5OCyIeFhtnVKmpvxgsgffU54/sk6ZDNHw2b
	is1ErkI4RvW04vONR1S/zxXhrx2aTdx503kzcEYlShUTweoMM15MbgHoOqTfPKZARLld54pC5xo
	cvcF9JRYpSsy7MWdEB/1z6OPLG+P6BrmsHSR+KPZ2zZyBC5enPBzCQfgYw6wNSGwYa9/u0u5LOV
	q1Jr6w3Vu6vezkb3MsoLlqeZz6Z/19Nq5WNUhEOG+uzA/OQm/5J4+XlSyacAcVAKzUHYKxn/0WL
	+eVLdp7e01rcLUtt/P+uJiQR6VZnIsnYcTgwoTDCDmTxcciJFc6ALvk4Rx8lyghLa0hu1HsubnS
	0gwek4ll9eq2JKQJqAMqdTO0IcLGTie5lYw6ehhhayO2pSx3cye6/1xP8br69ilyNdQYphrxT7e
	1d9wWCk2HIRnBtrBoXeMfiymvk/qg9QKj4ktVd0EDaTPu4IbCLQk
X-Received: by 2002:a05:693c:87d0:20b0:36a:79cd:12df with SMTP id 5a478bee46e88-389abd73f7amr2510427eec.9.1796734806141;
        Tue, 08 Dec 2026 05:00:06 -0800 (PST)
Received: from localhost.localdomain ([103.178.205.185])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm50778531eec.9.2026.12.08.05.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:00:05 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: Reset jack_detect on failure
Date: Tue,  8 Dec 2026 12:59:41 +0000
Message-ID: <20261208125941.2657-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87tskpqxdr.wl-tiwai@suse.de>
References: <87tskpqxdr.wl-tiwai@suse.de>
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
