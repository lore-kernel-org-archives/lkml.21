Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118486;
	b=BXRdkT/ISXPzuXw6k+5qcI2oFSHvmwIjr58rNmo+k5927Gox6eCbkhortVI1+YHiAlVO
	 c4X2pVozNW3y+SDZf47MHG7ypPjm7meIKngQgNlP+rg4bwUgAX7cA6Ht7xcERMi8ztXVS
	 YQAUXYx4WnkkxybGZCEsAF5jMt9p6nUJ4hsi2wJ+td969KnWV2H4O9XaK5zywSvTcW/gI
	 KgJsAq+JbKvLpyz7AiMT0jRmFlJTGR7IPqdLKBecDSoHNS487df4CqzhPmOkGkClbPi4d
	 xDc8g2enEbLJQsiGhKBj51Az4nxvMPmcYXKO0FVv2MnWAoWt5QlQZ9DP0yasoy/jnsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=pBDP85rmSi0+7Q5pRlpLZ5bLMBdrDauZ/hWFhDSdq8s=;
	b=2o9vLiAcowod/qbbNgphReNb/LlHd8IDHxd02QmTCQNfc/dVCs0rVL+vG3RxWL/F43lu
	 /tW1/QLwsD/hokErRV1kz7Qy9idG5iSZYYW2ucYvu76s7Pi+/VAxgYcm4OpGqusjk8SLa
	 bVTZQ4GcNe81BSLGx192hxaAyfnhvqhCTUEHpXDyRmPLy2fc9zWFb7BrpVXA9XjKwqCd0
	 7Y1lyV0nnukubB/jXelB0WRmLUT9kZw/o9vWDJjxxRrPXF70NF6UQvbrcKfF49AGbhVeW
	 KmVNFfRIfSPPuhhY7m8CRcWENwCVy6lG5uld0GDvDRXvaLSpwaH52JVbWNF1kU9c/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgSJGhOD;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DD6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgSJGhOD
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so2868246eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118486; x=1798723286; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pBDP85rmSi0+7Q5pRlpLZ5bLMBdrDauZ/hWFhDSdq8s=;
        b=fgSJGhODz+VoUErvetB/c5HMNrEXBCw0HwmNjBx86gnedYmq9wTD5bOF8FbQuAR9k1
         84UpXIVUmAiqp05gWaxc9HrfW14lUih1W4zk26d19p27f0OmhEsIVP7ljcOq42zWQiQ7
         nTawhRN5ncD2FNpMV5brrXTjNNKL02Wvc4d0n8qXkHLd5GM9COyGfu4Ur5LgWLzvTJ2K
         YfgBArdHUdUZc2OowKsKRa5B9eH9X85+GGiqlFwLbKD92Ckiyayzt4I5hLIzQcdGj8fe
         jip40LpOI0L5ZMDQMiVSBN98XwRhprXbdNWwdAS4Di2SccXHPC6lWOqY1cj6f8EeuEAX
         IwYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118486; x=1798723286;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pBDP85rmSi0+7Q5pRlpLZ5bLMBdrDauZ/hWFhDSdq8s=;
        b=ZuVt9/tgqaoCB7nphvQ4tthOORC6znFmpmWI89moygMw4WZtwz9CGXp41i9P40CEJa
         3nlvzJBWmbXcwiUec1JQDgUlk5lP3ntXe0pgf4h2uH4C51/L4ysW/lKurvCGhCLFhODm
         F/e0WLg2w1BBRCeyxec2p3lt9agjYJ4dYVBjsJXHzVgbG6ww9K1tbzn4nmcPzmFXgNJb
         2xDUgkZ4v7dWblWlDGdF8JGa1+X0Ldh2a1iAIX/RUWbteFrkG+INqqelgr38AW2CwAos
         rY3xfTnXI7JlXEzqZQYPDHwKlzd+Nm5toL+2+Ry2BpmI+QYr9CwFmL4kipvjHxZbTvUY
         WtwQ==
X-Forwarded-Encrypted: i=1; AL+hErGjO5gEMm2NekT9oJTKrKTW19E4TT6xQxJ9z3W3DYKGXPg0wyyGfxaVLWhFRlSXxWW/7J3jukldvr6Dn04=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5HWmtqnOxRY6DAVIVuqiEdi4vafZmNJMewEPUC9FztI69pc6H
	jXgksYSetj21eaGfYJROuB/cgBrM5UpdqcRrtDSRbxkxwHWMqtumMZGp
