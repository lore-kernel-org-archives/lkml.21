Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848222;
	b=G14WM08M2GrN6bWj2U8ErjsdepGqySC/OQO8A8UY0g8xWsYw5ikWvmgO5ss93MYwOLWH
	 9WxchWfadRloyYKNwaF4wI6/2FwjkJ1S5aqzKmTL9RxtJV21tzTlvgSPCcTB90IvY6Rn3
	 PtlcswNWXmlPqqOMVEJCJ3OjIkVRvfRHbdl3bi4aQLMQhzkC7pgCs/zOmEEjbcL6r/I7i
	 1lVy6CcxUAhH3pM0bWyHeL8gLoqOt3qeXlvRmRL7Akg9G0bsTN/40ABJj+WHY5fcN4TMu
	 V6c3rLWFMRAWGpOy7MViRPHZt0Ut9QlQrJyjJfIWVli7q3cdO55F/8hoKXBcH0thNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pyh4A/jMgNivLfZFxJEzq6ire6rT2EfPe7bIVy7RuxQ=;
	b=jaOiTfkZmvQ6avn/H96+VT16F4/UoAdYMci5T0X7ka2yoJ2XzQf7oZcL9ZDwp1AGDrfE
	 a/mZzu5soDgMIJ02N7o4v+zlHVaEzS3xqtNk6yXZ1su3OFNXlxuzmgao2e/gwUUyTTdAK
	 x5mPeREmI8edef7X0PfxoQicrKSZu2ST0r0gIAbI4Zfps6038k9YadpEn/8R7ddu9K4Ns
	 kVL+5A1jUtmlvNcf/eJj8IT/qIH18KLzVuOtbwEj+uGCu6CEa/W0WEyuru1K/Nlx9y/Tk
	 s49puYDUxoaQL+R4hhQNNbZ93PsqSBzgXuWLrE0ymvhw13+JLrlYvpGzlHI6WQaSnQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiuO2eZA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EFD606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EFD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiuO2eZA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so30806135e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848220; x=1798453020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pyh4A/jMgNivLfZFxJEzq6ire6rT2EfPe7bIVy7RuxQ=;
        b=eiuO2eZAfbm0rZbMy1JoV/pD2E3rN0xySLaHE6mQhWUUJ0bfoJNGkj26yHNoAZn767
         hurpf4tnimd4CwO2ssJee9vORQPiZ7n08XSVFt8Q41Kkess4oOGNpu4/T8dBF7DkULlt
         pf5H00x89ZE6Ybm/T7rgL6JRUioERFIPXYjVpgQtfRnExzq/brSBjWyCiUkjZ8a/050O
         jZVHsAF8pepTlAHHxbOc+ZihDCtpH+xTkouDBmrjy6dnbKkkKQNSlmuGMGrDXAot5uDv
         GEx7PgA1HPH7JiYfFe7jzjV98POAef1W37qU+4WrW3toYqlnWh8L35+7klFwB+6qVHu0
         NVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848220; x=1798453020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pyh4A/jMgNivLfZFxJEzq6ire6rT2EfPe7bIVy7RuxQ=;
        b=EcTEuDV2Zrx0p2U/rdhHTrzKUa4C3/f/6Phf8b/lVfXfudl7XW/DHs3ayW/Vberh9q
         Ng2cF+6+F9Q097U+FyQ+EFbFDj+ijZWp8m0pzT+V9aYFGPCBQ+f3HMHpyPW69dTklHMb
         zdyWRiGKkfhXv1qFP3q5tyweOSuR87ZDzhVAahLDopfiF95O6VTIQy1bXDaBlW+p51Uz
         D59FpM82q2NrFbATsHSOViNWEDepM9WsWqETMi3jCvRk5QWIMnNKgkjcMTpUySu9Js/5
         MPE/jxVl/R/ua4DxUQiuFlvA1R66x66AG3vFjTy6MaynNToaS0vfMg/DDidPaQkdlNbT
         ucpQ==
X-Forwarded-Encrypted: i=1; AL+hErGQqpkexg+eEsy2Uvz4k2NamVa8tjgbPhWQwXfLj4v4bmHtRl7D4qVoL0CPJBFE1a8UbFKO6ICRYS6Hcfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM0k22GYfYQ/XCSMJFTPzg5twAGhtY8ZHhMky/6giONeuxwuTI
	NmTJmeyivhl/e+WoOAW0xJPVGyQARhBOKN/HTLNlD7YtmxufvMwzn5j0
X-Gm-Gg: AZFdTZenJuG1XDGLSbMuXUCknzPExoNYgaBKuc0Jt4CDny7OKzWQ1Fc/WqhthPlgDoo
	f4J/p7eXCN76zMPayLTbUPx1/Aim+yNbqzHPAa9wXzXIRIhTckc6uNPy9OGOUKMlobpG4lvl5fI
	82WiTRUp+oR/6nYAhgCsK5AqmaZu0j7tS5yHxe3oivUIW/gF/j2iz5qybkOXTp9ejWLub0DZCh0
	8MQzoKyVyGPJNqn8RLOCerIPcDq8Cc4gGmAh5Kc7YM3TUph6LcCFSvQkxcDp1yj4QXjH3ZRmayx
	OKc2AoynihBjoo8DfuN6TERutY+B06sQuknxlz1TS4MAlfMa3Mfa3OCdW5eYRNS7EV2kLRmilg2
	ChhFrIJ4BSn6dgbo+QyPBZ+wKpPdC5v56fr1HcfgK/6ePiIv34z+4cKbW9AyW5i6VLrY4gQmZoa
	8ZjEAw5tBY40K3TKJg9vXEfO25AJrwARKrkBUxDBcotsScY3RrKDJKvBK6ubMYE5TbcMQyLZKoM
	UwXYIa2YG+NuH4EnD285TpJ93DktxPIi2mbepw3xdVKz3cpHaSonz/EAeMdxLqJuYgqssuCsP7l
	GJfK7y92fmNc3WP7Wyrq92HSi0+juuZo7anpVyS0aw==
