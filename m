Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791880;
	b=aDPgVLvaEHRXjpIAFH3Ohmh0S3paFSKG2kHvUQ/vxeLCCcscoHYvU4Ror/BppULpDEfT
	 r8rQ4PLCMcBg3PDz7AP79rwO8nVgNhKthHAjJzmNC2XrTxVwVUe7T909XKxoQqW+hPjVs
	 +cZbcUMpLsmJn2ce3OujecZQbcGz0kVOwmZV72GGuEUZtzC8Abes2sYSP1xE7eGgcL9LY
	 8nO78cpJkIipl9K0F9uBcUMiz+PCp0yElqoJz2rItpgQQzCd5L5nUmLDiF+dqA9USRtMO
	 xRibTUfsPSYopl+xuMklcW9eKQCXZl6uUS0xUtxTw3ooOundjWHN5vgXPbZOBYB3ZRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
	b=a3m3RIbRQxPwDl0kp5rHJQf+8ugHdPF7MKV3as1k5AU6JY9Azimbw5fW5nWfkucCF/LR
	 t9HYT3PEwhN+3XwyivTs54RDv90lZgUDDR7YAnhR5PK/SUgB+kFE1rLSoret0qGH1lWeC
	 iBMLW3SaVKmN0WjSxtIuHwd9CdhNBDzfn/Yxo7AaplHwvVSgf1OQJQVIJ5HuYZ0KXa6Rb
	 21Rx0yRztVjIP10uvzaZrnTGuypsGkCFvL9oO1AZcOxI6WcaWJRWpUNAlOoxLkUZsSpih
	 Zz8zyGg5siZWpaKk8GpolVCVdGWLO0TfiOqCE0MGFzO51clb7222kmgbZjstVhlYrMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dIEUHY5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEF9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dIEUHY5R
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so4876a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:51:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791878; cv=none;
        d=google.com; s=arc-20260327;
        b=Txf5yVobUFzTiauMtLAyfIQcoB/s5CiCAASLnObvvTRpVGLa1OJNEh+XMRR1TLo5SY
         iuHstAKFlzWM1dOAW0K5sCY9CKfXOgnKq4vgA8njIQJ6930jE6XLIOr1rPvC/NSPGSp4
         BUkuOsu4nAGJ9HP62vXxhjBYulih9tAt1a9ni6u/V46MyFqIr/EsnbEbQPpO6+yQrWkS
         9wFpqdBCxp4LddCMkmv/yEOuVbPOLu7BzcuI98chFn2BF+C96UjMunJVsibje9SEHbhX
         PVV0nFN5cxCGjmDDdZXBRbNdhgRjm6gtxqUXiIo43Jij+pGR3rktWPksogmbaguPTzIz
         aEXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
        fh=wtoY5lRO+KscVNII61P4TYZjEAb4UdoqUK+E/M9YTj8=;
        b=A9ZYWyntXJsHFmG+9itLBZsorLMufO982QUpkoc5Tx8R74pSKe+X9/OY7wkufsZLf9
         hLMfR1PJ+tIuKyVqAG1mZFbcseM9EMc7jyX/wmNZ8N/LK5CNGVGmpNvxhLBC4sGmtsnv
         9PCgLpbidOc41J23qMd+eP7UIkeB+2nUjr31TIsKF3/rxOsdWvEgI3VMOVcgFoX41R+2
         KRIrxfefXQwydq/+DC8B25NAyxsna+jGxjRAL3KQj40SIAemwaLeQNblBXVR4VzprajP
         WvMQ/jYanPLxRxgKW2hlUD30idsDMeWIaX5PD4ZlEZBeCtbxVh5LOIniIxBG52QNmbb4
         F6LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791878; x=1797396678; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
        b=dIEUHY5ROu5reug6DEPTiEg9s3CxCDPUjk0KI04pB/GGUVTp28nJpnwDXAkwldFTHy
         Lt/oC5sDoRqKlgDLro08NvE1sSohOUpUMLDMxrh03tKKh790X2pCac3p759xFvw35nXP
         +kRjxMO9Upy0T9+N7biHJnEgOd2PkCNcbftwMhrp6S7D0owfp1mg4OkavuJ0oXGIyLZ0
         IHO9ytcQTpzVkF+h78MapF4J8vE9Sbr95TMj6oGORXDjOwo1IZ9u/iw01LbNHhnNTaPq
         9TrUsN5mKqOPa0IRNdHT4Go5i1BBHPbDdW3c6B2yUq1j0Rh/1P5hgfgNASmAzKWUHqlO
         vYtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791878; x=1797396678;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
        b=rChRTuYDzUsjnyNfrnaSu4HjIErcVSHRx2KCMlkl8V34cFpbqRDknziRx7uHjES2Yu
         UEl+oy87ylsEOcvhMgOWfgck4zH92MlTp0kfUGw7ejmsBbh7ctzaAq/UluhONUudEshW
         KR6g1HntMRgTwJg8DcA3HFHrbNn5f41Go0NnXZuhPfIyKmAZ1Ut+xtY/bQSy7tN9M3/I
         9knyOxku6EaoAAygZormWswtzce09PZB3vs1WydNyeInvKXvTdQFvrTBtBVqhfGz8m1r
         pDELahmT6ZpZlFY2G4HxnLA5+1hdPWrcUAqUMzj6oww1//MKd96DGT7doCnp6/eUT1DH
         MWeg==
