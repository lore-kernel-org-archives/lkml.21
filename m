Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467450;
	b=dXsclnzpIidSuO4nyROcxMgZ1VOJjwiQFc+YJuBHxEGQZ8gh86iP6nutB1JneV+trk4Y
	 DOtROaMsWTqiUlkM5pyM8ECGYAt7huqMACxuxqxqBQ7fH6dBjD0VjoDiCBUdkhI8JE6CM
	 MjKH+H7t4qoug1lPU/l50ief2t6C7yw7jS9cFvFE9/F21vVvB9DX2j+pN08NvaXe6mfFe
	 ckq4X4tabLyoxa5ZlxL5m8ji0DaSK6AbVEJ/lzF9pbFL7wPvaPy8x1GTb+1m3C7gsZpIx
	 z6t5NOV4Te345NJFSJSQWxWVFNIGBzk/uR+F4OEhK0V7NIzR65ppDmpichbrTiUg0fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
	b=UuXOQEEK4glNQa5r16pCkKuv7VnYTs0mr6pSwVeKaKQxxNtOtMtsB5g5VT9lFZ5xnjrg
	 lZWOaNMqTkC5GwQyqowZsB6Ysojio0Db5BtmdqpSLc94cnNNYK27GKxrinD0xD0Ww3mrR
	 pJK2O6tD4rKH7hFmDKYRvu1zN/I2TJ5XqeKIlijmhIUVhEKqIurKObhTZWT3PGYgMBP/m
	 HKBnH+CTvDOltoXvJDoKdJiA0Vvr+6lduSHAFAXEGA1/idxlErVvQ8rsby4Jmx3YQ7Q0H
	 3YIBkexRim/vA3jXEk8Pm307SVCpvsoMAYnTO7fGjVC1njBWv+310YkSX3eJHe0s5cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwNO66Kg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF6F606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF6F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwNO66Kg
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so77046e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:30:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797467448; cv=none;
        d=google.com; s=arc-20260327;
        b=QjRpV8MmguEaCdldQnYGcU9qV4qhGP4tWB/IWF8EpSyyTCnDKU85TwbTWoBHcdXlPH
         5969Kt0ecaZTx432+NM1z3WLOVqPqPAm39/pUckUl3RHO8QGT79aqKe81IkPU0OkcciA
         5O7xC/cGv/45vHvVtMWKGjLUhRfF/5heWZYpeHZhhQEQTBtZFTkuSDdXT1agOedmXAV8
         C6qpAOFwsJLaLjWXZ7BLa9okUVedvcIcQhKB0ZBg/vi1hLmM9cSFTnRybeqiTDaKYk6j
         tDmnFv0rMryLc/YZN/O2Fd3kHQrcSFgVUuDrJoPytdfedKxuyGehfvQ1V7IaVisejaxf
         NOhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
        fh=0njjuUPYX1d4IMwvy6/Uh3xheErkp7IAmhudRFQ4xdc=;
        b=MFDiXxarrx70ONCdI5Mz3YT+h81Dxgct301YF5OEZKF5VDmQNRhYDP0lmJw1nVteOV
         X2w0Y20XNDUuk0tdd64T+hPYhFwHt7BM+h17gcztdOBGYN7BRGnPDVYYD3J0HnlJHBEu
         0f6TcadLQnDK6FYbTVXXiwC8d+pp8kf2rph+sr3NRU197QQ8rniPZPGQfTtWCMhdJkww
         UFT0sum5quNttaXjUbMrmybeudYPVYlpX7QG2BrVmnVMm0V0axAmhZxrSsPmZvAame07
         vMKJmuwTpPCbOT+VrMbXzHeJ+9YnNEE3oc9JYjFfZnkxd2d4SeDOtdPm7xkp5mM8NQR1
         btnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467448; x=1798072248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
        b=iwNO66KgwX1RYZ2kiiuOghyqfS/dZbrqfj+LJZxUKCZiWz7NTgv+DwpkPSLuJlfO3P
         ix/QXzu4x0EKu62QhiRlMuxtq2RCIqc6y0t+I8ezfJwvTH3SPgd9jInsQvO0euCorkjL
         u++707loO8GeCqbGbNEmX2dsYw4Qcu2t155tJ8+67mvvtnVj9LMpEuJ/YiskGeBpxOBk
         ERZ75YAfL7xmBd8hu3KrZ0HZL7cjfyVnMAHiR+6de9mhm9aoWWmiAaOmNZRNyZr/4XZl
         CZ3T+MjxN9nucL60nJSrUoOi76yAzBvxb0B4P78PU25ERnlKuJMDDb9ae00qlFWhb06I
         tv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467448; x=1798072248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hxkZjX87/pHnw1pZX8YTGtBkv4k9QplHkm/41aw0RQ=;
        b=K41R7xyOcbd9auorhSqWtj5HzEgcw2quO9d9hAnAXuk/MiPzsE+Ui6tzVJXPkaQCyS
         lPDFY5Nxx97us7m9PDy57/4QXFgjVmAB0jLeiKOxeSRiMR0GrlPGhGXbrTOw08i+bJ2i
         g7TmunNmQqGoXDJ1BuaG0pT7t1K1+15RnjmgwsjMwvaFHNtmKn5bxE2RnIjETEGFAsmI
         1uVKPGOxW8gytrxgWoggkb5BwG2IOef5I2AEPo42fj7zva/yCmMatRB6DvI1qPQi2rjc
         Z93rvH0WbAWuLoG9iXtdZbqVSGFAct7UDOWA7v6zAfM6Fuon/A7y0PRl7qBwFbDmwMc7
         ikeA==
