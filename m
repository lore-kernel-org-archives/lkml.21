Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692961;
	b=NYmsTPdR12lR6iCqbypnF6P2qbpSp2lL028j0DUS3E10mcSpWoHL/ySrqpsdiMg/7HVB
	 WU0mfaHL1gIOODtT7jabtnOng8XKhbUxFUibxjiLjvkBb5ccPqCTf9rsjQmowN6aG9s72
	 y4RN6ALLbgkIt6HMpqeH3kAiQ2z7zICSR1Zc5OTkoBmeGhtlhWdMqWOmwCNoPqkqKRL6S
	 k2d1rlI2/FossFQa6pT5AVkADHVlUaqOSTk6Z88/bqML01iWz0I6Uo+gmuNQx+5/nO3Rw
	 tInEYxrWowdHOr1U/JU7UUGvgPFbsfdGkBEN5P1rj7njYPlRoXQuVj+DrOYjN4YGbCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
	b=sArDOC2iIzPY8ookvpXG41smn2qjV4LUJACkMQMgelfRSgBpwLpGmI3rbZkrQdsvTP17
	 feqOpsNRHqSjO9tV8Loo8gRUuFaejzCWmCabiXT3CZ4pqQFgp2oCGGsNWBxFbBQnJeUo5
	 2xFsq3eiXulYZBtd1PqSWg32aXveBsDjMznxf9PCk9Fu7rsK49qE4hDDSKmek9FS6Od/4
	 kWYg5rvvcNmVaB0cr8b7SRmigJRSAaJkdcU+6S5pPVXgF92t2F8pDD+1vHs2tJ7ZNguTg
	 0H/KKnESeKAW4t9HwwWd1vBjd0QtL016G+/+gsfz9QZCNOuXgC2+kaICLA5soGTtktQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3ZvxuRK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3482606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3482606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3ZvxuRK
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4af81963f35so2643637b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:22:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692960; cv=none;
        d=google.com; s=arc-20260327;
        b=Rr9MM8+RbHKBjRX+aQHWB7lNHd1JVKu8Z9Al/2l/L1YNjCDtcIL2xlGnc5bi7TExUW
         IsSTRs6cVd1aHqhZuZg459fcrbR2ORfCamKhnw103Om61HIMD6B4Q1K21Yfyc4BAH3yd
         cscdgh6DR5Ut+m3e2B1eIfyIXleok0cqRl8Jjd0lGq041qnZZlpxzdTjvZwGLmr49/hs
         p198ntygorkzKMf3N7FH2u7cYkWQVLBRxDIc1TC1y+H9w6seC+OsFH42ytFmNhb31PCX
         w9JAP7TiwR6LjpEcJ6DJ3E//iJZDXtuLPsI7HzuIvQPlHn/apwQU1UBa9SneBuOIk028
         iuow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        fh=Uu5nirtIW0BSz44u8rgVljTBE0nhtujHUwuhyJ49/Os=;
        b=ArEAPEtRJ+UUg7v6iqymKOch1pMxZja0bwCwEvgMYWs96q2L3NMzjEodSeX9YSDcl6
         e78nKj/lr8frlVvE6OptDH6Zm6UGLnEkd84/A+l/dXHPKCUWwIKBZ6bqdIWxcvn7MSw8
         iwGNmLH4yPoug2KEBZVuErhxGoN33GRxJGvQtNzA6lHgWhI0ahY60jzHD/po0OctnECs
         hvXukVRVLE8jnKV2z/a0XXKN18EpbF33gr2aOO8DeCdTR3v/OW844Ys2SU6X470Jt3E+
         9Cyq730JgqaA1si0xWz1Vx5fLdXOmU6droMSUECpPR/uwmcRbnnAd3Oy+o7767WAwgXw
         mItg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692960; x=1797297760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        b=f3ZvxuRK4xtfTOolcYLFSMkhA7rYIxychODzgqQyA7jUWaD13R9Heu2feXMsN2a+Q0
         NpS4H+nt0YBT5Vix7KHY1nLB/HNrXOzVYe/Hza1Ylm7Em5iexUUBSxLrdv4T+wNcOKCp
         jwtO/WbjPySZqJAt8u1mmow49SFAavTNbz6d7/M7hdF5xN2fTd+Wqy2CE4TIpYJccsJC
         bUtRIP1KcP5P2Dhma+CV7ansV5etGsPYODcVFsp6fGDa0wyzZ+LmSZyfECDGSPoQSKGI
         wP+XEBtECM7mTT6WuoCeS1RMDLUpvRbdSQhlL8ywpehqceB1jUX0azS5lvDKwKMmlhLE
         Gn/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692960; x=1797297760;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        b=D/K1esnGn4fQYCuIdE+PBIqWHDqcUJFIehYrMWIIZifbVwnMJV6qwyogjeKIJDUNuM
         5qEVrmEcQ505UTrNPY/2PP0QgAs996w2fcARnuot5fse1CxJ5bpvYpru5BVWBSsJuiNr
         nrBRTBFD7LaMyF0NCfBlTMoZboWTDntMw3xf6hxSe4OtjwV/OskNGXlv61m72CVrVDUN
         IH8ThcWLAOzwO94sj37kXSjKrzzsKOMl6+kmfNP3VzfkiRO+5PIHJNQ4Mw8YjE/B0RiV
         BfBKbG28gB7FISmakI4nffGiQQg3R9Zk9dizSj0ruLG1+H5QYoTpTrwA3ibpRNnAHmY1
         W43Q==
