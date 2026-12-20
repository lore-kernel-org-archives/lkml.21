Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770412;
	b=WKoqb+6TJO9q/j5p8/i3d8azy0ePxb4+mb3FxWfTNq6ec+S2cQTQFIVHICREdpIuURWa
	 YM9Y7XJmp7xgqARdur17FZpwjWNLy+eS+9fdKBvVsWJP7iKl9HBuzFWYiyu65a94DCB5I
	 WfYbTCsOX/kmRTy3XBXXgwNH4GUVTsEnE1lTjBDH1pYaf5gZsRZs05By549wunOaSMuT1
	 ZVCFmLx9Iqu+EZNSGLaHUPNtu9+3xqsJ1swBD2UHm2BWsJpt5vrrJJT4QwwnBdWGtZEc0
	 V+kj0XdrvZUrgz514xB1cxzE22pX9TsQRFYh1LV0JIZG1Ft4ptVE3oq5sx8bJRxacUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=UZoesofqihCELu90P3cjSUD1dKmXYat07o83G8B4Z4c=;
	b=GLXV03OS9jfT/vxXetOHClAOlUu/L4nPl3dRYoZi7NTslGS24NC/Cf6ZTCIfJ/9fQHKb
	 etOV7JXhrcjiiO1NWUieQXB2lc0istD/uSXK3Exps40s6JY3zBLefqgF3Qg6iucC+oX/S
	 5I9RjrvFu87Wcc7trEotGobtZHDX9miY3jSFYgqWglIW+XGGLjzlRbzHxf9qllxqrF3xY
	 xsNYhAVpHCAjHBb5Rnd6y9jH+/FsIOAKVCjD+n1xGaxIMuG7PUVtZDn33f23xACgE43O/
	 +3vz+VxxlD94LEMXYJuSjQ4ONaRw5aoKrG4+rYyCvemGOhoX9ItWeuqW7mZH/JYp9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpGRm4I+;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE75606A68B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE75606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpGRm4I+
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1954759c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770411; x=1798375211; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UZoesofqihCELu90P3cjSUD1dKmXYat07o83G8B4Z4c=;
        b=WpGRm4I+sJJfZE4vRJeyrF6h6c8dSH+waJB/27R+sM2ZhNzvx35w0HqkOt2Ffq01W3
         t5Ucswb+MYAwfZ56PaDYOqUkj2oJRRiwgJ2hHdoIN3tb4/7zClIOUyVxEpD2bmWWNerN
         fpiK2G4AMNb9JukjczFUOmKuEhpNUnkQY2F6c1Ujj+dXme0C3+0yp5uRKFb/Wts2V1wj
         nS2eSqlrvHRXQdFYCSkzOJ3j5XGId/Owd1ZpQozEZHCgfGwab2KCzGMjeQGwoac4un0H
         CAu+nYC45zM/qqRcUJPlCJ4drQ+qs2rJVMFNyFNzJ4/2tGhTgO6Wa8AgbKad6XRT+nEA
         OQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770411; x=1798375211;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZoesofqihCELu90P3cjSUD1dKmXYat07o83G8B4Z4c=;
        b=S48f8BpOTvqmJrrhOzvx23l8p0MI1HXlMfE1MM5B51ERhvEFaNqTBZ5v6EH7GDheiA
         4YFNfl40OFcbNF0NMjivxUYJHcwXuuEHxJ5TS5oXEWqFHZiN2QO/UCqB498ohK85/qPo
         UeL87cd+HyaPTdHkZCfPLfEnEbvqCFpvXu6Nmq/gAuNRApjPFmOAGjuN64ZyhxH1MhfH
         wyoaEFg3Op4jIQlv9rSrp9YrSN1SUnH2tNnf8iJt7l0MBJYLDFYTAzbhkSr4uExyj+kd
         msPbaQiNNvvwijUcxeosnHOFm5ajpUSr3RB331CpkDoUMcGJ5KnuJ6TP7GQHBr1eSGHD
         Rk/g==
X-Forwarded-Encrypted: i=1; AL+hErHE+tmI4xDANjyIQ9+Uch+37gZNJ4q33JM1kqJSQMyf9oskOAp9v9Pk3Ob/2NKtb+5gmV6hUo8AMcxHQK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiyh6dP5ieaNPRrE3/aLKf+sbERWqRKOu/NFYecRxTefTW8Nfn
	Y1K49MvmFVyo7XfiWdMmHSgQpfn5fDayed7zMWnMZ8YQ9BX4Fh8NBweY
