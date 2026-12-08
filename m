Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742500;
	b=5IX851DLUvJPFFDF4zYu1MUSpKiBIFSbIKnhkC1eFJsIk1gAPSE28LJicFSC2nQRUM3l
	 ZznhAj3RoVGRpXf5SWbyl6wCEczmfog/dL09l6WmLKKgApsW9npEdwpmYi4rjqHhul+rw
	 e94GyczZ6S8xe9C1chXo/wdV+0rYU3ZoCjXksxeRtjwd7ooZry/Bh81WVG+jUxYDVBQox
	 P09DgPtMPgMSSev+/plY3ggSdvW2/If73c8/H80JIp7GjUsTVTdFyorKTx7zd0u6tQ955
	 59v+76P6i8NtVMYMwasMOOnqgdJPGbi/Ul9UAZoa7CxfmEu4uJ7OiLhishLvunqukDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tz4JOVEv5ybncf7vp9Y4fFNjCzheYtBWyUkhbpN0c3E=;
	b=ckTt6arCa+nJTmQayTtWbHyOnmd05JAQhW1um/c6Ci1Q2oGvBgrEiTTgX9JrjaiKQcLb
	 Ln7mv1BVVNmc4kBgsK8/s5sQLjOVQ7L2LJbtmDuRWeN0dv1CvjAufhCoCROt+tDBW0RCN
	 IrDuS/w/TdKox1jntI2kAS0L0azqdfdGCrnX1EKMKoab+w45gvO6B4a0WgCRHSziisafO
	 RQWHbq93IX17uAnZUDog+YNZ+x9FBQc4GRxqRS4a3tF/ooUyvm907V341otD1SMI0NHRF
	 CE2FD31RA9RGL2Gfi0JOQJLJk6Dpj5tyAGF3q3NmrTk4u1nfLuELE1Hjk3YHTBZQPiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ge0D3hxU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E33A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E33A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ge0D3hxU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso4884745e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742499; x=1797347299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tz4JOVEv5ybncf7vp9Y4fFNjCzheYtBWyUkhbpN0c3E=;
        b=ge0D3hxU86RnGfnBSIBZapnATqNOpii3xYq3gDBqWIrxpQ2a+i8qQoX7ZQDbZ6OCpf
         hzED5gNrjr0CIl8HAYI1LyEkeiJqy0dMwEwQS/JQNyOBkrIbz5zU2AHgn+Be8GtZyDph
         tLDKaK3IM1wjvKme6W4Gog5WgyXtddfQH6zOzDzrJyOp6s+P7d3q5B/akzD2/1pFcBux
         Qqr0UCa5+VplF9eF3MnVi/RV8aXy8ft/l9FCJXzkBH3iVd3Oycsm5UOdXJg4V9NMQQ1L
         o5HHkFqIZw/bvccoOM1zoUcuyTkOb9FTC/B0hqDpW4N0OrLcYM5hyg9kR+9sxb7Z0trw
         8m1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742499; x=1797347299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tz4JOVEv5ybncf7vp9Y4fFNjCzheYtBWyUkhbpN0c3E=;
        b=FbK7CukOD7Di9XObKrwT/jM5QbWS7fKJmNhDrONTV499CSKM6TySEuXXbMM3bU0PRv
         9PN3ZEnVBJRQluWp5+WUHL0OstFLATL6Q/7FDQpJgjG0CSdGx0Wnsg0su8Gbyc9+lMJO
         UZFf8Ym8Ng3VaoF56FAOVYco3XzaMzHKrkyqjnPO6KpTGNp44/B10n1VsNZmKMBUwbjv
         skCOXcZsaNlCqMuwNqRMxafFtvFAPnATbvtnvwzj6DGcg60tZCvlwmRQUyawI/osZcH9
         00ZfuBSNU8O7/iK3eq8Y6OfGFYvrCEAn1kobpMd/+fd80E4JfVWWpfR8bpfzw8Vl54SZ
         GVZg==
