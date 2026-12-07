Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603463;
	b=B7H75uAvH3i9IAGp/zJEra6gi4pYp4Vzssv0Bzzu/1R1ymbAutMRp+uNs22LG/Y/6Xup
	 3a1dCbujRHAH41RprgAguDbbNcFGXsCaCSwUeXlZHXMGAegYpiU+hwsS8vsYG0UbY6cDL
	 u3DnREAViWmTbIDEYkSydklNkI8ghSO8vWwI/aW5ogJZcfHuuosGyoPVJYmHwbM5Cnju2
	 kYqV7rE39iP6yf8bRSw1Z4zrCSKyvtNERoBbJyl0RlHy2NyWQFDgfaGJmckG/wOHY4Xt2
	 JlMSN/zzZfuP6dRyMr2vcYeWvxr4Zw0v8jOkZ0XSQcV0878nPjtIjzg4V9YcLXFUIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T0o4jrM5tdin4bQsXNNs265WZjj490O+apN/8VYX3ho=;
	b=eusuYSmNgR4/Gb8VYHnU2PRtyvptP8JNEaUXaCOQYjgB/IhaAAhlfmP31vvU89l8MwyB
	 O3fRRByKvVZI4u78mI9tako9IQw92CCQE0zm0GmwZ74Fy99G4aVipTYM5lcanC5sPkou2
	 DppwYx5iEzCivFpmETjKT1SebNiohCL9kPnGFIikIuG4wEf3wRHDKuficUoY1ufBHptNR
	 /i0LtVxipStEXONWuR7Lp6QFlEIOF8m+3X7Xzhm88B0+GjTXjnaRBR2ZERT3LH55J937/
	 Emycu7XMqh5oWWG7aRumi52+9FmBzidaXqLMFyLu1eycgq6pxYbrBPBpyqzZa+1ljtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iv4vwNyF;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7AD606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iv4vwNyF
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6ddef424972so2424304eaf.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603461; x=1797208261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0o4jrM5tdin4bQsXNNs265WZjj490O+apN/8VYX3ho=;
        b=Iv4vwNyFhk4orWZlP4TxnGC1dBaODBxdArBI4ryZ51H9xjnhpeksfl9Z/2rVDgvmLh
         FG/4W39/jBZDBDF6+HKvx7Lf3rmr8lRvar+p2Zmp0RwiE9GAX3XAjTO6gBhJGs1jv9Pc
         yra2vGA07YIDrvyhi2x/JsG2tvYASIuk1Ny/YMEJ7aGllAr9se4I9cwn2QLgXlTa6Wsq
         KOVtCTRy74VHPL1KAT7/JHP8+IcxcgBCPB8Sdmw83E6328vJp0KfMHpsW8FSd6zD2A44
         wIlRCKRi1m7E2EQfgNfb+08CTedu0tcFbtCEeCQKOMw7fbXdF53blZeP7EAReR4uP+m5
         CGrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603461; x=1797208261;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0o4jrM5tdin4bQsXNNs265WZjj490O+apN/8VYX3ho=;
        b=aK7noIF/T9ufUV1UXOGeEJtGqK/go4ohZeo+0ZLwiY0PvKK5psLCYH8twAb/3qb/Tv
         ImpELQ5Q0Ja6scgGmZBC9BYZU+2W4NY84Ox9XwLQswLHV/VeDs6pDgFpcPJWNeqa7mCe
         P/zXZmJjJbalVXlk/f+x6ayUwy8vaN6az1Hp/gnEJwYhKhF8+Xfli2cl03kCJc5DdRya
         cEGKiAS87hTkw8wnlRfXKVSqXkkbXjgFCiwUAVXIbvr2oQ6Hm0fbuJYtefAEgf+XOZhn
         QmKLNe1u5sp6uFUa8RvSWoPa+cMylMsz6I8LvEvVumhn6WRdZKpQbhUZJfoVRpWrDjWD
         Rclw==
X-Forwarded-Encrypted: i=1; AL+hErFGfTAX1yaLY7P3VpzoMr+ihKNwGCQpaHvxMOpiYgaHYbgCzZIuebFNbtXwAmoxWjdNyIouncsgLOuSVnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cfwmlFGIXMr3oV3u9yJcH1KBQ9sLlEglP4wiuE30CcqSsllIt
	FE8vfC/Z3Xq+iAJhehNSEwUna7pYE7O2yXTO/iZYcex/aIJpgcESsnX4
X-Gm-Gg: AZFdTZcd6Kk7MCNceWEqBSMBQhJ6pU56npkYUv9TZgaJFxCJpJXfXS4dtt0qIbOFfqc
	h3HPGIq4HgblMhAMJ109kvICpyRV/AtN3A2MAk6zRexxytvDYbw9uQzTQtyCdRsYvlHZGdnWu3B
	8Qn/j2F6uT/U5we1VGiG68F/pIsPE/wR6miJl+BPAcelvvWJsz8VVtVbXtx98wNxW2PbcMHSymP
	dlM6jNgNWYLbJm/8lj3LUGIkG4DFAgqy3V0/B4o2Fc2+oGHiqEhuxfr9U2adwEFL0D5fIgcwFP0
	lNujf0cBQVPd4bgZ5NyeRrGHUCgN+fxrofkWjRBKT634jqri0BPj+9MbJUCkmSfac4BF2YjaySz
	xhjGvCx/oD8O4SbfC4b6WbdmIzl0VgpViHNqJEFe7o2MI5oZd3FUYSMYZoCuWB5PppMmyqJoSz6
	4i2ZMDI+B3CbFN3IcZz78cx5n7ZvMd6U+7WOjwXohE3PsXOAx9oVSMah98bXFLu0dPu35xTomGZ
	NbF3kBcryt/eYIt8+gQNtkPUeH6kxR6szkW4cqQLMnZ1Dbpo24Y2D/He2ie2CJI+YqlS25ZEgZJ
	ZlTdPyx8yVUfbVmXQxB/
X-Received: by 2002:a05:6820:1344:b0:716:b9a3:e7ae with SMTP id 006d021491bc7-71bf2071dd9mr7026241eaf.15.1796603461524;
        Sun, 06 Dec 2026 16:31:01 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm9421546a34.13.2026.12.06.16.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:30:59 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
To: Paul Ely <paul.ely@broadcom.com>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Subject: Re: [PATCH] scsi: lpfc: Zero the RAS firmware log buffer before copying it out
Date: Sun,  6 Dec 2026 18:30:21 -0600
Message-ID: <20261207003042.3943074-1-zzjas98@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAEQnVQ=9iDA4PHPeHpTiGRxqgc5zLg0T50boF-yinytQAq25Rw@mail.gmail.com>
References: <CAEQnVQ=9iDA4PHPeHpTiGRxqgc5zLg0T50boF-yinytQAq25Rw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:45 AM Paul Ely <paul.ely@broadcom.com> wrote:=0D
> Broadcom has already made many changes to this routine based on other=0D
> code review tools.=0D
=0D
Thanks, Paul. One more issue in the same function, in case it helps=0D
with your changes: read_size from the request is never checked against=0D
the size of the firmware log entry, so=0D
=0D
	memcpy(fwlog_buff, src, ras_req->read_size);=0D
=0D
reads past the end of the 64 KiB DMA buffer whenever offset +=0D
read_size > LPFC_RAS_MAX_ENTRY_SIZE, and the extra bytes are copied=0D
back to user space. It dates from 191e2f749370 ("scsi: lpfc: Correct=0D
errors accessing fw log").=0D
=0D
Zijie=0D