X-Received: by 2002:a05:600c:1d01:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdb9c90922mr63288355e9.23.1797848220302;
        Mon, 21 Dec 2026 02:17:00 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm183285915e9.2.2026.12.21.02.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:16:59 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 5/5] wifi: brcmfmac: pcie: support inband device wake and deep sleep
Date: Mon, 21 Dec 2026 11:15:45 +0100
Message-ID: <20261221101623.284097-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-6-dev@deq.rocks>
References: <20261127173549.29335-6-dev@deq.rocks>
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

Hi Andre,

I've been testing 5/5 on the same MacBookPro16,1 (BCM4364 B3, firmware
9.30.514.0.32.5.94) and with the same out-of-tree build as in my reply
to 2/5.

Deep sleep seems to work fine here and the package now reaches C8.

With the 7.3.6 driver the root port LTR stayed at 0x883c883c (61 us)
and the package never got past C7 (150 s with power save on). With
your patch I can see the LTR go up to 0x90039003 (3.1 ms) and the
package enter C8.

The firmware has three LTR values (61 us active, 102 us and 3.1 ms
sleep) and only reports the last one while in deep sleep. Turns out
ltr_show and package_cstate_show in /sys/kernel/debug/pmc_core are
quite handy for checking this without enabling driver debug.

I didn't see any "no deep sleep exit" or "deep sleep request in state"
messages in any of the runs. The 20 MB download completed in all the
runs where I tried it, and the module unloads fine too.

I also tried S3 once with deep sleep active, leaving the machine
suspended for about 3 minutes. The driver asserted device wake and got
the D3 ACK 6 ms later. On resume it reloaded the firmware (3/5) and
reassociated in 4 s, this time on 5 GHz. Deep sleep was still working
afterwards (13 requests, 13 exits in 60 s).

I haven't tried repeated or longer suspends, long uptimes or throughput
tests.


Deep sleep and traffic
----------------------

At first I was getting wildly different numbers of DS requests between
runs on the same AP. Looking at the traffic seems to explain most of
that.

These are from the PCIE debug log, 150 s per run on a 2.4 GHz BSS with
power save on. I wasn't controlling the traffic at this point. Most of
it in the busier runs was probably an interactive SSH session, going by
a packet capture I took later.

  tx pkt/s  rx pkt/s  DS req / exit  time in DS  median DS
     2.8       3.5      135 / 134       77 %       611 ms
     3.7       3.0      193 / 192       56 %       243 ms
     4.2       3.9      271 / 271       39 %       157 ms
      23        23       28 / 28        0.2 %        9 ms
      59        31        9 / 9         0.1 %       10 ms

I'm counting the time between a DS request and the next exit note as
time in deep sleep.

With power save off I didn't get a single DS request while associated
(two runs of 150 s), although both runs were with the heavier traffic
so that probably doesn't tell us much. I do get about 10 requests
between probe and association.


Device wake timeout
-------------------

I wondered how much of this was down to the 200 ms we wait before
deasserting device wake, so I made it a module parameter for testing.

I ran a few 45 s tests on a 5 GHz BSS, first with just the background
traffic and then pinging the gateway at different rates.

  idle time   no ping (4-6 pkt/s)   5 pkt/s   10 pkt/s   20 pkt/s
   200 ms      44 % in DS             0 %       0 %        0 %
   100 ms      47 %                   0 %       0 %        0 %
    50 ms      38 %                   0 %       0 %        0 %
    20 ms      51 %                   0 %       0 %        0 %

Even with the timeout down to 20 ms, one ping every 200 ms was enough
to keep the firmware from requesting deep sleep at all. Device wake
was already deasserted during those windows.

The interesting bit is that the median time from the last H2D write
to the DS request was 209-216 ms with the timeout set to 200, 100
and 50 ms.

I suspect we're hitting the firmware's own power save timer here
(pm2_sleep_ret, 200 ms by default in this tree), though I haven't
tried changing it to confirm that.

I'd leave the 200 ms as is. I couldn't see any benefit from shortening
it. Average ping RTT was much the same throughout (2.3-2.5 ms, no
loss).


A couple of observations from macOS
------------------------------------

I also had a look at how the macOS driver handles this on the 4364.

It seems to decide whether to use inband device wake based on the
shared flags alone. If the firmware sets inband DS (bit 30) it sets
DS_NO_OOB_DW | DS_INBAND_DW in host_cap. This firmware reports
0x78010007.

That's the same flag you already test (BRCMF_PCIE_SHARED_INBAND_DS),
with the chip ID checks on top. I wonder if we could eventually drop
those once a few more chips have been tested. I only have the 4364
here.

The other thing I noticed is that it holds device wake around every
access to the dongle, whereas here we do it around H2D ring writes
and on suspend. If a DS request comes in while an access is in
progress it also defers the ack until the access is done.

Is there anything else that might access TCM while the firmware is
asleep? The only thing I could find was the firmware console read
from the timer in DEBUG builds. I haven't actually seen that fail.


For 5/5:

Tested-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com> # BCM4364 B3, one S3 cycle

Thanks,
Ignacio
