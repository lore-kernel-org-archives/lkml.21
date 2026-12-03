Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322734;
	b=Z7aoYkxf89t44E9CrlO9aZsqBwKFANsZRljfKoLIlHU4ThKs40QFSmZLQiNHSalZbCqJ
	 Bf7dpqH2Ftt5FKNnmuWfJieksIGF2VnWjn7zJjCB021utzUSx34skvZPYYoFajjtOqH6P
	 gTMmcu2GYDu+iACTB7YjNpHs5cHZhtbsVMEILtxvHq6uB2JrbJO6tFdsL5el7q8ZonUjY
	 Qvn+KHi+vRriiY4yBFRMkfa/XCln3E9EZMmCryVgC/JPP+lmZ5RkUdw+gdHSmKiJzZv7J
	 2dhLV7h6nZVaCR9LNyrkYFeeGLrOt66QEsjGQMvq3vRfJ2I2WCG8vhJiNevDoPp5rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iDExTd1DU1ZRZ/IsTUBmjaMwV8kc7ISymFR7/sKAa8c=;
	b=q916wCe6ZqcbJJw0e2z4do1os6rWFbx2fkFOF8rovDyMEWBF2pK7S0W75KmErGvcePmj
	 Hh5nZKT1r2pbuDqSuZMO5KQXrZqWvtw4MXLNm5d82J77LtnzqyOIaQAfqAIeuMSBCtkoQ
	 s0n42dtY9Cdgkb6VffXhbZui76EUd9ErqHvw6D38RMUDRr2cSbi/jo/riyiY+20NijQRh
	 FoCAaECQzZ3jpzJ4lC+hfubHltAd0Y9Q+KCQ1u5IKiiH+EPp61OT9fxWO6ZU/Khufjl4n
	 7DqtyBPUqn0pqyQwiZjWs6uis/2DS5ARErvbAJF4ydVv1VZ8YNMKN11VlFp2XjfkcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omQ1eg4g;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F61606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omQ1eg4g
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so45814eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322733; x=1796927533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDExTd1DU1ZRZ/IsTUBmjaMwV8kc7ISymFR7/sKAa8c=;
        b=omQ1eg4gPxTjvn4ZmvDSPDruvEYQQCu6Z9fFU/6lXv4kJ0K0OiL/O+/K4+Gn7N9h53
         XPkObbtDhuhcWWoqkYYuj6A8VvtlIZmCkMocOSfbVwRie+5pZEMaoqniwPE4Jip9E/0C
         uFxw6JIXUVGnui6v6PWayt5fkfvdrAQpS65eGSy3yX5z2sol8jdbYKJrwlqg/yDGz6s0
         Zz7QAWzHtCvtuoefEwJF00cinx7MD2a0Zh+ujAPIeDTfXdV08cvOpmb1NWtqpcv29yOE
         32Dh1Dtm9aOHd+FMKMg2lH02HNSE49VPgDhFWf4UqDTtbeUJOolTzi76NviIJIgGl1sn
         fPlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322733; x=1796927533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iDExTd1DU1ZRZ/IsTUBmjaMwV8kc7ISymFR7/sKAa8c=;
        b=RDzEBJ6T7qIh8oYMdPC4VwdCGQkrBUfwglEY+CszLHNYN5LthbRiMRBr4LlY9bOPn6
         4d0+4tMtQJRB878UWW51r3+nNqczufC86uhjM/8TB83ybRyqUYDWHtsLWH0X49UyXbdx
         8RGiSJlQ6nIFJmPE9rgan5YZfanXRexzvyRzbwb0rgDti4uM4PCs9C2wRwSkQmFk2OUm
         kqvYWcDkK9wrnPZVD4wWJTPp9sM/xbyD7rlSuRz1lyvVAGWxU2nJ/vBy2rL+x9Ud1fS+
         6teK8FJjdNsvwp6s80DvmGm4EY8+AX73caVoO726M8TaIX3tgMQofV6JchI//Imww9jd
         OTpQ==
X-Forwarded-Encrypted: i=1; AL+hErGPjmhjYsmCZZGVb5/ZcBWwDpU74dalTMQarL8nRaIgJWwHL0WHp0bwH5qEhgy3EjTK9EaRICRnOhochiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EWaz68Qq+g6VN1aAPF7qvXDAahTS/PIeC8YcHhzNLn9lyOLMQ
	4pQeJE6FYVa4dbqWVsTYG1jJNyFbEt18d+A4f+H6k/ulbXbduWfqNVga
X-Gm-Gg: AZFdTZcHBQIbLZudVgI2YP5nvVYvmLJY94ZYYkqDRqKgWLcZGYNCanYVR7BDuWLgGb5
	ZWVNrGnvK5x/TbCbxRq4EXFwSxt5BRjochV3xVAYr/K4yUDiZEMS6LpK0qos8DIIpTvPzmNe9pQ
	o+17scW2zvEJz6n8nUivcZAInMw50UdPQHG5qK1SF3dKui1ohYHSr/bWpxe3r1k2pnGeNNu7a/4
	eyOcNewKcUwX88dU0oLcFfFtOUzk6zaCIlkKpLORGQ30/igMQqR94G7IV2JS4E8fgkm8JBDo9B6
	RgQaoUnjuU5ITt4w0xIyAG9wv6wj3rLFEaJvxC2X1+/KVCP41r7k1ykEH7PeptbjsL0bIDWndFz
	lgH2tnzQsUSWiQKvx6hnGSmUZw2Xj3wxkNGkSEhp8o6rX/LnKrv8pbG3OZ2s038wchcZ0yN84sY
	67Yqi9QpmBDw+agVIfjG1Lc+BoqmMJfwEoTBUE5Hw3/Gjb0KKS/FX9kS1Iq7Sy5NAvDFBS1dF7F
	jajtW9aC6MBjFMURwKg6axPaX1PxBj3KWoQ9VRdv/VkZdhfwljhQSCwF/w+BSSTDABFNQDvqnIq
	YqVTbSrn7Xdhl8WUbmsKbDgb1zU3uopJBglJFC+5Nl6y/ydQVH9M
X-Received: by 2002:a05:7300:d086:b0:387:4455:b38b with SMTP id 5a478bee46e88-3874455b988mr2458365eec.24.1796322732787;
        Thu, 03 Dec 2026 10:32:12 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm161879116eec.10.2026.12.03.10.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:32:12 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH 0/3] ALSA: hda: Separate codec read status from response
Date: Thu,  3 Dec 2026 18:31:49 +0000
Message-ID: <20261203183149.5620-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87zeumtgjw.wl-tiwai@suse.de>
References: <87zeumtgjw.wl-tiwai@suse.de>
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

Hi Takashi,

I reviewed your comments and the issues found by Sashiko AI. The review pointed 
out that "0xffffffff" cannot be a valid command with the current command encoding. 
It also found some missed callers and error-handling issues in my changes.

After reviewing these points, I think the proposed API change is not needed. 
I'll drop this patchset instead of sending a new version.

Sorry for the noise, and thanks for your time.

Best regards,
Sreeraj
