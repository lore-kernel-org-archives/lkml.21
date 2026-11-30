Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032429;
	b=QZC+kbNueT0bCWaK9ccLLc+ApougqgwlDfAXQS9dAzgGlgc1vefHBhDjGPYnrgxolpNc
	 VF+F3aq2RPnbsW80qiyvC+YQ3nImNClHp8Ikfv35CG25WrYiz+YDIBLxJ4lRKmo9Fzjxa
	 w8Qbxw1AyJUAEtmgcyD2pHhnDFYHRb9m+22Lml+mWsHWFW7JsioVAs151PyivnERLD+tR
	 TJ5A9WKLtdhK7EpdDzUwZwYBRtmKywDU4aJHG7lM24kjLw7mOcArR5PRW513UwQ797PaX
	 BRqQQ16JMDocqT/wBY6NqsYxZzLTRfFKyW/eDHXptZrIk3xB3evqFxGx+Mk9qPIwHGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=Os/qUCSiJPu1/cgd5JTILo0qXT7u2ndYROX2KbdPhE9gVG8jIrZndgoVcVz/26K2L4Py
	 FWsujFOTZLfvOObZ5yvqjPoGQ8VdHU8kfdiH2IbUaltDLJPT7PZUzkNN0Wg8F7s920o+9
	 NAzwbbVvJNJ1eYJh1Z49qiuTZd0Hk7fQ+hcRtctCekoBgMBBtQH4GZugYK7O8awVNLgu7
	 m2z4wKQgIddDs4kLWCC0Owt953qqLVXA5ehzO5ycYyyqZ+3COvyvFL/Pdu7QRVn2oWVlV
	 Onnh6CR+j4IdhnQ9KHifUZ10T5aTpbPFqUE2QXr/oPZFtekpp2yYOJfv7gILWs25XMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNGYYh5r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3307A606A682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3307A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNGYYh5r
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a194350so572209466b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:53:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032427; cv=none;
        d=google.com; s=arc-20260327;
        b=ko2e3GQqeTtKm/y5vc4szvU5K7R6UsKKiUQwKXxg7hiixY0offoYHxSxkhZBEOaQ1H
         niK0h6Gp9bULUfX3WadftMli5TGPJG3Hcv/ibfZkzRlv31+BCLC95rcOHdblvht+onsc
         D2/xN236u5dpXJ3GAnW2bO5TqGtxAehLPdiCAQFUiyD9jcdq4fn7mtG5dBJz6pZaOkiw
         oRDEOwND8FCOvMEiwrmzZQmoXBgxEpTWv3xI7mceRRRu663Bp6+bfVF4/B9J2sgYzzzx
         Dooi31jW8RUCZESXJ9yCA3VUW2Ikeaw97Q60N55t0PCMdtddNygRTB2RQPw8aU9FWvET
         vAkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=fOkJaBJOh3pUXBP5oVq7xDxfxzrWbS9WgW9yQSdE6JE=;
        b=fjTzuu4rQ6OoEed0AWd1nbaSGEXABNsToh8Xrln3SGt/RbAhXsPKXV9VbqBYgj9Ums
         76Let5yJYExcwk7hfD5ZzwwS8blfWpcJilHlWQs3XvrWuI+NjyBiGVmtGrU6x3MlZByB
         iby1YhSBoFUM45Nk/EQpp0L5Dxo8aernvQgtNqf1DzBraf3vHEZmINifATt/WisD7vKw
         5XYUj3CauTqBL1PEoBRbi1UUzJkka/9JiR0VoMcKVGASvHURZDmLDZoz9p/r9JSyv0Y8
         asQaXlduuEOLvIALpZH/wa26uueYAeza2pFwsM25e8h06Ckpofw5T9vImJLZxvxQPerC
         5T4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032427; x=1796637227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=CNGYYh5rd5bK50exzlEvYEVOdkxz2T8Isfws4Sj+YeqzrwQMMy3nEJtZA5hcgy9kVG
         0QmMNRldDozQ4TlOaSFvpl7Cd+t8Ss3b5+aMGObYM701tojuTRcyr6eUEGWcd0yiH4fz
         3RWrHgD6+d8lH3MrfVheo0E5HtGzZpzAp1LF1TLFNMFINzxbcwLCFgz1XePxOdR/uV1a
         ZTeOXJdxkQzCCXV42ldaPmf8SeKpgedP60mLvMr7dOZ1xvPKta6Dxe+AZdK28E8KSfpl
         x7Ipn0DUkTJgeCh6LWl921kR9OncZOUIYc3RrN0/VlsXVWMb9vSPVxgLreqZKi7j0tF1
         eI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032427; x=1796637227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=kaRZylZzmCYzFi7+J+UvwA+cYiNaBtxW3jhvJq1ykfB2MgSn4pHWZ20ki9vqemAIX9
         362+vFTBVu6C/2cENVKe7b+1miw1Ef5IVcAor7fea0GQzRsFb7qZw/9qjbdYNX5adG/b
         m+tlPM6jaMwDekt5MCutD08/QfVdsSss6+0M21CIr7u5e9p5v+ZzV+OOJ5oCtCSE3Is+
         Ml0YgQ7iI7Ibe1oLmmgXBB+e/CrpbfCsOYs8MGy1XBUK5PrgqQL5xZNUFrLKbyJlJcx9
         KWooYlYO5AlKKxGNnGqbrY6fDE4+rKDb5JSH3U88zXt35thuqq1Fxk0gF50KYVaTSC9m
         gW8w==
X-Forwarded-Encrypted: i=1; AL+hErF1PoXmPY1dDdDCZhJlOJIb6+xD9cfUilSpyN3mSj06TZnkKJbwgSyTsLcbhB7VknlSvRuLyCu6um4LSgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u8KVn6i6jyAJSlFJItjQw1vEO/i0sKB2ffBUrkc+NSWowLsD8
	qWrW+nHawD5uKZaySBOEqJ/1OiEBSSWU6VLt8G9+CDRyIodUbBDId78GbgZpa7iMgZUShjPSQsJ
	9diszC/+MN6uBB55QOKqCnw7HyLuWqrNz4n5YQymlOw==
X-Gm-Gg: AZFdTZe566LYnzRENjtiwx6iRHMEc5oYr7m/XOsJt/PKhz712dFL5O3roXAPcXoJLu4
	DK4q6+S2nrHhbDs0HVqW/plO0lo3PAEUec6oSR4+1hFn1Kzmw6yG2N4LvwNhiRuOELZLZaHN3RV
	ggcsDb1QPRK7eZfbiGrA1HikQMoRtmU39yJIsuEltl42dM3hi9ahtqgjDAPiYXaa72f5eFHL+XH
	R7I+JUjJo4s5WvruBIDa9S5xEkbnsY6B5yjjccgLT6P4y+ineNk4bb2OXzCMwZgh6Md4WPAWBx8
	/3Ut+0fUYWtyKUywdfts1G1bf9kU1BPEJ8lSAl9jIO0eKhzGjGT10tFhIJiAKzigCel1I6DVLeT
	gMzZCL930D9fpupXafnzs96waQm0uluaznFmQcYC0jv8IHVe9Mb5XPj9WMK7TCQ9hztByJw==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
