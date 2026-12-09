Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846774;
	b=EyjfHP566DMssuTTJXg2NWxYKliCWF2ah7DwPdqOuGBCzKzkKVne5FhBr5MHO1xATSDS
	 GP+g+IXE6VbJ2dTWY05CmBsod4W5y46mwm+xqKMGFBF63fTXG+Yk7xtT49+HXpTRk455q
	 EOp+ngGjx5v9M4sI9a+O0YKYQ30iiO+fBalmtiUObNBvqnNuQOtZQGvyYQbNACQtXgON+
	 YlrVO+UpT1J954ZXQ8qa4NNnIlGw1ivcWeMej6PGkmxQzbjf3+3Xl9KS/JbkCezR9txp7
	 NbW4HqnrhHQzxbCsVADiLSVnrUxozVNUhDzlNRXFYYV4iW71XXprTWOeSFz8iYbc4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L/jHpyCsQLXGRCxrF3S24OcfwBQ8lDD6cgCesdX6xEY=;
	b=5ntuHLdXAjNoB44dtni4HwiRAnXFQ5j+N7FAf2UNE8C/lzGpYjjTlN5DsY4EL7+aKlSC
	 KmzvQgiw3RPrrgHE9Np6PHaawgQHPdWX3k9TPPDoN1BOLKMOaApoQaTo6viYReRfgiXpX
	 USB3dIWOEPyo+bI84mNWg2TppadVbUdf6mp7ZB0lBHyxh9GNlEbhY/WBf3+yTZ/zJeNGE
	 ONb2bPvNzSzrh84ucUlo/45S/uuTbrokQ5cbLYVOiNtwUHnSSHkJIwyshGrnQeMSsswLh
	 5U5BuafrynYY4Yjm4CybuqS5JsSTWKBM+52WOjOJn7PrenO1/zhoJPOtMhZG9/6fIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRfeYUI9;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C1606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRfeYUI9
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b049886bb1so8179501fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846772; x=1797451572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/jHpyCsQLXGRCxrF3S24OcfwBQ8lDD6cgCesdX6xEY=;
        b=tRfeYUI9+Vo+kMqbMYLPxGGYLGvWqrs2frwL/zK5jsrdOtH2n4kAcvVvAJd07KPK/M
         p5ltTuzGbxWjzIS798LnllvXbUaoBVexE4YxIcd9Ibx6jQIn1RtuvH9oX7tuY1ixHdPW
         qMOmewTAnyrFZH818QmAaNNgkSoPcq+hFXgDWwyUG5DSGw9cK8N1w7iC/waGV5T1yFVO
         sH5+VvDyoNyVn1sV8suf2ypO6NjWSWdGw5i/1bsqKVxAdefiDvzvJVbe7gzu2LwCMdpA
         cYDN0HavQGLrCnqqaPgvRNHRuV9XhELte1yaW8ZgWx7AAdI8D37owGNTc5Wo13d8UZW3
         cOrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846772; x=1797451572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/jHpyCsQLXGRCxrF3S24OcfwBQ8lDD6cgCesdX6xEY=;
        b=QMfm3YfjKWRabR3CtuPm2qLMDjvgtMVq2NLT7HyJg5UjztyO9fye5bvou4eWkfc1r3
         E7Nmf/Yf9287TwcGks/M+5aAz/YjY+/yjwY6dUlbbUd1szF5YjpwGrHHvakv157WKARl
         5/OUNMQ3AoPgktSb3pXghEXwUmkW6bSOwnvxIxfmS44MCMOyTSwg52SZfS0r4LICbkQI
         JGAuPytR6oh87swrTXhspUDqV9UfhcJg/AVy5uSj73ZwoZxpr5b98VORkgLpFvbPEjsg
         gmEWT+DAZeIMQGZ4crIv9PMG8SLuL2Rz2qF//hRFJ+Nr6Qfb0IbFwpY+sOc8T/QtMc0w
         +DkA==
X-Forwarded-Encrypted: i=1; AL+hErHg9qlZrvpL4wbTqnLODRYZHruYD4xvtRSkRho0lArFOp/Ct++wMJ8tguIdGHvbmmWaO/w/vEtUqfU5hbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTX7obZw2XCK3Ij5Qxf0eUx5t0wBF+iefERcYflAwA8MQ1k8PD
	8TIXSW2q2JBhe8p4ZA0oe1XBv96wAX54CwEXyE/JAeJR8/XgxzaEqTPdbCoCT8lG
