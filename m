Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081842;
	b=z30s+RJpgX5YVFUi4RJ/5vzmKWQEZOF0GlFCJlCvNXn509lrSnBREbHIFI+r/gWHaame
	 qmrc7nis6IsRPaQtjJ+yZg6ElsWEg8dlic1ZbQWrmrRxKB9Lo/BO9ABvPzgx/fHcyeDy5
	 RT3sr7fr2sebHIr3GnVvD3ml2ngHxKXBPXgAalmRXZ+Jp3EQLBzTBKIRw15wn/yfq+NtZ
	 94Nqvc3SV72+dfUDxHFzi4oy4xf7GMHvMIP/5HpEtweGGCn5xNyVlY6Z0dP7RzP9HqKvL
	 sCSpjKNybWrL9c+BH0+HyYME9O5CPtA+lLeqyB2oDLU/XWt84QC9PqSqoV27dDEEVQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
	b=f2EGvJA7K7xBf0GP3kteXI5+HlWXG8tHOs9qAgPYigR2B/p/NJPVRcrwwyNiBUIuYcgs
	 0MrkjzJh2Tc4Thxusp27o/LQROpcbH6pTKBdSjtEvVXA0Xk3O7jkk/KGOg7wJ9d0asNMt
	 X7f2RXZht0EzboZYslfdjlJCvJmEsXwfuoADFpIUen1Bi4P79p8VKxjpptsP9ZqRY7Q12
	 RyKsJvGjeml2VeNzOa7SLa1gYg3B8qaO6LTmTa0T4vS0Blvnhri+KHFx0aeqaoPU1efRt
	 nlHnae9WYkJW1XqruTdkjmRzkcb4bpNS2JnA37Kgd+OsVZYI2JKBUihQm9bQEU7tZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94F2606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94F2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLbFIqWI
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b271e573adso817717b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081841; x=1797686641; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=NLbFIqWIjQ8xaXZ5FtbP3hwnW2rbMGdhQgeiV1Im/Jz5VYyXYWWTl+HwFHVrcwZP1H
         vPqRMjxmm+rAfXmLAfK9igVtPHJkvMN8vQ7giKoXIgv23Q2kJFlg+28WQDtb4H+FEH+V
         lB8ty1UTYmxy23y4tEH5QINQrzeEzz1omSdCrOfVciayXN0O2t6ix7zyIf5jklGM7ogr
         StNh5fr6mqlZ4+wa3CaqZoxjF3LRUNx9DI4MHE5g+K2W/3jUm3hc2SqcKitgsHmQ2Pv+
         cLLQf/GqRysI1ZdAQhKAtQ59fGUg0WgDfbeLtV0l477LNiehy5WFpVdiO4k8waNhpJ7Z
         w94g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081841; x=1797686641;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9t5fP0bKshdfOW+GSCUmpZpG2wB6cS4pW1TTGmnOt/8=;
        b=l+hC9mBHmqDRaRIG4dtqFhrZvyAZDIaW453ol8qrEW+AlkoMRX1xzyiaMxeSZ2JyB9
         yhPHMoh8o+M7YO5sWKEWUU+SrcDgeSRWUROEnOHPxZySlqVWkoZ9PYDXQzLFZ5AA0i3q
         yXkZ1aKDaKnnhwbQnBRJOBUJveKG5xxBqPKS038JShgX9r7U3To2XaN45Sq89Pm5CSN0
         EL2dbl5ZnmPw779/y3qJsQEUZIScpUxEfBwB4txAjA1rpBSKjhVNpMHq73OxCi4OUMJs
         Lr3kVIrYaKBU8QYE9dmF6hXmrqTXfg6eE1xOTGh1HBkfuuFlNr5LFuwAOZADv65gS3I7
         WYHA==
X-Forwarded-Encrypted: i=1; AL+hErGHDDNYfTTnzXwK9MsVQwZpTas9m0KiT3znDEEF1pAq53cx4Z0uDgtKwBTXLnGcX9+bB1/GOWkab7fRzv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQaPq0W3Q6Mpp1Oz7QSe/xMvR+XrspOykGyTpVrbxedmNMolYa
	xHCsM3oxnBdSTBTrz5bT20U2fMrZM6jo0q1HPcxZRVmYuxq4dmhNJE7x
X-Gm-Gg: AZFdTZe0zSZmtQ9hPQLHUlnLnEpcWYz1jiNqE8PNHL52b04P0YpOcwPpsHzim5Wsj0L
	SYd1BslEhWm7qsgRY5iKcuHV90h+8w23JrMxxankBKUqmaJnAptVgRaAFdfXCes3uI63rT146wz
	nWnKWevkFQotVBvmEuBvlLILNxqQm4qV0YUa0ByjvFdkoHrayUvwkvDEQWZRcxlEjo7SGZS6IvB
	4ZaZ/OXnEOZ7Xz5TPYfGM8ChVn8cMicO+aokNYbtBJeNt+MgjA2tzF7qQBuRgvh1u0Bts49HK0+
	hduMP8xt8D8FI0lrfRU9ROh2QOyb7+sR3jkzM7fiVRRL7EoKV7Q0x8QVZqArwVYlz9Co0MEC9Ns
	MqrCiHecGfOQw0Yc+v0403cLN2KLslTC4URINjgL4YgEo3oVrrWts69hY4MojAtDVSd22RiUm2r
	Xi4uKK6d+Pd3+tMrocOgSVzprbNpqPAeKQjt1lC12oegSFOkDCJNAG492kKdA/VZD6jorsXf0lu
	OLdxFmEaZJqAWbO+MYqNY9M2kpTcfBoSqUNCYAc+kSSVWxK9LqUlu/DdrLkargcUq5LXeIhEUpX
	kPQihFSRsuxCMdAhYb6BiHXLd8ZTVOh6b7a0bPbtN5L0RQH2TUwTbmuNjCAkskM/knzUY0rI6mf
	dUUD9c8KKAbEDMBX/Q26pxLfLl/ClBThpHrSSiM1hWBs/QZnkODVpEA1H
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr698302b3a.58.1797081841298;
        Sat, 12 Dec 2026 05:24:01 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:24:00 -0800 (PST)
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
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB
 events per connector
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-4-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-4-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174101.96393.7071592579081158475.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:23 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 22ffc13c49df..6a9d50c1c11f 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -329,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> [ ... skip 69 lines ... ]
> - * USB event is necessary for enabling altmode, the event should follow
> - * UCSI event, if not after timeout(this notify may be disabled somehow),
> - * then force to enable altmode.
> - */
> -static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
> +static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec, unsigned int num)

You removed the note. Please add another short note for why we need
a fallback.

> [ ... skip 10 lines ... ]
> -		gaokun_ucsi_usb_notify_ind(uec, idx);
> -	}
> +	guard(mutex)(&uec->usb_lock);
> +	port = &uec->ports[num - 1];
> +	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
> +	port->usb_fallback_pending = true;

If the port is already in queue, should we refresh/stack the ddl for
the same port? We need one usb event only, then the fallback is
retired.

A little explaination:
We need to enable PAN notifications, as in
pmic_glink_altmode_enable_worker(). A single USB event confirms they
are enabled, so the fallback is no longer needed. The default pin
assignment works for ordinary USB devices, but notifications tell us
when to configure the mux (the QMP combo PHY). The EC appears to
enable notifications at boot, but the DSDT exposes no enable sequence.

-- 
Best wishes,
Pengyu

