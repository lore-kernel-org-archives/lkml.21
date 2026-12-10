Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897653;
	b=U19H2UmswJsKi8P65lhZj8U88WeDdbJFVOTopBAcyqUPGRxXXDHm+O+gMEzHvAs78nGm
	 eKwl6t7FsotWXEnFOviTZ+ednOt6U+Uoi77skotnlp/PMUQ8c6W+SsxquNu02MMsyf2wt
	 QBTPTaIb2C8bkHPAwU1Xdn9hRqFqXP2JK3n4NAOG5pRy5ISVDDPvs2J6uQQ/uj0RMigQs
	 b8e/KZ2oKuOw3k2zI5rG5jxk4ud0iiN7lMJ/VoXwAyOeiJapm2lDPmd6sJARYle0Oy1hR
	 m0NIFR2t7IenRjDX2kbDKfvqEPRBjGjiz3go5ZZq52GbYTGdsbUOpjO4gV3ZddXUeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
	b=FOEEiBzocziS84LkKWcopWq1T2R4TDYYicweLblE8iK1tIjd2ccMkMGuBm7CfLimFzPx
	 O5WPUbi8j20GuxS375FwLL6eOy6kqUH90+QbDPmp0nMb0vzcSkDnaGujOmBUXqDyciAhn
	 vFcuIA8HQcIqb20GdE/U5gA2vH5yr1Y46swbqLqOIuuYTV3Gs0XOR122dPo1OUTLjUdnH
	 8hYSWq48NOXNvb0XlySrfUIUagCQejFgI0ISkyOb1nnP9jDpbFOo4pjlwjCx+NBo9Yn4O
	 /tH0dfhsHOso4BxIhQLTxnjUQxqeQJRhmCgGqDsGCTFMOY8b671jAOl0dhP+oLzlU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aC+YN+Cs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EE5606A699
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EE5606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aC+YN+Cs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1209774f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897651; x=1797502451; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
        b=aC+YN+CswTnPYZ+ggcPWl+zCQVtIID+dijRG23+Non9aVXOdrfmIBOsCUWwat2vQBq
         0i/ptj8LDadPN7j3Q4FSOG+hCsMyRMFm0rPwdXRyzmw4A10CxqRtWcmks8mJ8v9hizZ1
         jtpW2Oemmk6XDFS2de2T4yBCaIz9Mj0aUbfr3vCc0WdsfJx2eYIGc3ctwrbCXaNwZ/mF
         zZK3g1xJusNoTHCVjEPaJ+dgUe287yXx3qQueFUKFEffEitOmVAxysCgv1dCRnKC8r9z
         bA7hSy0RU6fFXPLIqWI8bew+nsOshk6/tvaMNcM+arO5Cjxr/Y3NZDGv3tTaW0wdRD9X
         mvrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897651; x=1797502451;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
        b=V9tRtvbpq+S3cEeJxVRGWzcDM3/i5lNLat5oROpbD714n2n1de8otVgtxKFclwNibB
         N/E8uq5r/UE986MDC98ztuWJx8Wmek9aeZi05enPE8vlEPPK9QOIW0CQYuwgcVecRpXs
         z/jwxrVIyxzo8qEKHbC3m93z2WFT9dCeBXyw4ogPLiPGKsHq0ZWkO2SeeITYUUcIXtQl
         gHUOyfRMr9QH6JZeImWL9Sp/4QIXl+vzjCSxmtyBgh8XdXZ+Ts5tIUnpd8cif42xjUMq
         4I7uhE54/f7V6Au/lT7scSe6vt3l2anGT21L6b7187PIVu2IpxnZVkBScij3vxemDtek
         SVlw==
X-Forwarded-Encrypted: i=1; AL+hErFAcPE81dZd5kteWJXjkIEFLYVH4wM8K285qhVC28Zz7Y9KzeQ3AEZCCwNDKI8IH0vlTEtrkCEztedByrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jkkJkcfdKGW9Y7IWia5Orwtr3d+Gm5FY+LCUP3lB/7kN7/lG7
	9REs0anxUTENzcpTJwN/b35/dv1LZHFKW8KDth0WSEtlZXkcey7SUCbImMslmdhfuyg=
