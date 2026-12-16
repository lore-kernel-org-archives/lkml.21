Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452143;
	b=28jgOQmNZexEa33O4bbyyQteL+WUwWy+4kdw7QjnYoPFK8Hg5ZYvUkrLlgvI2XK5FjkC
	 wZDNQkkxHd6O8vmG/qRgSxZuAF+n28oV8K3R23Hp19BLw2q1YRXiA3ybbaS0dlLx3eZpC
	 engVhy14ELqKFj/DXARtxdbfx0nNvN9bv30spuzq+bAGF+cSPLuWevq9GDJe7ctCan+n9
	 YFiE5r4WbLEBLUA3snUfg8lMPqg4s/ijHJZsAdmK+f8xmDXnWva3ZT98OcuKqSzXOal/E
	 EjvKceGJKM3jHAgPh9GdJn8hVo7xIbZ85epOPDF35AlE1eSyKc0KX3yqtpprPCr3Ehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
	b=LRBuG07i/um2NJYg3fko0a1ru/5PrRwJ3yAx22A1gB4fVz3cMxNff3O2e1rGFetK7qVc
	 FkyP/wGrD70Eij3PSZ/87k2mUX46NENimEhp2QJ7Xc4tSulcobApXbvGJbzu7BBmdkYDt
	 9Fxj/kI2Hr5PXW1HB5z+WU4X1PMRuiBq/si9+nCoYVnJt+qM2bZqU0QPGe/4GbX2j66gt
	 J+f/uMkl2LXwiqsgGZGlldR4vgNLVqVQ/QLggBz8gBfsq/pf/oafLNqES3zL2LVOYdFFN
	 VxwgaVAET4AnCtT6s0KHucS9CKxtp3RhiZZFEOfA9m/l5H1tkOw2c3FqFRqi4bF+tuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afesn65Y;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2AC606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2AC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afesn65Y
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1909380f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452142; x=1798056942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
        b=Afesn65YOrcWAAVah3mddsu3ZikfHYfBcx2ESH/BfGxznKT4FSjoXm2vhTfIu+AV/L
         qU4pTlmwdbGwELE5tWYAyyxUBYPSZHwYmPYGmkqjE6uJY/kfkkEx5lPDxzZuHyBDTzYS
         FA/eSNWkk4p//sgi4r0pqpMEJ7IdX5PakdxWQjkYOm0cSCP3/NXSRfL1AWW6Notsjy94
         RZbzSDfFtOAMdD/r/wHVu2JWoYa/JnVglwAAwxR33FTmENqqOdsNdVJay/GPivC1e6fp
         btt8ZfRHGh+lLy6SIkMhh+amb8KtR3KWiF3f1BfNPhkNIsDYlVUsi/kD0maeclkEZohf
         s0rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452142; x=1798056942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
        b=NvvGR9HSCMkduSVk04BNtSUQAKP5zgh05D2EWCVY/nU1EnYL9B26HWldhR1mTV/G6H
         1/z+AUnOhUlkO5ngK3lxOp5hYC4MnbF7unDo+OftpO8mCWfQCwdOVf/AJGS8SyiYqZIc
         c/bnye7+c1wGYPWGIOHfWzOVsPrBQSv/BDEjO1KIQpeDhigYXbAUyNUmuckVLrlHm1KW
         YWhK5OkOqe0iVrYZmA6y+jdf1YTHg+gv+Vzz+ZQgwfYSipOEWgeIUarQ6LZ/4xmff1mX
         BQN2EZj5WdZG3o2hCACwJeIpUjaS5wbBkha79WNTd3nn/hjO5BKO0qeihNYVVb75nckz
         2fgA==
X-Forwarded-Encrypted: i=1; AL+hErEAt1aVlq91hOgvl0tFrFGZVAksIvoDau94U9YmC9p4CodE5Qrztd5Dl1OtvDVfPSIkJEAGUkmx11gw+Jg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5DCT7o05WnZjgnqnRhytcleUr4XwYFcm+8Vul8n1WS0ruL0Dp
	bLS49QmBwkyB1IY1E5JAvSQDV35TuXhOOx1AWNpfA09BnIsCef8Ji5zzN5fqd4a3
