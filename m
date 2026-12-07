Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656166;
	b=a0mvkjHTqvCvSXt8GxJhawG7nadMz/s8vi6q80dS/OAzJgr0XGMMZacJkYS/0m81BXpw
	 IV+trMncHRayJKhPqb6yAPrMnvwKyETYwEMifE0YDp3iMBNIjQmn5jmuDqKwNO/wqDRMh
	 2QYlT/DnxNI/J1vgJbhajx/IQdbXjIdYp69gSfS2n5enEWAbYIySZpQ/sYGidLOmI7+bq
	 6noWr4N+vZtGX33Pzlb1DWOwgXpQrw03djorsxh0NW6HAKQx8XCSMgf4hsbrBYus95x4e
	 TEc7TMX1579QxjVLGrml0VhEI4BsmTF5CIMTPVZyeLkS1putzMknoVs2fMjrwdr/vAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656166;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=a59+FhUmKELuezoehO1SWRRY3I0dd+zNIqlyHMYK3pI=;
	b=W/zllonwYTTlNJlInn6e7TS6Zta7d6NUjnBZU7VA40qYxVt4tyoBq7m6iakVq4WGioFc
	 /upsw5LgP5m7fD9vdG59v9sqLw2TiNjarMPyLqpPXQ99iSVyc7hiFD0VJ4T0VGoiS+zXn
	 2/WWbnmWL6EICQ9u6y+1m//5qXSBoeiNjezF/cXTx2NjIn97UrxPb4L1bITOuRzikz13m
	 cDidxdN4cmsHOWopPDtDHS4cmXxTot/d3F7jZQZ51XIDQuOeLhvFYXEB1lku65O+sctEm
	 VlP1eiggU1fVUF1OiNfNMtiNCRChhfyM9TrKOTi8YyWoMl0cR0wjwV/MsaBclxCXe1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WR5uUE7a;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OWV8iXQY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6CD60A2612;
	Mon,  7 Dec 2026 15:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6CD60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WR5uUE7a;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OWV8iXQY
Date: Mon, 7 Dec 2026 16:09:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796656152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a59+FhUmKELuezoehO1SWRRY3I0dd+zNIqlyHMYK3pI=;
	b=WR5uUE7aOLCL2Qs39yluQA83wBaK6BBnVa+gv+FF3peTpTtD63cEey2BgSEPK6E7ANHPqA
	5wsQTivIVrAGY40kil1iFG0vi/ODepKOQ8rR+1LUM/tSvdWktYS9wg1je5hAvppXZNc/HI
	T5kP5l4V8iEIRXqUcD5s86+HWTUmVg5xYDUwowA/tHnb4iRitxbrGpqB2UTE1GNrT6d7pz
	Xod4CE7IqnNKAJhyGmDa4thtnLL9m49N9uRWgn/EjuJt5Koo9bcqKzF/SpihG8txuA+6rr
	HW36/X/JOYlq6LyUbOZjSWRc37BJA6AucC7tgS0Gok/yI/g0JSmIgXsE+saR2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796656152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a59+FhUmKELuezoehO1SWRRY3I0dd+zNIqlyHMYK3pI=;
	b=OWV8iXQYRgkTGzUZg6lqPUFTWIMf0BHvCBGtao+wYmaSDoQcWkVm9BPqK7zXt17iSC+N5l
	yKdlnYwvstqZMoBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Zixin Wang <w1355457260@gmail.com>, frederic@kernel.org
Cc: linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	darwi@linutronix.de, john.ogness@linutronix.de,
	clrkwllms@kernel.org, rostedt@goodmis.org, corbet@lwn.net,
	wagi@monom.org, atomlin@atomlin.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <20261207150911.A7BiMx-P@linutronix.de>
References: <20261201092418.804018-1-w1355457260@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201092418.804018-1-w1355457260@gmail.com>

This looks okay to me.

Frederick, any comment from your side?

On 2026-12-01 09:24:18 [+0000], Zixin Wang wrote:
> Runtime tuning options such as C-state limits, EFI runtime services,
> CPU isolation, RCU callback offloading, and interrupt affinity are not
> kernel configuration options.  Move them out of the configuration guide
> into a separate real-time runtime tuning guide, so the configuration
> guide stays focused on Kconfig options.
> 
> Keep the existing configuration section anchors in place and link to the
> new guide from the relevant configuration options.  This preserves the
> documentation links generated by kconfig-checker.
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=220633
> Link: https://github.com/elisa-tech/wg-aerospace/issues/222
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