X-Forwarded-Encrypted: i=1; AL+hErHDXC8hxwyywdTatA/xcQdhglKEJUP8Hryf8d3dLBMmOSlv5YhKZrGQYraQE9M6eHdFmEMId1/+6bK+OEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pQ6+7aWj1vZ1a3TX45tau2JIAzkb6qn20QTGIPXOchtZzRRGE
	+Vd1Z5kIqqpNJpV2nzxeKB1m3HbJk+bHhblXkJxHGQ/QBRY+Rz0i477s
X-Gm-Gg: AZFdTZcpsBT+IrBfGlburv+86XgFOj7RRCcHscPp1Nrs1WnuCqs17ft/pqZOC4LxCQh
	lyaXc6tFJyHUarxJ9Yu/XDHsU6S0OOXe0wmS6ISxl9N81w4nNVhizsAp5QIVx7VlLJdIMHgFHdo
	7fTpZjz+MA4HjMNf9PcDlAXvwsiuK9l3Ynu3ACVICL9cbUDKIT6gXnQqXdxKSKeo/WjS+r9/LtR
	unRrZVVA3dITzYurnT/hiTLCDkc8pZVfgmcmmbXv5+64tkoi0RAQfvQUs9PObbOEQ+1n8W8LOal
	uO7PRq9KiRHW7YEXR/dCr9v6PAcE8KMuGdKtsGfBx+DnOCFK9ujJySgZCQCGr5k+02uFkOaotUD
	neDxT8uFpGlY7gJeApHMFqKmZUKKRvev1BUg2zP89rKlxnNKVtieZY7AITJ+rKVXMlqXHj42bnG
	tu6+4BKIACIA6osQLqEwFp6NaTVBFB6T1hdrfmOtFabyBhpzG9A5GAWN+TtV/vH3GhF6buthkpK
	qfKYNa5gQb5h+Qbq6sdW4kzotCEo6fulGijbSE5jh/Sn/2SlBHZYpwiWSBJDzzBWeQrVdeP/OWb
	lVMf+ouXlQ6v84A2zmFiqG0AWwDR8BFBHKCCklTV
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr293782955e9.5.1796742497678;
        Tue, 08 Dec 2026 07:08:17 -0800 (PST)
Received: from localhost.localdomain ([91.223.207.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm49466875e9.3.2026.12.08.07.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:08:17 -0800 (PST)
From: Benjamin Saiz <benj.saiz@gmail.com>
To: ziyuzhang201@gmail.com
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mkp@kernel.org,
	James.Bottomley@HansenPartnership.com,
	aacraid@microsemi.com,
	baijiaju1990@gmail.com,
	Sagar.Biradar@microchip.com,
	bvanassche@acm.org,
	thenzl@redhat.com
Subject: Re: [RFC PATCH] scsi: aacraid: Fix reset_host deadlock behind a pending ioctl
Date: Tue,  8 Dec 2026 15:08:06 +0000
Message-Id: <20261208150806.3485-1-benj.saiz@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130092742.61003-1-ziyuzhang201@gmail.com>
References: <20261130092742.61003-1-ziyuzhang201@gmail.com>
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

Hi Ziyu,

Your RFC leaves out "a rule for when an aborted FIB returns to the
pool". I raised the same question from another path two weeks ago,
and it is still open [1].

In my case a signal interrupts a management ioctl: aac_fib_send()
marks the FIB as aborted (done = 2), and on SRC controllers
aac_intr_normal() completes it on the late reply but never frees it,
so the 8 management FIBs leak one by one (reproduced on an Adaptec
6805). The reset flush in your scenario reaches the same state: it
calls complete() without setting done = 1, so the woken waiter marks
the FIB as aborted too and returns -ERESTARTSYS. aac_fib_setup() then
rebuilds the free list from all FIBs, so the FIB is not lost there,
but who owns it during the reset is just as unclear.

In [1] I proposed two directions: (a) a scoped handover for
ioctl_send_fib() on its plain path, freed once by aac_intr_normal()
under event_lock; or (b) a series that first fixes each caller, then
frees every aborted FIB on completion. A completion the waiter can
tell apart from a firmware response, as you suggest, would belong
in (b).

Adding Sagar, Bart and Tomas from the earlier thread.

Martin, James: both fixes depend on this rule. Which direction would
you accept?

[1] https://lore.kernel.org/all/20261124124758.3485-1-benj.saiz@gmail.com/

Benjamin
