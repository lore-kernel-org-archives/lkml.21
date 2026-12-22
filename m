Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972800;
	b=S5raumMY1l6ZqFtF25YKGTHyEGTFJVqf/HKvQnsAUWO1LVjKOKdryI8mzVBSzZlv8UW4
	 Za7VAnqpps39PBGjI5wfJcgaNDlnzCVuw75Hrr2hC7II+CuYslua8NCaRuNF7LwBImQ4/
	 8lrvZig4Ln7jBtZ1T0/UumYpR/5Nz3OsQd99mmZsVyupEx89+MIKGya0lUmYT2fP3OS+O
	 jKOitGdRXnaXLYJ9DdV8gkq7UQHm8QQR0CHeVVE3/woRcszTNw+PouFACKAKpo0X9w/GS
	 Nc/xaMFNTLqrq8Jo6bWGRhwxcCE8R23yAM2c1mXuy+GxWGx8HYRAGuGssJSiWStqNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vNxmH5yGyf0W3NEWU0B+htWVP8xIVCASCMTS6CUjgt8=;
	b=w0kIPtdTL29MFyFgxsuknfEYYH7Cz/ZPvkLpw9wkhx4l+u5Xapfr/JacokasR83WViXS
	 dkLyOA2e9sQiAqS8zgQDwRpnGVbQEvRlCV/ILsZsHWrt2sphZxX+ZIW7DQx/jukh262wf
	 BqwHSomYecT8japD3RJ9oFwlXPqjk9Eux/MhM5WnTCocXKKFptutYOHLOjAvKlB1HCIvX
	 4szDRhvAjpEAIMFhbtdx9FmfaPsGeadIlK+Z0Wgc9k3U8QAtnzrQVGpisa2Br7AeV3V4v
	 j5fKIjybSjAQHZWw+YLcFQW43Qy7YjR/75fUXCLPpDFs4+i1+9r/oGxlw3od4y+SUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="VR/gNUHk";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6BE60A2616
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6BE60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VR/gNUHk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2775858eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972799; x=1798577599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNxmH5yGyf0W3NEWU0B+htWVP8xIVCASCMTS6CUjgt8=;
        b=VR/gNUHkb9UzMGgluLmzDwXN8ZQV0YEkyNcPFV4pKJJ/lRIKcK+fAXU0ih3rgu7XJr
         7D3Z8gXWctilINbhpN5Z/TI3LFvzxQxvTC4OYTvs81MyiF428t9mqe5v/hYk87lWR6j6
         bvblhq6lk5Wl9E+6svrAIp8z17gLFqHzrYvTiYQs53AmtLwHtaDsQH2ERaLi49/w1QbK
         O0lOClCswMgJyRGilu3S2b2f3S7IivBblHxVDhDjBeZTQgaQLQKetzEy5COdldRYO5Rf
         EiNKoA8kbSh6z8WDsk8vVaYCxSiX2BeDOs5GkJIKyEBrzoaiu85zXw7A1OYGF+dGQ+hD
         hzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972799; x=1798577599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNxmH5yGyf0W3NEWU0B+htWVP8xIVCASCMTS6CUjgt8=;
        b=n3rMDSLCuwPG2tKwaDaGgyc1P/D6RmDB7KkEvDjibAIeTcfAFCzLPD9PYoFhSV1i9/
         BWR8gKYPjAmge7V9kV4NdBwyjm6IDXhB8Yx15k/vvyPpSlfhuK1BZzmk5T5IGTI0dUmV
         DgQToivygeZcwWs+pJ5gzZKLAt6Jt78I5TtNswBP3B0YCFqjTVsu0GXx9g4Kk1RdQ1jA
         y776BZs7BUSO5umGP3frELzJD4pz1BwmdLPwtP+wEVUvU4L3LN3J+9L1/UczvxtyzjIn
         V1q2eAaLYDiG51mUWVqWuC6Az0/C7Io398bIQH+TebVcT0tjazj0wu121bHQtcNgNf9B
         kmBg==
