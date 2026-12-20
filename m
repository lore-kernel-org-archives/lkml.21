Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757303;
	b=ZvwhLHgtqKimtzAxVEBWPRxOCbRnKMwKk3LUZoieZfR18Uv85f/dD+3brv5JGqeAPCX2
	 4wOGIr6a9cA46ezln/wB/C7W+a2cyINJUKH3ACrhv32V+Bo9T8hg/eR1Ci60YOeWxhCVx
	 sXy7PgV+Yh4Sh/nQ/5TWMFblHQMEaftxnKW4ljSwCp7F8dlxzeS/gSmgyE68Nz5/ASfWw
	 QRzAJh8yGq33v0midcjfxBMzk4t1sGc/AOIY5d+EbbX/5AwENHPSJz4tHl58cXwehAS/f
	 XQ7KFEdu/cPnS1jrUe9eIdNmRssTRqahUCzNqJPpLvEN5IN/O9xiYIO/73e3HWHnCAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
	b=VNeYbsBtbRRLLzINKj10EewMSRSQ3i61RInQS9TkOG9qrawcM2Z1JUPZ9k1EJsFGK2Ro
	 Dl1i1i6B5+1cHkmsMnmjQN0j60HmjvBLp92WdDvNupDAcyZ8Qrjj6JWF+BKp3Efez/ASZ
	 2xnWXGo2A4mKETFuqJGLCJxbnI8ST7PWXHB6Fq3xJC6QZwBDIJGPrP8zz4awWrjRTHOBI
	 WjUbcmC+7Hhx7G2Zd5ix3CSmhDbrkr3ErQoYugTJ1xF3lSC6CkDbbqUtDv4Gu8FHSXn+V
	 uMPKTxkjF//Y883bNJl8IBAk2DvAHV9L4wou36p9dvwuN8ykYmSIqprU1H7VwgpY1lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJiHbLY4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056F8606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056F8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJiHbLY4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso819252f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:01:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757301; cv=none;
        d=google.com; s=arc-20260327;
        b=q+QpiGbCoyKeliohZxGRQ0DdxHekLB9hPsTx/JXXojngmWVv8UO5n38J1nJhpXuemh
         c2zpoVrJXWEOUqpS1DJK6agvcjPSgii2PDL8emGckJ38AH83Sk9pctA9hmKvBIhn42tv
         YqNHp3fJBdBVlVTC4st+zQbTYTbUi74+pxFEgectVNRBKJ2/O/er2cOKmY1iou+zXApn
         tQp+476k7856sDoQxLpQt7dW6mZn0T7CdtlRu9bY/Z6yDPoGiMXFOnVvueNhhT6IGxf+
         wVp1Cph60hJSgr7XCEf+TThbVapX2iZyDJX/f9nKgr7x7sPlMdKJhXXAHXv7pLcE+vxY
         uLCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
        fh=7NI6tcYJltxaUiJlM4SgOIU9necCtaWJAQDFPiy4eSg=;
        b=Yj/Vgb4jvtW3XFyVjcqp01seP/usx8pLiceyInmMbH9gg7MuesIp25W1eZRhP9qDwP
         RJ5QflkDQBd1xfOj6e2WnjQInbhRG7Ay7Udg9kggNIQjKSJz7oFbrZeXnCIXwn1ln7IO
         XDGiemHkL/m2MmpSdN3doJ7mnRtrpPfr6yMQlAw4b78dV4Jq+D2UILJt7ml1YeYNZyxb
         nGrUZMHaG3Yuwwpyhvyx2JWPn4sW8Zr4jWrh5PJSOoZZEs0cCw8M60UsqVDeMQ+b1TGP
         UAHs7WQExyCx/PSFSdJHL8HJO+PJ9JPwtgzXTwbFmw4kOZqx2SrGI6v5O7ZMsLPgElWh
         7oIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757301; x=1798362101; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
        b=sJiHbLY4x0m/TihAQPkDkCJ8yqx6Y4McOyX6N04YqU1XcDf3vvD6zU4yE5jsENVdOp
         QzN9x2vMTpwPBFuiFIVCs8Sn9szn1fOvb3vG4pI/exYL2VfJban0h1XQdwmD+sBHGfjm
         HezXYPAUWM1yYs91KQUtesz7Uc0RKzE4kqq7rGJilgfxlLXRp2rkfN9ufx2/UoQNbdEH
         wS9rkWNAOwMPx1AQNPEDqrfD1YgjGpUnYlXgjVZmg00JWGN5gdMTsy1Ux5zjXYqpBP9K
         M19KE9haBGIR28HJVhQtHFPuRVV3hmA5RE+2PmefttViuoW3E4qeu+7WTFHi+njzRBVo
         qTqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757301; x=1798362101;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lMEvA6EjYdD0eoMZLsLjEW1xYczMNeZdoPRiLFOsLlc=;
        b=W8ZWeFauI66e+g7tSr09OPjM08U799QAu2owQRk5G3xMGBJPpoOGLJnNpFiwLA5riG
         XmtXhERcf6MuJEzKNqW4ds0e6/YJx11s7Ih5mALd+SVXbqtbQUd4ZK5jU9CLt5sjJH40
         OJ/EULEfXZh2MGdBY/UgLMO0EqXu/g0Gy7J7MQmrYdbPJzC3D4vDmwzuV2tMUU3ufyG5
         qVazKetO7Wub7Ql72u7UdMHeky7FhgBCPnfY1cf3itRrMRCIikBjxRPjWk2Bh4C9s20q
         /5Rz0wQehSa7Aqm56hLteLqOlY8mc8Vda3f3xPl3iUXRkzoEGo0Tgb/dkJmKtc5s3ybV
         6zNQ==
