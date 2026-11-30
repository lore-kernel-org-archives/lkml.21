Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074877;
	b=g2goShayrgk7CJDjsckcOLvvVUJjK+/iI5TBrT9qNP546TWycctVfyQrFlspG2oVJZh4
	 0itO+7IteGZLz2FQDrVJm+7mB4bRRd9UtTPoS4KukEClQBoDzj/FKj8iPP1/GVpOOY4Va
	 17lkBMXF+vfObOZjjJDqneuFme/J65juhLec4nZIktGFnZZtkoCUfgpvp2DEWSpYg8AuW
	 9wE8zCeVpWzJZ2uwnpNf084l+5C5QzoVd3+/V4OLZzHHpmh4YvEOsV9SJVtzn39ZutdvV
	 AQPqrxOi4iKIcedt9wxAU4d1lg0fo3LsQnhDmYAhvyvW6CyVuMLqJdEfZ4OTlA4qspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xR0uGzAUYeHXizmB5gz7bk72g3HspvuhaneBRWP5Mw0=;
	b=rSPos/zOTgWWw49FiOd2kTxjIFIjq3D0g1iME0VP3LpqUxEq/0/2BAA/nRzvm1JJsI+N
	 7rX+Ee6fvb7rXIUHYgA9xguaHMyww+OND8X/6n0wbi1gT0tRvPOjuP6vjqJojHaTLxWA+
	 KQ53FOOIkZGa+DA0HCQ80P/cMOOFnUFjgNoqalIT7gb5UqCtdb8tNDHDUdZ+OuNKiaWzN
	 NTzF+8DSu5O6ekUHLe8uwLx9ARmycPlzS78IXKS3rWgJ4y5gmgpEc+J5a57KkX6S+GvI1
	 WQIhu3f2QYt/kAem80kkamaGAXEB+SoJbhI7v/Ib22LB1X6abO673C1pboiZR+wwylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4PRQ9Ak;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B12D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B12D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4PRQ9Ak
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so86176645e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796074875; x=1796679675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xR0uGzAUYeHXizmB5gz7bk72g3HspvuhaneBRWP5Mw0=;
        b=w4PRQ9AkrILXSJrceM+sl6s4ZUKQarRAqKltz7lzsv2OMG0vniyXNt632Qx+Bw47r8
         N8O8br5TwN+Cpg9pjVDn3a8BR7p3o6eWMo7KKX6qhQ/Z9TwPySZ8s6wpNKi0G3vBBLWc
         I7Eo9dNb2YZ3ktMxxdodPqfc/80CWL4eUtDFDgLdqOd7YUHIC/EuM/sReq1GM2EJm0Ms
         37PvrJ5noIynVz87t7N2BD0kK6FJpPX8QrdASXOtM1cI0SHGE6mTNuLaUUUjnYH4Be1Z
         sM25ZCMtDi7y2y7/r3ido4av5JQJpG7qtCcdRTyjWgqlqBsPW6tHLBoz6xngGGoyDOwK
         Odag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074875; x=1796679675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xR0uGzAUYeHXizmB5gz7bk72g3HspvuhaneBRWP5Mw0=;
        b=RcbwFNBPiQwzeY5jSf0XRNtaa8Dy4wQyg6fTc/dk0sKFjnp76m3kd6zCM/A2tv+F66
         fwFxIKVvwEahjtyb8ZIrsXRPotolhdU0WKLe4zJvQu/tY1jBRAeGTmcg9FTm2aTC3ZWy
         hNmIakCpQ5HcW7sTJpnpNyO8pCOCVtOhap9U+qMmAhtbxpP+zri0QwGeiC1QFZTirQR+
         FQwrB0FsK64hR2Rm7MZbZVVQAGqqrmMc0JWsMr7NSR3wLPY/Xw7x//K303QYTgn0yrxs
         9QS2Cr1jl6qvI24r96QacuKwep/Yp1k++MkZvUgabfRHbODxBCTRdSqgorN6EMCg1qkn
         bDSg==
X-Forwarded-Encrypted: i=1; AL+hErFiX1nTDPkUMiTBYUiwPe1BK6FAMy2B3YL/gCUmEkyRmM+NHfoc+xo4OUWw/kGdjB+ibxR6Rxp8GmtxmBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eiINKyRUROpZJWomjrY0S+iX5sNCeD6rLYb6nlT/+j+idSBMT
	qGrwwyGo+uwTfP6LmcWFucVA0/Zq1HROdy7/+aqZk/LlM1ywuBVv2XML
X-Gm-Gg: AZFdTZcQQ937MCphLA0RLWUf25xS3ggrYfWnqJlDXzAhVq3Ka+fL38Zp1XF2xdlfM7a
	Mr5t2JAjs4vC+Ay2ZsnMwwPFlMvSYxHlAQ63nYYmlwW9A4UwBvo78YuI0K4CYFwjBy8oXA24UOA
	ukbEnwpvd8nIsbtOdBvQ+na2kO+QX9cSWSc9lr84D3fpyLCW1T6fbAsf3+xhWdt9/w4HJmVX8wn
	uP6xREnCCN7eOJCPisMGhIx4/PF0XPZxJa+7ZYFTPRzw/jNcLI7vDHi0qJ4HAgaGisS9AbjY7Rq
	elh/1kAVqm0hNRNaciz1Qc41DY2z7JooYkn7/4EQuKN33X1xJlfwo3QStFlCsukDDJ567ptyxYZ
	T3kMpfhGqBXusUKaCaMS+c+1WKmZJvkbVoKTbbJFNnFbE9BN6fq1zEWK6dzuWn7gvV4Xi8JxIDe
	vsVFw80sdVPUYy55MYZxciztBlwJ405H/3d/Ej1SLJRLm9dBnMSa+6oboAmLrlQFHXzxzAzuqIk
	qdGJSN+QnWhnbmeTCoLg5PsnoBgshY3ECW3/wkigWizXo0n7sEHgmLO2MFA215NjT4uRNW7LFYh
	2gohKwkkn+fNm3IoWNTgEL9TNya1eg8aAuz9ei3a12j7v2L5CMvGWWbj+gC0v04l
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bb8880f267mr644027945e9.7.1796074874751;
        Mon, 30 Nov 2026 13:41:14 -0800 (PST)
Received: from raviolimobile.tail5f26fd.ts.net ([80.176.161.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm969008075e9.8.2026.11.30.13.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:41:14 -0800 (PST)
From: Fernando Rimoli <fernandorimoli11@gmail.com>
To: Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>
Cc: Fernando Rimoli <fernandorimoli11@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] media: i2c: vd55g1: Two control fixes
Date: Mon, 30 Nov 2026 21:41:09 +0000
Message-ID: <20261130214110.1371891-1-fernandorimoli11@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261105004907.150545-1-fernandorimoli11@gmail.com>
References: <20261105004907.150545-1-fernandorimoli11@gmail.com>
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

Hi Benjamin, Sylvain,

Gentle ping on this series. Both patches still apply to
media-committers next.

1/2 is unchanged from v2, where Sakari found marking the controls
inactive reasonable:
https://lore.kernel.org/all/aum9ooVly1Oq3phM@kekkonen.localdomain/

2/2 fixes the subdev state running without the lock it asserts, which
goes back to the driver's addition, so it carries Fixes and Cc stable.

Fernando
