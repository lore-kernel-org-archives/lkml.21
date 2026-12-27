Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798379364;
	b=Qz7EVnc6jRt/hbFeVBpLhfZ2uWodoQyiPEcx1H9XGuYN4bM103ABurA8ZfcwvmeIRQD0
	 02AKo11a4GzyivFLaQmAQlBZYdRJlpjPWXj1bG1Q/y41WWH+P5NufsigV5P3cvgLeRkLT
	 W+xQ8TgRjolSxXf2yn8LjwPwJTrnLru2MaYqVeQVgR1mlcdHb26syhal9QdmU0q/4yIlJ
	 SGv9KxyBxrFD+Ql1/v6/Y+xxE/HMf2u8Ff2TesxhIgH7ciYduQpGuEYkJ/yyoLE1PQWv7
	 lOUVeV08n0UkhBeNTt+qSVFFjEwlmRRLg6gsGPM9+fK+2nar4aDtH3+E4QwIV04gj9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
	b=CTFK4YqRM6wUYfccjOobRBm92GMT3R5qSadsPpSQ7TyQdmT0wnwI/jivzqf5efScXyRg
	 SOcZa9q7ZW35p5/JUhL+OuCz1kZ4kBI0bvq4DwR0s5RjNueZuE2y/Kr0d2hLMDfJr2SpM
	 ErREs2Eodxi1ERPg6nfrZ6zD14km1HVkXI7NpWXtx4hZkaLFAIui0e81fFMdLgugaVtpH
	 oscWUX8oluRoYrJxX8S7gqgrnk0IZH4kl1LLay2aEU3ro4y9kjVG99dtvIMzQD7H4/EaM
	 wNcB6sd6EafgtgSGuL2IpJ0Tw6eZJBBryWGDmIvRl+IWGbutsBEfzvR36V78Cl7hOmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDhcOMI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD4A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzDhcOMI
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8fc7740fcso39488807b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798379363; cv=none;
        d=google.com; s=arc-20260327;
        b=IGJDSFQJIlILByogxBeJaWxNFUvPrIsP4xl0gIfFu52Cq978/p09TK1kP+R5Vna6gC
         ak3mWkW7VLdoC7JZlsbMyVQXghzNVBDLMgIN25RrAUzpHb9jExdNn0+GRbFKUAjJfnzC
         +nwibnTqUhNvP3RFSHpRAlCzAEtcBlrnaXpuCRiVrPSv0GGI3qoVv/iWNrxB9Sob/jz3
         fYd0KFE8tgC+GD1mk4F75DeiCtok2pMDQMtaasDeHLfvAP1yvR4N7/kKh3pzFT9RNBMi
         F4VjOdlXgLbZgqqgMrzn2aCgcAWhr4flOG/kdhfxmx3wgmb4DRihl+OKUjNDlGdYXooe
         H8sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
        fh=zHwW38D+OE9UZBpTZDh5vqyiV39G9s7LZw2tcc3eYls=;
        b=iRSo2qEfnZQ8h7zJ3B3qV7O4Cr7OBz9OYWKh7obp1NPwcDDVkCLx+WK5nU8TEL+BBW
         hr4wX59Mx4YznoqsHL2/zBOiw2WtAelhr4cFkvomWYTp/lrjxSxaOkyBDNvKfTfhMX4D
         vGmac7jVxj2i0EpKLHV5h9Xp4R6eUlhWlLfW179kIaokS7F0mw7YInya8uvh1R+HHXcN
         jy9z4gmJWFLwuntuJT44oIvOf1iQeZglAOeq1G+IpcrVF2quQ3cQVxt420asmGvCRHvt
         5jtbJXYaVTk6o2s9dgTP+/+goOkEu5WyxR4xTU7iv1PHSo7ywoGxDwDD6N08lSGqOf45
         sgkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379363; x=1798984163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
        b=uzDhcOMIcyxXew8ZcgtDdg5qbQwTHVS5g6G3tzQKeZ0Ph5RVmAP90z/SXcVx4sZOKf
         lnLyFEJNWYCt4oUAV0uFg4tNR/5JMfN5SF+kp8QBzOcPTW59PW2UqCKPf7J0OqXw6+71
         bhTEQJYt1kmS/enyUcRlNPsNrufNJzRHJPL4WlTtDN/yvJvgMPuzr9uZinj683/UBbxC
         hYBa1B167/6joxhVby0Hlh06dBQZ9jlz8Z1S3RD6uhYQQdGN3fAzrJoHjEj4NUnzMKIc
         TkSjH7dhVd9GKUPn8mz55VunTQlVXX894wHkTRs6tUZwL/NzBeKEBQwlGt5sXMi22Mir
         WrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379363; x=1798984163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Li3pe5Jlb2VV6jZzR42zrrfvzaEuDlteRBIkVHeu+M=;
        b=P7d+aPWvzyfrt7fzMuO8IMubv0VCCsPIC6RAq+LsNQVixPzc+DwMhwbvHsRhl4UhbT
         f44ayvx7+GkENaBuEFpzRtFA6yLl4YoCq3waoj5gUofRfvTnc2O2rcGs7oEMtcGT1Iy0
         f/BoQaTj/N/0xW+mRwacKzzO+o1WuXlS8vWu42a9F2pKPzewu6pFH98JSnluJn2yOKFk
         +9SIQjdCnCcQTEoJEb5MK7vmZVi6ZbtzGf3+uqmIHUuU1w91alrs+s8ymRC6ZYI6dfPJ
         6uVWGLM5ZskGAlua7IyqVpBZRnVSF54cu4xedMoYsRK0vMTveb0y5tYFuI8bWObiU9QB
         n9wg==
