Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660517;
	b=L2dBR7unP2pLPwb36ybrg0CNSI0E5oLoEbTT60+YXRrvEgs3ujUZy/cxCz7Qsod62vx2
	 RbLutlJSLBERMCHq1+qWxS1ddg4opiYSau6V31C5UZu2OtLcayQen1HW7uNexNVUVI0tB
	 3MEVrGGEP7L2Q/8cY2maaVmQrx5rX8hBVPuFm4obmnteuQpoVX5PA3NEDNsRfFTshpTqi
	 tUPXTjtLpXH8JRADijPau+gQp5QEI+A+Yv8jaOikAMfnS6T7rolT9r2gthyuSosrYCJ1p
	 MH6IEXwKNjOQT38+Eil35ZBKKmRSzbeXxstG/8SgQvQtZpyoxbd1Y3z9p8rwTOeAqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Qsn9/tD7eVTryuDAIxNNxv/TSAuJlsD+eoVCSnE7to=;
	b=SXuDaG63I8h7C+7utHFqNHSOq+vOVAkKS7qXMCY6HC5hNoBChkq7GzImn84kUsura/Ww
	 ZpPGOMd8+KM6AoLacM9acOClKa55AuLJ4Xk7ack/Enu8Limk6AHLQelMUbdC3YQww8XF0
	 un4NF1Tj8AZUq1QZvn512XDPsPuW3YRYsGUrUrnQGOJTiJAK7D7GU7UEIEcmzV8bVmNfN
	 xtYPmgJx6E1M0KobqUFfBqUBuCx7k9+u+iZsJ5wtYEvyQO7yJqXSNP2PtQKpOYj0LrIha
	 9ZVnfwytKdfVs83YYvSVsTSKvzCMm+fvLo7+CRCE1e+c7dHLjbxDhChwKyZrqSUMXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG7CoKq0;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25E2606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG7CoKq0
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aaaso174996666b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660515; x=1797265315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Qsn9/tD7eVTryuDAIxNNxv/TSAuJlsD+eoVCSnE7to=;
        b=xG7CoKq0Ij55JsVvFnBapBoUrd1Dc/Tz2M9/8xfMu1ZLNSanJLfq+EUbvAunLdOYPy
         nvUbte/NWZZsR9eZCFYtxevnRBVu2ExjVCdlbKjsN9wV/cxOy+sEF9Lip8bfQtk0fFpa
         uh6eDyAz6U5GZDwBatYEwhm+WaQzGVBpJ566Q7OBduMOXaGgIfdchbec8TWyRfm7YaV9
         Pnha8CSKpzC3gEmBy9SdhnnSWWDjEj4E4bHoj2ZVfN3lZxRJt1J7uilHOil2sXtcd06X
         nX3GkCbd36+coU5rDXAW5NCDJqKWdnTtsATBU7WvInL15CR1JveK0/U/aV8nk74Jh4u/
         WpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660515; x=1797265315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Qsn9/tD7eVTryuDAIxNNxv/TSAuJlsD+eoVCSnE7to=;
        b=Hs1somSAcmXRRPNTQe80V77gTM53puvXvGj5/8Euwh/xFQFwAnT5nCxKTFRYauJcgV
         sQouQRW/ZhElXmtLmvcuLSH/ar0X9/rhRkiqBqPvbwARy1W6tmownh/30qceIiz4lyfK
         lDZ5N+fEA3zy8e6EVMPTA6VcYSBJ+OoYiBfwJJh8IoJIClE18Gd/f8tO7RimySgaMEgQ
         /I5YX+x15MvrFhEYvDjTg8INPY++cPrNXtz0j3+4uphIyFAtIsRzH/iEaiVGsWRKihWc
         qP7kpmGtLK11bVZm8jVYGA6P1gzcWSl7IHKlvZSFwgmbTrcNqahgH4uDzjolm6HCZ+sM
         mNhQ==
X-Forwarded-Encrypted: i=1; AL+hErFLg62caePmEsU+P62LZtWeU/hwrMlBG+zNPOKotqc7Dy/SA2UM09Dt8WsB8FsKjB0oIuCVbvfzFAh7+Sk=@vger.kernel.org
X-Gm-Message-State: APuU4Z858ps++i6BLiC4Hgpe/3UOn7tVolT2khRZmQRCZNreVcPLtVbN
	n4W6hTqeBOaNUKffeDUr2T1HCn9iUOy3KzZPDb/nXGpaaKcJowu5viev
