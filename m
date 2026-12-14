Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263506;
	b=gto2uKpOO3aGLfKkfGkFfCiFbIsjqIesdnjhTq0vl1rUZJWAN2zUlc1/Z2VHoRiibmMH
	 d5tmM7Fy5D2m/KXV79tYPG75HWQ9n9Ghi1s5TLLpomhTCm+TzlTiGD4KMb01ZvO0VFdIO
	 yhPkdxRDVlgQK1YWGxV0woCAY7fXMxz5EHPYXljF9l/sOLjo4aSToCDSpx1AbBa5uZuAY
	 kVmyVuldwtWILk+omb48YvEkHOIGifqKxhRcr5IBxj2Y3od3e29aT/WdJoOgccjAGWRHS
	 xJhwuzYvjilbXBM4G0FL8rEkUbZsW7rSYTaEQ0AdZDdVEQkxLdfkizQq/gtwdEdbHLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
	b=RbsXTbTlhJ/H5iig4H5r4xRhC6SWLgllrsJSKoy5S/2EsoJEEgX5IwhEwhfG5T04NXZ9
	 xNPW7XyzRGYzRKbcocKFBDH9S4ArAnLg73gQ8N9buWLmRjHQLNk8hKAT511XowqI8Cuex
	 le02w8gcBee1cS53WfCqutTY1AKyDsNJzR3d8wMwvL2rEdROsFP0X8zWEQKGinFNHya5h
	 xUpfgeF5WeVAE7Ci19beqy2jrLg1lACjjuSGv/lJVj6F+N8ygRr5btttbonWTCWdtB8aU
	 f3A8RXZgtpkyVph2aK51+6XNmRQmrVT4ulU3yfJ1DHadTvC6Wx1SV8oQkVru+WIx/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=i+Q9GUAJ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA74606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=i+Q9GUAJ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so28028685e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797263504; x=1797868304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
        b=i+Q9GUAJ3xU+QeHSB6GVnPXXyEHl4NvZ3NGo0UXyG90RbIHctRgmenw/qRkoFTt+E5
         gCCvqNpDhEJlkojkTmg1LgYM1FR6Rvho9Iy3jh5xjjejX1cH/zGOlkDErCjvOu/Ykr2E
         gbEQKFJCRPHHI6nRGdGRvZJpeDL+HjxdGl1MA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263504; x=1797868304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdktwR4eLw5owfvGClwatdYZX9PbAtmR8R6snArSl98=;
        b=LyGxpfbA9k8lAwpJy00SLZSy5HdVKqXGDScfDdHiPyz1IixR/VoCqHIB4TWRwOEqg4
         BKq2RivYug7KiPkN/DWtlLYxdZHaN8HvAuggD8RqRfUDoztMXU8CH15ddyXTUcZbZ8SB
         V/E6KiyS6a3t44hqoHlx6srZ9ELPciazGaZ8SumIdi7thcqBjrlE/29hNY62rVSbmSBB
         KtOk0XPN5nJmqIVfzS+lHUT9NwErYmCiEnCnfIgCk48XJ/PopwZXrIUbzxa5hMDED89j
         Yqirz0A19hC9XkJJIavDhri4SpyZu3iK05L8ZUWTL0wj8LzbmtCOdD3vUMleULoSLs4b
         GHuw==
X-Forwarded-Encrypted: i=1; AL+hErG/0fOU1xeXQr/yxGZ8yqTBVRhNE2U/F7MyEGhllYD/TPSf38HNhXiWI9winKb5ttQUPk3+TkBEDwFO3bE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EpepfKGcDMtD+ip/dy1RPuxuJvtW5oTkrGkP3oIcwbId06ttf
	z5NuWLjaM90RSozRrxOLs/rMbz/JBH8V3CvmCqXpVcsqQ937e8yNDKE8WCtm3GrqQyRtpB5GwTq
	p0YNb7neGmA==
X-Gm-Gg: AZFdTZejmpaaGGx/GeFpq0qaO2xdcnz8dMDnlkHH3uULp9cBI33155OcuSIm7V+GtPO
	IhG3PMAg+Uvq8pM1r2KGxYTLU8BEsSF9Dc8hVYT2wv2DU/Nc4RsmB6Ahl4Vxp4uoE1Tuud0bjas
	33pS8Nc4OS4tjuHZ3F9TstxMHtAaTFJigGqaM2O6TNHS1XFP8SGMHP4oUCntbl3NQ1AZG4R1yYM
	z05/a8nrHspimla9SsvgT/xgF4wInNeopgH6figgPIJBqeLm1TglMr/q1P4lXJfRn+3PKvIg5UF
	DW41Kqco4JZvJ6NL70bHP5aSQFXtM+y9W2rYUzhm0PjUtQX+JkqjSTJuqT+I/sk8MHIQfkcCB5K
	ue4j03PjMiE7DNkCuwhpTWV29eU6yLONxV9hBuNwl0ega/OKKeSydpDXr6F+NUOsXGmpfPeALuT
	4nzvWGMmOQvcs5qZv2VjwRjWNi85NwaaeSrIXMI4z1HOdgEDZOMlB0C/EjcwXmy2x4RmdwNrUPZ
	wygfuChsLeTIZH426WQoCOtNDf1Xme1p5frK8R1J7NMouUVthZrslfvej0YXDXKvbDQG06YQY4U
	aTWN0R4ng892/WhI2+sbDtfhcyXFT0lJRWCTc16J5mr/Vsg7aK89+tvcWlUPCg3poNMRDkQgf11
	rvkpyuKEhd6185B3/76noqppPpd7GdXs+KGebZc5qiSY=
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bc368754a5mr113560755e9.5.1797263504159;
        Mon, 14 Dec 2026 07:51:44 -0800 (PST)
