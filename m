Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923581;
	b=f9OrDNffDCzSqLh4YMBpFynVwfTenNRRp+qx5qD1OXFsyM2cVqlxBpDNdQ384GxxJRPo
	 X9tyrxUrfFFSDWmesMvR7HbQMpNVt5qOadcBFS7pGo0bSIRHe7zdluTWxqNYXR/TDYjez
	 MKDIdfNwLgGbuLcS0Lk9IrF2Y7H6bp05/E0DPN+ZMufmbpZvF7WU+rL79gRPPCzPJjD2E
	 po8VXzDWyvgfzHNGHdCQXPHZGznIhaZ1B8as5CDHfoVAlP2xxuZVTdN0k/Y1DFw3QD3Vm
	 OyykF3ZU7MYY1q67rESh2FtO3t6fWj9ZQe6hmVC7i+kNk/orzgH1nqY6j1RNKbsl9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
	b=DZ3uaGzWtD/BYF3QgmkKMfpgfnjOrq7nC9a/Y3dO30pW+U9B9HXxaKK4mCf7VQs7K9gR
	 xFI6qPXKzOkx/r8zSHjLtDCEnAhb37ANbwj+fPcvZURGBvzN2ALQ8KVYpluLjCuYQ4ZQH
	 WVB29JqpPMuELNMnVemS5qYOoqZOiak4cRMbcBQGbH+c11UcAK2ooMdvGeeucxjh2oITK
	 LKM2t9AAyv9KjW3/37MnY7i/g1x4A1134OKnygtV9WL4c4y4+4YKWpb83Tq4gBMD9klLC
	 qM0MoStovcklNGw1JotRorZ3Vvq1l4SIowDAQkn7sp4QA78G8q5Ns38h8klvAStIxpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkWRQuS8;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5EE606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5EE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkWRQuS8
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so380325e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923580; x=1797528380; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=FkWRQuS8mEoqnWb/p3s0wRo5oS21qJiQxhApGwLRWMhZnmpq98oY8j1b8DoonIjo2l
         vFmPcQULUSwfi8m3+IuYmBi8TsfiwCt9jzPwS71CbFQd4QPJNbqkKf/pvUNQfDiAUWoM
         +W8hmWeWBwJX9jXvd3Rn/OhWd9ZPc1xUznIqx+ae4BPpsCbvlw7VArCGLeTQpNCPEspY
         EwUAaR/hkXVUU8SgHdbf3773dkhf9xWqOLxQyBn/Or0SMXrrJpqPb91qifLPXoyd8IAD
         eVTuvt6iCse0xZILJFS4UcD/TsgrJFaV+kj9be06i2HQ8i+YGl/q6SvxOu82AG8uBYwy
         HFZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923580; x=1797528380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=gcSadp14w9QcqjjoYPS8GjvAbTlNRczOPecohVacl1Zz+dDBeyABellIiiW4Lx+Xr7
         wdCI1+4NBSPRt0a+YZYDWgebuz+ae9r1hNroOxxS+9PZ6jXiQHgPznqu0Ll3d38n/ZuM
         noFqUPSHWoSoE2Sq1WlhI0GvBlEmZjEYXNuRH0DULZOWEw7+7DvGnK5kh07tkHMc57DS
         2QTt2anuSXW2Gf+RDFBM/7CSumS1aXdMk/LQZhJemq/jbke/h83+WunRJHC9c+ro/+Gs
         1/0t3WfGnM+J4yEuNnuthlyjUPhh1dMiQpw1uHYCjw6NeOFfhu1yTjodkpyi0Eu9KMEI
         19wg==
X-Forwarded-Encrypted: i=1; AL+hErG6FvcSHqFp51nFy5cKktZKfM2O/Q9MINGdvWsdPZdDNM+dM+DRqeecIeQwpwoveZqAEQSHrbbeAPPDe4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wnshUAMK4mwPScPFTj7mBjCxqnsi7IXTOjROjNW48i/s+pE3l
	e99ExwuyzKVEmm7be8ZhFsjAyM+I513KDenhRPmxNJwKZlPJDU7MV+J/zvqO1DBdpO0=