X-Forwarded-Encrypted: i=1; AL+hErEpUCFvvESQ2jy4vq6HqQ/WUl6tdmZWv4Mg38mYTEFTa23xJm0LDy5Nh6/PXYs27d6yBb8gWqZ/1biROyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRnnqzB94R33HyoUl+M5JUziuVjbpwxNWJpNQDmcg1tnQMJWTA
	xlaiexKdPTheoCiED6H1gSuLxpzdLqzw72DXOzpjIiFUufJKPezqjhLJBvqrxIwINOlGbQwVWPs
	bFP2iasKfD71Vh2BIlqVmS9m2Rytj0yE=
X-Gm-Gg: AZFdTZcXrQhjik218L9kgQIOpl08JrJCAYc1x9P4FSYe5h1n1FXZge3kI4VUSNeqwht
	hhplUY6ZxHddsaVJJizQWf8PKpoC/tUoSLS4S5fXUBojzLnxgq7dBqj1G7gK0BYJpseEyqfw3TF
	o2NhlNAzXq1lGp+KEuj2+gKlEOtv7dCJx39qf+YLwR587BrcrlCFaOZEoHjY1yJR8qC1tUlIJMw
	mxE65UEtewPTn9gCW4pwQ0Ctmzmfi9Plx5MjKesii/Latu71ZuWsv442Z3SIW5rlQLl0lzm1XD6
	7yf6gtVxeQYzCtwQBHO7WqeVZWm7ZT9/Qi6LmPPY9/S+OewZxybUfBDviiiXyM47St5JKgPCWUw
	bGmkJ6LPZheCVXuOsKBn+Ytvcbp3cdgrRtDJkLX2Fw5CRODG4PdKB8XLIbUdL
X-Received: by 2002:a05:690c:c4e8:b0:8b9:45d8:e0c5 with SMTP id
 00721157ae682-8b945d8eaedmr22170397b3.30.1798379363076; Sun, 27 Dec 2026
 05:49:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179837705111.4844.8443341294002002759@gmail.com> <2026122749-girdle-recolor-6560@gregkh>
