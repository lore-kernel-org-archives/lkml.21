Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630283;
	b=vHdB9FV1/m1BiXVM+Q9TJOOK+4VVX43rLQxD5twlhl6tUojeVKi2UXjVDrRJSyh1Oih4
	 OUafJVX4NQondc60ZWOthsLYrOC1arItFBu3qCxtZr0W7WUgMhgruaAQBO5w0YP8LxrDw
	 GBWPxqJdhyZCFaWF3IYR6GnZZqCPio447PtSLSjE93TbBOfeOnO8PvXwPjpJFJTyMdk8q
	 Y/LsOdxEBJW5kkhNn+E0UQHh18cUPTFS4+r0kDkDYt1zNLI25JsSkc8DoyZPea8K56HFP
	 tq1LeUtUYMk1GC+64IotDWthiDfJDLDYc3gp2WdzVKI1SY1qJzxCuSesizXa//dn3OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
	b=lav0rF/bX+AQcrubagoaL1I467GmmGWAzkfo3/e5Sya69kW+ILyE6nYfsraq8FWbq3Qt
	 bnvTA0Qc2hs173BBkCOwNPywDyySdRP9Cav0zSyxz0eaYjhg73LzfDHlg0t1Ptm8pFbzv
	 slTSezgqS0+A1aM2o1RPWWfPGjXOjpkjahOZ6hieszy2AeZd+SOykcFxSzg6BqencRnYm
	 296NVulNPz83H0YoS7eWgf61XeuMdacP6ssQDDAUuOz6c6aMtHI9PG/mznBH+2053d5tp
	 0TXWy6TUMqqsasKkxnTFwFEJSWzGVXTqkBXH1QJYzxHiCE/QrQY2S/Ayd5+H4r48PNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBpbxr+3;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2411606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2411606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBpbxr+3
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso20984845e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630281; x=1799235081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
        b=HBpbxr+37h6m6dz//9PcAhB5ZpTpZ8h8qxOC6lBhukHpd/GOL5eZJ/6SHYwtvZ8+TA
         +8+Ro9BL/roNJdQQR/SdkiHyXMZjByYM0MxkFxCz8kgMakAPe34op1JJ2zZhWJOXPymR
         2yOoOpzICnBTbAmrMaRcNT/QvZ+1b7jR3UbgrT8BdI7KwWo1mfAi1gBzy66h6I12d+6R
         c2wtcUQymY1vxrFigUr4QH66BL8nDzPo8xsfnugWKfGRbf0SZRiHp0Bbkex8/gVdys2Q
         /frU2UNEEu/woyvawJhNzqHQ6GNGWty7BSIarUX4mTyn61DxjyBTiVSGVzbhZSBx23IX
         IH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630281; x=1799235081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
        b=ycNsSzyNHmdCX0ef2OTkH4gAPq/7jBH5H7fbp2iWV+u4QXzGgVRBBjBUwd7REPqeYi
         sjhORk9FrYAXnhpCMQ1YYXAn/Mnntkbz3qOcitrgw37/AJjMvn6N7rmMmghsktuxbWsz
         RHYXW7vUeTmvuvIBvil0KMvsM/lwTFjVzFO1VZr7O8PIhef4+QtTVMy+wZm6+2/VjoME
         0PgFxMhq/eGb1Ls2youUr7SfCjpWsCixGVXBc7hLvevJtV0Yrc2umc5t2YcXlcK9f77X
         W2MlM8R3b1+89ABIV7zGZ++o6uSTDOuCZyLoEFFkOh4igavdLSRc2k8QTJrdyTGPErNG
         EUjQ==
X-Forwarded-Encrypted: i=1; AL+hErGJBR/XgCux24Eo0Tc672SdNmAG1dCi+55vaRRUnYAkA382fBKIro0uzl+0Burkxo0gvYkxjuHBFzdIDzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXCJvLkJBBIj0V2m2knlyZ9lrTUroI/BWGJ9gxEdN4fwdbDL+v
	IEBiyac4/HpXANGMCAoCeR6Hbe6skHxCmIfN7Qr9wFNIOFZQ+HuBSY5O