X-Forwarded-Encrypted: i=1; AL+hErHW0+qY2iYKiJgf2cKiagv5xytry4SX/MQZTKhB+xYW8JF2GweuScS/DmTYzNL9CrzIRv2WINbKxEuvw4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXTCHJmJefl8HrFzGEbat711WAVhoX7nXZa0oMlpP7Uv6rVJLC
	gaDysLuF146Dr6IVY5tXokib2KqW47EErf8BVrIWfWYZHIA0L4dhdxuUYvs07adRrnd4ikQeAN8
	jW2GusP77RHf5RDim2bSpFxtOFU1LgQI=
X-Gm-Gg: AZFdTZe6Wt0v5jw2s4rC54motj6Ey06pg4QDdmM7BlVyq1iCSL0xbdbuztDpijI26PF
	3T4OyqmUQrKCMRbBxZGhQUiOKSvJBsGe7awhXaNmbNBRojWhR0SG3oWS+WPwmoJrlA+eurTr3Ow
	XfA6pULMaVTm6a48syPFtmaWbEPhhxqiCXSYv1a0o2eOZLxbdHvZqqKFBgO/kzTv7PxPMTYceyg
	cJQXkNEQwMABQJRM++5s7Y9Q0WLLl9Q24smrAcMMEVVhV4bD0T3N81hUkU4cQJw6P+mu344hrt0
	tIdozJ8KePt+lulGfRF3uAwda6zMUabg3zzmTZQlnPFjtlbQ1yzKojP3Y6Gywr4Vjb2LW9pHKdc
	xV7Wcg6vgGrLk27YVSu7uhOAyMT19yqv3+qAjfo/vql96hg0u0qB2XIYHUNPM
X-Received: by 2002:a05:6000:1841:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4eee32f1b68mr5774988f8f.14.1797757300967; Sun, 20 Dec 2026
 01:01:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179770280630.4150581.930344196122258826@gmail.com>
In-Reply-To: <179770280630.4150581.930344196122258826@gmail.com>
From: Kaixuan Li <kaixuanli0131@gmail.com>
Date: Sun, 20 Dec 2026 17:01:29 +0800
X-Gm-Features: Aa3M54qCwsht00IVWRzZcmiDbSWYIYrRKR7shXjoyBPvR7amPUvSedHqDpB2ZZ8
Message-ID: <CAGVefVXUj0py9MEW1prgka7ztvo4td+HzPb0KS4GnT=2uqnVaA@mail.gmail.com>
Subject: Re: [PATCH] media: am437x-vpfe: treat input index as unsigned
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending as plain text; the lists rejected my previous HTML copy.
Sorry for the duplicate.)

On Sun, Dec 20, 2026, Kaixuan Li wrote:
> VIDIOC_S_INPUT calls the same
> function. There, the negative index is not used to index memory, but
> it is stored in current_input, after which VIDIOC_G_INPUT fails.

A correction to this sentence: VIDIOC_G_INPUT does not fail.
vpfe_get_app_input_index() only rejects current_input >= 1, so the
negative value passes and G_INPUT returns it, e.g. 0xffffffff after
S_INPUT with that index. The fix itself is unchanged. I can send a v2
with the corrected wording if you prefer.

Thanks,
Kaixuan