Received: from [192.168.1.182] ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm324195495e9.3.2026.12.14.07.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:51:43 -0800 (PST)
Message-ID: <9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk>
Date: Mon, 14 Dec 2026 15:51:42 +0000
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
Subject: Re: [PATCH] 9p: fix data corruption with writeback caching during
 concurrent stat
To: Dominique Martinet <asmadeus@codewreck.org>,
 David Howells <dhowells@redhat.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
 Pierre Barre <pierre@barre.sh>, ericvh@kernel.org, lucho@ionkov.net,
 linux_oss@crudebyte.com, v9fs@lists.linux.dev, linux-kernel@vger.kernel.org,
 Linux kernel regressions list <regressions@lists.linux.dev>
References: <20251227083751.715152-1-pierre@barre.sh>
 <1667424.1771432276@warthog.procyon.org.uk>
 <e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk>
 <av2r8RSBGsPlDPPG@codewreck.org>
 <e1ebced6-011d-497e-88c2-349fa5e2a54f@leemhuis.info>
 <9e81be06-d779-47c4-8058-85ec4da66688@method-b.uk>
 <axhzQFYqapjVVEUZ@codewreck.org>
Content-Language: en-US
From: Michael Mulqueen <mike@method-b.uk>
In-Reply-To: <axhzQFYqapjVVEUZ@codewreck.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Dominique,

Thanks. The hang reproducer is below.

It runs 16 concurrent O_APPEND writers against one file on a cache=mmap
mount while another thread stats it, and prints "completed without
hang" if it gets through. On unpatched v7.4-rc6 it hangs with all 16
writers in the D state, with one waiting on writeback:

  [<0>] folio_wait_bit_common+0x134/0x360
  [<0>] folio_wait_bit_killable+0x18/0x30
  [<0>] folio_wait_writeback_killable+0x2b/0xa0
  [<0>] netfs_perform_write+0x138/0xaf0 [netfs]
  [<0>] netfs_buffered_write_iter_locked+0xf6/0x120 [netfs]
  [<0>] netfs_file_write_iter+0xd6/0x1a0 [netfs]
  [<0>] v9fs_file_write_iter+0x1b/0x40 [9p]

and the other 15 are queued behind it in netfs_start_io_write().

The requested patches will follow shortly.

--- concurrent-hang-repro.py ---
#!/usr/bin/env python3
# Run as root; needs diod.
import os, shutil, socket, subprocess, tempfile, threading, time

base = tempfile.mkdtemp(prefix="p9h.")
exp = base + "/export"
mnt = base + "/mnt"
os.mkdir(exp)
os.mkdir(mnt)

s = socket.socket()
s.bind(("127.0.0.1", 0))
port = s.getsockname()[1]
s.close()
srv = subprocess.Popen(
    ["diod", "-f", "-n", "-l", f"127.0.0.1:{port}", "-e", exp],
    stderr=subprocess.DEVNULL)
for _ in range(100):
    if srv.poll() is not None:
        raise SystemExit("diod exited")
    try:
        socket.create_connection(("127.0.0.1", port), 0.2).close()
        break
    except OSError:
        time.sleep(0.05)
else:
    srv.terminate()
    raise SystemExit("diod failed to start")

opts = (f"trans=tcp,port={port},version=9p2000.L,msize=524288,cache=mmap,"
        f"aname={exp},uname=root,access=any,ignoreqv")
subprocess.run(["mount", "-t", "9p", "-o", opts, "127.0.0.1", mnt],
               check=True)
log = mnt + "/app.log"


def poll():
    while True:
        try:
            os.stat(log)
        except OSError:
            pass
        time.sleep(0.05)


threading.Thread(target=poll, daemon=True).start()

for _ in range(24):
    try:
        os.unlink(log)
    except FileNotFoundError:
        pass
    open(log, "w").close()
    subprocess.run(
        ["sh", "-c",
         f"seq 1000 | xargs -P16 -I@ sh -c 'echo xxxxxxxx >> {log}'"])

print("completed without hang", flush=True)
subprocess.run(["umount", "-l", mnt], stderr=subprocess.DEVNULL)
srv.terminate()
shutil.rmtree(base, ignore_errors=True)

Cheers,
Mike

