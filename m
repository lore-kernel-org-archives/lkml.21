Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011984;
	b=gEt6kJiJG6c3dGzVRcKoj/eNZFe15P2G+fmW5RI2vJz1d5q3f0ie77IYtNGy8xKyXIJZ
	 3VlN5JrXfHaxEiv+w/KCDB/sEHQnJkVri4ODW9vO43cDs1FcsCWO0cYsvrsMIbxF85zVK
	 1HnIOYXEsIw9/wK52KS9bn/ihH7+eqbwF4clm2BDgQYJXK7EyCLAgVdo4fgDb7OEawOEv
	 shmhXSxDN4h/VywQZ27/cZpKauZJFke0Qoxz5MofNuORn4JLUxTRn/75nBbz5QuKqPr/g
	 MWNqfwonOxlqAu+61y+oBYaynapPWoODJc6O9KzKnawgthFpNPezX8HfkNNqD1AkmKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
	b=IVUHZR5VxX0v/AZkHv6HZGZ9P/+zJzISitFVfTYpIuc5GY6WeonUXhiVdIJTbkqVudMy
	 qR6Gvg6NPV29nUi+pFkioL5y2V4MZQUx2tYnWDdEjiij24k1aHxVdb35DZxJsF5hbHwxB
	 8XSZILTgMVO4PSUOk2iUteOB2GPrqAssSyx9ajnBC1gpRlh2oes26og5iEODpyylqIwt1
	 WwHSBd8HHaLkkNtvpMNiQP1mex7f6QIsun9fYxxiGniE6GGJzQ8ZHO+TWXDWPcfGBmB4e
	 tnFFWQyEaB4C6IWbjHWAgKwbBPQRQP1PSQb0tZhnPgY30ShzHJqPd8lMqmTelaKfmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA1D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1661822c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011984; x=1796616784; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=0sWCHI7YEm1wRD3jfX3vL09EW6BBMkgVsgeWxSacKTVWuDzuzODsp4SdKQKeGsFZFP
         Utm/cueS5eyQDs4GN0UWE+R4vTS9ThtrQoRLaAlAdZtpBetWkUr6HeLDP7vAj9uxebJi
         W/fhZpBjcP0fKZ31vpCX3bCQIA0UuzxF9342M6shH2lfabVyzLIvx4VryqiuB4hyVUva
         GS0scC8QcNAXZjQexQK3dkLwQWASPhnwzz4GmW5t8Y2+q7UERPbN776rNZ/iBpsUb/tP
         5TRxv1baC6wv0/ls+xfUjs1UgGUDPg3uie4a7hmGLROuh17hygtpvvRuzJVMmLOSrGfm
         7xFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011984; x=1796616784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=eF3eqqDSLeFVlc6Tu4fEtO7c64VVfsoJ10XmFUrQ1tczU8XyxIKaXvqorDc7CkwWOr
         ObvfGg55yhYT+MKODD9LaFOCaQR5qlau9553nTO6oBBqY59akvfUepWjM269fy7h6Dbk
         jsJn1lkKcVSvSNv8hQqWDVma+cmlc4InvyKPu9bbnJe6QH/wL5ttKUfarlI2ohFwToaS
         bUiglXRo5sBXduDF6h1eCV8i5T4ucLUVGnrtgHTxjJ28gZsyy8pvuILlgoRmRjKQQxdz
         WG6S/QY+jLfz+K1fnWXcxNOKO8/NUqBOh1xiI2Ngm/giEPlPWyfq254ijOw9Hnt0g9+1
         O6Xw==
X-Forwarded-Encrypted: i=1; AL+hErGv6dih3CZJgfmHIrRVB9rlboMdDrn+ctnIqYsOiKvtUFwuriKKuMETLQ4eoVlO0/eSR0Ln0i2j0qP/3aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P2+NwyGTEYGbpzQUZAf5cbQmyheEzTMhsBG/PQT3IBS7aTzwf
	WzzOaA8pwTg+97vpo0xSZ4XhBmAoi+duDxn2qnmWyOi9sv3mW1YP6zq+
X-Gm-Gg: AZFdTZccivVp6qh8gywZAztF/hggKfZplOtjfSusvF0UR6l3sb6xdkmlnddjvWtsQfB
	2e7WmXm5y8sDIi9A7wsyKHu39/pgDngjHi8LUX11Z5F9zRqzjjtZrmQBQJeayrG7d07ifp/GKIt
	l0RnPrX0glOxfNpVTuq1UEvc8fcQX83jauO8R5dDes67SZgX0qYW18jonNcfnOVSSUjE5JxiSWp
	nnU83AEongGV4F3BgCnI+9WxriRwjZmygYptRs8eECCY7qon2z2QfPgiZwbKVKbG3VAHeoH31jV
	MmwO/AJfUxFvKbiCZDK7SJ6I86W3n/tg3Zf/lGdVkjxvffS/lyyrhN1Mb4KLjLk5fN0bkoYWL+H
	qDQECqsIHlg+bEMZYoCYqtD+gxwYLk6pdz+o/FvCcLa9E8LgnqYSxNbX3kdfmDjJSZ1jk/VFsUD
	zFsVjnjgHB/OY1cvHB9Tahr3DU8iHNYmOk5xgcRHkkMlqCUG6Vj4w8sOqI3HJlNmuJoD8ZevGNH
	OC7wZsOSkGabs0/NluMnOjlkg+G12QONTmcPuxUin3FwZDEZsYBbwt1Zfh/r8HHgK62gScw6yGx
	Tmu1ysmJyPd3aYx6wF/8gDdSIUdzirS1EMOpRCNyqTVaBApZcApuGjZWsVj1oIpU3l8USg==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b556898c1bmr32085936c88.15.1796011983660;
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm72090659c88.15.2026.11.29.20.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Date: Sun, 29 Nov 2026 20:12:59 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
Message-ID: <awz3XATT4k0l4T0Z@google.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>

Hi Lukas,

On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
>  struct s6sy761_data {
> -	struct i2c_client *client;
> +	struct device *dev;
> +	const struct s6sy761_bus_ops *bus_ops;

Would the driver benefit from using regmap instead of
hand-rolled transport accessors?

Thanks.

-- 
Dmitry
