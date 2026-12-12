Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041505;
	b=BTRaQ66SiLQ0MPDiLlbnZCe4cDT3EHS+/P1UjRAhE3iyYgd8F1nn6SFuGN2IcmeZh8FU
	 gIuIcSBY373ZS83CUHmswOUZTCRaAL0U9yqatEK1QOET1Ckx0y+HH0C+QbMIK1JrV7WKu
	 PopKX5M1qkXSAPDp/f3HjPpIS6SpvNp5vdEjuRbhve2l4I8N5LshQ+1+KlyHY6/MvbO0K
	 5Gh0aRf4IN/k6HvTlegD6448o9ibPi4GIT9BXCt2l+bTTPI73wtj2MRwoYFsDYwsxyHnK
	 rWaX0aRjcjnOCZYJ9749AJJ0KiMpJbCiSx7aunGKfoZxiDc9vqEGJrUzw0v1R+1stYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m7JbWduVs/gHBd7sIaFrjuPHbHvfplr0Codf3KtD3JA=;
	b=p/kIclgnwMFMIasD4fvTw58hdufTdpdl2Luqm/cs4SB2akDXRbJPU96JXl84E0DgsfL5
	 grVIIxwgp4teHYcBUROvakoyMK+ZqFIFDPBZkrjz2FD8wvSPzk7tegbZOed+XOcsLWyE4
	 3cRd+6ytHmFDrPoe4n4Ll4+UQfO3XJedmaAz3Z8xBSUZGnHNZynWXx1S271U/ELiSkuYf
	 xA/RUd679mR5jegzdCnwTAPav5C6VeWiPFyO92cbJvQWNc3rVM8HUYN9l8S4+hOTLIw2h
	 L7Ixsuk78ACv/1VwKrYJ2Nj8/ryFWzB7KZiumgTqR6o8BWkijrTn2aRZMq7u0TqR4/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Koehm+LH;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA1D606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Koehm+LH
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70b875f6f13so1705261eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041504; x=1797646304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7JbWduVs/gHBd7sIaFrjuPHbHvfplr0Codf3KtD3JA=;
        b=Koehm+LHblnL+ttj4gsun8bBPf20CVNUcNNk0ZqWh16qb4cdiQdj7p8sF+Ly3Lpd9s
         67DXIP2mDdLVK+x86ShpJaqm4ej4vs1WkBrsNagFTV1LA8HfhfHuAjexD3yBndiur4G7
         qr3wQxxgA1bJYcfcU2HNY5DWgp2ChiRDvcGLa7k6oFZcE/JLbIL4YlkcqpwbEfjBfZJ+
         CxEoUkKqTWO+v+hLifQcfwq9eD31PNw0Ua9QMyZEaUA3IzqXPVCxY+HqRwo9cqsfuUDo
         R5YYRrpiynAO29ytORMbJvEL/nOzB7PbOZ9BjKJnTWxlqVE9SpJISCC1JwQ/S4ferwQI
         CQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041504; x=1797646304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7JbWduVs/gHBd7sIaFrjuPHbHvfplr0Codf3KtD3JA=;
        b=t3R4EH9PiaCemy1DAu3sY7VhTBohvvfTHWHSrRtKadzcNuEKwd1U7NZZr9esULaNMi
         D7GK9o9RQY02xuDFFI6tF73+Mcr1tcAcN3CccPYtDYUa2Cos7ymy7XXCP3NSSIPGFonb
         EF5YEwIbMjtu9RxMRyWWBg8gKRv6Tv+k1Oo+X3jAOLlJZUQww9M6Kx5S3en8TtrLmPgY
         3Cv0pO31eJ1hsGIbs+uqlyD9l7pG1C/Ah5X082lzZNGAMGbSGsVWvIOt2i8F6GMfxX5z
         f3xea+7HBcZejcIIRrn2cLZRy5h9shg8Mgd1rkQKiT7qN0QfyfGjul28LBJXf6IbbB63
         1rmw==
X-Forwarded-Encrypted: i=1; AL+hErGYVRaH2melr6jjCbbcVA0W/WNoDBkTrQwdXcKmIy//v2GoRQOMWjZwcQdLhro8e/Lq4GSeYzf3rJNs3L4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N2XtgKGKajgPs+NeMXpFfwpoeFH83FHeZLFyxu/RD0gROUtWC
	xqVmmUE0l8FZxB0PvcdalGXDxA5PwdkmDlktSI0CBHoDYndHxSOJKtt+
