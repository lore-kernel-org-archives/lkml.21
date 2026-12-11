Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986345;
	b=jsH7EvPl2IvoaKscy1BVHPWOO8gUX05464mjiAJusLDqKlr9v+r9cSWe1UtJwxEGDCB1
	 +8l+q8Tf2Sgk6QzfFTQWIivpsh+4V6m79AMvJNDpLxY9J54WZFMtQs/RsUsPvo0/A6mXO
	 N5iDwFjqUXebIPLklnfEQirUztQezc6O9LO73qKJHE1Rs9i0nhcS1Qhxyoc16I10oq+yK
	 PMU+UhqYpQ+O5sM2NUwmjZPj2sYug/wfhu9GsfjxfEyjzFufOtYWVf0rknccFMCuZlGbU
	 /5m2BUCTnX92kVDdH8dJfc5b2yHER09QYXAJGrYkL6zXfY7P5oYlqqi97mOSrdpnqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
	b=TI7WrlTWPUDuU4AwzfaB86/BdFxnaDMh4bdZ52xuECx+Rui4tyHq8zdTw+PTwxMV/rSv
	 KM3qbrdH1f++GhZvNEgPCvct2aRjgD3ufvxUPOeinjSWm5lGG3+OOKs2pEti40V18xZiS
	 lnaurDCMg/Is4t2OuH3cGCt0OzQ+3twrzSZGFAtOULyCb0ZHFO3cGj49u3oh3jqRB+xjR
	 fnr9viU7Au83JoXBcqRGbjkdZZHGfzE2zu6747ek3Wyf061CwJ0IJYvLq6HmTKhmW+dhO
	 jBYzal0afmhWBfFguq7fTVRS1BTtMw3RaLvfeVUwkFtyNBGeZkGQFzrCmI62Iqp6bQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hJ1V0dRI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B76606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hJ1V0dRI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so9192165e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796986343; x=1797591143; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
        b=hJ1V0dRIGbsPXCp3+n5azdM72xM1du0Bmt94IpAXok63g94SbwyIhFy2HMxzmhxpDt
         6OwPXV0cVBtFn/2dx24niPEstK6w4+Bihu9B7M1B1qNpO0WPDzZlviUZmVh25e9ETKhY
         caWT/Jwyc7lR56JiBMOGv9CIxFXL3NGXwpdoF8cQyWibLk9K9Ix8rSjTug+D7iZCKTOo
         cAXObPA7siPRKRaoJdnoRM/cS9VdY9Qxi2Xw3BhDJmkcgXvwPPt1B12koY2Bd8Q4L4YF
         TypSQ7EbtzjkSmLyOVWNxKNX/pzMs1hcIusdTZ0v1RR5i6/p2/IpVgC9lYLSB+5kPzv1
         2hYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986343; x=1797591143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
        b=hNc9eglrm+89n6yc0RgGEgPZ0j+QCA9qnWgVNPQgDb9CtBVZsdFdD7bFT69BIAYlpc
         IM2Voze6NPHQ9NO/e3cmHaHt8q95rj8CyXiFgXf1kuT5Unb7SHxs0Xm0tws5zdKhvIyY
         xFON/o6OJfbdyUcX1wmhCGDPfysai51VDfO7KoiRDMG5wwRJo1q4S55WD4q7ZpBPDnP4
         5LXOEnjGMTXENAsvO7Z7jHxTfMyz8brnxt8+CJyich4PNZcDV3AtFIx26kd0UGCUi5Nx
         6oLD8kf4fYowo9cNLeCvREZ6m3ZyB2d+0INQS2iC3dM+7OIwvaOv7JmLQTbhjYjhmOR5
         Hsiw==
X-Forwarded-Encrypted: i=1; AL+hErHw/icoC33EE/p1uKQQEacmCMEZrj1IR1CrE2ZJqqt0xfFb6V0fj6Pobe/N7E0CqA1pazZm81U1XXsOO7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t3ygSnhoE5HTwK/kayGpRzcCXm40kpS8zaG6NqYqgO8hkMYaJ
	IhzOYc+B3rK30gdK1lmwhqbWFJoFWVLGDCPK10pdYK/Tgn+FeFv7k9Ua9fkro7lgEDxI
