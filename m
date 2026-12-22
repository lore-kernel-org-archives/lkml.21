Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963877;
	b=T1+3V2fmaQcqpk4pOvS3TRpAwk2iOM1fMsGqxsN3VNgTDpnJXSt00LDKDpSbAh1kZ/VV
	 /fScrrjXPjUcTHkDWfUJByJXg82+lgLmu445bv3+dmVAyI52F8RwtbCFyZmXYnfILaaty
	 nFNqatKsIowb3JILkPyP+QpHVKJg/DKICJRWya1f/+0B8kXBIuUUhwg/RRqnDJ+Wgsy2I
	 oWZejvTXJosfiaaEDWperAQvSeoRswy949uoAMWe/iHC1jLTmoQ4v2UK7Z6AaYUb7a0Uh
	 SAU4oi/Aw+OUhajyXBr/TfrjIPJ+yNd2naQbeJMTurznBPxJ00U75537UAnVnmGPJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xw3YFUu9mBiJ12kV6R8N71K1oeQm0jBhuPwHrzFP3j0=;
	b=3xXLwD1YKlOQ7FZJNX1v/sq68zMc+CYIrNzhe4cIlHeJQeUR6ATi9HaSXBGcD6SmTp4N
	 YCuaT3UDX/tq3ZX7kF3D1YHO+4xmriyYYkzuBVk63/P0vRcAkXAMdalKcC192w3OfqT6R
	 Mi2DZX502b2S27wBtXjiPWKLfBX+xTEnhR/HzdjHuDdbv6vHleRURQUQKbo9yJzuOjUl9
	 L71iJ7PaKqidLGZ5lMycUxkuQ0BfzYQ0BAmQgF+tmKh6bsWRE/FUZ2SD6ZXJ5OOjj31ZG
	 WzHl8dyjZIgorD+3bs2NsTN/ScNkZZ63AeyF7xCffx8UceXAKB+uaiH+8NAASAKpXdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BnIG5EjI;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BAA606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BAA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BnIG5EjI
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so918489a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963877; x=1798568677; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xw3YFUu9mBiJ12kV6R8N71K1oeQm0jBhuPwHrzFP3j0=;
        b=BnIG5EjIoGd52ApwpR2CH39H5IWZTkThWYLLzWxRQHXCXX1bDju2Eegj/7FywFhxTs
         8lU00usfe5RHVoAnl4XBrBGMzXN6z+BNCW5OJo9CD40FdfXHOO3fUop+dirpQMIkeLuC
         bIdF1CqZy5/G4/3kHXCNj16zCpZJWeNppDetDt4u1dGtRThEtePzSNARLyMJjjXqW7zU
         vA3Gx7kEiW+i0uzFEQB9BZN3Vue7gU0C/Fp1QsWJbkhap/0zhy5jnyRCJkEgzgn/CgMG
         6FdunShE7bTPnJOgpYjm6t6nAISTBmb2MLe8GxGoE16CLbaYKKFcbznD3pyuI6K2WJ1h
         ZT2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963877; x=1798568677;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xw3YFUu9mBiJ12kV6R8N71K1oeQm0jBhuPwHrzFP3j0=;
        b=el4i9iHGT9N0H2alWVTsPf1tBcjaRSw+n26S3Di+GsUEkEhqyz1LK2+mDcfEyn4xFS
         9KmQLtcA5oiTfs4rmdPvi1t5oecYx+CuvXt43v0Os1Lx7Uxlh+UV6W2Macxyi0De2ral
         ysVg87DMRd/HAsinAvxUvYU779L0UJ+AfR3jnttFn9BjDPFN95Q6wzDUbQwvmvZxuBq6
         AC7jqzf0Q5BdNSIwHloxALNy18vgJMndHRUJ38x058RPUnoES1xOlT7o4gMIgiDwJnXb
         m4qt2VsaMh96nbxyFwDd0RQVf5WQ2R+iFFTjeyBk4v0BE+j2tSlwK6kHxXs+5gc5QxyX
         RCWw==
X-Forwarded-Encrypted: i=1; AL+hErFZNJzcY2EqZNOQFHtJq8oyuamSn9ks0Mn1OmpHLjShfeq6UXI6GgbIVMrOrCD/+wZiKTv06GyeDDNQVYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmryrUTPHy3ih8lAHOJG25ujvJcSlPWK4cu3X5WL3NMiLHWF2Z
	4dxf6bzyco5EkfbF2kmFDmmi+b6HEWQSdBzlnZ2I7kB+J87F+gadvaymC6j4/JTYO75ZWVCyqd7
	79MuQQub7S2L6OobEfwAm69jVfGQUBJUv2A==
X-Received: from pjzd15.prod.google.com ([2002:a17:90a:e28f:b0:3b9:3d8d:72c1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d51:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3bbbb0e7ce3mr2313998a91.18.1797963876583;
 Tue, 22 Dec 2026 10:24:36 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:36 +0000
In-Reply-To: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182436.236534-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Lukas Wunner <lukas@wunner.de>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Mon, 21 Dec 2026 18:23:06 +0800, Gaobin Huang wrote:
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.

The reference and PCI_DEV_REMOVED guard look solid against both ancestor
removal and concurrent writes to remove, and keeping pci_dev_put() outside
pci_rescan_remove_lock avoids any lock-order or release issues.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
