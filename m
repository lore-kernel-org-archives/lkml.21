Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835508;
	b=qAuPq8Oty4TGVB0VEE0B2dOt6+c+y6l3X6+45QU0Tmoiaxu7bFgnX98riHUZ114mqCLD
	 j08nDRfJwDBY5qwlZntGynbslZ3+CGeMaLWKYD4uCbIc6JBvbIVRgTS9Cv9ts1iNaJOsv
	 rTWZc1Irxxud63EQEZbjgmuW2WzbOFMd3/7PXI1aretzwZoT3q2S2IFkSDjXrzyIUv2Np
	 5i6AO7XLRKV4WM+pv/maXATChkc8IkOnORTDsAHICjo2QpfpW3oRoniHo62DZy4a5Mu29
	 5TAQRhQfjEKLwtbBoqqTbPQIlGpxPWJOc8TceNBnYSYsYUaca5kTJB22ZfdGtKIXMiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
	b=mkhsnoq+StOUZm9b4wrrt0vCNyKMQcCaEhjD8EiQpuXmvQJLByCZPcHsTLih7wEdXjIO
	 nN6lYMUiYmdiTsZmmRqsHTWxlo5q+55QOfXhNB/JbgO86980LPzWQnT+Spg9457ytXw3/
	 2zYsR2kVxwGbTbZr8isOlUmsqXXXsVCnleDRsZHlLW68ljGAMDpnoLywd4nUBHesn0WtJ
	 UQKP0GyiDq6/jBUNCcLDyASl7ceFbOH7Kw5iHmYqCtRv8fjq1zuCa4o+pFjq7s2e0CeS+
	 q8CFoV82M7OxDZD3oDxFfNONlckxK7feLD5xtvpzEglUoSGLacNXMQeKtkinpiYeW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ0f43Eu;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5DA606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ0f43Eu
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f221208eb4so117773f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835506; x=1799440306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
        b=aJ0f43Euat/Y3nvTtK1E7mEKXhz4n2YXuyul3MvClKDL3ztijcteiRnY+D5OWOMDca
         ow1G1TbrtfxykTazU0NPDg8dZLQ6x1XQ9TLFAvt7euDZxa5Q7Uqryh7BmApxECap8Yqo
         brVzyhis3USQI1SasHFSu44mQHcannA27EQcYF0Gvz1jbPYvLUM1bBbrCFBtBYcfETRF
         Nda6Ki67T47q2EUWvs3iUbe1E5bnCaEjp3dTxNCdnOWUqjFEEbwZnS3Z9kQLLvc3Q8wu
         rTYAX0bhk1+1NeXUuVsYDiMPDHOi7cisZssqRiVmlMQu866iaUcb5K1cLdbq04EnylOD
         bgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835506; x=1799440306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
        b=tfuTdeFy6lffNJN9+RSq5ChM+D6nPOaXcfyjtYtDZa3zU2jR5xxNJCMJ9/tiX1bLq0
         wlpurN+T69oO8ip0gM7tdEkHesIY/m4FkrxF+BawrRaRtUb0JWWwar8IdDEW1aqqRwVh
         8k7rJp7ORPRYe/r11nPzyKTmmqAR5V28VVao0+NifgA8HWW9OQ6u9jxs8oXLCJNYMx1F
         7GHCuMkpOF6eG0FELTOIjNwB32/mVgTUb2V4+wNQemF23ODBnPbzD2JAb0wD75riZ+o4
         J5Kh7pLgTso0o0tUZpruSbvjXF4Gcu/s7Tr3Eo1jpKAF+F8Ew/3bgHV9A3pH5UPj2xZQ
         Ry0A==
X-Forwarded-Encrypted: i=1; AL+hErEzGRHMI411V1vpvShDQmtWUUU6LtS0DY+Y4hadO6i12T/mLhgL2wzu7Q26IXX8aYtyiUwD1uYa6o3PdBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjOKZu2psC06OqQuO0XxK+3tCYNU9+tn3UlnGVdcTgGu3K3lx/
	LozKlnhKp4CSDhDq29teTdG8f1bxI0ujMLWiiyWwSpyLWaEuIb8EXSLMP0T45ly9RqjTmw==
X-Gm-Gg: AZFdTZfVgaEp+PjvjkfgPqEs9zmS5ECrVgduEvVnrKJuoXihzF5samrqvf/qK1SnsTE
	v3/TQZbY2e9TMvxpcpGYV18v5ilS/VF9PwACd+/tcnFr4PZDQrK9ICr4AnB3c2tGqCodA4guV0U
	W/apKMV55zF68P816R4aE7Lg6EpnVxU1PcwTI/4q30ymrqv8ohb8Sst05/aZRhS1UKlFfOB2ysl
	lGMR2x71ReSms5Hm5CTtWUTaACKFjAE6Vrdvy+143hXWwYZgBjjoStBjRT87/QjDHlsqbLpf7Tu
	aNeTGTFTppkc5tvRAVTMCy07TafzL4pnrQUGo6pO+pXeEdPHBO1pdAm4WKBetpo2xp7CLkc4In3
	h4tEJ6uN5XF2nM4Q3JGgtXFlslozyzZws9xynEH5QB/8g0QJbsfgMty+I2625EXTz0uPiGTkVL8
	2jCzeUPMHJpuxbwPnNRI91uPglG8NZUzC4UbOmC9WTHWNNAYjU1r1OyW13qAbaVqA6fCC9vYFVd
	MOLzBCkJnIPfYtL/vuwXKA84AflnqF06EyrPmHDtsFfpMvbelbSqA0fcbAjqpR2GKsJgHI/HjGX
	oCH3ccBAGgZUpMVtFbO77QDXxOLm9Or1ppteY8IhsWKuuk1bHtJxLHBXlnKQ0NJJjeWdL8VRwd1
	fzt+1HIWP5xcgz0V17rLMATJjtJiSrQI1yV3Uhv53NxjWG2ZTmEoV1VnE3FlbWZhjk7mtSc78kK
	NnT9xEAzqiDQfjfbbF
X-Received: by 2002:a05:6000:184b:b0:4ef:df90:e8a0 with SMTP id ffacd0b85a97d-4f00dee902emr48531180f8f.26.1798835506401;
        Fri, 01 Jan 2027 12:31:46 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm75876479f8f.6.2027.01.01.12.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:31:46 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: tyler.baker@oss.qualcomm.com,
	srini@kernel.org
Cc: ekansh.gupta@oss.qualcomm.com,
	shengchao.guo@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	arnd@arndb.de,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel is removed
Date: Fri,  1 Jan 2027 21:31:30 +0100
Message-ID: <20270101203130.632944-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179880782715.805945.1762672129112989336@oss.qualcomm.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com> <179880782715.805945.1762672129112989336@oss.qualcomm.com>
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

On Fri, Jan 01, 2027 at 07:50:27AM -0500, Tyler Baker wrote:
> I tried this on a Maili MTP. Crashing the CDSP while fastrpc still holds
> buffers used to oops in fastrpc_buf_free every time, and with your patch
> the kernel survives it.

Thank you for testing it, Tyler.

Shawn had already posted a series that fixes the same problem:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

I think it is the better fix. It keeps the compute-cb devices, so buffers
and maps can still be released properly after the channel is removed. My
patch leaks the buffers, skips the unmap, and still passes the removed
device to dma_buf_detach(), as the Sashiko review points out.

Srinivas, please ignore my patch and take Shawn's series instead. I have
not tested that series on my Surface Pro 11.

I checked the review comments with the help of an AI assistant (Claude).