In-Reply-To: <2026122749-girdle-recolor-6560@gregkh>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Sun, 27 Dec 2026 21:49:09 +0800
X-Gm-Features: Aa3M54pml38wgCBdO25M3whqySiKyLEblH-GVDDEAuyk4e6XoNhIp5gj3qqCE_o
Message-ID: <CAOhL8paZpTX62Tjrio0yE2PXkfkSsXK8x9V=Z0izGa-_Zb7SKA@mail.gmail.com>
Subject: Re: [PATCH v2] USB: serial: kobil_sct: serialize interrupt OUT writes asynchronously
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Understood, apologies for the noise and for rushing v2. I'll drop this
patch since I don't have real KOBIL hardware to test on, and I'll slow
down and respect the 1 patch/week limit going forward.

Thanks,
Taiqi

On Sun, Dec 27, 2026 at 9:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Sun, Dec 27, 2026 at 09:10:51PM +0800, Taiqi Ding wrote:
> > kobil_write() submits port->interrupt_out_urb in a loop separated only
> > by msleep(24) and returns immediately after submitting the final chunk,
> > while kobil_write_int_callback() is an empty stub. In addition,
> > priv->buf, priv->filled, priv->cur_pos, and port->interrupt_out_urb are
> > not serialized across concurrent writers.
> >
> > If the previous interrupt OUT URB is still active (for example, on a
> > slow or NAKing device, when bInterval exceeds 24 ms, or across
> > consecutive writes), kobil_write() overwrites the active transfer buffe=
r
> > and resubmits port->interrupt_out_urb, triggering the "URB submitted
> > while active" warning in usb_submit_urb().
> >
> > Convert write handling to a non-sleeping delayed_work state machine
> > protected by port->lock:
> >
> > - kobil_write() only validates state, appends to priv->buf, and
> >   schedules write_work once a complete APDU block is buffered, returnin=
g
> >   0 when a write is already in progress. It never sleeps and keeps debu=
g
> >   logging outside port->lock.
> > - kobil_write_work() runs in process context, stops and later restarts
> >   port->interrupt_in_urb for half-duplex adapters (Adapter B/K), copies
> >   one chunk up to port->interrupt_out_size (skipping invalid <=3D 0 siz=
es),
> >   and submits port->interrupt_out_urb with GFP_NOIO.
> > - kobil_write_int_callback() advances to the next chunk after the
> >   existing 24 ms delay or finishes immediately on completion/error,
> >   aborting remaining chunks and avoiding read URB restarts on teardown
> >   errors (-ENOENT, -ECONNRESET, -ESHUTDOWN, -EPERM, -ENODEV,
> >   -EHOSTUNREACH).
> > - kobil_close() marks the port closed under port->lock, poisons both
> >   interrupt URBs, cancels write_work synchronously, resets write state,
> >   and unpoisons the URBs so late writers or callbacks cannot leave an
> >   active URB on a closed port.
> > - kobil_port_remove() clears driver data and marks the port closed unde=
r
> >   port->lock before cancelling write_work and freeing priv, preventing
> >   use-after-free when concurrent ldisc writers race with disconnect.
> > - kobil_write_room() reports remaining buffer space only while open and
> >   idle.
> >
> > Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/all/93f47100-892a-4cc2-ba5f-8c10e26dbf0=
8@mail.kernel.org/T/
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> > ---
> > Changes in v2:
> > - Replace the per-port mutex and wait_for_completion_timeout() with a
> >   non-sleeping delayed_work state machine protected by port->lock so
> >   kobil_write() never sleeps in atomic or console contexts and does not
> >   stall uninterruptibly per chunk.
> > - Clear port drvdata and priv->open under port->lock before calling
> >   cancel_delayed_work_sync() and kfree(priv) in kobil_port_remove(),
> >   avoiding mutex destruction and use-after-free on disconnect races.
> > - Poison both interrupt URBs and cancel write_work in kobil_close(),
> >   and expand the teardown error filter (-EPERM, -ENODEV, -EHOSTUNREACH)
> >   so late writers or callbacks cannot restart interrupt_in_urb on a
> >   closed port.
> > - Move debug logging outside port->lock and update kobil_write_room()
> >   to reflect buffer availability while idle.
>
> Please slow down and do not send patches so quickly, and again, test
> this on a real device.  Make this 1 patch a week at most.
>
> greg k-h