X-Gm-Gg: AZFdTZfjTWZmxqjQBlkN0RJLt90V3SteVTOqjoK/rhmr0WBwOcs3j+EbDJ+Icd/m9r1
	Qz6G20l1P5r0SptAVdA7Cyfl91SKxMIu51Z0qFOA6xPwWQTbMD5HheOKV+DTt9Ag9ebIOHuaLHx
	pS+ETCPpZfGimKKk3bp6wwBdfILVZp+4hk2W2t+nNsn7GfVw47lsUiSDBgrZChhXKhM1dD/Qy+f
	eh1P2XJklM5W+e+4zQmGEBVBxCfx+W7/YKm3aUbPMjyHgHq901/IQrezoM0ypovxUeKj851Yuso
	E3OkC0TPvHjmr6WT2R7+biToSL4oUUoMy9ilEPrj3yAzkk7k3MbdVZFr1svG2srpkVmuMBBuGuA
	lGB9qwX+urb5nxA+Uli7Pc9kl7hJebKtqCf2aUzAq7irrOJDdPjgQeY6mglNjmAYI0dxFLpwGpg
	6urqCiw6dD7G1Wg2mPEfljM1dYhGn2W0Xq0c6zwrFZcVBoA1jbQO04XuirkGhhlThheo+QYFN0y
	Sf1extSFKM8dleQ5w5ufvxXAiuXHMVJqKrvc++9QDjdxTgQI9tX0L02nqnijiU+jumnsUAaQCoW
	HP/4LwFsMfquSBwNhTKN5mWS4OOf4JZZHQiTimbCAK1iyrpmRmsfe1M9glwlsiu5uTD3o2bD
X-Received: by 2002:a05:6000:4550:b0:48e:f47:273c with SMTP id ffacd0b85a97d-4ea597dd98bmr5447154f8f.8.1797452141508;
        Wed, 16 Dec 2026 12:15:41 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm8593968f8f.4.2026.12.16.12.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:15:41 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 21:15:39 +0100
Message-ID: <20261216201539.3614309-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayK_bDnXynK8dUNv@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com> <ayK5Ol0vfYbNjlWq@ashevche-desk.local> <20261216162316.3209205-1-angelo.compagnucci@gmail.com> <ayK_bDnXynK8dUNv@ashevche-desk.local>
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

On Wed, Dec 16, 2026 at 06:42:20PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 05:23:16PM +0100, Angelo Compagnucci wrote:
> > Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
> > uart_8250_port, with their own prefix, that autoconfig() never touches?
> > Would that be the right approach?
>
> New or old but used for driver characteristics. I don't remember by heart
> what's there, the struct is quite a big.

I sent a v2 that fixes the problem with a small change:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

Moving the driver bits to their own field is the better solution, but it
is a bigger change and needs more time. I will work on it.

> > One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
> > and autoconfig() can detect this type. Should NOTEMT stay in the table for
> > FSL64, with the em485 code testing both fields, or do you see a better
> > way for it?
>
> I don't know why they put it there, perhaps to workaround the same issue
> you are trying to fix? Better to Cc authors of that code and stakeholders
> to see what they think about it.

It came from 296385fe127f ("serial: 8250: Add UART_CAP_NOTEMT on
PORT_16550A_FSL64"): the Freescale 16550A has no TEMT interrupt in FIFO
mode. I will Cc Eric and Uwe on that series.

Proposal for the follow-up series:

- a new u32 field in struct uart_8250_port for driver characteristics,
  copied in serial8250_register_8250_port() and never touched by
  autoconfig()
- move RPM, IRDA, MINI and NOTEMT there, one patch per bit
- FSL64 keeps UART_CAP_NOTEMT in uart_config[], as it is probed, and
  the em485 code tests both
- drop UART_CAP_DRIVER_MASK

Does this look right to you?