X-Forwarded-Encrypted: i=1; AL+hErFlgLNfOX8HIDwsvXWOI6jKbjPH43xEATRmFChm28yNSp4pjxovaQzA+9ysnJO8E2pObOWYR6xf/wTeGyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUhOKUEsh2XYFTNVfQg8y0l5OoBnBqwr5cE62ePv2tG7kP/lSe
	8DqSi1RBfjl/tvSnBszTBm6sntAj9LwJAVIw1YoBrRhwfvTCTCSU8erM9S9MzBWw7JODo+Y9gBJ
	KPVUmlwPQpM+Xto/93NSg5v6cfqGYOnQ=
X-Gm-Gg: AZFdTZf3p+VIuplog3BlrAWpxc99PUWGY06ToAsgJzvIwOME8nnick1/RvwcdiZX8I7
	Cz7i6mLyCuB4jK1RJJGpP7HfdOZPrxg5cQc+NFIQElcv4WDLsLLnbdE01X2G2GbMGWCkI06On6+
	x0MqzjDyhWGRxRpQNucwZPrjylIsL68cwouWpBEzOEsm9WdMIdl4UwZ1C3kZ4TB5NLdrqrx6+Kk
	IP4VTIj5W7BuIpISHgzz6ZNsz4DDhSpbCcsnpzoZaKkd2+VsmgcWhH/r041QzRZs6/pWThooYVG
	7m/WaGTtMOPMpiAcN1nsQ38O1oSfDVs+naQtEH5r51kpe25BRsa7E5H2h3B5WpoKen6mocAUNOV
	ko/HLfyvmSJJA/mRk5/nPn6RkychxQKXgdR6p7AaI/kLxX2kdKLmpLTpp1A4hklcPqjLTT0C3A7
	vxvo4GYIgxBjQBw5OH
X-Received: by 2002:ac2:4f16:0:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c55ac81cdamr55925e87.7.1797467447622; Wed, 16 Dec 2026
 16:30:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124012837.2071714-1-hanzhijian1991@gmail.com>
 <CA+fCnZc1qd7hpgp1sN00CHw3JzhkhBCtHMjQhw_OKbzfVMeEOw@mail.gmail.com>
 <20261201173001.3141592-1-hanzhijian1991@gmail.com> <2026120352-dimmed-coat-6660@gregkh>
In-Reply-To: <2026120352-dimmed-coat-6660@gregkh>
From: Andrey Konovalov <andreyknvl@gmail.com>
Date: Thu, 17 Dec 2026 01:30:36 +0100
X-Gm-Features: Aa3M54rXLbqhsq9a88TvgrmUuRj8dmoNaZdthNMh3fiarrPLgdiWTo23eZ6v9CU
Message-ID: <CA+fCnZeSnr4Di_0F7U-8N7ircW8SuHpS1TwLOW3CJ9Y6UEjeGg@mail.gmail.com>
Subject: Re: [PATCH v4] usb: gadget: raw_gadget: fix ep0 request leak on unbind
To: hanzhijian1991@gmail.com
Cc: Greg KH <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+d83b3c49738aea97c0e5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:25=E2=80=AFAM Greg KH <gregkh@linuxfoundation.org>=
 wrote:
>
> On Wed, Dec 02, 2026 at 07:03:02AM +0800, hanzhijian1991@gmail.com wrote:
> > From: Zhijian Han <hanzhijian1991@gmail.com>
> >
> > You're right, thanks. I re-checked the syzbot console log: it never
> > prints "failed to queue connect event", so the reproducer does not hit
> > the raw_queue_event() failure path my previous patch targeted. That
> > path is also effectively unreachable: USB_RAW_EVENT_CONNECT is the
> > first event ever queued for a freshly bound device, so
> > raw_event_queue_add() can only fail there under OOM.
>
> What is this in the changelog for?
>
> Delete this whole thing and write it on your own, no LLM at all.

Just FYI: these Raw Gadget issues (along with [1] and [2]) don't seem
to be a low-hanging fruit that an LLM can statically one-shot. Fixing
them with an LLM is feasible, but expect to spend some hours having it
set up a debugging environment and investigating/fixing. And then also
please make sure you understand the issue and the fix yourself (your
changelog for this patch looks like just an LLM response to my comment
on v3). But if the goal is to easily score some Linux kernel
contributions, you might want to try easier issues.

For reference: [1] and [2] are also related to a bind/unbind sequence
with Raw Gadget. There's also a patch for one of these other syzbot
reports [3], to which I left some comments. I suspect that a proper
patch should address all 3 reports at once (or, if they are separate
issues, explain why that is, and address them separately).

[1] https://syzkaller.appspot.com/bug?extid=3Db7534c9b380f81a3b4be
[2] https://syzkaller.appspot.com/bug?extid=3D596b59aea1a9deaaab67
[3] https://lore.kernel.org/linux-usb/20261024190758.2526-1-igorpetindev@gm=
ail.com/
