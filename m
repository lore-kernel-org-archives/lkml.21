Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721609;
	b=nigFJN+heeSmHJmVGIDNt9RjEwu2L7TrUyKgVqV4xkP8jDmah0zSWeVSylWqF2CnY9f4
	 8Hk3wsE7G8OlwExVxEEYVk9Dc28chnAnF0DFrRt++sqd7cwbDtyHtmntZqOnHAVvsmDsn
	 qkJjgLZebPRiGJJs4jDoA1YLoqZDxS87pxlUbeDXCzOplSHF58P/VUckf6Ax4xZ2mA0QG
	 nh/7fSb/n4zgzYhmMF6nleAVkVIQ9EZdRgpJpQYEruUx2SF+brjlSO2LbiAfjWZTxpe/7
	 x4mjw0jwiKD8dJpjICju/TPSW3jsSI+dEgj+ZY+dqp/M+sBgl/oNkasu1YQyVMHLp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=UpiEisroVBrEx7M3FkSBPey9e0JsVCXlEzsOwr/55Cg=;
	b=xXEwrCjAS5oH0I/ZPUit9PQ7SdTVUfa94QPdAIEkwFPkvM6uwAChqPDk2KkF3uAlEo5m
	 bCMwKQzvdJwb41riXHJ0QosF1hJr4CjhxLjiTEnaVmI2hGG4+uLWqxdtwLVmzDNZBqPMm
	 /MdGCqZ25wEdKHw5HCsfIYHRIaUp+GhixBtMpIZSeL4qQMsFFQjVMELVjidhwhbhTTBwX
	 j0sEOgEhedhqI6WNdPvjVYBqbEaQ1xILg4XzS8Gm6Qr27iKPpKH8OLq08Gt6ONwY52eq/
	 GD47nRBrNcqEeRMaMUNLa8ZL5x1d3fJjsscDxb7Y9a65e5k4cPJ4e6sp8wn8mOL601g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naGLIXkU;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naGLIXkU
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f45de3b78eso15711575ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721609; x=1799326409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UpiEisroVBrEx7M3FkSBPey9e0JsVCXlEzsOwr/55Cg=;
        b=naGLIXkU+qPM5uibepf5q3Hg/raWQNRUUUSxySg3Sq+Rq2cOpSFOOKCQEn2/GKapGF
         uUZQ+UB3Dh5OgxfzEehk4Gnzy8XUwTu/bB0fFL9nfW7eP4rjgNt3rUmg0VB95rADIBuU
         kXizA3SuP+6OzPW98nczRbb4p/LTofJasxTJIZhNF3p2d0xrI1SpO8nOeWdqNzsmy2cn
         dE5s1gvy/IECBg9DR2G5vMrrLYB6QRSV9SEmkWsFTlo0V6JxIqIn2ytuc17SK9aLqsEF
         TojtXVJ7PVpScBHEG7Ka9cqxzU+/72ysCCUTPztJMM3UfaS8MRKMXyJ+7yD49InpVMt7
         5ZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721609; x=1799326409;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpiEisroVBrEx7M3FkSBPey9e0JsVCXlEzsOwr/55Cg=;
        b=kB4kde+A2NYYpFiwzBuE6ed3y1JIlQt3dwMfQMblweazGYUPjQqwq2v+Xlq83XtMVp
         JAhB8RLYuaF1Y0oqXJEqhJqp1gMEpQi5U5Qyq5cqw/owuzF6ZFwuxzqkn8kKU1LAMp3F
         JNW5O99jSul8kL+PBWg9tf2RHP58rrx387Ur+LoJ8T1/WXZPMKgzhAvwWonWGr/dogOR
         fRjAJaB7qFsYWZnwBWh09zUIH01YPVRZhh7itSugCbHHZlquPxRChuXai6bRErNT0Saa
         hMnAj6aolBweBXb7OgqPvGMD0jHNd28x2AQEWLT/DTaMR5NBxHtgMzcXukZQouzAOIqF
         O7xA==
