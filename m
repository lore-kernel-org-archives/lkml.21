Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017334;
	b=Icqm3gANIFjNptTA3DSjWX98h4GXwHD/p2iQDzZ4aSykI2guXPGHHfE2Cuo6WALat5M+
	 rAJvqjgFXYRIdQoLFoLjtFm6apnm0iYNXNunfvEdxwyhF+n27GT2DgdMsdFBsgZdzPaVU
	 lQvlvAbF7E+BqsthKcAVT+4y1ZguMSzOx9zssBMCeg2WDaEuJcggD9mGbY7zEzyscl5SJ
	 gUX6B8W+bEvRh3p1phYuQ5nZYA29uR3kKzbS97X+u7nWHcnpoO5g/3T1TUPePP03q0koR
	 3U/bAlx58g0kg+I8EIzf6C2Zcucv/NIXlIVb4BYVVFSM1VoFIF94DRHUd4jj/1S2CmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
	b=FazhYwhVEyGIweh9qd+awrukbYY7Sel6NKxFmYeCCfTD9yGbSRrIOCm4vuHPrjybMonC
	 X8eJQ+c/Y2AArTaYdJkYMDNNfzLdd0uSj0CDh+bX7c20WICyjHC2Xo8OQJ4t0Q4ew+yDn
	 ABRMVCpcBXmxGwMNphBTDmt7EHY2PYayDw3nmnuZOb/67RsLFshxae1K2DcMRq+7eWgyf
	 JWTL/dC7TffY6/MvZ+SjlaDmY1tE85BRvykcZc3BUwK2w/y5WsSdtp+DVI9JQ2sAkxFDr
	 jZqUp4z49zWITqqfno4Ubljky8M+MsHR6YbeujSAx7TK9X9jImsdUeNFTCboxiE+Zfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRwnRh78;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265A2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRwnRh78
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so12287851fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017332; x=1797622132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
        b=SRwnRh78QKp1Tm5AzOdMK5Obfvwel3DJC5C6ChDNawhEmhbzN+RgwiafuquUfqP1pO
         e0p/U+IsxUi+F1g4t9FdqShHaf7CfhO24NPz5x9nvFe37YeXH61sycLNjRfHzrqnmtmR
         L5NV8j2KjiQbkEQWseGh+AV053Ho0Empkvmvu6Io8HjR4p7l6jVeiXxVB8RdjxDEa+r9
         nv5KOoXgrZbHspGeANFjDMG2vhASymnGq1hmFuZKtY1ni7ZZD5znWLsnzg43Amy2aDpK
         nD+YxCdZc/DVzS9pKM9RKA7j0qghYrZen1SozR3NdFMhVimXfFK+EQWmRxxorQU3rANU
         S7Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017332; x=1797622132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
        b=jOj84eBNsbEq+935IVaYH3rb961n0/X2zsG6jypPdFzGntI/mcCp0tMi+AiH/qtdQm
         vFlT7q9+QcajlMxNst0y+xu/ATUUvyEcWOn8p+TjyLHUSYsKC8NmGWNfER4Rqb5cn5+5
         lWLzdj3bsYUuxaQMQcC1i7naJf4Lu+h1hAs/cIMia8oOgihINjyMpjuw2ElT2GwYwlUD
         or1pJUm2Pe30gkNevMTIjY8/G5gaqDOux+0m+96IxZK5UoWoi87nHN2YsJTnr8cs7vrk
         avvVGIddWirE83Fy6gxp/gYK6RgD7QgrWGSwnvDlDoRkpN1wC3uZikB3forU/YFVMENT
         EGzw==
X-Forwarded-Encrypted: i=1; AL+hErG9EqqDm/Cs3GZWfHlLqCpbEsBHs3/IjkBlZZUX0QVKlMi5OmH6eb8VtKhwB3ySWzj1/lAhw2Hz/cm/ZuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaZDkS9ytmLR4l00wSwEdwIVFlm4jOF3wdpQddALclwpA8cX02
	w6mVfTDnl+pu8lX+M4ceXyqwQy3/LQohlU0wwC3+gEswgK+ISJGx6ohK
X-Gm-Gg: AZFdTZfsCIsrZycD8wX94pxzCJBNJHbQ61WEPlDHCqp5/W8TbToOs4nuLMN0F8XKIVr
	bXOgAQfsPoeltauZSNDn0ovAnAsBhsg6zds9aHbjirSHLfqRaJERUw2mk7gQoiqmidF7GNodP/O
	85sv0EDM6aLKHydOWO5eflXhMBglGw+EF3ulPVJTr8W1YgbChoRanHW2AFNaROpAsyNKyDIexe/
	ZImpFfdZiZkbWeLHn6AwNlGLPLe/dl6rQ8fBEZDW+CuY02+AjMTrWS+zBArV0BMh7p+msvTEncz
	+p2R0j+4km1UFomgbiGRlY/l7eShzhB4T7cSB65csPr59bOcAFXX9pqx6jM7V0EPwrI6A8nBjKE
	YL0XOtYEdvYWQhKsN4ZFpnV1M+WWvZa42kxAAlv1yX09eL5f5uLm609px4nuU6d2EfqGDmSZwaC
	hVvZ3J74or3EvPukcqbql5g0OF3gn1a9C1VVdods5R7GYk3rXitNt9CDRjORjxsafWMILaLSjs0
	jjea+6RIDbbeDkMGxU1hBC/jJhR35xRYJtR5hOJSruxGVsJApm7Ehs+9YtsPGihklS5fq/rwU7x
	hnX1Cp4F9OS4S15mYt1M5E6aImjVSCFSO4eGhvMPB0ElU68WmKsK71ocV1EkKEsL0RBAsg1THj4
	VfxGKBeoeFS/L1e6cBxXP1ycZKwBnx9Di9jVQBcEwBw1V23m20Xr+W4dHV4j35LDnUlnJw9/yyl
	R5LLbMgsD+fLDIhRi+IrurAtOVFMFT+Pd0OztMYLlGkOyRC0cI73eK
X-Received: by 2002:a2e:a54b:0:b0:3ae:6450:ba8a with SMTP id 38308e7fff4ca-3b2ad3c5894mr7703981fa.10.1797017332023;
        Fri, 11 Dec 2026 11:28:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b292ef0cb0sm6921521fa.33.2026.12.11.11.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:51 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Fri, 11 Dec 2026 21:28:40 +0200
Message-ID: <20261211192840.1105221-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
References: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 12:52:27PM +0800, Shawn Guo wrote:
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user.

Tested on an SDM712 phone (Xiaomi Mi 9 SE), in place of the local fix
from my report in Loic's thread [1]: 7.3.7 with the v7.4 fixes, the
compute-cb rework and "misc: fastrpc: Keep compute-cb devices across
channel removal" backported, plus this patch, which applies with
offsets only.

Stopping the ADSP twice while a FastCV client waits in an invoke with
exported dma-bufs no longer oopses in fastrpc_release(), as the same
tree did without this patch. The ADSP and its fastrpc daemons come
back, and FastCV zero-copy afterwards gives the same output as the
copy path. Four CDSP user-PD runs leave MemAvailable flat (-5, 0, -6
and -5 MB), so the per-PD leak doesn't come back.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261209215855.4142856-1-gabin278@gmail.com/

Thanks,
Andrey
