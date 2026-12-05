Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458852;
	b=31cxMhScnE/jrNsA4Fw09e3TviFedHVBx1TaxQ3zdQptnYFfhnTHZAiicpkwgo5Wrt0m
	 5kjzplJAxJAsbOsigLPcknn7r6azptVZZ4zndvDcO7l3shwxtekckF8LtXNlKYhnnI7jA
	 N238JCke+Rpz8/6ZYn4pokZoJkiK0aS0pcr/I0D5hidm+17kLwygbEQOlNv1k2aGlAWjG
	 ukc2n5Hoo/00kzziY3SV0X+afkqfad/UwFubh+ajqXHvnHRggjvMvB928pKSoa0lpHtlP
	 BVXFlo1bYXKPaBSIANjBFn6QdrVFF5Mc4DskVhYDkp/JOOfJxDzoV5am736OJsqp6VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
	b=RzgKJuqpD2Ghw6cQPkRUHgS5U8DU7TB1hj91a+p8FHzHGC17jyvgoa0EFKPRv3+rrzth
	 +wBkKw6yQ3yStAXEJQotjiwtVokybogjlCpvksBmfgcJU9gLJhiJn1CQ+RrZo8qph+jPn
	 riMsZ4YYNsui6WtygQt/kXPXIFRhbSm7sx9qd+EYkaL7Ksp1ROobuSTDYVRfxOZ0f0m1r
	 +y7+bqBAgH/CaJy5MS9G+6V7zNOATIvLKSpqQ9+hH1ZsXV7vQAwZ3SOioJtkCIpQctLBP
	 PP/K7L1adks4ToCKoTY5+uJPQbGDWQPDxVxLWLXUk9BhHhtAqfanPn7KVmEbxSnFB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrKztU3A;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EAF606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrKztU3A
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so2064783eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458851; x=1797063651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=VrKztU3ADiTWqLxiRY02fIqdmwNUz3ghsGefY/4Wr2XZBAtDbrBMYtMuE78wcbRa9X
         yrQRcw4vraDRiQ1XEA8zIMXo3wIAgF4xZRnHoLCJBASH220N53rMbuhL4q9hHdute87q
         CM8fKseUii4SXyHusMvZaBGyU3FQwt6e7CuIGJE2UfHriu+yQYfO7iyYgrNQhDnOfS/+
         5b0z3ZXZXvZyVQmdBWgEO9R2rEOJVbOnfRsBglH9i6b4paOo7lIb7ivOIqqJ72wu9s4Y
         Jf+wVQWI5KSvCokRcYlcwO7Lw1mr+8PsBVPnKetgUWzZv3q4cBplQfEcgAFG6k1dn9iV
         XhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458851; x=1797063651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=tRPI92Vife/J9ZSX9orlkD1fis+Ibh0PABe/qYQ6uxapE5jA2DkwPMl7n7xqtBFGQF
         WHQxfY1+VqV/qG66iGPTD7t1lHdbQXj/R/YwIkO6SAmbT6++Utj7ueOFwTmqYxNAbNf2
         Fhseq0d7Cy3vcMHVBGEeemDOxrJCQERLYxdxs4niY/24sHRMma1HMUlqaHC5C3a3Make
         ePEIzMb60RV583RZ14+eAW2Y2xjTuh67GWTFsunruAj/Aa4zXQ2GWpuNvX85vqma2cB5
         1DNj1+OKrAoaoL0vvF6MDOD7j3RdA/HJoKxFlnWTANLWvoyVESIawPEcsd5La0XpTQpk
         fWSw==
X-Forwarded-Encrypted: i=1; AL+hErFcubB2wrZ3hXMGRJznp3lMzAgBuldb3FrYGBaCRt+NCnwpoE1NToFGjDhJtXhK8xJhohV25iF9vE8K+rA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUM/IRM1zjqXHCuggit8ruf+EfQeORzlJS7YQAO2fxNqflMg6X
	ldQhZqb8DPciX5bz1cq08EGXTLMVtVbKEPTv+sN8LCw52LpIhCuxeApp
X-Gm-Gg: AZFdTZda2DVZQ9QVl0FprpYwu3AGL57C5U0pl5AIJLzNdZ41AGHR8+GUAckIBxYPP8N
	Ohc95OGPkF1kscK7g6YVUylA7yvHqBTo2/0RIFaf6685kO3N0zeGusEkJ/GTiGuZYGhtau1K0eT
	cRbF/b1pZsjW5/G72XeWUK949KRycorA23iqqURysvXcOhFVkVxvegPUuvwLlwkVfwe4/8ryjhS
	NkOZ+MysUd84XU4x1xt4nfgMLfNPHaSHG+NrChy58LgAygpNb+Hv4+VkC5ZtZJuSieERSHhfbA3
	DaT2nXvbe0+MFL4JF/hpaGAhINtd7N7MJErGkZzbwZMe15JEkdqJAtNVNv2K1VrMMsR8jSKRuyI
	zu24f8knGOv6qcYio8WdIXUk+iE/kEbxXDH8IWs6dpG5sRmU42oCw1N4CkmygGofbhFOcf1gY5f
	IuGMyAfm98TRvpXo/H+SA7NlfeKg1efxSWP2UpdY7l5qngv6lC9hWjdooKhCBuuzfO/MBZe6jMQ
	aBRRtI2vFzm7C5k3warNj8eeMDSlXP5/H2WWTsQY3zNBYCOzsib6LiknLw3VglXkRSRWuCbZS4d
	8CAfYnrQcdLTR4Cp3ompHn+vZ2feGEi2rxkld6dgeky3bmMZDrkvE+TDvkWBUwXz2sc=
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr4240010eec.13.1796458850918;
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm16340708eec.26.2026.12.05.00.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 1/4] tty: hvsi: fix stack overread in hvsi_version_respond()
Date: Sat,  5 Dec 2026 00:20:46 -0800
Message-Id: <20261205082046.2596854-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251156@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-2-praneethb2002@gmail.com> <sashiko-outbox-251156@kernel.org>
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

On Sat, 05 Dec 2026 06:53:13 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this be fixed in hvc_put_chars() instead of working around it in
> hvsi_version_respond() alone?

Yes. hvsi_query(), hvsi_set_mctrl(), hvsi_close_protocol(), the
hvsi_lib packets and hvc_poll_put_char() all pass less than 16 bytes.
Please drop this patch. I will send a powerpc patch instead, which copies
count bytes into a zeroed local buffer in hvc_put_chars():
"powerpc/pseries/hvconsole: Do not read past count in hvc_put_chars()".
