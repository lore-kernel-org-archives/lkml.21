Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613734;
	b=xYqo2zG0Z3v6RyDDjKQeoDkxckuP+N/hzIH9/6zds5Jq9br9lmC0TNHj7yyhT5qn/a1N
	 JXDbe+jvg65Alt1AgYedRFn9qD6FbZ0oQP/UlUpPGUJ1ryH25N45gjMytKsIU4dNao0Zi
	 t+DZVDzGKxUo+puq/iedqJQDzDFDPNXhRG8S8ykxsXmdN2vMN+azhSMBKlYc8u9Y4bgS1
	 WPsr2jwON258/tBbAljp9ffNHtwMQ7/ynoq0qJgUfoJ4NEIFBdxc0evI9WM35YZhRweAU
	 L8oVGcWsxXCKyyLUsWeRfsSehEnU8ogx+D5ED8I8Ave10epTDoqk3AYI6rveOZk5Hgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XXE44VhTluFZ3AE615Z8iiZstmKkaOdq/baoPDVGtBI=;
	b=e3AlxnTlJmk3XGaV8XdnKgLqegEArVTTfbzemo8ETA36zPnasnV+JVUKIOfmN5T65wyP
	 9fMkUkY5GkyObb/kp7vyqueOsrPGOtfZLSPiocvtcYcUkC3RTCyByJKkXzlT3mowSobNN
	 S6awRfCTh/2Gh1T6Nm3iGPW1mDn3yLwyQ7vjDUqZE//y6lflhfCTOSRqpTnm0y78hAnEv
	 G8Pd/n0qynMN6H4ZkKRZ7Tj1W6Qw1oao3sDSIQ4QDVHi1CzFbDOKQ2tvYywt9fWsgSPNL
	 5/JROLf04W0LiOnNjymqJyC5a+67vvcmZyg/VHnSKd1Dv47nWDum8TI4PmYck6q2fIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGX9sDHH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC68606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC68606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGX9sDHH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so21969335e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613732; x=1798218532; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XXE44VhTluFZ3AE615Z8iiZstmKkaOdq/baoPDVGtBI=;
        b=vGX9sDHH2vokA0XKvT6ts7CEbrdcnyV1R1HJlTflhHAr5TQyH/FydAn4bezALpVyvX
         FRFi5RqD1zBfY7+aBl/8yCBxIy6GAlJxe0DG0LYsagFotZjwg7sey7AmwE3SWsVnwTcr
         XYQhzXgn94zUfZQIEUcLGFi7K5vBfTsG5vyJ0+nBUbOK2xqHwNlhhbemlnjmhApfQl8s
         VHytdzcHuWqH6/3ekwFdQIlRwILv7p9hhxzxYn4DOf0WG46mBfUh9li9WHY4BGhsiBhg
         AwRfT71Zkzrft+YU9+pW/ZmTDdvLgyEfir38vOJS/yaPOAs1o3ZR7M7jDDxzqKKvkXEZ
         XrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613732; x=1798218532;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXE44VhTluFZ3AE615Z8iiZstmKkaOdq/baoPDVGtBI=;
        b=H5ORk6MVNrbZloQnV+yDcOr83dpB5QyDg9nZz4E37xdcW2SUsxMAnVFy8XF8n15B9d
         k9Miomn9VhG+J1I/Tlo4pABBJ2E5qytU6dfq46gmPlVPxLNyAWuBO5zxLavIcCboYF7F
         06Igw9KbihpcPY6SUp4z6vIBuUCE+n3x65DmQYWOZ7XXCF2JipLBoquGiystM1fKQq8O
         h0LeoPbN2F2/MM6BUvQYctXz5b5QWaUPqjSovQ7xeuMgzDeWeW5N8sgZKVaKEdLWiZZ6
         ZFaKgsc/9AKnyplIqSgdyzgYchSLG9KKqZtC4RyykDR0vZoz/KGfCvoNPA3YcOqOihS1
         XCPQ==
X-Forwarded-Encrypted: i=1; AL+hErHInuf2jq11rN0LvbHV5PpCwtuCZv8i42UuoHmo/0wL2M6aFZbIAPdMEk3t6GVC9ExfJ+RDTkSAh5x4DGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSORwWCDVSoAoNRPsEngzLT6aYpzAkne9MRjlpTKp1ubDjnbfI
	3AfJt7O1NHiATjr5SvNVAdnbZbhNZrn9Y6lF0T5E2ZfwxA6ltGRao8gp
