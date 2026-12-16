Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414430;
	b=sCNPTSH5ktTMff14L/dhy5IkmmI9B9pqvTKw9aKb1605UH8k2Zag1zY3yoHodKgZQqlb
	 Kf/e2b1RShvpcWBIujU7nsOIY5oyF7ttOPOgbp1ZbbTsXYCwxP5ufnLrWyshcoBY1o1zn
	 hsb7J6nDaL6X0oTM3lBF6IdYY35K+vHVpHJlE8t/v/R0giZQbM1LBgStDn0LwHRloiG/W
	 ooG2D1eDGtb6BQ9Egmv4/WwypwfijLdPqxv1hFFrrkPh8sTH9rn4OhHldix16U9/hBUlU
	 6OZ9qnSlQAAw3OSlLWkLGbGzKcxPbVqIkMSu7JSEzhQrBGraeaBkES7RhfTK1xNjq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rXl4yHapBdtyPyKMMHK1TpO4ZFeZHW8GFdQaoIM7YuY=;
	b=d8S+yFS30CMfUlTN4LAtcOQ19TsF4lVU6eRgLONxkZG5y54jswM/j9SViJQ8fS+nO02h
	 zbY/RvPVV0N+JTPFebUIxZpIym2OKCYUidx5v3mkqjtq8McvZ5XnfIxNKU+DhTTK/+4Io
	 80khHo9Dnk70DdRKzgScY05pDo4TMNst4Lz6lpHwztSI59feq2bgR5EWxDidkkllpB/Hv
	 K+JGDzBvSFuK8Y55FpKiTPF2wmbZAWT95uTt5pQfBuXU+q8hENL+l+Z6BHXcY7Ehwlo5w
	 c2jsWeKDYP+4PLEj4M3ae0OBqlQ6JCzyOvon1nK8UkBtaPayfIdB6Dgu/15GVwL02Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXU0RIRR;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8596B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8596B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXU0RIRR
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso10497795e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414429; x=1798019229; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rXl4yHapBdtyPyKMMHK1TpO4ZFeZHW8GFdQaoIM7YuY=;
        b=uXU0RIRRSCgjkkYQ2LT5/B47xPNXtEo2sWLInl7FHNUP0Q/YcUZ2KFfmNAja2IY6CY
         G/20NnWPL9NZUdI8qBDwUygU0ks2x8lt7iz7tWJTE6pyRB9mgyMtDYGk4pVzP4EnptsA
         3cYUN1yznqgVTMc2CEDMuXqca5zrdY3kKT1KL4WmkZwa13903nhbE1ftqVDUVKW3burB
         nGRW08M99QETIqDhUsme//gKj/js247FtbsGWYia2tWfB2MwLmUDJOSWk0DJ4iXprs4T
         UMZ+x6kz9yIlWKz+o1ktSFl6LX0n84mwv+w+oXhPhbp18t2nw/KOMxCaGqvZkBORIe9F
         H3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414429; x=1798019229;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXl4yHapBdtyPyKMMHK1TpO4ZFeZHW8GFdQaoIM7YuY=;
        b=A4TRvCCGHpbUSh2CeOgSqoClVSfDWkkK671KGhP2O8U6ViJXZnlNnHjCHbGOtGMnwg
         nrrpuewDw742ID/QSc1z4lSkwFxCdOQtovGfJk+JbyuOlU+d2Z2jqBfzbUQBF2NJItRo
         gqlr+2/5J9oP1KKcJL2cXOa34c0kq9gl4evWXH5D/p6FngpnmyiuT88Z5aMaF6qmCK+m
         fDnt1crVroTIJcU4tf0nkDED4u2rSZ+iMnxu0sgt3RtkS38Fh3Z6pJ6vNDzYhUPWC8Sc
         Kvp+Xfv8I96zOdBL/rGb0p14mwBM1BfXTMqWVkRB7Psfjdf4DillvpQSsZD3s2Kp8GYr
         OfpQ==
