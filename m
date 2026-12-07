Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630125;
	b=nt+eKTo/L2Do+swo7lqMXkt5FWjnXFMYG7v5fKHJHuMwb0glVBRuTdb3HjUnuyOBQA7K
	 d5W7cZhzmqE2H0G4jjfGWFhYt+HGSVcySCB8vtz4OCsM9mbKnMlpGoaaaKEGNUZKQMHnu
	 N4nT3/vJnu9vLbHS5+lwoLr1NqZcto96e2cjtIl3+SilpDkZ5FtUBMkl/fanwTq3mmGeG
	 ORsTYqlw9Tk3HRDKBIjddYy3Dm8HAW8YzGImsPK0OY/WE+zPz0xw+o8zHapYuMXLQIasT
	 ni8aHq6yU9ixQs+ROTwukXi9CPI9H8myWxCj2VExbEfSLx3hE5ifGsTwzE3OjXj/eFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
	b=Rv/dZtQxlj2/WAqdrtmjZ+DeHSLLszHvp0aqCNzVkTxUX/gPy4Yww8XT6s+MxUPI85FQ
	 iyENqJR3wg8CitehfgMdTtFomGYkyg7UC6JbmBy7c04r3qjSl7fER9oDcLQ2rfuB/rFWl
	 3f6eYusFtmGaEdUGCTqY635kh6PBerP34lHq7g/WYkQ8C9RFAembS1mYWgtkOOnnrebK1
	 D88SPSWwPhXTHqzW7ExxG7RYYxxnZfyoiU/8TBqwppzx+8ah05EoVpth+QIaqA61M7Vo5
	 UKrY9okyZSrpZdgPxdOe8OW1iePHzx3+Pdtza4BjNG+SvXUkcPO/rmuGAzM5BOz6zIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2412LWg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83913606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83913606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2412LWg
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a7cf5badbso396174385a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:55:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796630124; cv=none;
        d=google.com; s=arc-20260327;
        b=J2Kcuz7P14pCkZ+jFc9vag/p62U2HiaxKCOyTu6bUcpGRK6b974MhBONY76zzSVFug
         odU517I2Asnm4dD7O5PODwIzcHCrE4D/p/QapCRc1qseVkahNnPWuGDoH/y+7vkSFpTm
         IrFUQXT1u3JHI4CK6Ln9J1PS1oG+V5eQVegLyOyk+QpIonjwlMvVh/e574lidyJnCqwO
         VmvSCWSRMTXVgHSUIFe26ILRtWT54dbWJKROGdB94izYz3P8npxJ5MVscltBzzGKEBi8
         ym662oSrThp9HzHjQ7u1i9TyObskERTqEHH2Lfam5w4FGb6x88xbwP9b/7kgzqwHa3dS
         9uPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
        fh=ebxMQ3uIalXpbBgn6d5qysMSKrt+QziKf50AoOJ6EJI=;
        b=s8vZ0k1jUk1dnkb9X8v/pc2mxJHVruVWq7+C4JV/ighJko5ubfYyS/VmVl6GUGxaEv
         V2GC6PkuBz8hQ70+FyX+jt5Tj8HNiAtjHEw7x05CtC0rI+UKdCDFMgYeEjEx90CKFXCQ
         O7wvGT2qJL6SAuOUPmmlZTg5HP03Pk6P8kd+nBRm4pWjVUVLg8OwhUi7/X5LwZpJhoy9
         MvuJlPvmCo4JbVuLSvPGUV9GRRf4T0AQT8z3E9VIw1JMLDgDhEoDELLmqruzANZEwHvF
         E8euML938uhoZxZWfBADbyF2WAtfq2GYsQsyXJ5ZpGA1L1ixgYYW3IeZUaT95u8r2XUC
         NIFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630124; x=1797234924; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
        b=V2412LWgYrKXV7L8HzGpKwwEJ7h6snzcMQBAJ/ErwcCpv46v6EqO9SvrnfrVgPpfEL
         pggtOVI6TrnGc5bUzvC6OlA+JL9ZJWFMBY504Jvmaqm/Uo1NinyU2TKE+i30VM/vYjHe
         7cTANjwKHGXewQcSLh98XPmWarKUvyFbdB3qiNrPfWz7tyQPa1Rhx3fbLRI4wnWl0rbG
         y2xdZXVBKsfCL7gk/bhUzOIM01fEaaIZKLVuGesLnZj4xKQUaIEEQdVVQZO7xoFDBjxO
         fRMlfPLQCWZD8NZ3k2Fw2BDjv78l/iZGk6fJpsa8q1Mf8bqf1gFG5RNFTcMGLz6Q5w+N
         C6+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630124; x=1797234924;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
        b=rOIn7x9/z8Eh68P80qHmPHR61A7E4PGT+N7MefpGPV3rxb5G+LSfBMRnQsSnm1GliS
         YWi/A73C3RtI1hJRgUXaHGxhdo+XhtGLpEua9RHNLYeRh56tANlIYYW+0jWj4VTIg9kk
         Y6qkbB988kTEueCc37anTbo3cJsb0Soha3thjxfm9LiTSJP5K1N8jjNrdKtDwLvA2syv
         jLfG4rHEKj9PpDJFpZCx9vRBmnsTp4SPDMXfrB+vG3e5Ecfc9HgXiGnrC2eEHZNIZxH6
         V0M1H1g5CkptQDX9Q+Ejn8ptHaNXBJgVLQfrxbCkX8595POXUnlepcmSBoDpiAcU5p0U
         T5nQ==