X-Gm-Gg: AZFdTZc7KKO22/JT6xRIwabfY+HHoqSEnENnz83mFvS/GV85Jr0SuLxC5aJPBRWnKQ/
	ODRHXCvHmJnq0JcbAV7Jlaq9Nr5ur/PEdU313ei22b5tehbNsyyvEUFZJ1KJObGBZvOQ8inPbLE
	tfz8PXch23c6RZ8lR6aqsLysGmUr9BP5xik5IqNsZdEXxX2oP6S/sw0kXPp6KAe4BYBT9OwbC4F
	rR8zoe0kRuszl+3WS4MniTNB1TK6sSIalZuJb9uwyzNoP3eMLghRi4/IPVPJB/usu3PeIJhxRBP
	TTXB6JrdNsNiUDXZvrPdTgETYY1vSCmRrqtR1wY5s8aYoltgm4vjvVUQn4509kEJO0B2D7AGH4P
	NbxeopmOJkDMv3OmyIjknsiQLM8MRgD0ml1tChdfDEftFy1X+hUah5LntNeifv+nnoeeFlIk3jm
	hiXn2LBKLSgZci92odUajbdE1+tTtQPbfJqkHgOYd4Rtvoz26H4pJDDYTAgc84GCNKUgnH2/ATq
	Laz6kPgb276deBotlhQEEgbCC0FgUA4IYwZLURYln7ik4zT1in0+CJNNWoo3DuZL/p3j6nU3r8O
	LjBp3ieP4C32BvTrnpurfvGiDHO2WT0w9qUGPCmOpXH7esd/DNHuFpb7vm/AD71QKkOqi1myMxm
	E0y1rZKH0uY4dw0hWztgI3qke47cd/CO5EAGWNr3mrXih5HtWwIPcFpeCFSH7aNiwjkRU8+JhiH
	Iq2E5pluaTbdZW64owVxZev53I5En3IT4=
X-Received: by 2002:a2e:b88a:0:b0:3ac:e4cd:d824 with SMTP id 38308e7fff4ca-3b044a76773mr8805681fa.25.1796846771662;
        Wed, 09 Dec 2026 12:06:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045851822sm6073271fa.19.2026.12.09.12.06.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:06:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Wed,  9 Dec 2026 22:05:35 +0200
Message-ID: <20261209200535.4083406-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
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

On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away.

I hit the same on an SDM712 phone (Xiaomi Mi 9 SE), without an exported
dma-buf. With "misc: fastrpc: drop the DSP-response reference on channel
removal" (5cb8f2410bee in linux-next, Cc stable), an invoke that is in
flight when the channel goes away no longer leaks its context, so the
context and then its fastrpc_user are freed after the compute-cb devices
are gone. Stopping the ADSP while a FastCV client waits in an invoke
with dma-buf (system heap) arguments:

  cma: 151 pages are still in use, not freeing CMA region!
  cma: 1024 pages are still in use, not freeing CMA region!
  Unable to handle kernel paging request at virtual address fffeffff7fffffc0
  Internal error: Oops: 0000000096000144 [#1]  SMP
  CPU: 1 UID: 0 PID: 8249 Comm: fastcv-test Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
  Hardware name: Xiaomi Mi 9 SE (DT)
  pc : dcache_inval_poc_nosync+0x28/0x54
  lr : arch_sync_dma_for_cpu+0x2c/0x38
  Call trace:
   dcache_inval_poc_nosync+0x28/0x54 (P)
   dma_direct_unmap_sg+0x100/0x228
   dma_unmap_sg_attrs+0x28/0x58
   fastrpc_unmap_dma_buf+0x2c/0x38 [fastrpc]
   dma_buf_unmap_attachment_unlocked+0x5c/0xb0
   fastrpc_map_put+0xa8/0x190 [fastrpc]
   fastrpc_user_put+0xd8/0x224 [fastrpc]
   fastrpc_device_release+0x134/0x174 [fastrpc]
   __fput+0xf8/0x2dc
   ____fput+0x14/0x20
   task_work_run+0xa8/0xc8
   do_exit+0x1f4/0x7d8
   do_group_exit+0x70/0x98
   get_signal+0x524/0x558
   arch_do_signal_or_restart+0xa4/0x13e4
   exit_to_user_mode_loop+0x78/0x14c
   el0_svc+0x78/0x94
   el0t_64_sync_handler+0x68/0xdc
   el0t_64_sync+0x198/0x19c

The same test without that patch doesn't oops: the context keeps its
reference, and the user and its maps leak instead.

This was on 7.3.7 with the five fixes from "misc: fastrpc: fixes for
v7.4" (all but 6/6) and "misc: fastrpc: make put_work scheduling
lock-free" backported. I couldn't test your patch, as that tree doesn't
have the fastrpc_cb_devices_create() rework it is based on.

As the channel removal patch is going to stable, it looks like this one
has to go there with it.

Thanks,
Andrey
