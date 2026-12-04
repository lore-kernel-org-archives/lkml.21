Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415577;
	b=ysGRjZQyphFA4kkljnyQYphFksNubIK9Kox2pWEPskFIce0S+y/wmrg/RPJdO3ZO0zib
	 VFEaMc+iA+AF1xcCMLvmBRo9thOhhYcT+vrpdVeZldPNHTG0lLdIQ/MnOvVoWcSbM01p4
	 y85Kq5fpZGiY6bdfrhRvNXxujh22GjsdRQYglYaV/wBoMsc6I/EwLYQ0/9zXClMAIy7OY
	 /cKqB9KlhESjTWWVXV6UfMsIR4Z32OZl992nLlOW3b9gSaIYXCyb0EJO/eRyMhz2YGenx
	 uFFi/8+NybTz//cmzGc2lYvPEbThtKvlrbIZQXZvlMbIh3dYVKxL3l1J86BAYafE+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415577;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
	b=bRwLnPS8bMo7qh/5yVcpz0lck2ACZWQQN8ggYiqiMSzKfA3RyOV/dX9FhQsqEyvPm2Oj
	 BsgWtHlR7YZG7ZIoiFDOKhHC0TbNc5f0RaY3MYEaCO29FkRKoSiuilJgmx6Yge2LVM0jt
	 1Ut7S0O6hLvoFScZ8jcmpA4nmy2scez19Xn+AAne4hqoWj0/lolWTxQxR+Tk0uZbEWRvX
	 vb3w8pDQsEipE5ws3ANHuE543eccjyHLNz5YnqbbPyWQtfXRqrZFDmewvfJ1utNoJbx5T
	 4MwgWFnPJYDFq7ewUuz2KL39zQaa0XJk+n5EiDHeVUW/NCK/8RN/J6N0qbZtNW7G6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eCWYy4PT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JIIDQUou;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E609606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E609606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eCWYy4PT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JIIDQUou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796415576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
	b=eCWYy4PTeOMwWKXsAq2N4eJJhVClb6/Sx0QBzfsFgiU0UDtIYl9uiNPdxlBp4kSdeZ0xUQ
	gdv2GVNLYXMhdQ8exzgXmZembBvGT/SW6DAxBE1nk8ZWLmNkWeuHmtabcwtIuxzGyeRHfT
	QnUvsIWVjIe76X2IjaCu4wkLvaRXeho=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-619-9ugKWkmeMpq1fmTr2ka9rQ-1; Fri, 4 Dec 2026 20:19:34 +0000
X-MC-Unique: 9ugKWkmeMpq1fmTr2ka9rQ-1
X-Mimecast-MFC-AGG-ID: 9ugKWkmeMpq1fmTr2ka9rQ_1796415573
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso11803425e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796415573; x=1797020373; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
        b=JIIDQUouDvowaklYW5pJYUhya6e9ycaRqL/UF7F0lhv4OVvi9oLt94YuqOxEWIjiVh
         ZosqeYLpRBK9kFxc8evtxwxOE+yuO7VNxWYeM/ddGqC47aEhRwGNUqnnFnQODiSDeC3q
         zeSndIehd546usagxXyLNq72fK+AboE1drZqzRtzcYxptWJ2+Sfhrdpke/ulAFHZ+/MW
         N/IQqxq2MHa3UD5STnQfYev79E4yjsRGIKDCP8uq02oYmxW3dp0ZAOJEs6qvhCSxX9ht
         VW74vciB8DEBuSs1JPmPp+2SLfSLNU607vKsl7naHQwFxOOOiSj8fXqQSQJX1a+JfiHd
         KKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415573; x=1797020373;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PoWW3AJqaZeMwRP3Zgu6RZUhxtc2964Qp3VzM/JioxM=;
        b=pllTm8ne/zg4wHfByhTgNBjTMv5kW2NLpVuHXI/6NjzjNVltTe+dUZjts/sJ8QtLQR
         GZIN72It7BhwlxG2XjsaH4SEmrt1IesX0PKZyTXFtNDz0AR833Q6nPz3XXBUfI4RCNb7
         qsHrfQgrQ7YUtJo0RiMqoe7ZaSFxSlYvz74ASCnp7qnHenZ+t5tG5YgdHiryYPyGwga+
         WTFhyrjiHv18GMIYuX2zJBrCRseyYN0SdkIu7SI5iP27JEr/Q4ZXWXUOjw4tRJhh5a31
         XOMHyY8JlAVcIpq44uLGsDUj0F+7AD0174Bs4nUHZ4gY7FI63QfhyMfzgE8sCB7mzrQ4
         rLxQ==