X-Forwarded-Encrypted: i=1; AL+hErH6qvyMSdJW3HOhuDjDdTd18SJMu1rHw3VXxJ5KgXPh/Ztm0mlXwmIW/AaBeUeOamOrfmtsS871khQA1sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA+HejoVvpOpa7ivHo6ySR+ykvJW/oaDOz8EZfy1KMHJE1JiNz
	8q1HIZOA6KY4uV8d1fTLfHgsp9GWbIk8E4M8Ztmqrk54MhiKlAZxvh2cnLoW0Bbgien7D+gqxBT
	yVc5752FDkIEGYm9CqREIzcCJ80R+576jZMs14PpK
X-Gm-Gg: AZFdTZc8oad3zAELmY5dlr/gVpI2j5weD5LOScyyQDpHApihqWUBZrJ0WeTt/5NG0x8
	AN745+W+JLuc4YQGxiOgwUQ3mx3owJn7qkyZTpOUxnp5EwE0MT+NPONzdU7lmUPcQQxY6pYllut
	9jn1uRsW1AyebU6DvoqrU7AlqY2CqI3dbIS3iQtXV7IJRiHRCH4QdSE9GtN//XzgtrY1HxtcLzB
	jznVlbr4vWCQtu0eCxC9bVBL7Vv2QVGxrIZZzdBCWuU6HK1oBQN7BLQ/6vXuUTjCjjBGDO/Qn0A
	ovy2TceWEbJzLBKD3Xm1QRkeanJRWkYj4ObqW0TlB9IvaB2QuRAldeOXcmyIL844t6/0cDKQDY2
	zUTbA3jszFUV9DBOTppx8hK9pL9yo22zGr8HMNdsQmku3MAAyPoCnECr7fB2/VFhfqlzU9GM8dx
	bJohXMV2sEe8Nf
X-Received: by 2002:a05:6402:2043:b0:6bc:c261:4c82 with SMTP id
 4fb4d7f45d1cf-6beed1b0d9cmr18578a12.30.1796791878230; Tue, 08 Dec 2026
 20:51:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208023330.1546554-1-powenkao@google.com> <20261208023330.1546554-3-powenkao@google.com>
 <6565d02dd1d74f52cdc40a532f7f6a984963a28b.camel@mediatek.com>
In-Reply-To: <6565d02dd1d74f52cdc40a532f7f6a984963a28b.camel@mediatek.com>
From: Brian Kao <powenkao@google.com>
Date: Wed, 9 Dec 2026 12:51:06 +0800
X-Gm-Features: Aa3M54pRXivMPztkUfr-Ex6Em5TQuZTNlz-jJr3cBmsCkfioz3QIoYhxopaMlVc
Message-ID: <CA+=0d2ZvVK1k9q_GSqC3QMMAfHFGx8ZuQeEuHkpAKXe4XXE90g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
To: Peter Wang <peter.wang@mediatek.com>
Cc: linux-scsi@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
	Randall Huang <huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Peter,

On Tue, 2026-12-08 at 14:28 +0800, Peter Wang wrote:
> Could add kernel-doc for these two function like the others in
> this file?

Will add kernel-doc for both in v3.

> Is it required to re-apply the TX EQTR settings on every run?
> If not, could apply them once before the loop and only repeat
> the trigger and RX_FOM read?

Keeping ufshcd_apply_tx_eqtr_settings() inside the loop avoids assuming
all host controllers and vendor preserve EQTR settings across runs.
Profiling on HS-G6 hardware at txeq_meas_loops=20 shows step 3 is ~5%
of loop time so the overhead is small. Keeping step 3 in the loop for v3.

Thanks,
Brian