X-Forwarded-Encrypted: i=1; AL+hErEQL/csLsuxFgUf+WGmgHXMw1eChCEpH4ukohpnglxE8nlSsCbajChPTTI9sKL24EUWVZ+1pgfIqERH/pQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGetRbHa1dwXU+jM+7L+VHGHQQPyOyO41sz4S5fSg5m0tWGTVa+
	Pvri9So0jtzD6jxmtmqtixWUp+mtNIzvTl12iVWN690k9mZKo3DhOePAZoCqvx1TKwI=
X-Gm-Gg: AZFdTZcmzzRHwQoGx++PRuOkR+UWTJ8CTVl8dvPBta0A0L7zeFXWJzmf/M1Vxudk/58
	o3zNbxOajKB8rG4D0dy4xv4oOJ1W2JiCKFx951pqr35T0+SLJUr/vplUVnkRLR9w2b/XBf3nPNA
	V1WRTMIwFDHOy8l4VhMg9y8pHTHFv2vxlD9T+3epdMB+QdvpS2Yq4AYaPfGQynbjMhF6ayR+66Y
	dxwCtJRGslcIMLMAOjbtk/FhkqkxXFijZM13yGuEQ/ffTjbNfPix7tBOewxovWNafZy1fuqBY2v
	RIFuFfW/LtRPHimCvwdH+iIdsveDPj1WcElEg2ZwoUaC6nZxXwvnfNt9pGaefL2T3kGBqYJHP7Y
	m8iFpDAg2nFI0Iwc8+sn5ipbt3xie4Of9FkaqXnktr/VG1XOucoKTZGxuUImzsz4CVib0lNqoSt
	NPtt7R6UD3d2Kol8jLdpMl7jhUseLBOo+Ed6flkj6ptDL/U8oooNYxAhMjWM4G8L/T7fAaPeQ23
	86leW6yuCMPnyeDJW/eOleC63zBUeA6HuXj1ln5vnPLjZtt9giYTbhJhIt40dY8QzdhmWWJTZoz
	P/66J2z4srfNsimxwu1PRlf0KVMEpxPqlmr6ruCQIQ8xUDsY0ZTx5LMIOyQSBWQ3oe2hCGL+4Gf
	a1BoiSVUHhok+7F6pxt8ZrpGIEW1qNQ4wm7B3sIwop84fvlbv4Wn3EPzwkc6GOMhWRf/ghDkeV2
	NFshEvrg36McWkEslgGZouqWkeG2PlWOPlBC7L1wls
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr4463545eec.31.1797972799085;
        Tue, 22 Dec 2026 12:53:19 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 06/13] exit: take ->wait_lock to hand a zombie back to its parent
Date: Tue, 22 Dec 2026 13:44:47 -0700
Message-ID: <20261222205311.269442-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

A tracer that isn't the parent only reports a zombie, it's the parent
that reaps it. wait_task_zombie() unlinks the tracee and notifies the
parent for that, take ->wait_lock of both.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/exit.c b/kernel/exit.c
index a4542f482968..79181f09e61c 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -1302,7 +1302,10 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 	wo->wo_stat = status;
 
 	if (state == EXIT_TRACE) {
+		struct wait_locks wl = { };
+
 		write_lock_irq(&tasklist_lock);
+		wait_lock_task(&wl, p);
 		/* We dropped tasklist, ptracer could die and untrace */
 		ptrace_unlink(p);
 
@@ -1311,6 +1314,7 @@ static int wait_task_zombie(struct wait_opts *wo, struct task_struct *p)
 		if (do_notify_parent(p, p->exit_signal))
 			state = EXIT_DEAD;
 		p->exit_state = state;
+		wait_unlock(&wl);
 		write_unlock_irq(&tasklist_lock);
 	}
 	if (state == EXIT_DEAD)
-- 
2.55.0