X-Forwarded-Encrypted: i=1; AL+hErGan5iWlBq8BkVWf883bnLBtkL7ec1z0o32F4GjN/QP9xBCOHrku3QGXm0XMJX9F1Qs9Ecdmz2K+2Yu1rM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ji8idjn3CpT+IFIiPCUf2VZyK1yiLB7nPOVYWg24/xb7Uu9Lp
	3W/CatAdqr4MsT+/AXOcGk27eNnZuh1xFi1I2icLt/7zW8nfDCGIybzjgiyFsDGSbZ6g94n2nej
	/ohAkOFDPrmkqMJi5h/RMfbmKvWs1fQ3Voug3UHHpAuOr
X-Gm-Gg: AZFdTZeFr9nuzI0vzGSg43wAfUkGw9ScGphXpNVqo1kHOnWKzZwro6IyasK77RvbBUq
	9ylsXIYjaFysp1p4FZdRYMmJTm6skfCvuYnMg+3LT0GIo4L2nKhTqqz3NN8Hf1zD12LddW0E+ch
	wMWw5IP6VtCVCGKwGsmRbuZ2F6Q+rnT2lCrqTyRwtMr3YrgOVJEFspv3z04g/JWM2f0ztgwpHHM
	qOKV/khLKkyl7+/8V9dljoJwNbD9jeGGdHXb/p89mCO5A9SG61Z7jV02iSUMHNi7Iy0ddNGKlA5
	L+I70PfIk3ZGAVxDRRQPnuHjW2g6LUhTFMYYvu9fcphkKYXGVpeVtZE0hq9d07MctYIx0+5PJeP
	K62iw9+dRPuBzkLtKgOfNaxtdLOP1OkpImDmuP7+zL5etIQQ8r/f/+wZRPx6cVtUqL4pPn0eu5l
	uspiiMMfZ+5bNCwGZW1kMCdibIKHAt7gKOOG3OEgZcLluJbR8M5Ztd5u9oLETD
X-Received: by 2002:a05:6808:13c9:b0:55c:127b:b769 with SMTP id
 5614622812f47-57f20716336mr12231301b6e.32.1796692959657; Mon, 07 Dec 2026
 17:22:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223647.472703-1-dhavale@google.com>
In-Reply-To: <20261207223647.472703-1-dhavale@google.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Tue, 8 Dec 2026 02:22:27 +0100
X-Gm-Features: Aa3M54pZ-le9qWGqO81_Sqc35afF23QWjUF-9TgZhlV5_UZb1MMFTJ-WN-Cxe28
Message-ID: <CACVXFVPv0+=zJHc5dMiJB6keBErfa2uuafAKPt80Jz1V7-yTBw@mail.gmail.com>
Subject: Re: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
To: Sandeep Dhavale <dhavale@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, kernel-team@android.com, stable@vger.kernel.org, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:36=E2=80=AFPM Sandeep Dhavale <dhavale@google.com=
> wrote:
>
> ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
> so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
> When the last online CPU mapped to a hctx goes offline while requests
> are still in flight on that hctx, blk-mq waits for all in-flight
> requests to complete before allowing the CPU to go offline.
>
> Because ublk requests are completed by a userspace daemon rather than
> hardware interrupts, the daemon may be unable to make progress while a
> CPU is being taken offline. For example, on Android systems where
> snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
> system suspend freezes userspace (including snapuserd) before
> freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
> read (such as readahead) remains in flight on a non-boot hctx when
> userspace is frozen, taking the last CPU of that hctx offline stalls
> waiting for the frozen daemon to complete the request until a wakeup
> event occurs or a hardware watchdog resets the device.
>
> Like loop and dm-rq, ublk is a virtual driver whose userspace server
> commonly stacks I/O on top of underlying blk-mq storage devices, has no
> managed IRQs or per-CPU hardware resources that must be quiesced before
> CPU hotplug, and can complete in-flight I/O from any online CPU once
> thawed or rescheduled. Set BLK_MQ_F_STACKING on ub->tag_set.flags so
> blk-mq skips the CPUHP_AP_BLK_MQ_ONLINE drain callback and lets CPU
> offline proceed without deadlocking.

Good catch, and ublk is similar with dm-rq & loop wrt. BLK_MQ_F_STACKING.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