X-Forwarded-Encrypted: i=1; AL+hErEOThbVL/23duIQx2LnSk9DQ+5gF3UW4l5OqOBy1r4T8O4eo/k4KKuLbIf0DYkevxoixTBYCMAKv5+yFz8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aCeDp21lAvhI/doM0kKvXQbjXm9ua5WUhiM9mvMzZ+a5n1vqy
	Rmvg4gZnwBJaYnvDmPyEjzPmJBuRMInADQoLJOT3HyDjpP46eAKXEFT2PVcEirdj0Cpq1OeM/ym
	QsJDB21WGSUViQDdT3sYi55JCyAGTnSgtyMbJ7dRKlzwO2V9fvLQtUX7XFQt0hMiEtQ==
X-Gm-Gg: AZFdTZcVvjPx+aFp53BvKUpKQGU0A/b+PFCooZ7/twUdY+qH/6Kv2PTsAeoKK7Dka8w
	mJ7mTi0zn59Axdqpe9Na+i9Fg1vaEOQOoYJTwbvLR3LPG9qaBOiVTcj2T+csrat1lvuUKlMqVhm
	zofOWgb6y4D4zdFYK6j4f9L63Mef1FkuycYCiZzGPz4v8I0nmfeRzIx3L7seyC4yzh1yKAewjfi
	YXPAuX0MHgfWLh/6/td2lxBGAt/ils9ne8PVg8BiNsdNJWvifG7GdCxXSniPDWqusu7x8X32GgD
	QJ1VhIda/YU0RaoK0aYrY0v9ck3FggG0EiyqWmPigzsTOfmMhdGNhtdshZ4czftzrRx5+mXDdpD
	JsZVFShZUwPd2+Z8LrOuxraNBs6KwZHDPvdFmpZVNGX6ChpWZcnbO/zYk1+WZzXmhekuM8jEK/E
	bLdl/5zc2/Q3ZNpqv9zTLWUJvSb6bKoAMpCg==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr60664905e9.16.1796415573180;
        Fri, 04 Dec 2026 12:19:33 -0800 (PST)
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr60664695e9.16.1796415572869;
        Fri, 04 Dec 2026 12:19:32 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm7059447f8f.7.2026.12.04.12.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:19:32 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Josh
 Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd
 Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Steven
 Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, Sami
 Tolvanen <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>,
 Boqun Feng <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>, Linus Torvalds <torvalds@linuxfoundation.org>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce
 text_poke() IPIs)
In-Reply-To: <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
 <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
Date: Fri, 04 Dec 2026 21:19:30 +0100
Message-ID: <xhsmhecbwssrx.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 03/12/26 21:11, Andy Lutomirski wrote:
> Anyone want to try this?  Valentin?  This is a big project.  Also, Valentin, there is a lot in here that needs to be dealt with one way or another in any scheme that defers kernel TLB flushes or text_poke serialization.
>

Heh, I need to digest all of that; some of it sounds like what I already
had in the context_tracking version of this.

Wrt tracking deferred work, playing with the CR3 RMW sequence has made me
really appreciate having a single, unified & idempotent sequence. You don't
have to track anything, you don't have to care about nested NMIs, you just
execute the same thing every time you enter the kernel.

Yes it's expensive, but if it's limited to NOHZ_FULL CPUs then who cares.

So yeah I'm going back to fiddling with context_tracking, but it'll be a
bit different than last time.

> --Andy
