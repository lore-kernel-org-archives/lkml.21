Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892743;
	b=ZzfBmuBpluk5cR6Iar7v8aD4T1zkDe7PFv04t+LgXxZxL+WGe0L1ziqb6ItYJq+mZFAD
	 WWcAGIamgyAggk9uNtJuj9zd2ebiTW83tTCR8aoYKL6SyBeEO2LZf7oNopU4gxl2FTOHW
	 /1sKF6tCuj762Nmh8VdrDPtYfM5oXO7UoTmmforshyCWGaifD0zJsX1lvn5GmgYtXCupS
	 +2fxulYzEeEwHeyKGnqZMo4IFTIedJe9zAuJs7KnuuoNwNFNLKzyatW7FgU+wsIZygTRM
	 mL2nvHF2HjzowBEbi/E06QFxXFcV8WsLvawpFt/RzeGHsEkYJMFLJ7DGioPfTVejm3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
	b=pYt5gXUU17og2aMtCvaRenaEybFYAIEmBDKCq/HIgfe1PrIz5Rl6YdKgo/CAdiXrYZN0
	 Uf54E5keZJNgEev+gciRzlNxEmw0DS70aVC1nwewf40zcUMoiNKFLHILUgXEKvcPa2zC2
	 sytCYTctlnlEJi8MUVdIdZ8KdEPUICx8Uk2xOAUaJkW9LLmm2LguVk5ikwltwm4tsbKT2
	 4Eq1E3GtCZxUGgeOiVF7I4pq3eZ2ls+/7RpKD7IXoUXZdyOubVZwznLJebVNi+XlSPgJ9
	 ihx26XitKEQIU9sNRnO9g+2q0MGqrGK/UZ6FTst7TeOsTARFRnQVzfGMwoTJjUie+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q58mfeh9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53725606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53725606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q58mfeh9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso41246565e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892742; x=1799497542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=Q58mfeh9sWyjQo1M1wXMeZ+3cbqq16uBl7qhvgylqARVTwdFEL1uTcDI5Xu2ZrM29S
         WwI4G1U7LgMuAeSgKV2r/kBV6r0+JKXv+W1hJnfkDexyuSB8ie4p/PPhkdLlRomHB8CB
         +msl+utyUex0P2htEIRBiQp6GaDTxcmdNRPqsLVfPAdxPJ8MG7P6ysh1eTC7djn66vrL
         sSDUAjhnHYK827Ila5qSeDksPIUVkNBexcLvLryxTIT+ippbcAV2B7D4UjEAzaJKuTPP
         Mqhng6jgbo97FiJbYVj2Un1jpKXlpV6WJUZ9mYY/bBkH1EoNmMcsHPcgroq+pPdIQqXZ
         314Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892742; x=1799497542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=bl+j/f09cGUhO8ADhDa3ThlVlm4kLUMRygLhjfvvlrOdGptOauh1DNfVw68w0F+lum
         12bPQWmBIKIrGwpKe/56Am+2wfON/ZplzhI17+dTnXMfHlmZauQtgz2Nt9YkvaRyRII4
         nmgYHT7dapAdaJmJT6EDFU+MlcA3IitiP+fGkucdKC+McQNP6axYn3yAvowggf/fUbSu
         I+KRsRs4HWmsLnpVdEUzvOt4Xiw59t7TzZ7EQET1mj4LInmKFlYuh+LTr51xiJKaXPKP
         7WJzxDeAdw5Vo5Op0Y3/Za0kF/GC1hJUDToFSF/lmmiH161BnP22vvSvuDwOggzvol7D
         qcSg==
X-Forwarded-Encrypted: i=1; AL+hErGmqn6l/GdYMBIszrK0DUrZPEWa0odhBZxR3sJue6BeziyPA/FkxjN5q6LCu1bpDnhL6PYKBA3Rm83CI/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcp0qz4IWNU+Dbk0oj+rQE3HenKPjcMO191VhLmB8Zx62ZRUtw
	dhYYR7pzAq4xuO5ND1Zt3DGAQgYLxRVAO3Y7CkApt9rsLDuUGWvHlbv1
X-Gm-Gg: AZFdTZdvmmUhAQufMyFfRhsEsL9r5zhi56QuQE6mgzvzjO/Jj0AJMblJCH2NlXHw5UC
	5D85d/lg5wxtbGjB0mtxWcDgGb4bCCU7bYQgJImnENi2CszWhNyyhArEpEpeqs+YtN8N6fFUM3X
	naOjN3/cG7XsO+1OaMr10A9MuBEjtwlZq1tbk/Tc80JvwaG7vmhvbRVun6En3dMsa0kJ7WamM04
	ReZZicJvYBFspr3QWbSnb0tJIoq6HVgng/kcK+95z7SFmASqm4qkn2uy8N1o/BfMmPIJ1aq0Nst
	AMKZSu9Q289JDDVGwZDidskS7dDM8uQSi86iG7OqmHYo8u/sFSSzZFFzJNL1mUrh8efE5cymau3
	O2QKiQGk1+5k1bSY1WkXwDwGiYXn9GqOiqLZO1W23r6jA1Bgk0NzpehUqJsF1jddux39rMTfKmb
	6DgjUJdIRPtWXvFQ7aRBUXWlzIWVrWypiEWtetk6Az5Hj+oCf0H856iEDDZHr91AizbBlLy4V6X
	7rttRjRLYlzDUUfGTxZYN80cGNQEtsljKDfLP5I0GQhcF1bNcRIRAC9lAF8cfC9Yy5AOcKBkuc8
	fMxPdWQ3KYr08ecZFRw0M54r5tN3cHCSzF0AJFI8k3TGSwS1cqpSwSJRB9lOx+uMiMvBdo33sKh
	Y3/r85pLRxA==
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr334964995e9.7.1798892741684;
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm1061796925e9.11.2027.01.02.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Date: Sat, 2 Jan 2027 12:25:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson
 <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Thorsten Blum <thorsten.blum@toblux.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mmc: mtk-sd: use min_t(u64, ...) when setting timeouts
Message-ID: <20270102122540.179a6110@pumpkin>
In-Reply-To: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
References: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  2 Jan 2027 18:13:25 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> msdc_timeout_cal() returns a u64 timeout value. Commit e634d9873bb1
> ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()") replaced the
> 64-bit comparisons `(u32)(timeout > 255 ? 255 : timeout)` and
> `(u32)(timeout > 8191 ? 8191 : timeout)` with `min_t(u32, timeout, 255)`
> and `min_t(u32, timeout, 8191)`.
> 
> Because min_t(u32, ...) casts both operands to u32 before comparing, any
> u64 timeout exceeding U32_MAX has its upper 32 bits silently truncated
> prior to clamping, which can wrap a large timeout into a small value (or
> zero) instead of saturating at 255 or 8191.
> 
> Use min_t(u64, ...) so the comparison is performed in 64-bit width before
> passing the bounded value to sdr_set_field().

Just use min().

David

> 
> Fixes: e634d9873bb1 ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/mmc/host/mtk-sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index c9c636755388..a8eece861ff0 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -930,7 +930,7 @@ static void msdc_set_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_DTOC,
> -		      min_t(u32, timeout, 255));
> +		      min_t(u64, timeout, 255));
>  }
>  
>  static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
> @@ -939,7 +939,7 @@ static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_WRDTOC,
> -		      min_t(u32, timeout, 8191));
> +		      min_t(u64, timeout, 8191));
>  }
>  
>  static void msdc_gate_clock(struct msdc_host *host)

