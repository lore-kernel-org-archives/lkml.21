Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337328;
	b=4hFq2QsTbSPxAnMiZ3RGb22RzF295TqLbxAA/0O1WkNbvxuR5I3N8eHnwOVp9nOMea7v
	 AL4NQD9lDUZyEy3JOiraYLMRnYW58XouXXMTPYefGFU1SWVArzKLDHjbPOOY/+hJFQiVT
	 a3msj1cbId9WC3gxk2vGm3cMAgkol5cfGN1NTXWA5h2pXzZCcqC4OL3QlbY+u/u0SCCJM
	 Eage99epDkatUn9vp3aSSmBdP5NoOlekLoTP6qReIdBT85ySaq6tA866V6Qs9tDnyRKpe
	 vgrRA5ObSxqyn4A0v3YcMwYCsOnnhC8pIsWBn0aiNC/QTp+BxhnS9VY3pEmd79GR/IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kgXIwT8yzsQ06Xw+azyZl2J3pHJaX1ZNFX6d9qp+zcc=;
	b=ndFg2783hI5sxVkDQjoInFE9NgoIFYBclo2GbVhu5noLIAqpUztZlMS+/n8eMK0xqkY0
	 IR6oYAOoGVzrd+MAQQ3vHza1aJsQ6MW31mxTxD+pKAD2FHfVCtKj/enZhheXaOmoiD1Hc
	 u2FysmaXRblUe1bWNkcdw7tF7HcYMHQLPD4R9YEoCPVUdPKtDCtHFGTxUByuQ3H1Zu212
	 AZdX0uRnJ+XQ17ZYCG6g6shjvY7yQ7y/Ct2Cwi4344bmo//m6VkjsP+oVPPTouKq5dy+g
	 hyLn5e9bUadLGKTSq7Tf3T9OzVLatjo4myOqeTye+z6F5hQuKlOKhLuVlE7I20JC2Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaQfwMsL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC520606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC520606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaQfwMsL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so3270325eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798337327; x=1798942127; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgXIwT8yzsQ06Xw+azyZl2J3pHJaX1ZNFX6d9qp+zcc=;
        b=kaQfwMsLbMGbVJsJWDSGarM5PQLgfP61ZWrK1AkIIO33sHC4nDIM5RNleGOYpCxwYJ
         eZwmbSDJefy2S6vKQkBsSArdsIs/l82y42wUN+A7/EWM9l+Kk6lMHBxyOyMV68XBLbnF
         cE7Qe303Z38lHqFA9j01NivlvF7zzqiIG7DUIvaY/cuEVKbuoVbVulPTdURpcc6W+m5O
         6UaG0T9E7Q8dJymJWMPAzd8hY1gQx32NFq4FXeWsPdaBniz25aNNYl75fgDRIgIDK2eF
         HdIdHPIfrGK+EGxyUXibYqw5iEYgRAc1ijKYoro6Pk2kxis2j4ceLYVPwhCL2clsPdMW
         Z85g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337327; x=1798942127;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgXIwT8yzsQ06Xw+azyZl2J3pHJaX1ZNFX6d9qp+zcc=;
        b=OXDojNDRoWdoyGWoKZ+LnQjU3l8yArraexSLDsj0YbPFV7/+0vo/a5w28Vg3v7UTDN
         XnlyFrBWFhTbCTDwbZpxa9JQ1VYoBQ5ynZL1fH9Yw5Pnr5jHDBQQk4b0pA3+wXU2iH3M
         MZ5PTNq09pccfqhib6uQLy3gmmplbkzP+vpL/iZMhBLubu/N4iCxra126VLEgVSASTob
         G71ejS/MtkbiPKPNWWpUdzanZDHzMC0hG9uacMY0x8LcM9eFdnaQVSK7+7A6w+K/2Yvr
         8ULpSn2v6SOqS6Ag44YfIzTxs3HHsxpF/IFUPio8vx0kmIsuqrM6ImveBT4jLnIcAi9o
         U3pQ==
