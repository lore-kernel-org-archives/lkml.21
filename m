Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495453;
	b=tMrFGIhaDnHE3uSH0YvYjVO6/9pjQBoTCcSPT6l2gkQpb5uBfPTxi9NDyl55h83bKX/y
	 CS8IP+WCtbfgaualUZaLMGW0ISpKB52DZpu326T2PsNNBabufk6xCnamdlTl+xCnOinEt
	 VRCGk0PlSIL9U62wg0EqQQKnI5WBwFXWt4vwjG3XY1mC+CpSWJ813cKHwGPk42JhAxw0L
	 PFuRoB/0/pTS5zlZ9jRb1IyQ/3DPQzztyHoeIUezlrOZDXj+XDx9vNXKA/9F+Rn6H/PeR
	 l/hmXc6CqrmxrRnYmBRWYlSyqEJv356VGBcefNfQh6u3x/aEjPOHIoHNy5s/JQIxXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iRSzlUmRXhzNPJiwSs4jvUDhBKbJdSpDduKAGJ8gIlo=;
	b=2nIGEkpzzkMVnqvwizelTBJvQa1D+v7U1xbUiJXAWFE6DpS5ANOIYrwlh/fo33j71ZYA
	 C/30gff4SYWBFXl/cGxO8S8HXjWwJ3xBxFnOVSdJ/86JLNzIwz4hORmyWUM/dJutrmf/W
	 t0QPHjZvMSHf0mCVQBRsDMdT+BI2nBj+COLdyO+dM7BSl2mKgNKxfMsIgQQxnkUyboN0H
	 p6lNE3cp97iq5Tp5BPU+Z9qw/HTumLEu4b4O5i9vf/diB9B4WDsqEZurr6WJ6qyP08Oxp
	 x2v958XQQasZQuYreilFIZBOcJOSXMB0BRqrChFAnE3fd1UQ8hyl6JHLrtshu76TNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fDDbBta;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE60606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fDDbBta
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso204751b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495452; x=1798100252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRSzlUmRXhzNPJiwSs4jvUDhBKbJdSpDduKAGJ8gIlo=;
        b=0fDDbBta/RP8kFegQJ1aFqdtKsE6gqLvDlOCwuU0CTSDZaePOfwSC1A7N4kQTSgyIK
         TE9gc981oTGharlV1V/voRbwSEMwxJ8kYKCC1yyopwrgD5K4EqQOys+hZjAncHkv8V2N
         45JsIru6c4tpyjbYdpKifg7Vpsa4ebXOMbA4vxFLioTYKZ1jRj8GMQ0O5a/xlclWkuBm
         BFn2juyr2rYapOi1Zneb3hpNB5JKinlGU1vP/I9ZxLpRNdVg10BIh1hgabQtS89A8hdY
         d9HZVmyyAhU3pvHJLYByPdAEeePa0CHi7cxOpEwjfdbdCIHE2kPb4bldYurlV9smyywQ
         eY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495452; x=1798100252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRSzlUmRXhzNPJiwSs4jvUDhBKbJdSpDduKAGJ8gIlo=;
        b=nZd1C3GtGsDaVjbYRbhqcln7ksF4TlKb5anjHsFXJRVO5WaEVjZrbZPkm+yP5mRjGk
         AkAoqhvsQmq7D2z4qtfDSCvoCif50Yd3/qWExCF4n/S19RUN/nSZLgNzZue9jvNlP2Tm
         UcXy8urGH8T89ubkd5P42bmJEIORHNvdw1szha9rJnshZfVJBz9qBRxZgWm6AZADvXjN
         dqgdPf+qEfiGPAf6n3iaCxJgtLSJYt3aEPkt0aDxe9+tGHyAFEnFFDHZADmK1uemRr9b
         6XraWi+uQYEGKs7NabKanqwKcmQCeWXIrlNLdW0Hivpv0quLf3k81fGHwLhYpMVN2N/G
         NsUQ==
X-Forwarded-Encrypted: i=1; AL+hErES2InkleGHZyUNGZ4fq9MRXLPFJ5JnM+2pHbQzLX6gJEnTNbEYlLwhkdOXH2hRht+15iktz9RvXAb7WzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAQeTQJUeUfMsIcqJEkzTZaaHVb//042kze3SAqgmX+jb8tmHQ
	2wCmerZjOETUf+bvEMJXlnvPL4qql8PzDAKUQ/wOGKAInoPSLyUFhMLK
X-Gm-Gg: AZFdTZcpx5lm5oUAyJMr+6VnWhiLmIe3yfYD1FLOhJIMIzXXmzSBiB8bYm+ktGIM7sd
	SMhixaS8hN1iM7AnLR7NUWV0KS3wCQ982pyAkjWfVGJn1HNjFyP1q5ZDARodd43S/8StSjl+Tpl
	6G4cxvD0OjhxBNlF+eGfUyYKQ2KJKpERCUz/ZYDTUP4/8mckvl8WMCmJ6oubiw5vF1dFuDDgP4D
	cb8aJZ87dMsPJeGhFPsNDsz6nAAjZEkIhMPKg7GWbfby5eDT2HJ3IfC0CtSBoAGOxox8rkiQd1+
	M8SbW/ik4TUh0MwAyO+uUpHjL+1WDpZP1+cDYpBBXE17DZqxiUSUdvFE1cVvHUVO7VMj+gENmB+
	MUqTQ8c2H+lfuuDHNBo9tcOLCZScOh7u/49lvn5lSrmbbBIdPemvkTegf9DAMD3Ipne2LONLYU3
	E+BGKbTpMbU4qkAKT/IRy2JzElrZ1SNuIzGkY8PbO9WdHt1jN7OrZfVr8iNJvdPmjtduAdnVtjq
	x/a0dDYvASEEWrqX0Nc2KlVvvsIV75nPyhpLEhoztuGw4ASOtCZTjsHSryP+rp4EGDNkwcCt+tx
	WM2UarBet2oKR/E2KDmWah5YG4iTHz6f5iZHYunkTkRxNpkFqqOf+XlmpCcj4VbOsPQUqEX+UDU
	GatM=
X-Received: by 2002:a05:6a00:1c98:b0:8e2:384f:3144 with SMTP id d2e1a72fcca58-8f21091ab16mr787293b3a.15.1797495452450;
        Thu, 17 Dec 2026 00:17:32 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm7575907b3a.10.2026.12.17.00.17.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:17:31 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer string filters
Date: Thu, 17 Dec 2026 16:17:14 +0800
Message-ID: <20261217081714.46833-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216164435.37bfaad9@gandalf.local.home>
References: <20261216164435.37bfaad9@gandalf.local.home>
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

Thanks, Steven. v2 is posted with all three changes:

  https://lore.kernel.org/all/20261217080054.7239-1-dragonliu2018@gmail.com/