X-Gm-Gg: AZFdTZcvASF9JcZQj0HkjEcj6t3JenIcphcvUPlrwd/MaoUst4wB2kyUQtLKAxrDF8V
	0TpKLpN09sgQk4tcmeiwFvsVUH3rzr4TXNopNU/1ONydUtB7wdU/zZ06ZduJk3JnmXzpD1uiU8A
	9apvjGp7mRJZajYsDW+GpAp91fUG2deQOzpOSwm0mZUa9lNYHDF0eUn9HH37YPra8YcJ9h6TFEV
	asoiy9+rl8ZJ1m9N0Aevp+WhewbOmByAfoxgKtG9pxDBjzKhMwEdf4d4Q4AIChC8phprRAj5CAF
	cptDWT9ZJREoA01Coh8aft/xEY8t2N981t2altn27A+sJodQLIyK84RD4OlN8HkD03S7+F104m2
	2B93SLh96m1kc9nwB/bCeWwOOORHXbzzIWo6jB0LOYaJgdXwGFZyZGQJhNGV/LLQM4Zi+jZSEQz
	DUzvVprja3e9FsJYmMyhiO7LLhb2ft8Rz8wTRCUF6JqjOSiIr3Hgwbbx+myS/QY9hVVGYh1qW3y
	BXwqGbaeuG0vdBIvHopm6v6a3+hgFxpCObg796VOnE68tWg3Sa0I7cDi3CbBZzrJ24RSdG8zmnE
	W6N/oWeGexCyHv7EjSXX5NBhgsmzr9qnm9Uu2DZhNUryvJX/VyWN3u2EXfNozkG5yymP4Sw=
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bdcf85c5e6mr288397175e9.3.1798630281059;
        Wed, 30 Dec 2026 03:31:21 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm651746685e9.2.2026.12.30.03.31.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 03:31:20 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: mhocko@suse.com
Cc: akpm@linux-foundation.org,
	rientjes@google.com,
	shakeel.butt@linux.dev,
	hannes@cmpxchg.org,
	roman.gushchin@linux.dev,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed charge
Date: Wed, 30 Dec 2026 11:31:15 +0000
Message-ID: <20261230113115.90043-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <azTn6LM9GN9YkXrs@tiehlicka>
References: <azTn6LM9GN9YkXrs@tiehlicka>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed 30-12-26 12:15:52, Michal Hocko wrote:
> There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
> currently waiting to be merged later this release cycle.

Thanks, I missed that one.

> The real question is whether this represents any
> sensible workload and thus whether this is really worth fixing.

Not that I know of. The Launchpad report is a manual setup. The closest
I found is an old OpenShift bug [1], with conmon and runc both
unkillable in a tiny pod. It was closed as NOTABUG.

The spinning does hurt other cgroups though. Time for a killable task in
a different memcg to hit its 10M limit and get killed (median of 25,
2 CPU arm64 VM):

  no stuck tasks             7.5 ms
  8 stuck tasks             52.2 ms
  8 stuck tasks, patched    10.4 ms

Probably oom_lock contention, I haven't profiled it.

> All that being said I would rather move the sleep to out_of_memory to
> catch all callers.

That would sleep under oom_lock. I gave it a try and the test above goes
to 1107 ms, because OOM handling in every other memcg waits behind the
sleeper. 9bfe5ded054b ("mm, oom: remove sleep from under oom_lock")
removed something similar.

Sleeping in mem_cgroup_out_of_memory() after the unlock avoids that
(8.3 ms), but the caller can still hold other locks, e.g. the inode lock
for a shmem write.

I am also not sure the other callers need it. A tmpfs write() gets
ENOMEM and a read() into an unpopulated buffer gets EFAULT, one oom event
each, and that's it. Only the user #PF keeps retrying. So I would keep
it in pagefault_out_of_memory(), unless I am missing a caller.

> The warning is not particularly useful here. I think we should drop it

I can send a patch for that. It probably makes sense with or without the
sleep?

> As already said I would leave this alone unless this is
> a practical problem to solve.

Fair enough. If the impact on other cgroups doesn't justify it, I'll drop
the throttling and only send the warning removal.

[1] https://bugzilla.redhat.com/show_bug.cgi?id=2002873

Thanks!
Alassane