X-Forwarded-Encrypted: i=1; AL+hErGAFOuBbvGPujdNyPGrAWjlsopu8lYsLjigABkLRmuvqvssZ9pyW9f+T12YrpmRuFTA1DhZJNnyowJB3ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbwJ1Kl/86veSn8SFYQAUxo3LsW0i8pUHQQ4C00doTy30CuiAw
	cni9Uf+1leHsTRuuyy0mbVAqeBPIEiLJTFSOdVmtla9VtHgm3e3iC8m9
X-Gm-Gg: AZFdTZcxNsZmXm6FBGczirhcvNLpGqnmw3ZNWOYVIDTENrN3LVsUoxVcAH02x7qDFr9
	afK538pZhTN8PiuonzyBHg16j1Z9w9+Z61t7mHzI1nZneAxfIjG05tOfNJ2ro85s6MnnA4yoo33
	gkmCIxAPqZJdUQf8MRk5lXRX3ANoAjAeb7vuUo0Z2dj6HMvNZQUC94/bzn5kA2w6/w2dZuYg7nk
	QwVinz4moqQL8C8tNnN0817cKLpJFCN1ei2bRd4RILYl7VX4VLH6ME3M+6OEkbPeclYDW5Gt3oF
	ab2Jp0TL9jjLqMI0bwx+14uRGf5JIFJhJ+CbzQhrXJ5AuA5zcbSb0BoErtv2AgtV7z5iapqjBdT
	GFiBngIfGG1FQjqBujfFX2gFUcBIqww3LZtJV5j/0nxC2oNE4svqwQli0RpoVwrB5bDKNLPvxSg
	D3TLu+zYYJbKjoY8QB5scyoCJXNjOBitne1gNpvvs7hmEpqgW+yEMuOClQXvw1JXNit9vl8ra23
	fLu1fB1Ha0SOZiqRns0yf7G37Wyebb2oyczEeM82mXMlAaRej2jp5iO5zVG4p9C9kFQs/79jSIG
	kk/ZYNpp3x87dUsBmfFJpTcRf4ARHD3A5dzCk0VvHGxHHOEwq/Ev1iKkQtQDHkR9Qn/BbiB+mTS
	eq01NE65+4nDvjVM=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr22944747eec.21.1798337326850;
        Sat, 26 Dec 2026 18:08:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm91020542eec.24.2026.12.26.18.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:08:46 -0800 (PST)
Date: Sat, 26 Dec 2026 18:08:43 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: linusw@kernel.org, clamor95@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] Input: isa1200 - only look up the PWM when there is
 no clock
Message-ID: <azBzJ8u5Y3SpS1i4@google.com>
References: <20261226123506.111265-1-luciano@lucianonery.dev>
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
In-Reply-To: <20261226123506.111265-1-luciano@lucianonery.dev>

On Sat, Dec 26, 2026 at 12:35:06PM +0000, Luciano Nery wrote:
> The binding describes a chip that runs from either a clock and
> "imagis,period-ns" or a PWM. ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts use a clock. The driver handles this case
> by treating -ENODEV and -EINVAL from devm_pwm_get() as "no PWM", but on
> a device tree node without "pwms" the PWM core returns -ENOENT, so probe
> fails whenever CONFIG_PWM is enabled:
> 
>   isa1200 0-0049: error -2: getting PWM
> 
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on. Neither enables this driver.
> 
> Look up the PWM only when there is no clock, and treat every error from
> the lookup as fatal then. A clock board no longer depends on which error
> the PWM core returns and no longer logs a message about the missing
> property, and a real lookup error is reported as it is.
> 
> If a node has a clock, "imagis,period-ns" and also a PWM, which the
> binding does not allow, the chip now runs from the clock and the PWM is
> not touched. Before, it was put in PWM input mode.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
> 
> Tested in QEMU with i2c-stub, a fake PWM chip and five device tree
> nodes. The node with a clock fails to probe without this change, and
> binds and plays an effect with it. The node with a PWM works before and
> after. A node with both runs from the clock with this change, and from the
> PWM without it. A node with neither, and a node whose PWM has no driver,
> do not bind before or after. Not tested on real hardware.
> 
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Applied, thank you.

-- 
Dmitry
