Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392416;
	b=AoOOUfovp2S+Up1qgmhf6o5sdcA2iv88vyVzwVyAI3q8a65tf3x4GeRouiAzvzJsdTEt
	 egICx3BG/q3xiLz+vs0WOfbe65Z1nj140RLdiRXbjUkc4coCGjPfd+wG95wjvC1vc2Ac/
	 TmrSLOJQtUEyXgrQUR5e0QKcWAX0aMsz87TpDzx5LW/f3OfURdO81N7WH3KaqYuoKTr+D
	 KLtnsT5jgokwBr14GX/z33wOSycgUh2ee53ZoruYykbB0YVplpOUlr6u7YOHSeTzWdEYR
	 KloZdYPq94n6NngeaOQHogbBYsdpLNmzZpx3TXidkMM+zkrKR4IDU0z9aav8N5txPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rNql0SrA+NnaZH8a5tIAPZUV1B3swxJYTji5aFMfFFo=;
	b=Ej3qA9yPB9WmTvh2J8EMsqnDnIJmbHoObhdSLXrXFNrZHzH+Ge8cRSrEjVahVeIhWLxH
	 phfk/97L5er0StiUOqlOEUP8HoLHZPa7INMsYOtNtzN619vdOeSiDoNkVzNgfRlRD0rnt
	 kMbLdyqZnh3NLIkqPVWZNDsqbrnX1hnyFtIA590ShUKhVMahkzz01cEkPj/TS4RAoGeqr
	 ZVnq/YEj6Ya2z+mmsnrZFTcWSbMYBlesUSChS4R1+jQKv5LsizBeC2M0QW0GAupA5FjeQ
	 P/Arwt7j9+D3OlKqNIHIoOyrlRk2WyQQBHcWkB1Ai7y1CTQny9WxaWXxIv4dQj7A5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbir68XR;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EAE606A685
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EAE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbir68XR
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso810641a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392415; x=1797997215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rNql0SrA+NnaZH8a5tIAPZUV1B3swxJYTji5aFMfFFo=;
        b=jbir68XRpVcVdQK4Mc2HiF0m9j+paWIrUbkNaOAnq2XJCuFIlDMtlbVQRuw+tTgvkN
         awncgSqwvCGAkf8Gg9uL9/4yB1SAMybEEtnXqrSe8hCEi9VyDh92hqnmz7BsAXto9Nqr
         +9iPcsXlHhQAu9IqLEe5Rb62x4BKpqCoKkR4Om9pIUbtERzEMOpNgoS6LsY/P/BvlM1/
         vnNbw0cPC/zXd4PDesbrqem1FOOAfQZCfMDvrufc7Udf7mIkhLVv9zMZnIw6U2FX4EFJ
         CDVtnj7Dc5rnG7gIwR5UrmwJXz94LhYCmJsRPp/FrDB4YO4p492iD1AyqJAxkaOw2uX9
         xIXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392415; x=1797997215;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNql0SrA+NnaZH8a5tIAPZUV1B3swxJYTji5aFMfFFo=;
        b=CbocWDz0jTlrExcgBI1T/yR4pSOvVr2bEnqz6dld1BKte862WfBikzXRFtY8/pG52l
         8MyGTi5eFNHONpgvRaHHjgusn+1lzWCDZNI9o4pB70L2q7AV0T0HAhlOlnfPU1ve6GH5
         zhtSLG28qCg1XxJMDxVBzUdnwrUjGznv33aSt2LOIjv0z6kryyCQjyBwXHaUcGxm9j58
         ifmHJB92mTV1m8t5ZlM8P8IFBNNQPjImdYRZa8s0AHwroBpYDCbQg/qy0CX4wpKAx3AA
         b+xZFBAawRG+76aElvctVxKCiC0v6DT3SeI1kvhuUMCExqZEu9WndZpAN1e2eiG0uDdt
         cIUA==
X-Forwarded-Encrypted: i=1; AL+hErH0NR71imBjm4ap2MHCI3K0JojFIIS7u+m+BNC90yPaIEeYaKYAmUp4nkz5pI1tSrlhDyWvoUUFlK/LNo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXYCM5qqQ/yzhp23TdmKbHwNjRfvrUTTenLLa1rIFu0y418xiY
	GIcWj5D4Cbn9cOgHYXuDmJSJdb0tUj3whAeMZQMQO0eVzPOq6RTAnrvCP6ppP9nv
X-Gm-Gg: AZFdTZdKpco6u42ZIPENceiThJVxSyiVbsN5e4LBAEzTdXEy8JmZikZH2foPdouxvj0
	thhnknz6NKleghvXC33aUOXOOUFnTVltfG2JqqBnz/bjl6jl4k777SPXP4yI+OYD2Hxck34DG4O
	gI4egv9HlUAmHyv65xGkfmLgrWDccG9XMNhU753bCZJOpOBfDkNZnQWPwrSDOFjFkEsMYvjr4Sx
	YDvfMnEFKDVgCBZh6Mb3DuEycluFi+Gpi6M0cTlqFA1sTV/CNovqj5anyACuKrKUX6+9LqwBla9
	LuGTEKFcSv9fX8mLFaHetBZeFPuFLupTfx+jIVk0bMyh2guQeMotwTQC23+vPO+l/PhJwGVushk
	pv7/ku9HUpVa8mG8cQt7SiIqRxNWOj/qj4h8nHzjxLIkpbOR5CcSs/mgsjY2sHM3hS0/Cv0Owup
	DRJhwlnj/jsVCv+ajedaGcVwb4kRuv5221f1MtPV+gKnzHWrIeGTWFkuoNDAFIQfOMcWab9KwwE
	fOyAj+S9zvELHHPx9dHH7nigBpfCockrmMLij619De4lbeZq+vqL5ONxl15Vi7w/WzNCvxnJRFg
	X8HamnpE0ed9x6FCLyzAbvPkUV98ftSFjhKzZI1iUDkcq1RHVUc=
X-Received: by 2002:a17:90b:590d:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b945ea0f13mr1270664a91.1.1797392415401;
        Tue, 15 Dec 2026 19:40:15 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ed91esm6895503a91.7.2026.12.15.19.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:40:15 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
X-Google-Original-From: "ping.li" <ping.li@horizon.auto>
To: ruanjinjie@huawei.com
Cc: Ping Li <leeonion.muyu@gmail.com>,
	ben.horgan@arm.com,
	james.morse@arm.com,
	reinette.chatre@intel.com,
	tony.luck@intel.com,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 00/12] fs/resctrl: Support mba_MBps on MPAM
Date: Wed, 16 Dec 2026 11:40:10 +0800
Message-Id: <20261216034010.2738288-1-ping.li@horizon.auto>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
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
Content-Transfer-Encoding: 8bit

From: Ping Li <leeonion.muyu@gmail.com>

Hi Jinjie,

> The MBA software controller (mounted with -o mba_MBps) takes an
> absolute target in MiB/s and adjusts that percentage based on the
> MBM counters sampled once per second.

From the goal's point of view this looks great: users do not need to
care what each step of the underlying knob means - they just get a
concrete bandwidth number.

Our concern is the convergence. Since the loop rides the 1s MBM
worker, when the throttle target is small, approaching it seems to
take a long time - while writing MBW_MAX to the MSC directly makes
the limit take effect at the us/ms level in hardware.

So I wonder whether the driver could instead be told what resctrl's
100% represents on the hardware, through the device tree or similar
means. For example, if 100% is 200GB/s, a user writing 20GB/s with a
16-bit MBW_MAX would simply put 65535 * 10% (about 6553) into the
register.

Thx and BRs,
Ping
