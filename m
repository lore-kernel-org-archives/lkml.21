Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699005;
	b=GgvSllYGaYiDv4phAi/FbL48OBzbeT4GHiE0eo9CSGdmwS/XdfaT4r+wcyh6wmXhaLOB
	 K35xxX1tPyTlmVQ67iWSTRbBh34OnSjb14GQKPRVOuMIFUdfJHyJYNljMn7ZTFjfK+iS3
	 D3xxhl4pKzg9EAeh6gLGoixF+ArTGhaLqAeni3xSc9ge4LZFrzazsa5vt8/hX596RRHc2
	 equzIIMNNJAHoP693P5kDEKKTMYI1GYve3ecL2yUCo6cU0ew81QqbJqhHKifhBS78powJ
	 LE4IIDJoR5owtbWXv7gMuPu8nY+FWlF0rz2HI+2nYXmW/UwxQXMaLWqi0YCXJ+dfk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=JJzyzhi0MuTw8JrsxCu143y/+I6w5T7mvROtzg9Y4eY=;
	b=3MkvvGtX42f8UPX5zYPAKq9vYBUvTkI2/TOAPUqpz9o9GIrRLdDpZ57YzSrO1hHw//pL
	 W6XD14RLuLPeD1noVlpSQoIIDVt2NMqReQJWgXJzbeIzGEVSH2S1TmLglddNG9eDvGmEa
	 ScEatPh1qS5sEq1r90t6UsZP3vBbd43Es3M9luFlohhA9ICjLT62f2IBq1O9RK2ZebYw6
	 DSmHReD9Q+Wks9GhTUmhsvxWEpeJWIK5yIgsrQYNAjUYREx4fXyp779qMI6ZTvUcG98Hw
	 TgfCvvNdFdvDrLNIJhrlROPok6MCy3lkir7uD1sRwnA6wjT3JPpgwL7UM0oX0bwIi/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j73maBPj;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B50606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j73maBPj
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59dfe466bso4740795c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796699004; x=1797303804; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JJzyzhi0MuTw8JrsxCu143y/+I6w5T7mvROtzg9Y4eY=;
        b=j73maBPjU9In3w+gMvthX7Hz2OPPE1UOhAfEAZvTp9gSKTGyGaUCdQphicF9rYJSn+
         oak0FwgE89UEss3hMZ+pzHZO6RLYAt5uUhWJc4+Qc12dpmmDvRn08AsXAkMUAXVeF4lv
         H90nwVkYJPLSA+j+/FlYlZIgNuwCEgFgq6LQovypYWNfjLe8lQK2gFSWgeqPj5DqO3IS
         U7W4DKqc4buHdIiNBeb7XFau1ElhhgiqYt5eZIqQoiJ571fNdlHdQp0Sk6F7NbSW+Co1
         kPpr+WYvk1KoBluu6kNbQWFFnJS/Ocr8wD+d+5/PpJFtQu6Pa4k90VnQxItfsJpgPhM1
         5YOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699004; x=1797303804;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJzyzhi0MuTw8JrsxCu143y/+I6w5T7mvROtzg9Y4eY=;
        b=Lhm1BRiu7Rl1KcaZdmxYGCwaDOQy7mXCq9Ql93N1dRoGrSWy6tsQIDRzaI33Mzqaoc
         oS2klpCdkvqqn2YbPwxywwgXBv1CSSgebHmcOv3JjmKn1b8cab9QIzPy85FWRfJh8DI8
         Tq7WTe6YZMgFST4bRUGEyglRXQk123ZBK32oaVwFdGabdNjYN0V9V6tm0H6IFb51O+JO
         tiCd361nR1BHukwxWbWlmh/2zPcZlUu0h5xqI/7GUYXe/tw+hJkGJbLvPmmeUwaL1tZ4
         anxnK6TSnj8/HZ3zKZobWr/tZ7g1KRlyWlFzvdyjl8Qf9XP4sf29lwMvB84O+P/q4bey
         mdhA==
X-Forwarded-Encrypted: i=1; AL+hErF0Fw8GC6rUHgs6fHr+3GHJhHfH6BltzTHVYMOO0REYgOrAqgm2HWrlb2DsrZUsjaMt/E6JTy7Euw4xnjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eRSiEumteqNP9K5JegNnCO0lgsfQPm1GT1KVimrv3N77kMLda
	63GwDkltt3u3B4IXcr8w8fgjvm2A83m0mphATl70hgy+4n8joiVlioWM
X-Gm-Gg: AZFdTZe7wzfoPLZHM88fL6iJuYtEEX5Tyt+AybCjhfbXvy9iIiotU2h5ivuot5tmc7p
	LqE+o7jPdESLyZpLFqdPZIivCJb+LxD5S970gcMaPvyCQZwEYO/CTzDchusojj/meuTOE7+s4Ot
	H85rAfa4qzLZak5aA8TduV5HbGD8K1qR7ZFR6U49EEJGPL3+v+wtLza0LVyNZFPa2KZB3k+FNr6
	XCnwwbH2D7gliedQlLtoVIm92M1df9gEyVIeLgIyJxxEYQBWbRCi8Y6L0dFOHB6PcwfeIYFYH7G
	YKUNiFmxYw+pX3v6AgHLppQmewdgMTPF6ivNsGfMYVQRosLsyFvhb/qvVNpgMAht35VD4B7XGbQ
	++IcFH/FeAngc35AprCwThdohhGgJjdeR/RHqNKgVhbuhy+p1IFleOPMsgUdCHk4dpGSaXDT54e
	Ak3ldTmHUVlHLMZr+corc3aM24HXZkNIrFHwEoDG5p/vChz0QcSyDJLC2i1dqeff6xJYTvWwqVX
	Vd4CtqP+QKgcnO0jh/tJt75ocN6Lf31YizovbbctCOlRiPZwaJihjTeWWYEzIlS3lj62YtPxmZl
	UOS2C7mtXu6mHMkj4wQjFIS8ECirO8geV7ljaJr8skiemk6C
X-Received: by 2002:a05:701b:220b:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b5d711415amr11408108c88.34.1796699003282;
        Mon, 07 Dec 2026 19:03:23 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm36313213c88.3.2026.12.07.19.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:03:22 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Julian Braha <julianbraha@gmail.com>, maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
In-Reply-To: <20261203184304.2549750-1-julianbraha@gmail.com>
Date: Tue, 08 Dec 2026 08:23:05 +0530
Message-ID: <mrqgv5ym.ritesh.list@gmail.com>
References: <20261203184304.2549750-1-julianbraha@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Julian Braha <julianbraha@gmail.com> writes:

> opal-tracepoints.c is currently dead code.
>
> Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
> and interrupt handling to C") removed the Makefile rule to build this
> target, but missed the file itself.
>
> Let's remove this dead code.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  .../platforms/powernv/opal-tracepoints.c      | 87 -------------------
>  1 file changed, 87 deletions(-)
>  delete mode 100644 arch/powerpc/platforms/powernv/opal-tracepoints.c
>

yes, the contents of this file are defined in arch/powerpc/platforms/powernv/opal-call.c
This looks like a leftover. Thanks for catching this!

LGTM, feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