X-Gm-Gg: AZFdTZcwOfPsXdLsbygKclC2PrQt13HglaraocuWpjPJpS45khqWEr11KRoMjRncNoi
	ALUMhWteSz6x9a2Xv+OvYk1EwhNbWHKTgT1kxkDGXllG/7IgBl320BYOy9SOUdEJbEf0lE4mw6I
	zmJi47klaDT3tiSBiwD1BPtTaBRFn7ZpRJktb5U0j7Xh3GIoH0P+ZPkcJNuxyaSsrz1YyEuxqd9
	/YyXngo8m6plHFC4EcSWBO39nScNC4tll+7ASSxx6Rl2QcmTeRNk1Yk3RFiKFtnz5kEOtdE1wcv
	7PU0YLJDu6HTc8uch1iOJtjRCm+2bDgGf3OHFcowym2wvaE14OvseERzNr+Bti+Gvu58413tdNa
	Y2stQE0nWmtuBKN9/90aoqTP2FsVkWYfFoUikwT4sl2O+0u4DvfQScQ28UWM9sDAc72uCzjZE3g
	4tlFDkHfllnID6iECh/3zoihmam5KP9aoW1fFocB7jqyKYwzIFwGw2+UsXdjPTNiZbI1+ENyOdS
	cgAjpmYsCXrQRaN2haAXu0i0hTjYOAwFYfkJ9PgMzru3KNUNrf552BiF9irEdQEjVxpGYsktONR
	szc/oJy2DPKvWaT/JVZPhcwQJuJG0L6Y5LKb5cCtXY4uhOE7bstRWaZd7EOflzkR3udUWVmzuHS
	VjsLWX2mZOAfDeDQ86SbdizNDSONZYoi7qUk2YMzdL4R0fT8DhQhKWsW/bIigFRZmi8PNtDwslp
	D5sN5tcjqPDFtfhqo227rPCPf0xVLOjXHFikQvmssx0k1Q8qCXDmzgPq3VveuTzxFp6xIBC4iI
X-Received: by 2002:a05:600c:4ec7:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bd9e0a5fa3mr114807335e9.5.1797613732004;
        Fri, 18 Dec 2026 09:08:52 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-b03a-9601-50b2-6cdf-b5da-2866.310.pool.telefonica.de. [2a02:3100:b03a:9601:50b2:6cdf:b5da:2866])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm10431875e9.2.2026.12.18.09.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:08:51 -0800 (PST)
Date: Fri, 18 Dec 2026 18:08:48 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Marco Elver <elver@google.com>, Bradley Morgan <brads@mainlining.org>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/6] kcov: Add a kcov_pause guard
Message-ID: <ayVmDm54Vfvx4oLF@gmail.com>
References: <20261107131710.89264-1-kmehltretter@gmail.com>
 <20261107131710.89264-3-kmehltretter@gmail.com>
 <CAG_fn=UdRhAuMnywwLS6siwW+gu7BueHCE_EhNr2PcJztgS-jw@mail.gmail.com>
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
In-Reply-To: <CAG_fn=UdRhAuMnywwLS6siwW+gu7BueHCE_EhNr2PcJztgS-jw@mail.gmail.com>

Hi Alexander,

On Fri, Dec 18, 2026 at 01:42:09PM +0100, Alexander Potapenko wrote:
> > +{
> > +       if (!prev_flag) {
> > +               barrier();
> > +               WRITE_ONCE(t->kcov_mode, READ_ONCE(t->kcov_mode) & ~flag);
> > +       }
> > +}
> > +
> 
> This will write kcov_mode even if coverage is disabled (because
> disabled tasks will also have prev_flag=0).
> If we have __kcov_set_flag() return a bool indicating whether this
> scope actually set the bit, we can avoid the extra writes.
> 
> __kcov_restore_flag() will then only need to clear the flag (dropping
> the prev_flag parameter), so we can rename it to __kcov_clear_flag(
> (and optionally check mode & flag inside for kcov_finish_switch()).
> 
> What do you think?

that makes sense. 

I made this change in my v6 draft. Only the guard that set KCOV_PAUSED
clears it, and kcov_finish_switch() checks KCOV_IN_CTXSW on the incoming
task before clearing it.

I also updated the timer thread name to ktimers/%u and
rebased patch 6 around the new en_flags declaration. 

Thanks for reviewing and testing!

Karl