X-Gm-Gg: AZFdTZdAOgNuRJKBe05tdbyn1ZNg5DHDc77FKMnagqK0/S3RbgJ65127kkRBh27+VLb
	HcP4t6wPPJMGOuGRTtIuFcSxlKbY4WWv+4V5tTzObZ0ir0F0Pl6fB+edHm8ZmEriv6a3B3QNxeG
	g1CTzBmfsgKmnt2NL8qGqx26AqD67Q2b3C2yGhLSznqMQJTBQkE5OKneIX1bpuNLE2aDzOA2HdQ
	z/1suhFyeED/zdNq42ufuqMHudGjuweemacK4f0EKKI4E0ZbOwzrxChFEszDH+7/buJJ3zi+464
	PTei0NsdeKO3QLmhpLWz+gOeJ7id0Zv4cB9XOctTCqoSb05kJMLZCk3UzDGUedkk2GWeH+8jLFH
	1oNJ7wLAfBtJ6H0BNVs7WISW+hu1LeX/tSolFrtL5xYfvDsHAX0ys33dn1K5WEznl9Z5JbITeSQ
	EqOhvIf2OV2CtV+5k/BuxWrouAmjufduOBegeBB04WISOg0RQN33Alxjeayj70gxzSGmAdBFrHG
	qEmFkPDvYEpDw6g/ERh+JBGTWgEi3AyTmBgg8hW9hBSkhH/29kp+T2FknscRtSpeaAh1iPCrEPJ
	fA7kFH0wB5PPnzLg5JoZ
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr97958265e9.14.1796897650834;
        Thu, 10 Dec 2026 02:14:10 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm12488935e9.4.2026.12.10.02.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:14:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:14:08 +0100
From: Petr Mladek <pmladek@suse.com>
To: Eliav Farber <farbere@amazon.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <axp7cB91IqWxMIeT@pathway>
References: <20261202092712.18975-1-farbere@amazon.com>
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
In-Reply-To: <20261202092712.18975-1-farbere@amazon.com>

On Wed 2026-12-02 09:27:12, Eliav Farber wrote:
> uart_port_lock() and its variants take the port lock and then spin until
> they own the nbcon console context, which synchronizes port->lock users
> against the write_atomic() callback. During a panic on another CPU the
> only acquire still allowed is a reacquire by the context that lost
> ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
> during panic"). The wrapper's acquire is not one, so it is always
> refused and the spin never ends.
> 
> A panic on another CPU only has to land between taking the port lock and
> acquiring ownership. The CPU is then left holding the port lock, and in
> the _irq and _irqsave cases with interrupts disabled, so it stops
> answering the stop IPI from panic(). Triggering a panic from a shell on
> the serial console reproduces this: a CPU enters the wrapper while the
> tty is transmitting and never leaves it. On an 8250 console the panic
> output slows to tens of milliseconds per character and never reaches the
> reboot.
> 
> Fix this by retrying with the port lock released and interrupts
> restored. __uart_port_using_nbcon() is re-tested on each attempt because
> the console can be unregistered while the lock is dropped. A caller that
> already has interrupts disabled still spins, but no longer holds the
> port lock.
> 
> This message and change were written with the help of an AI coding
> assistant. I reviewed everything, corrected a few things, and tested
> the result on arm64 hardware with an 8250 console.
> 
> Fixes: 4126f149c48b ("serial: core: Acquire nbcon context in port->lock wrapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eliav Farber <farbere@amazon.com>
> Reviewed-by: John Ogness <john.ogness@linutronix.de>

JFYI, the patch has been committed into printk/linux.git,
branch for-7.5-uart-lock-fix.

Best Regards,
Petr