X-Gm-Gg: AZFdTZeC5yZHxNR6h+kbSOcKzzKdNTHhCmqByqRnED5LH724KUsstVASq8VA4jUJ0ty
	OW+fbJNi+FBAsreCZjl8edb4FSk2wF16BE4c+ZaOYcTqc7xC0UZbNs7CMhMwMcyzUXvs7K61evE
	FnWwctIlbzYfGSY+gWRpq5SQ02cpWxzO8U1bwRx0/3zhkDiF3nT7qTKsOiLA1mUkQjtBaeob/6W
	6iqmhq3eUQlo17AfSDadK9OOaHEN7nwUwzUdjT7u7QcJDXy+6t+WUQ3yUPqNetVLKdHwhOsugR3
	qku0Qf9sJ6F/iFWtp1PW2rE6EtTk3Vw5o6dxqznga00BE9l5GYgIYPUlGeBX6aJwskJxwnYT7xb
	Q8jAvpAqAKwQMtm+elvg86K4ZFNF7trw/7x4nPUU7XMvOHLE5Z563mYNj2EEZt/6tAvo4ekaOPG
	wmgfpqGh3d9wcuuCwH+frxqwolB2kcs9SQf7PvSJyWuabtqda3yZ0l0iavRN8a1WJCUx3CZC5hX
	aGYMk9xP4l3y54BOWj2bCle1Ck3B9Wj6PCznDhM08n+I9eRcQLI6txgwk6Uf+dyIYbSIkxNBji6
	ecPrCOQ0ly6gif0vwCcYmqFtHEIo
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr321765e9.33.1796923579804;
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm7988776f8f.8.2026.12.10.09.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:30:23 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axrhr41Qo7FNunww@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-3-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261210085905.3478639-3-wangxiaolei01@kaihong.com>

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
> The rp1 driver open-codes a dt_free_map callback that frees the config
> arrays of pinctrl maps and the map array itself.  This duplicates
> pinctrl_utils_free_map(), which the pinctrl core already provides for
> exactly this purpose.
> 
> The local copy only handles CONFIGS_PIN maps.  Because the driver can
> delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
> maps may also be produced, and their config arrays would be leaked by
> the open-coded version.  The core helper handles both types, so using
> it removes the duplicate code and closes that leak at the same time.
> 
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 1cc037e38eb4..c37a8eed2c4a 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1089,18 +1089,6 @@ static void rp1_pctl_pin_dbg_show(struct pinctrl_dev *pctldev,
>  		   irq, irq_type_names[pin->irq_type]);
>  }
>  
> -static void rp1_pctl_dt_free_map(struct pinctrl_dev *pctldev,
> -				 struct pinctrl_map *maps, unsigned int num_maps)
> -{
> -	int i;
> -
> -	for (i = 0; i < num_maps; i++)
> -		if (maps[i].type == PIN_MAP_TYPE_CONFIGS_PIN)
> -			kfree(maps[i].data.configs.configs);
> -
> -	kfree(maps);
> -}
> -
>  static int rp1_pctl_legacy_map_func(struct rp1_pinctrl *pc,
>  				    struct device_node *np, u32 pin, u32 fnum,
>  				    struct pinctrl_map *maps,
> @@ -1286,7 +1274,7 @@ static int rp1_pctl_dt_node_to_map(struct pinctrl_dev *pctldev,
>  	return 0;
>  
>  out:
> -	rp1_pctl_dt_free_map(pctldev, maps, reserved_maps);
> +	pinctrl_utils_free_map(pctldev, maps, reserved_maps);
>  	return err;
>  }
>  
> @@ -1296,7 +1284,7 @@ static const struct pinctrl_ops rp1_pctl_ops = {
>  	.get_group_pins = rp1_pctl_get_group_pins,
>  	.pin_dbg_show = rp1_pctl_pin_dbg_show,
>  	.dt_node_to_map = rp1_pctl_dt_node_to_map,
> -	.dt_free_map = rp1_pctl_dt_free_map,
> +	.dt_free_map = pinctrl_utils_free_map,
>  };
>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 