X-Gm-Gg: AZFdTZc6NifAjilW7NAlxO4j8xYh1mCegPZm22HtTcmNLXi9rI9OpEiZqZWfEBcv2nA
	Vw1gBSeLJwL8XGys09G5wtqbkqseEZ5sqQcj07xyb/iR5ts0khEw1iCsDktfhDYGqGvLD7XT/Wy
	rtoIZXfgYx/ahttDVZDNkj+fe3nLzU+jiiyJHA9wC//qTQTNNx6YustVJ6CpdT25zNjaCswZPFo
	f0MWnxFXuEuKmPnNgiUB8d1w3islUIobsuX7FKFkFKzftzT1qLRiZ1gIbiT39lkWbuhLJC1aF7t
	25CLkxInOtVpLHivzJbN+d4w/qsLOvqxkkgUwbvgIPAhBi9wnB6IV+zAxK1FYN49YaybNQ/VGiO
	pFJlpVER5ZcdHqX6DfgHs6igMEWItjh2iJq7BI4HDC9l/jRTbvPTUzoH3HML9A60yW9p5sn4BmR
	ZleKLW5Gz99oKKQLsyCmbQ9XroTazAeklcv5jDBNThysOWusaLkWvYmK/wXVsZJazDx7im7SGMa
	OZdUAb9G7Cn5gs//7cvnWVXJM3+2KkbOkZBnIMc4tQgb26zCAe3kaZIvTRkFvJ8WBFnw1RQeLOo
	c++7yksnjImwHwzJQUBWnHDczohFP1aIB5IrJYbc/yhgLbnJ9Ko5HGEtZb0F/B1SmsoLYpexXIz
	JF+uhTIEE
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id 5b1f17b1804b1-4bc27a1b873mr41666805e9.21.1796986342783;
        Fri, 11 Dec 2026 02:52:22 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm4819185f8f.10.2026.12.11.02.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:52:22 -0800 (PST)
Message-ID: <a87d1424d9dbca5cf586cafb5a24d2ea3003bc2a.camel@amutable.com>
Subject: Re: [PATCH 1/2] proc: restrict access to /proc/<pid>/timers
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Hungyu Lin <dennylin0707@gmail.com>, Christian Brauner
 <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jann Horn <jannh@google.com>,
  Alexey Dobriyan <adobriyan@gmail.com>, Oleg Nesterov <oleg@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Jan Kara	 <jack@suse.cz>, Paul Moore
 <paul@paul-moore.com>, Chen Linxuan <me@black-desk.cn>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev
Date: Fri, 11 Dec 2026 11:52:20 +0100
In-Reply-To: <20261210233538.29552-2-dennylin0707@gmail.com>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
	 <20261210233538.29552-2-dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 23:35 +0000, Hungyu Lin wrote:
> /proc/<pid>/timers is mode 0444. For each POSIX timer of the task it
> prints the sigev_value as a raw pointer.
>=20
> glibc passes a pointer to a struct it allocated with malloc() as the
> sigev_value of a SIGEV_THREAD timer. So any user can read heap
> addresses
> of tasks that belong to other users. The heap is also shown in
> /proc/<pid>/maps, but that file can only be read after a ptrace
> access
> check.
>=20
> Commit ba3edf1f770e ("proc: show si_ptr in /proc/<pid>/timers without
> hashing") already asked whether the file should be readable by
> everybody.
>=20
> Make it readable by the owner of the task only.

Hey Hungyu,

>=20
> Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Please CC criu@lists.linux.dev lists too, if CONFIG_CHECKPOINT_RESTORE
uAPIs are affected, because changes like this can break things.
Especially, if you also want to land it to stable ;-)

On my side, I did a quick verification that:
./test/zdtm.py run -t zdtm/static/timers --user -f h --rootless

still works for me with this applied. So:

Tested-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/proc/base.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/proc/base.c b/fs/proc/base.c
> index dc3c58478116..91cf64730b15 100644
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -3555,7 +3555,7 @@ static const struct pid_entry tgid_base_stuff[]
> =3D {
> =C2=A0	REG("setgroups",=C2=A0 S_IRUGO|S_IWUSR,
> proc_setgroups_operations),
> =C2=A0#endif
> =C2=A0#if defined(CONFIG_CHECKPOINT_RESTORE) &&
> defined(CONFIG_POSIX_TIMERS)
> -	REG("timers",	=C2=A0 S_IRUGO, proc_timers_operations),
> +	REG("timers",	=C2=A0 S_IRUSR, proc_timers_operations),
> =C2=A0#endif
> =C2=A0	REG("timerslack_ns", S_IRUGO|S_IWUGO,
> proc_pid_set_timerslack_ns_operations),
> =C2=A0#ifdef CONFIG_LIVEPATCH