X-Gm-Gg: AZFdTZdxM3hZzW74H3Y4NHSbuZrDQ+WHwOtq1sZRA3Tfc7TxhrZe/bxENfXTg3hMImH
	ybGkcK1GiCScu6JUqOJ2G2bBEG7YtBZcXp/Ch8uRpNTZG7GQ5QRhxENbNmsh7q5GUHT9fY1egWj
	dE1jca91YJzRvC+s7G6W2hMd+v99ASSY8OmOOcjvDKj21ZRBcTaJGMRu01DLznTFr+mUaqMYFcB
	MLHhaGs5EwAc/3vmzkf1DzfD9iv5mCxIM7xCjs1S5sx413YnUWeiha96UbOLoSRUlglkzlPD3lA
	zvnUplBMYK1KaBVqkx3QTz1f++UsvD6WU4LrPeFEdWOmON0e689tUQlo2kuOolAxzpDBdzLsIBd
	8re02b75PTPz5jf5MncQ/FMKFoSPqlFkp2cCLXXJg1fQ31f+UwxXAOFYeYzdwrbSUvZvoLYdMuk
	9VtIIW06LshPyIyO/btmuqYb/rSVtqfiyZTte04/Yj3/VgYTYL7efF7CEerzqhamg6BMlxd3r1M
	eOewxtCiu7L4Mq+8O1IVF+TzhI695rnNIiqla4bCkEb7JfyVgLVN3YxNjmMS55NkKCoitea5A5o
	PXyu3X+Y/3mx+wt5O9JdDs3cLxL7NyXzLPETYWTHdBYiYIzDxttb0cEQbHW1nXNw8KSk8r677MH
	2R6zey3xphYo1Buxn37c=
X-Received: by 2002:a05:7022:b045:20b0:1ba:e55e:a51f with SMTP id a92af1059eb24-1c0726377f4mr5840593c88.8.1797770410798;
        Sun, 20 Dec 2026 04:40:10 -0800 (PST)
Received: from ?IPv6:240b:c020:660:7b32:9bfb:1be1:a7db:69ad? ([240b:c020:660:7b32:9bfb:1be1:a7db:69ad])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm15716527c88.0.2026.12.20.04.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:40:10 -0800 (PST)
Message-ID: <666d6ef1f0633e9b8198713c75e119b27f279caf.camel@gmail.com>
Subject: Re: [PATCH] media: pt3: fix I2C command buffer overflow and copy
 size
From: "tskd08@gmail.com" <tskd08@gmail.com>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>, Mauro Carvalho Chehab
	 <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, Bin Yu
	 <byu@xidian.edu.cn>
Date: Sun, 20 Dec 2026 21:40:07 +0900
In-Reply-To: <20261219121728.307697-1-26031212453@stu.xidian.edu.cn>
References: <20261219121728.307697-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="ISO-2022-JP"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,
thanks for the patch.

On Sat, 2026-12-19 at 20:17 +0800, Xincheng Wang wrote:
>  drivers/media/pci/pt3/pt3_i2c.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/media/pci/pt3/pt3_i2c.c b/drivers/media/pci/pt3/pt3_=
i2c.c
> index b02be789a..dac28a8bf 100644
> --- a/drivers/media/pci/pt3/pt3_i2c.c
> +++ b/drivers/media/pci/pt3/pt3_i2c.c
> @@ -101,7 +101,7 @@ static void put_stop(struct pt3_i2cbuf *cbuf)
> =20
> =20
>  /* translates msgs to internal commands for bit-banging */
> -static void translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int=
 num)
> +static int translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int =
num)
>  {
>  =09int i, j;
>  =09bool rd;
> @@ -116,11 +116,16 @@ static void translate(struct pt3_i2cbuf *cbuf, stru=
ct i2c_msg *msgs, int num)
>  =09=09else
>  =09=09=09for (j =3D 0; j < msgs[i].len; j++)
>  =09=09=09=09put_byte_write(cbuf, msgs[i].buf[j]);
> +=09=09if (cbuf->num_cmds / 2 >=3D ARRAY_SIZE(cbuf->data))
> +=09=09=09return -EOPNOTSUPP;
>  =09}
This seems redundant. The check below should be enough.

>  =09if (num > 0) {
>  =09=09put_stop(cbuf);
>  =09=09put_end(cbuf);
>  =09}
> +=09if (cbuf->num_cmds / 2 > ARRAY_SIZE(cbuf->data))
> +=09=09return -EOPNOTSUPP;
> +=09return 0;
>  }
> =20


>  static int wait_i2c_result(struct pt3_board *pt3, u32 *result, int max_w=
ait)
> @@ -193,9 +198,12 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct=
 i2c_msg *msgs, int num)
>  {
>  =09struct pt3_board *pt3;
>  =09struct pt3_i2cbuf *cbuf;
> -=09int i;this
> +=09int i, ret;
>  =09void __iomem *p;
> =20
> +=09if (!num)
> +=09=09return 0;
> +
Is this check necessary?
It looks like __i2c_transfer() already handle this case:
```
=09if (WARN_ON(!msgs || num < 1))
=09=09return -EINVAL;
```

>  =09pt3 =3D i2c_get_adapdata(adap);
>  =09cbuf =3D pt3->i2c_buf;
> =20
> @@ -207,9 +215,11 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct=
 i2c_msg *msgs, int num)
>  =09=09=09return -EINVAL;
>  =09=09}
> =20
> -=09translate(cbuf, msgs, num);
> +=09ret =3D translate(cbuf, msgs, num);
> +=09if (ret < 0)
> +=09=09return ret;

>  =09memcpy_toio(pt3->regs[1] + PT3_I2C_BASE + PT3_CMD_ADDR_NORMAL / 2,
> -=09=09=09cbuf->data, cbuf->num_cmds);
> +=09=09=09cbuf->data, cbuf->num_cmds / 2);
I missed this out-of-bounds access via i2c-dev.

I don't have time to test this patch right now,
but I'll test it soon.=20

regards,
akihiro
