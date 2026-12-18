Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580000;
	b=za+9YYznIj2dtsLCCKe3olmSDdF3+xPMb7GJ5pWOP2sB5IS7nZequRg5O1Gf+jaLts/A
	 GPG6nfiitu3wZ/UKoKgDtI+Q08v7BgyEVYyrpBRKa2Z/hCBBvI2xEagYwhrcHz7y+UJNq
	 GOwvUISs+xatvW1pWKnrXGNj+FfBLoP7Qh58Wdq9jX00b+5607Db41IPkv/rqeNgZMyWS
	 i7YFtj/1wOwJ/xpCsHni0+KXyFC1Oy3XHwTcntVga0/wWuTA2cfJnLGRvJmwd/YIYf0un
	 cdRChZKhxssissL+vHkNkvY0zWcU7bMNBgYJuXRjKpV/GjWsjwT8ZIwHeZQTyATCFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=thYPlGoiEw2mUh2DEEyegBcBpN9dVTd+uCew+9LC9+0=;
	b=dTpH2Hxg6JVkq/eBeiFUuvT+9VaT5JD1x1lKdasNxSd/4qPrV06VBZ0jZtbHnipm6vCa
	 z7EJ3R19dCMYrd7N0XBXWn0xT+aWeHjeMVDTa6kd4XxWcoji8FiRpzy79Vn48XfaauoOc
	 U1cFsRt2/lKiual8GN7+10p+IkAxMEeUCyjFxlp0ZIgpIbVuZEAuG0b3jpA/FSJnEqPnf
	 NYRPUgjlfrQFnyYOHWRzlwY93TDKLnymVwZIL+flMMxKFobhiHkyxrtL29b76dKm0L2dy
	 U+3wLuZBWJL3ONddWzGyyu+4mdpL5h7xoFdJKzT4Fh6Vzbw9HCxyjbeB8o3wHtMtQ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YF6NRtni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8A606A689;
	Fri, 18 Dec 2026 07:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YF6NRtni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BF11F000DA;
	Fri, 18 Dec 2026 07:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797580000;
	bh=thYPlGoiEw2mUh2DEEyegBcBpN9dVTd+uCew+9LC9+0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YF6NRtniQ6xM1M3K/TaHweQ5c0Obv96R377fb8d05r6/L5+lzbaKYnH/UOCin8HIh
	 XtPGB1VOr1fjvchkedZOa8xx5o8pzwdTJpOg5AVhJlpM6Waess/LNKpmanMwOSE0W9
	 CP2rIDsjvf6n8qsGB1cuHPs6IcrhQqY8AVRWaqLU=
Date: Fri, 18 Dec 2026 08:30:44 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Akshay Gupta <Akshay.Gupta@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, arnd@arndb.de,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	linux@roeck-us.net, naveenkrishna.chatradhi@amd.com,
	Anand.Umarji@amd.com, Prathima Lk <Prathima.Lk@amd.com>
Subject: Re: [PATCH v1 2/3] misc: amd-sbi: Add TBAI trace-buffer access over
 I3C
Message-ID: <2026121850-handcart-glancing-6120@gregkh>
References: <20261111054034.2453874-1-Akshay.Gupta@amd.com>
 <20261111054034.2453874-3-Akshay.Gupta@amd.com>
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
In-Reply-To: <20261111054034.2453874-3-Akshay.Gupta@amd.com>

On Wed, Nov 11, 2026 at 11:10:33AM +0530, Akshay Gupta wrote:
> +/* TBAI trace-buffer access message. */
> +struct apml_tbai_msg {
> +	/*
> +	 * Output trace-buffer data read back; accessed either as dwords_out
> +	 * (up to AMD_SBI_MAX_TBAI_DWORDS dwords) or bytes_out
> +	 * (up to AMD_SBI_MAX_TBAI_BYTES bytes)
> +	 */
> +	union {
> +		__u32 dwords_out[AMD_SBI_MAX_TBAI_DWORDS];

What is the endianness of these values?

> +		__u8 bytes_out[AMD_SBI_MAX_TBAI_BYTES];
> +	} data_out;
> +	__u32 logging_en;	/* Reserved, must be zero */
> +	__u32 fw_ret_code;	/* TBT error status */

Same for these?

thanks,

greg k-h