X-Gm-Gg: AZFdTZeHdzcJqRTfzC0oc/+kWtMsn1sifKExP2nD1GWctBmofcyT4M7j2ofK48mAaDU
	N4OehZAuoNxy/w6oexjB34gQI6uqSDD2+Kg8h+si3yWy5DECNkJMzMC7z5zXestT6qCFBxeWTG3
	T2nqEMC3jnQnj4hFGilEqOe0Zjh6LS55r6p+bU+kwrgQAc/zL6ovlSxuJvJFm07YUN7Gs9mGajO
	8arXN4KZfB4OjG+qpQOqdmwg0yNwKQTbquWvLcvUQ/4C+Ugpi9GrDe0/Ams4G3VfW4tZdVEQE09
	CZE9JUp0DLvMkY6gKtvvduQrvFriNmrVD8Azl3mpnWNkM/+h/TyRJKfqV50GwUegkpL91ww4aVp
	an0Qd1wTb7AtaEB/2C7naXDuipGmnRRwF8U84GTKJlijCBqOjC4GOyK2Q4pIII/PkkLww1r8x7D
	+NaSIEV6ihxoLobXwQeKIchVtIotFc/xB8/jnIyNsor/NdfRFSnsF7s/sNp4KW2vKDPh6Dyl0jq
	nhSB9INAbxpL2vorhq++mUxpb1SHh1z67gdZowpLRO73bY6YSXTVMZ0I50Rwt2NqO26X6beXISU
	8CUwpkkraa06pmJNPLG71+rWvN/b5KJOBtkiaKNWvJ+Kit0IIGEqt29PkSlX5VL3ZIb1LrGnezJ
	L0kERbaDc3XsbXaVqjChiR7fQ6jeBUTpiAxdCpYvjXrPwfUaHhTERxoc=
X-Received: by 2002:a05:6820:1c93:b0:70b:8831:8c5e with SMTP id 006d021491bc7-71c5fc069famr223541eaf.51.1797041503703;
        Fri, 11 Dec 2026 18:11:43 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc61ae8sm537091eaf.12.2026.12.11.18.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:11:43 -0800 (PST)
Date: Sat, 12 Dec 2026 03:11:37 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: luob87709@gmail.com
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ublk: prevent opening or starting a device after
 deletion begins
Message-ID: <axytWZ8L8X24H9tJ@fedora-laptop>
References: <20261209093137.490-1-luob87709@gmail.com>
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
In-Reply-To: <20261209093137.490-1-luob87709@gmail.com>


On Wed, Dec 09, 2026 at 05:31:37PM +0800, Bin Luo wrote:
> In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
> calling ublk_remove(), which runs ublk_stop_dev() and then
> cdev_device_del(). When no server holds /dev/ublkcN open at the time
> ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
> UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.

I can reproduce both issues with a selftest: START_DEV sleeping on a
device without server while DEL_DEV_ASYNC runs, and open() racing with
DEL_DEV_ASYNC followed by FETCH and START_DEV. Both pass with this patch.

> +	mutex_lock(&ub->cancel_mutex);
> +	if (test_bit(UB_STATE_DELETED, &ub->state)) {
> +		mutex_unlock(&ub->cancel_mutex);
> +		clear_bit(UB_STATE_OPEN, &ub->state);
> +		return -ENODEV;
> +	}

Is this needed? If START_DEV and END_USER_RECOVERY refuse a deleted
device, a late open can't start anything, and the device is freed when
the file is closed.

> +	/* wake a START_DEV waiting for the device to get ready */
> +	if (file || test_bit(UB_STATE_DELETED, &ub->state))
> +		wake_up_var(&ub->nr_queue_ready);

Wake up unconditionally, the waiter checks its condition again.

> @@ -4672,6 +4679,10 @@ static int ublk_ctrl_start_dev(struct ublk_device *ub,
>  	if (ublk_wait_dev_ready_and_lock(ub))
>  		return -EINTR;
>
> +	if (test_bit(UB_STATE_DELETED, &ub->state)) {
> +		ret = -ENODEV;
> +		goto out_unlock;
> +	}

Looks correct. How about moving the check into
ublk_wait_dev_ready_and_lock() and returning -ENODEV from there? It
covers START_DEV and END_USER_RECOVERY in one place.

> @@ -5256,6 +5267,10 @@ static int ublk_ctrl_start_recovery(struct ublk_device *ub)
>  	mutex_lock(&ub->mutex);
> +	if (test_bit(UB_STATE_DELETED, &ub->state)) {
> +		ret = -ENODEV;
> +		goto out_unlock;
> +	}

Can be dropped: START_USER_RECOVERY changes nothing, and it returns
-EBUSY once ublk_stop_dev() has removed the disk.


BTW, the selftest passes with the above changes too. Could you send V2 that
way? I can post the selftest on top.

Thanks,
Ming