X-Forwarded-Encrypted: i=1; AL+hErGdbgB2LIsGIjyaLk84+SnOBazhKV7k5k213rb2aHdVSIBsPitH3KUSl2xINoNPpVsch/3rVtQlNtcxGaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FUCLnPYqxopeLokOieRsKVcf05LcOFftbkb0v7zd9ZFzpJGOo
	8HXFcRSdm8EPe0bismGyw8ooFeA87NwdAAWiKBPr+UAQbzcSTjNWqV1NS8uJTYGnD4bUIsIH8Go
	RqtuqnNivrisdYMnEuNOqZPAu473K2Ag=
X-Gm-Gg: AZFdTZdxC3B0EDUkEMhBsWnMP21YF3FTDTKCnTdXPT029+CUTvCBmHC9qekutztqDMA
	rah7FyT2uDoKdYtkMKGI145ZBpB3VWNgQ9oXn2pxl9YQrdb4TZLKV7XzIDDga5s5QqkAz8fm3yN
	+G3JZPtQHmtel3S8apPXj3XatdwhivZib0s0lMCB/0xLsnp0EyaMzE7O6nkfhyhQ68T//Sf0ZCH
	LwN6UCaQV4psrhTx9CWhkLyNIoaya66dsh/sGAqATAUya6HPknzE+1pdsGrw8wNYVy5cgy9itHS
	uGCRsr/dkyjHcclWyTS1dV10eMccNuO+wU2cXECJ/VKGbqoLfHyT74sDmWVI3e+/9UuXhXEjRTK
	QUl/sbOk0m8KfXy501JD3gGSrbtTPduSHpFZv
X-Received: by 2002:a05:620a:468c:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-94a721861bfmr2078081485a.1.1796630124351; Sun, 06 Dec 2026
 23:55:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 23:55:22 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 23:53:51 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tasos Kozis <tasoskozis@gmail.com>
Date: Sun, 6 Dec 2026 23:55:22 -0800
X-Gm-Features: Aa3M54ryhERVjHD8W7Hpn84j_kRA836rYSlGizIjqCnftaNqPlcJgysg4YhZTfs
Message-ID: <CA+ycdsQXYY-2C21e_V0hXZJ=xZ76eWx-mtsgHcu6xZXwrKBFEw@mail.gmail.com>
Subject: [BUG follow-up] CH340G bulk-IN -EPIPE: successful local RX recovery
 on Raspberry Pi 4
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Following up on my December 5 report about recurring CH340G bulk-IN
STALLs on Raspberry Pi 4 (Linux 6.18.65+rpt-rpi-v8, 1a86:7523,
endpoint 0x82), I now have hardware test results from a locally built,
AI-assisted experimental ch341 module (rxfix-0.1).

The local approach is scoped to the selected CH340G and uses a delayed
worker, RX URB poisoning, usb_clear_halt(), unpoisoning and RX
resubmission, with bounded retries and lifecycle synchronization. The
original error logging is retained.

As of December 7 at 09:52 EET:

stalls=5
clear_attempts=3
clear_failures=0
restart_submissions=3
submit_failures=0
data_recoveries=3
pending=0 awaiting_data=0 exhausted=0

The data_recoveries counter requires receipt of new non-empty RX data.
At the first observed recovery, the userspace bridge remained active
with its original December 5 08:30:03 start timestamp; no service
restart occurred during that incident. The bridge currently reports
receiving data.

These are preliminary results from one physical setup, not proof of
the cause of the initial STALL, comprehensive safety validation, or a
proposed upstream-ready patch. The STALLs still occur.

Would this evidence be useful for the upstream bulk-IN recovery work
discussed in September 2026? I would be happy to provide the local
source diff and test material for review if useful. I would appreciate
guidance on a supported upstream solution and possible stable
backport.

Thank you.
