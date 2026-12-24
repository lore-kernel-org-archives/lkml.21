Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126682;
	b=tp3rfvP4TY4qaKy9jeDNEkGnAmcttEI26Vg/OPV3w1+tNd2xAdCi5rZCZuvmVkypwVDw
	 5aecrUck/kYxFTqSh08Pnr8zIDrpZQzpVBKk2J6fvTYBSnt4KXyErEfNvDbEbsTGtvYxz
	 8HxpWwyjRlxmyUM2aeKQdCzuZNmRYC/sQiCNbzl6dpKcSwdbqLH6O5QynIs8tLdY4vIeR
	 pJ0OBkzOFq3hMksKYZuoRwpUI7qh0BbLCOXnDJ+bQhaPANFHkCajYdXjKlazDKrI1hQn/
	 en6tmo2qQHaiVpjZYM92i57QtGZgowQ26saJRftX2yR3gxXjKjipS63ufytiY83EbYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
	b=z71l5z9npIXJP48lHw/V1S9OjndUXqyFZT+ZJHJvxJ7CQZbA/DI/E6mDLIC2JlwvH5Pb
	 NhJk0MsNItllrPoNomcXGiNPACLLMx09kkaP4crZ/5omdgUFj8AukjRpcEzsW1FexPIb3
	 2omghTtP6pNCPJA1ISAHjyXN/g9J+UckZnfuVrnU9d/SGuXtcfyJTtTIEdCmQ9A1lWLEL
	 Q8lvDM8AgQ0qRSMeOhwG5QF0v7pihliduzBB19YLcvUE4BPj3uG0FmN4BAaQTeEH0/1Iz
	 Kcoh29S7d+N042O2fRLkavYPuO6P8OsxbNAcMLY6e+nAsw0X9aZkNwDFkhlSU/siw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Pp8fS2u/";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D97606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Pp8fS2u/
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3709747eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798126680; x=1798731480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=Pp8fS2u/yKOM3Ms0QCRkIqfjTjAs7o9S1kUq6W+bA3niHliUCnI7FSmsd+16ivaB5f
         hO2ggd6MD9HTgk5ovRZd2JR4evzw0U5pMbXSwHJkPUTezSx27Y/2hQ3rSmkd3zvlYYh+
         R0/zpOqovhA4dd86tPwShzrUaMbM1ytA4nbg6061j6UuZUHHyYqg0YSuddFvFKBuY8Vx
         5UcaoDmUvcTG/oDzmSajWELIEV2Mx06wXMctjIcAdvXe7MchPTKEP5c2hZU5NU/FIHdN
         D2RflusvME/bheK/Fjtez+UGm2d2bEaxMt9p/MLhehqCrvC0/XfI23nuKqJKWNSw2Ev/
         OYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126680; x=1798731480;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=Txv1t54k1Dg5uw5gZmCPD8Jbj9C2I9x+NViHh6hFwKHp6FSLJeAbMnFl4zrAAVgyiS
         CoySMjV3VTh9z/9+UJlt+ewQHRiP/Ey+P1s1QX0qDN9R1aeHvorrA26RZJKd0ty5hIhd
         Pyiuv4kW+5ARP0u8Zk28I+EratA9juqSr2/1sSd0tPRZ/co9Ri6GmO4x3M12CX0k1qSv
         MOgqphYmC+ElWgxaT8zqhmBFMoXc8WaEPIh0qPjWWl3npkLVoRXA5bTw1VudYVVHWt62
         nRDpvpmDmcftF6JIwlcV8s+0EoXHdebB7JKVOg/r7zDsvrd3YLsYGfNALxHsw1FQX6n/
         fk7w==
X-Forwarded-Encrypted: i=1; AL+hErFP8LpRhD7xDAjJK3v++4k/UZtgu54S/VGR4tdLnr19PClQeHmxNDBCYt5uPsbArKVGqMQuCjGB0RlNftk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnTicOfLG2B6YEVn7xmg//OvvJYj5oX4qocWxy6f5ZQO+gGLSN
	O5iU70HM9yulDTRk7pmxvgxTs3sNstpniGEFobpkp/rSqGtjfGhf9dYeUAhyRoAdVgs=
X-Gm-Gg: AZFdTZcNtX/pnHAJ2nbkeD97D9Axb6HJP/QMMKTe401Nrgh6kCGmCdAldLE45xFlAj1
	ufI4GwVZfdWwKBJPDvLBSvVTaSUFVUMdgF+hhAsCdIOMGtffFqfoTJN4xb4Ozqh5hE8dr0mvdRp
	JZRRUFqJMcY8QLl6dsrd/5ofVXF3emsIJ+WOxIeankQ83bGGe3xSWh4DqrrjAsE0ycOoQCbnHkG
	naITfzW4SnwuJDbi3wYpYnSR2Psef6ajDs/IRrhZExVJ88bl+o1mdltcpsmWkpf6d/SQZ+Qqt9G
	/qORP7rLHdnqCxZj+d2QnyMAdy0RjZhNetThP6WtncVZOCVj5m2fSRGa5F9OxUSMd0upSGtSOzk
	gI0qIGRGK9Q2OJimbHQDP33MGXDPr/wwDiKlXqzGmVybH5e5BAJrdiyQookrT/THCUQEShSBaiR
	7IHyoVsnKosrG2qcI2Hir5W5hTc6hDAmCzA72I+HVkkm5kSV3acThs3P2qGf0a+7jcHZSNRpBwZ
	kTHpSqTOq/XKzvez1vkIGXu610RQvh9drgrPuIwJBrsbvarR2AuMXfB62YlQfrEeRByJyY0RJwz
	ueXcPaxYS96h6h2T4Gp/CvxgrSCtRPLAUZvq1PkTEHt4F0kkuJzwXhmVuctgogxaGG9gbJ6ej1o
	m8f7uomnCGcpJ2nq8buBccywFNloC7obDWlk436wTKxfRgptQK3jRD8etlFnkfSFnkCQYEVX5
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr14813650eec.14.1798126680312;
        Thu, 24 Dec 2026 07:38:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49752770c88.13.2026.12.24.07.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179807563564.84257.4255806979003968176@mail.gmail.com>
References: <179807563564.84257.4255806979003968176@mail.gmail.com>
Subject: Re: [PATCH v2] io_uring: defer request file release for task
 completions
Message-Id: <179812667938.142867.4495705420720438585.b4-ty@b4>
Date: Thu, 24 Dec 2026 08:37:59 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 24 Dec 2026 09:27:15 +0800, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Keep the synchronous release for SQPOLL, where deferred task work would
> delay the release until after the completion is visible to userspace.
> For task submitters use deferred fput in the completion flush paths so
> ->release runs after uring_lock is dropped.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: defer request file release for task completions
      commit: d8d90e5c1d36b6f92921781642adf3e9986d152a

Best regards,
-- 
Jens Axboe



