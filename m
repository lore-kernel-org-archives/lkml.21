Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797033375;
	b=VP0Fu7h2FMoE9CCxBcA2jFGUrxV2Hs05nxX4iARwOLz4Xu0w7tg/eYRTyiN0QNJqaalm
	 hNDzGNrK5zUxsEdJBEc04PLI236jXS0XuPX6RxxZjVRidHqRcYmidtVPzAcFtOng+Gmpa
	 TobP/bhBGv+DjkqCwQD/dNruC2kPOPgHlbiZJNx4Ai6d0ha81gfqIqcqCe7aiIPkq43nK
	 FxRKeKF6m1yJs9e6mNL7HMAEt4gpi/1SWFOTIzs6DLS7O7HktYEqp2B5Q5znR+XquRYMa
	 tZ3P/ADM0qOV998Bd2LlsgF4uf4wzHrgC1tr5sV5GFr1W1YYHtinFi/phzeEyfOTC0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
	b=QRSjN8k08O/LDS1VXt03n55iDKK2EBtx8K+ftRLNMoqaVERvdgPzJEzdDJDwCu8jExVv
	 X+/JtKpi/2tBrNASc/izIv6W7wSssNzOB6nkck7UKcyd5XvFlUoBfLtZ6p+WWs0Ea7p8v
	 yl1+GETuk3fP2UmYU5xWoxxlqjdzshQDHnsHmfTQGRU7QiTKWczm6+TVVUk7vvG9+jyos
	 7l1BPyIaiwGFKvMP+s1Se6BSJTGFO01W6bX5MMEn9/jDmk3hUP7ukZcisOOqYLmtg2ebO
	 hATPFrTxrCO4sEZLUNhUZfvfxOoIi5e/Fo5RwYJz29nZ4xUrJBtUWyb2coUtUUlnpAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ni7YshhJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CDB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ni7YshhJ
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2f53aa93eso93845137.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797033374; cv=none;
        d=google.com; s=arc-20260327;
        b=ml0LbdVQWrk3tmnyvw5ql/HK41c4Bg6N9S1rhvoZa3Wm28H6QD49fFMtdCXNh0k3i8
         YsflxlMYSHaOXCsfKWQ7CBxkxuQqAUtFV7jXd3n1YDaC+nXQSIpsiOpp6+xzdHcZ6Ady
         bSkcgsmfMVKM7iZIll4RmR/SxKQQm/heQEUpERmavL9/3yuM3JXQyb5R9f00eIVy3Un5
         7vtyxlvSMNDN7SeNPZjlHVLkR2KJgjpPpAya8I0vnw3oHYfKU6mC/XTq57JC43BI6v2t
         iFbBVCyzUo0PhXeBIquJ31OeazKj9fKcMPWioHFfv3ziywBTywM+v5bDKnsX6Og3mAyz
         WG+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
        fh=BHo+xf3hJt9LXNu328cBEg2VsQq7ZvqmqbowVxyPzT0=;
        b=ERxLP1uOZ3GbF3Mtppv7mZL5oVFN0TdITw3JiidKsqtlY4jqiHDTDx1khTtFWYjMLU
         FG1jIcZKvOOYzh6B9mIpFaX1IOYZHFrcjg7k0oNQ0j3wdl18lEG8lAvXzA0kZtMS9+Uy
         htEo/Cd23SVTfoGAZtUqSudJNFKs36POBzWP3T7GlRyaUa6Ev6kjWYS/+5FC8k3x9kti
         AL+11d8xvkjRhlDdTy8hBMeByfnKybB3KH8cAvJbGHpahI80PF5AokrM7vnIuJzpYstR
         8okHslMgOB4xqLVmkI9tKc9yiFbRsGKtB0CSnNtTqjt7+UKV280pY3o83wh4tWdEdRHh
         pu9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033374; x=1797638174; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
        b=ni7YshhJN5BidqaS6zftGLt9BIDwXfNcYDHLx+Pzx7x9/sz1w/08tJx24iz2gvcJ9m
         1bg/mlCelzrbHxHyUXnHubfYvycjCVeZKkOQpN+CwcPqdSJzH95AUFMqdb6wxiWOyM2t
         vgIfwAX6vIZ2Obo0z2yZj1pJeJGvxibbJHiAAloU96ZznugkRf9L418k9etr0w+GYpQt
         9XQodT0VLhLJYvnJe7l19V2Eis0IEzBSH//vdX6bOk9PyN+bBQxqoHo6VwTEzqvWQ0S0
         H6ufYwKKmuaz2JA2kHKcxmLV6dmChJl7opBE/PnxVPwOMkTG+eNP8uM5bywfCUEJ7VI/
         MPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033374; x=1797638174;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EAUrVdnXgJZPne/VcSsVWFAxUPO+cpghlt4qTaXGm+s=;
        b=k/jWrXFRAMGJoMz5XhRk1rMDiuwPZjDWv13t8Qx3RYKezs+fiIxXTCPNTk11FybzwB
         +0FkaH7zwxwqIznvAPOAndBFA+8Yp4pRIOrnw87DGiBXh5XMKB7c5gJdN7cCfIRbwPgg
         lpp0bvlcgddKLzGl7B78oQQx8uUJeNTtT6TeT+fG/HQwTNVeswnCtriktD9NWamdLICy
         WKr2Aji7DleG3MvoibV9oTvxMseBdIn5GlQFEvMkMqdJIwjcfNUkTC6Eeiw91VZrcZkE
         ke1dJk61HbXgrSosEfCDKWl1V0450DLqjCUV7fGbB5fpCgyQpYxI28a9bAacpSe1AeEP
         63GA==
