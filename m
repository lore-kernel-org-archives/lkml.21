Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923555;
	b=Jn4pa29FvmGOjuJGvnY36x81yYaNuvH5iQ2Uryir3bJTv8nRQCEj7X8scDt5ZrCLC9Nw
	 rU7T38pViDYmJz6g111tOmiRiPgljX7koSU0ONeNyQoelOa7DGggXU5MQ2M75xL0pUp1z
	 P+eZ9feDTeSr8hQNbsta6FKi159R1Uafy5uOyGfeysa9aFhUw0Fp8hPWXd+vB/xArQSTv
	 612z9Qcjn8uO6ry1sR2bxfQ65neEPNgAkxUpo32hI8u94rrtg/GLPytqSoFZZzzSE5JyM
	 wcETeOuSwlWqqY1S5t3IMvtwGjrh745lc1ktvE5w2JjRKa6DQGRqLlPi4eYBne4ue2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
	b=3/8cSWWgsxGDPAj/KUwT86KBPxmOfMVcd5bJz/nRH5fYTlogOqrs4+bOuwrH+AqUajtc
	 d10OLRW6xqGcfwlN/ABCpUt2XGk69F6AfsmVaJEvbJGUFGa0omnR1BhZj8+PArYcKsZig
	 cmmTdG0KBO1OUNxabbwPK2x+CMJ/tvIC21awVGqLOGNRyBDEF75EV8cBTj1Auf42R2inh
	 vfC4j5CT9oGwvsq+t4VirmYy94+973px6gEHIazwtDEwhR2TR87TvzTHUz4LBBEKg7nNF
	 xPTPAlxUILTzxGnLrNUFO/4iMienk5+hEwJwxK9fDq2mbXUSGNax1VCqQUiA4Uungqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+qhMWkV;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54764606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54764606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+qhMWkV
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so781326f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923554; x=1797528354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=G+qhMWkV5kA9dZzHtJik/lR4z75AtAVVECLgLyc6PzBWEyc7MMzRh0wHggctMnnJfE
         yIuLT2yxA+NGHTaibA20m5OfhcUg0AOzGmCbUdTrubu9a4jasq3BFbJRk6JOWCqgy9sk
         jpTCK2/huOxawIdzwTu6GceUwscUpX0aOOLEdU+A5CuaLUGQerCyjV1AxQ6Im6XE255U
         SVJPLZWdMju86VsDEzCNHYPT7xYMHDtay6yaY09B3XgZ5oECZbZfpCFN0zM+oqL2uuIT
         tQNDjlqSoorg/aMpTlXFN4uKBCGnWFHjSprf9X8s2S979QWrjHhEloahbCwxPp8lxyuM
         fPIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923554; x=1797528354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=WEQ2pjry67rzA9XFtcawxd9Esnsbqf9QaStu2Jy7WpetbVMQB0FFNUvPScd203IQQM
         CoytbqN+TzOQP7tjWUH12l2SyTLJzcU2+vmRBAYPsx0TSC/t10aOj/8q6IwURM+dX5dL
         BtlXv29BMZOzV5Quz4T1W+yX5yW0zpzcg8tsnzIQLru+1htXjd8TE7umpLwH5c+aiIMO
         4fzcvY2OLFXvMqDEO15mgcfyXR8acM6EkfVrtyS/gpmIF9oH3iHKl+IDJADci0dEJiOF
         sud+OtgZnhuHQuH22JkqRt/qHSCn8uaDMNyVpkByhU/asd3Gs6Gt18knGU58nud2S+Xd
         QJZw==
X-Forwarded-Encrypted: i=1; AL+hErEHtbziRbQ2la2EA7B7/NmJCDb7gTHM3s3bm0FVsYtZ9uQGKQU+pH3wu7nGpixjeHRBF87DzT9aPqt+8mA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3doeZ5phpeRcUIyRdElxvh6dYy8V2+U6xDWFpyTeULBC4HOy8
	OealDSV2aWtuEWsrNwHv3JM2nNCeHTwlGBYf92j9wu/zUqLooC6QjEhvlK+n1hBnzDc=
X-Gm-Gg: AZFdTZdFeS5p9VOLfjODOowSg7pBZuGdBPzpHvLChlfBiEwQ6/zbk/HR9yhpEP+9lMC
	Ni5wdBqWKky0hEkvGlqXIzFXwBMuYcFVCRC4/3UalEntvwNl4yB9j9S7bvUyGRdryUo3IBWHUQ8
	1pXOMGTE3aJVkfgJrmEqfenyHEbtyEA2XZuQzpxHQnsgrLgYKG0CY+hpjguXfrUpOY6b3oT0XAt
	KteyQf4arvtI6j/4g/J/AXjcDfzqw+9lX/BYwK6cnPsV/6JcxxlFyBXLZY1cP1BTMZMnOAx6AKZ
	S446l1oOdl48ogXgJjYBtIcz1QvIDHFHZMgLCapAeJ6YOOzr+0Rq2KBpX0o2rHgaP/uS4tVEfP5
	WoSctUVZ4CcAhO+K2mYrAO7uyu9T168U0WQqn+alGURBjgZGTnU6jzUqPVVuom0khm+1C1f6xKW
	pEZ+AE+voa4BBBpQQWafRWCYAq3WH74qjV1iDJG75iAakl7FPUIABhttQIPR3sgThmFKZjfsVJg
	J1aV4VoDqsNmlSFAtN3Z7/R6qdcYvR7es4OV14M6HfU6p2cHKYNoQsAjmAxT1Z1QcLbJYFa66B/
	10zfceA+kjr4++LlV/vGslD9GOgH
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr9185813f8f.16.1796923553748;
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm14916852f8f.9.2026.12.10.09.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:29:56 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
Message-ID: <axrhlJF_lA8KGaj-@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261210085905.3478639-2-wangxiaolei01@kaihong.com>

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
> Not all rp1 register accesses are made from sleepable context.
> irq_set_type() runs with the irq descriptor's raw spinlock held and the
> driver also takes its own raw spinlock around the register writes. On
> top of that the GPIO chip is declared non-sleeping (.can_sleep = false),
> so ->get(), ->set() and ->get_direction() may be called from atomic
> context as well; they access the RIO registers through
> rp1_get_value()/rp1_set_value()/rp1_get_dir()/rp1_set_dir().
> 
> Both regmaps are created with the default spinlock_t, which becomes a
> sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
> contexts triggers "sleeping function called from invalid context".
> 
> Switch both to raw spinlocks so the locks match the contexts the
> registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..1cc037e38eb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> @@ -1702,6 +1703,7 @@ static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
>  	.rd_table = &rp1_rio_reg_table,
>  	.name = "rp1-rio",
>  	.max_register = 0xb004,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
> -- 
> 2.34.1
> 