X-Forwarded-Encrypted: i=1; AL+hErFIVmFBJIVs7AlqGjYgG8ryezlueHSxVGPbJu8fQ+DdSjOiPIcNYyPYq2k803/OXwxqUSZ8zvNzDd++DGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsRGauKGgZiXvxC60nz50693e2051eEJjmEWc7HcsYrR2qFb8Z
	JeBzYz5hPmGC3LtmI7bBuzcGNknRB/0sbFaAjAbsMkMPIpA5IL4J3bqQ2QezuO2W
X-Gm-Gg: AZFdTZdQ6HOOnRuLTE+Hm3nkazEBR3G0pc37kNbrNskJ0lYpBF/UlWqx2Fl9yzsABwW
	B8ikKGJHmSCtl1HtbJpIIEcnvUfVABv1WpRljm3/mDY7WMSBjiP+63EMfRGvGsZScH1J84c+OKh
	OGmIEtEaqtUPaIod4KjaZEQ/FcKZM0SIxS+rcvHeI85Q5kspJI3ZvNzpqTGbx0tqQtbV2X3NMCY
	6mzxIlpCwS7tO3xX6Q6IuUqLaehUYIv82J3zEDE0wtBkvL6sWIhfA+swaDc/EHkfEQkIciN7024
	4RpZtt2nX9qQhsPgvuYyyA5aFlR7IoN+lq3Sbu7Kvn5luJiuGVgB1hrfFUOdgseK3Y2YJ42GhN5
	q+IN42CzDyIgpcp1nG260TzGQk8PmrWx5EQQMNZ+rOsc4gypi6RcvmcrCyqOiV29Gg5w0m3drbL
	o8iueLbsgONdeADH4b9a5+cxvpvWMl5RYgcHa/L2+GazyK4g3V1JoUUKhLnVYDO3loOjJs2iruI
	O7KdUQswWpgpVuoSw0y7tBC6E89XELpmXTXpCkGodNgGLBVaWLwG5sJe/xVRrONqBjkgay+zLAY
	eo/H+WmVH/PT74Z3Oehe64oorHzxeqDLzUfAJ2/QgD7/rLI+wst2PaCcVUixTZFwNpPXCrRZuzZ
	EPQkXvt5VghECAqoM/Yu9jDg=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9fce:68f6 with SMTP id 98e67ed59e1d1-3bbbafad727mr42348325a91.2.1798721608649;
        Thu, 31 Dec 2026 04:53:28 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm59037623a91.1.2026.12.31.04.53.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:53:28 -0800 (PST)
Message-ID: <27eaa4d2-9526-4390-abe8-de50cd683a7f@gmail.com>
Date: Thu, 31 Dec 2026 18:23:24 +0530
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
To: gmonaco@redhat.com
Cc: rostedt@goodmis.org, juri.lelli@redhat.com,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: rv/nomiss: deadline miss not reported for a boosted task
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gabriele,

nomiss doesn't report a deadline miss if somebody blocks on a PI futex
which the task holds.

The task has runtime 40ms, deadline and period 200ms. At 100ms a DL task
with an earlier deadline blocks on the futex. The holder finishes at
285ms, so it is 85ms late. On v7.4 (Ubuntu mainline build, in QEMU):

  without the waiter    reported in 5 of 5 runs
  with the waiter       reported in 0 of 5 runs

rt_mutex_setprio() uses ENQUEUE_REPLENISH for the boost. The monitor
resets clk on dl_replenish, but dl_se->deadline didn't change.

There are also two false reports, both in 10 of 10 runs:

- A boosted task which uses up its runtime is replenished without a
  sched_switch. The monitor stays in ready and complains about the next
  dl_throttle.
- sched_setattr() from 60ms/100ms to 1ms/10ms in the middle of a period.
  DEADLINE_NS() uses the new dl_deadline, but dl_se->deadline is still the
  old one.

I tried a patch which uses dl_se->deadline instead of dl_deadline, and
handles a replenish of the running task like a sched_switch_in. With it
the miss is reported in 5 of 5 runs, and both false reports are gone (0 of
10). Would you do it that way?

I can send the test program and the patch. An AI assistant (Claude Code)
helped me to find this, and with the test and the patch.

Thanks,
Rahul