X-Forwarded-Encrypted: i=1; AL+hErHYaCD1/1RXy4W0O6LFlAuq15MCNSZp5JTMa7IiLw31BPy0nPyrHEAR9shjY7/IeWvVvo+fmChboAyCStY=@vger.kernel.org
X-Gm-Message-State: AB4q+uELolozdndWypz5DZCvcb76aNrzEWj1ldvCXPCa1P52unC4Q5eB
	zkShYZ07Cx469pnlUs95STxZdrY0J0Rs4lGiBdAgHMAnrQYXkoKE2vbz
X-Gm-Gg: AZFdTZemHUGWpTeaaEEsLAWZdujomkriGI8tlsuD9ObxZz6EOzH1+kXpx1mQEGwKbjh
	F1vP0h7F230ypogXEM1AqHGuQ/fUxq7/yhFwDRXAOTl9w0PppcXjVJLjJCz7ZRHAI0odsxGgJtt
	jUZd4FH9J0GV5bAS1emLcHtwXyHnAuJTJbsavTPOeGWSrlTUArkSMBlUGgPivKX9w392646FSFj
	HVz3Ihziy1X5Ba3LZzPss/ImAAABaNt2MzMrGBn2rvSjPAxSW0URF/GL3IwKHtdGN76r24oUijd
	wMO1vCMTkomGflKxZXNBnqC3bMTe1DgAA6xb/z6ygjFet4zTP+6ujD6saFT24F9xtES/6cv93V6
	mEBOHm3YeDoc+u6mBJ6Wo6T8hLJjGcuHmIE6Y7l2g+r7wl4yYi+vMbKQksIbaGb0KyDMHUl8ZBn
	ZHPIfgm3vesgYX5uo6ehbMN6SOObd6bqTcCUmEzrSVR3MnMrkMzdgnrtQTdrL6kv+d80b+7TsNU
	tc6OSB7iGWdLRYI2YSq2tcHD7jhtS8kBmxU1/wlC/b6RIBI++Akv42pj04h9Jsv3FAQiVVNiVat
	vHNyLT8OovnIkvGRPGr4qFqLaJbAI97gY8tzSj+D1Jht20vP8fQlSVBUxHnQ1+rEsLTaemqUevm
	IfgfSq+lDFX4=
X-Received: by 2002:a05:600c:3e0e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bd92d42571mr38583665e9.28.1797414428603;
        Wed, 16 Dec 2026 01:47:08 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm99568205e9.5.2026.12.16.01.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:47:08 -0800 (PST)
Date: Wed, 16 Dec 2026 09:47:07 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Eric Biggers <ebiggers@kernel.org>, x86@kernel.org, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, Dapeng Mi
 <dapeng1.mi@linux.intel.com>, Kan Liang <kan.liang@linux.intel.com>, Peter
 Zijlstra <peterz@infradead.org>, Jiaming Zhang <r772577952@gmail.com>
Subject: Re: [PATCH 0/4] x86/fpu: Complete the removal of
 cpu_has_xfeatures()
Message-ID: <20261216094707.66af5be6@pumpkin>
In-Reply-To: <253ac1e0-a2b5-4a99-b519-453a669bd5a8@intel.com>
References: <20261206051225.298193-1-ebiggers@kernel.org>
	<20261215224106.GA3719339@google.com>
	<83302be7-6529-4a36-a171-4120e07e3ef1@intel.com>
	<20261215230040.GB3719339@google.com>
	<253ac1e0-a2b5-4a99-b519-453a669bd5a8@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 15:58:18 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> > (I suspect it doesn't help that x86 still lacks a mailing
> > list like the other Linux architectures have...)  
> 
> I've asked, more than once. The consensus is that virtually all x86
> stuff goes to LKML itself, so folks can use lei or other tooling to find
> x86 topics.

Except that no one with a 'day job' or 'real life' even has time to
scan LKML, so low level x86 changes don't get noticed by the busy
people who might review/ack them.

David