X-Gm-Gg: AZFdTZeGjWsDbOnbxwh+NArDCWK77vUNn69g4L7qreJcipl02Q3+95xRBe4byTs0Bvz
	nwx/rjdKa04laLbaMDKSIuHuPpkSboweC1QO71bvc2goaDavz6VHf+QLHnwqm+y1mUnyuP+8MhB
	kpLRoOO/+UMusNvG6xCoDVnioiR2XFkWSbD1pPz4y2aJq4ya0SB1FGihfM3oleuOmwZySxLTSlw
	koEnEHMLcJwnZGG+JjrQpV6vTL8dLJmMlXGS68R/+4mHFsKInAAx/AgYNQbi8I/xZye01MN/Hw+
	U9QXqMDOEsbAwp/RbO+XGHRIl+/FKT6fj2+mB0N7MD5MlCxl1umgNOJzKb7fwgRS7S4KoxC6GpX
	fjDzgHy1gUQn13siH8jqMH+hYdyHkHCVmZK8v6krsbUzAdbMkWOODSMZGwpLJJYYII2VVI5eJOJ
	mM5uA07nS+hxLXQdMhTUT1eGMxiSrjjSILy2gdgmImlBzIU4hqdKVF7LjUUE1ElHSHJ8qZ8LZBK
	cJgiy1M7FuVbxsc34vCwCeJ7OJXIJkD7kxhJ/MdaLRg5C/mkfD8c6YSiUu97dXfRPvra9/snCCd
	YEo6FZNeND23Dyqvrz6iNRqkZLTologtCdR8rY0xsD6flRWhi8NvdQ5Di0RC
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr15386582eec.2.1798118485538;
        Thu, 24 Dec 2026 05:21:25 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:a414:19d6:26e4:d370:f06c:7003])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm26358266eec.3.2026.12.24.05.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:21:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] i2c: scmi: fix memory leak on invalid block length
From: mdshahid03@gmail.com
To: mdshahid03@gmail.com
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179552496489.186639.4680455408849151360.b4-reply@b4>
References: <20261120054138.194076-1-mdshahid03@gmail.com>
 <179552496489.186639.4680455408849151360.b4-reply@b4>
Date: Thu, 24 Dec 2026 18:51:01 +0530
Message-Id: <179811846178.11555.16725935669446147745.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi ,

Could you please review and give your feedback, when time permits.

Thanks
Shahid.

On 2026-11-24 18:26 +0530, mdshahid03@gmail.com wrote:
> Hi,
> 
> could you please review and give your feedback ,when time permits.
> 
> Thanks
> Shahid.
> 
> On 2026-11-20 11:11 +0530, mdshahid03@gmail.com wrote:
> > From: Mohammad Shahid <mdshahid03@gmail.com>
> > 
> > When the returned block length is invalid,the function returns
> > -EPROTO directly without freeing the ACPI response buffer.
> > 
> > Use goto out instead, so the allocated buffer is freed before
> > returning the error.
> > 
> > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> > ---
> >  drivers/i2c/busses/i2c-scmi.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/i2c/busses/i2c-scmi.c b/drivers/i2c/busses/i2c-scmi.c
> > index 37442c9ee222..b65771d31a28 100644
> > --- a/drivers/i2c/busses/i2c-scmi.c
> > +++ b/drivers/i2c/busses/i2c-scmi.c
> > @@ -248,8 +248,10 @@ acpi_smbus_cmi_access(struct i2c_adapter *adap, u16 addr, unsigned short flags,
> >  			result = -EIO;
> >  			goto out;
> >  		}
> > -		if (len == 0 || len > I2C_SMBUS_BLOCK_MAX)
> > -			return -EPROTO;
> > +		if (len == 0 || len > I2C_SMBUS_BLOCK_MAX) {
> > +			result = -EPROTO;
> > +			goto out;
> > +		}
> >  		data->block[0] = len;
> >  		memcpy(data->block + 1, obj->buffer.pointer, len);
> >  		break;
> > -- 
> > 2.43.0
> > 
> > 
> > 
> 
> 
> 
> 