X-Forwarded-Encrypted: i=1; AL+hErGZbG5OojLdOM0zBPiCNNsxGP3diAcz4Z5M/levIN19ths56hxfvPt0Y4gZmURkrJKyL1Dv/ljUvOFq7xk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqUNsJ4LOfPiiEl+7umkqNhJIhRZxyId5u3cLGChXP48TtPuxI
	uhJ1vDPoP2AjXDHFJ+0aDkvNkBw9gGZaTJ1qGxcqU4TS4wjvPEnJ0OlwgcAGn8ilRBYFiMJ/jSZ
	J0r8yl6VLwcx2h3vBobBirNv8Y1iE9l4=
X-Gm-Gg: AZFdTZfk7XpUgsPQ0A6D6UAR+86uPrck+cLicoTmq/MCanUqfSXdLUxIQ1U0i6UaInb
	Pu70hMlzlso5N+fZvFqNucXHc0zGT0/T/SOlxcFb00jMJpMroUql4O+1JGCqmXwiq/KdSy7SaJX
	yJ+G6UbF69HZOatFBY2L/LNMTe3BBFJne1TR1q9V+NWBjJwNfN3ixKTI/+Pz2T5nxW1owzY3dKv
	z1AW7xd1ErWSN74QJ1Lcs+GVBA7AkVHM62a1IPryL1WQF2Cba94TXQsJA7mWaR3CkWEow7S4lCs
	YVLLJ3bOpdTJl8O2KldWn1RqslZ/PMvcysFS2f7Ua0ljdXE+x2btbMXbLj1wYX31vX7b0ttiPli
	Swgx3+8pCyHRPHTE0aHKP6vCp4y6V+opO9xJQCIJJQeEP7g+vnXt7pqXQ/2CTN3I7l7VtxBn8f0
	9lZzsjxrqFK/2C0WixIOPf/NPXGHNXnyVc1fevvOAVazrQYFVnvppeqoe1WYe7GrMgguvzCh2fY
	Wigvs6D81oPBT756QpkR4w2A14yD3Y=
X-Received: by 2002:a05:6102:370a:b0:7db:3840:4c4e with SMTP id
 ada2fe7eead31-7db8728ae61mr509354137.3.1797033374103; Fri, 11 Dec 2026
 15:56:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com> <axxsep5o05LiSv3S@ashevche-desk.local>
In-Reply-To: <axxsep5o05LiSv3S@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 05:26:03 +0530
X-Gm-Features: Aa3M54qu9y2dNV-9RyXM17wM1Q-5N5LJ5AkqcOzVx3Sx5t7nkQkiklXe4Ox8CPw
Message-ID: <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text, the earlier copy did not reach the lists.
Sorry for the duplicate.

On Sat, Dec 12, 2026 at 03:04 AM, Andy Shevchenko wrote:
> Same issue with the commit message.

Will fix in v2.

> Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_enabled() call?

The driver predates that helper. I can switch to it, but on its own it
does not fix this: its actions only disable runtime PM and mark the
device suspended, so the actions registered before it still run with
vdd already off.

> Okay, but why can't we simply check in ads1100_reg_disable() that we already
> suspended and ignore that?

I looked at that, but I could not find a check that works on both paths.
pm_runtime_status_suspended() is also true before pm_runtime_set_active(),
so if ads1100_setup() fails in probe, vdd would stay enabled.
pm_runtime_suspended() is false once runtime PM is disabled, which has
already happened by the time ads1100_reg_disable() runs at unbind. And
ads1100_disable_continuous() would still write to a powered-down chip.

> Second point is to move setup after PM runtime establishment and wrap it in
> runtime PM get/put calls.

I can restructure probe that way, but as far as I can see vdd would
still be disabled both by runtime suspend and by the devm action, so the
device still has to be resumed before runtime PM is torn down at unbind,
which is what this patch does. If you and Jonathan prefer the
restructured probe, I will do that in v2.