X-Gm-Gg: AZFdTZf2TIOX/v9G3ZI+pFfvSJ05OXN6EErBUOtdVNJIAF3Winp33mwkiBT+jwFT6z0
	V5hN5U+7M7rbx5Qj/EHcDATtwZQRTmbMkkmP1TBwfrywgT91pElif69veR9HVtzUhDq8tGcCw0D
	BVAbB2naSP9AEeTSo0fUHL7Gpv0XFK1TVsAy1HdtG/sBZxsLW12wDdur/yK3JxVuo+aKAEuSj7j
	opFbVwRit+LfRjZHYRWeiJmPur+moq9rmymCZtzaArWJpSFCjtDK27/MFzvhjMlc44kjC3tKxvY
	YnZ02Lj22MCU0BR5HsNeJxzfm90XsvTpm7WLZ4fDLJ4FNhIIACt41iTj2UGZHYPQfyrpujBkh4U
	pyFM9xFKPv+QBlx3ZrNqgCt+VQspP7fGxHsU9Y4M864Yz00X8XGvsyDOd81eEKzyKmJT/1bl+0+
	D1xrR/Ez1PZsAhXPjTd0XZdtBh3ooH2APRubgz8aqRIiwGLuHw/6ao6FNHpffAn8DAtVLA0dlxw
	ixekBtKNWVjor72oTX91HFkzsr5F3wlvQxH1sFv16DANSC34a3gIrSA+yuLmKkCPRuPSW+C2sfe
	TxTsY+PATzIQq7KVDR75uMRAWuVrKzCinIzkBk9L4TdnMcT5+YG9RJzOQTe2aTMiKBZ2uemlRms
	FvRAg8/TyG1dMp1SkrClW73zNrNfR51nUWFuUfkKrd3erM0gQSECs/zwWhlMszFGAxfNwDuhow6
	8bRahXut8lupDkcUKVR0Fp93/hiQY0YyFrhJbjoS9zT+f7bJEBLHvVwya2Xn9C2eusZqh6gzVJu
	d8LgYHD29k=
X-Received: by 2002:a17:907:73c7:b0:c3f:7e8:235d with SMTP id a640c23a62f3a-c5261a38b90mr686902566b.5.1796660515068;
        Mon, 07 Dec 2026 08:21:55 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64dfe3sm437234666b.84.2026.12.07.08.21.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:21:54 -0800 (PST)
Message-ID: <a29475a0-c270-4b4f-a312-374f00640fe9@gmail.com>
Date: Mon, 7 Dec 2026 17:21:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] jfs: drain lazy commit queue during unmount to
 prevent use-after-free
To: Tristan Madani <tristmd@gmail.com>, Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 syzbot+c244f4a09ca85dd2ebc1@syzkaller.appspotmail.com,
 syzbot+885a4f3281b8d99c48d8@syzkaller.appspotmail.com,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
References: <20260501110236.43226-1-tristmd@gmail.com>
 <20260505123330.2822833-1-tristmd@gmail.com>
 <20260505123330.2822833-2-tristmd@gmail.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <20260505123330.2822833-2-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Tristan,

I tested this exact revision against Linux commit
5d6919055dec134de3c40167a490f33c74c12581 with the KASAN and lockdep
configuration from syzbot report c732e285f8fc38d15916.

The unpatched kernel reproduced the lazy-commit use-after-free after
24 seconds with the original C reproducer and after 20 seconds with
the original syz reproducer. With this patch applied, both inputs ran
for their full 600 second test windows without KASAN, BUG, panic,
lockdep, or hung-task reports.

The patched kernel also completed 1189 read-only remount iterations in
605 seconds, covering jfs_umount_rw(). A clean mount, read-only
remount, read-write remount, unmount, and fsck loop completed 370
iterations. The fresh build and W=1 build passed. Coccinelle found no
report introduced by the patch.

Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

One detail concerns the c732e285f8fc38d15916 syzbot report. Its
original crash has the same jfsCommit to txEnd to jfs_syncpt path and
is fixed by this drain. The same syzbot page now also groups later
crashes in write_special_inodes() called directly from
jfs_flush_journal() during concurrent unmounts on a shared log. Those
crashes have a separate log->sb_list lifetime race that this patch
does not fix. I would therefore not use that report as a Closes tag
for this patch alone. The relationship is still useful to record:

Link: https://syzkaller.appspot.com/bug?extid=c732e285f8fc38d15916
-- 
Krystian Kaniewski
