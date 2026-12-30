Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594419;
	b=wZyZQGMmrolLvR7aum1j9lcMkmsatMaHFvi0mXAiGSTqf9CRWNAuhwE5OH2nmIDKuI9c
	 ZAoBOIyusL7ZMUEfAyjRaQtcg7WBMjNSXY/Cdm7Lxc1wOhJVRJDcZOhEu2xnQ3Ko6JM8u
	 wUH1OhRIf7iRoQEucJnjJvJk77IGQdS7eBglAh7p07bMlTIyWXnrK70L3xdeckFktL6mD
	 EvbFcJdpQdj+BGqniBesiqLFNYnGxDOebcmeCzV1tRM5s08WZoVDm3xJUzpTZgkTdSnQw
	 Keig1a9UdSivsVyvA356GcrqxeiRGUWnbSzJPi+GCqgmhoypTKL14xu6lUHy2droOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=EUw8JOBIDOsoMXNpEcsBXH4MECjCswN0xIMt4YWnDN0=;
	b=y1Xv6n1LGgTNyR/XDiIEpMxVO+Z1qYsGiUDisHukVUwb+KZK9/7QDkqieCrptEnt5TjY
	 KD6T+Y1cI63P4i1xFgPZbMKKfmFgbGEcjDbbgOJ4ipOiZUPoL/Ipwpv85w8439Y8yYrx/
	 VBKayq3txr1XJdwKuOusowx756Lzwm7oVgAmb/Y15SxlWbo738OMwsYme8B7tU354lmDa
	 AWzva5U3PZqdk4j3gZKlDpyck8/CyDftj+phuMVdY9uoELb4pfzrBoZLvu0tR5j4OPITo
	 /lhaIYs05cEfe1zX88dLeLLS12usSZd3Cp+Tpg1EtPJKqGRSLzxwLBRrbcJ4b5ZCddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=jUnzA2jI;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B218606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B218606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=jUnzA2jI
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a9e34b244so563264eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798594418; x=1799199218; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUw8JOBIDOsoMXNpEcsBXH4MECjCswN0xIMt4YWnDN0=;
        b=jUnzA2jIN6wJeA1CFfirzLtAdO+DAlSmLFL+dTWp0pcpfewJxVdm4V70Ou7fTQ/YlF
         rHpXjDjQSIekX/v/ILHt6tO2i4KcDA6qjoElfm2Aui/o9V8jXYZzxMTrMNSodJeOrnQM
         YP4yoY+Ag5QDcxXgQcTyiRfVSB3mjf4VduLhEULJFtmUGmnKDDK0alV7uyDHTbqxiRah
         zl1lds3UxVy2VoG2FHSOLo7teWHRD6QxMP++XYoL/tUEROZ8k9ypsjriX939pooxDs29
         w8l21msgtO42zobu3hcDgB9yP/74HWcZW2Tslvqe5xWYvL2w0RvrfXlLhEuO9TiSDJ9J
         /Gng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798594418; x=1799199218;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EUw8JOBIDOsoMXNpEcsBXH4MECjCswN0xIMt4YWnDN0=;
        b=Z0BJrjV+8weNxrRiSi3mkKMQf6Obk8NwQSAnd05aaESqp/vNoxBpeE7rNoIYczNfRs
         4XCLGcthx+Z2eUlXqt3IIgXrCEsXNR8J1GNRmqwd0Ec6zMFitLQSnnUlrImE7YXBHYc7
         zoegiuhGlWz3dU+3JMshwfPnMkT193Fjn+I23rHWzwv9cZhSYdaWbUCFNXuxbOiTv5mj
         0g8BGObGUi2NQnVGjaJga1p1UJtmw8SUUw/kKacruXkCjEF9yX6TYEM+UOWJs6zQSNO/
         /fTiFczB9rm0iHzCc0p5NMVEh9N+okGG1IlNQ5Cu1KMnQjDDruoVTqXe/U0qMitrp98l
         p0gQ==
X-Gm-Message-State: AB4q+uHTjBiGFZuejFsXwU4iIZfGWTrZHEhTGLlnth9KQu+HeTU7+AC5
	wynFLC/nNKMS7VSDfWI9nPo61Tv/hQbhN0WRCrqZJj2MbF/Xhq4mlRwDvX3pIfgXZA==
X-Gm-Gg: AZFdTZemELpCadJFJH/IUUB7J66VQEhbAHFb6VXpxqJkkYju52TdcxB3Gq/o6vmUrO/
	YbiYJrg7qnFL46a1ckHW1TtKUaWo5nNCtfRESK9vYtbb+x7UvoDKcvpJqKExmb7vWMeThRNHiXv
	F7OpuZ4TsTTFuklMyXuq61JSHvRO1Ip32D0SbxPCGOCHLic7inqXab5oB8vf82clWx4vg82a1Sy
	uaVzecS5OXPtZMrxIcPObu0uTXC5hnekpv2tMA4/LtO28DlVfVNxfKdPEe8KMSatuxMcbgztPJU
	spd3F+j3ONtt+Yv0LNwo1RnOY51u2FURqThcXJPoYoJkViPxVPmen7DRmXt7nhoNwR8aInsurtU
	sCY/DoPluF2itrM2UTJjxhiG8IgEsF+Eaa4KCoC8hDC0j7n1Nnlzh3q45mT6C60h1gftevWf4xg
	a3FRcX3/cbhJyZ54NJ8nmznGrqPkkES2lNh6B5+zAnWegwamA8Tuq+E88WXooVmLs1CRdiYbJ/d
	UfwB9zCfYjDqQKDrHks94RaL0uXYPupm/35fKjNu9bahBHiBZibdab/iQpYxrJpti/VLUFq+JmR
	6z5KO9xAL3Z1y2/GSQNla/w=
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr45057620eec.1.1798594418420;
        Tue, 29 Dec 2026 17:33:38 -0800 (PST)
Received: from 17-tty-xchar-tcoon.eml ([2607:fb91:4185:7cd1:bff7:70cf:507c:7bf6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm41831788eec.6.2026.12.29.17.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:33:38 -0800 (PST)
Message-ID: <6b345f72.0792333c.a44eb.b8f4@mx.google.com>
Date: Tue, 29 Dec 2026 17:33:38 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [BUG] tty: output can remain stopped after the final TCOON
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in TTY flow control. When TCOON is issued while
tty_send_xchar() is handling flow control on the same pty, the final TCOON
can succeed while output remains stopped.

tty_send_xchar(), used for TCIOFF on a pty (which has no
->send_xchar()), reads flow.stopped without holding flow.lock, and if
that read found flow.stopped set, calls start_tty() and then stop_tty().
The start_tty() is a no-op while TCOOFF is in effect. If a TCOON runs
after the read and before the final stop_tty(), it restarts output, but
tty_send_xchar() stops it again from the stale read, leaving
flow.tco_stopped clear, so later TCOONs have no effect.

Starting from TCOOFF (flow.stopped=1, flow.tco_stopped=1):

  T1: TCIOFF                       T2: TCOON
    |                                 |
    |-- tty_send_xchar()              |
    |   was_stopped = flow.stopped=1  |
    |   (unlocked read)               |
    |   start_tty(): no-op            |
    |                                 |
    |                                 |-- TCOON:
    |                                 |   flow.tco_stopped = 0
    |                                 |   flow.stopped = 0
    |                                 |
    |-- stop_tty()                    |
    |   flow.stopped = 1              |
    |   (stale was_stopped=1)         |

A final TCOON then does nothing, as flow.tco_stopped is clear.

We reproduced the issue on v7.4-rc4, v7.4-rc5 (fe6ff8d5d675), and v7.4
(87b69755cfd3) using x86_64 KVM guests. On v7.4, output stayed stopped in
344 of 20,000 trials. With the TCIOFF operation omitted, output resumed
in all 20,000 trials.

We found the following data race on v7.4:

[   16.257144][ T5052] BUG: KCSAN: data-race in __start_tty / tty_send_xchar
[   16.257154][ T5052] 
[   16.257157][ T5052] write to 0xffff88801bb76c68 of 1 bytes by task 5053 on cpu 0:
[   16.257162][ T5052]  __start_tty+0x64/0x170
[   16.257169][ T5052]  n_tty_ioctl_helper+0x119/0x370
[   16.257176][ T5052]  n_tty_ioctl+0x116/0x250
[   16.257182][ T5052]  tty_ioctl+0x827/0xb60
[   16.257189][ T5052]  __se_sys_ioctl+0xd8/0x150
[   16.257196][ T5052]  __x64_sys_ioctl+0x4d/0x70
[   16.257204][ T5052]  x64_sys_call+0x2472/0x2660
[   16.257210][ T5052]  do_syscall_64+0x171/0x590
[   16.257217][ T5052]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   16.257223][ T5052] 
[   16.257225][ T5052] read (reordered) to 0xffff88801bb76c68 of 1 bytes by task 5052 on cpu 1:
[   16.257229][ T5052]  tty_send_xchar+0x51/0x2b0
[   16.257236][ T5052]  n_tty_ioctl_helper+0x2b8/0x370
[   16.257243][ T5052]  n_tty_ioctl+0x116/0x250
[   16.257249][ T5052]  tty_ioctl+0x827/0xb60
[   16.257256][ T5052]  __se_sys_ioctl+0xd8/0x150
[   16.257263][ T5052]  __x64_sys_ioctl+0x4d/0x70
[   16.257270][ T5052]  x64_sys_call+0x2472/0x2660
[   16.257277][ T5052]  do_syscall_64+0x171/0x590
[   16.257284][ T5052]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   16.257289][ T5052]   |
[   16.257289][ T5052]   +-> reordered to: tty_send_xchar+0xdd/0x2b0
[   16.257296][ T5052] 
[   16.257298][ T5052] Reported by Kernel Concurrency Sanitizer on:
[   16.257302][ T5052] CPU: 1 UID: 0 PID: 5052 Comm: tty-xchar-tcoon Not tainted 7.4.0 #1 PREEMPT(full) 
[   16.257309][ T5052] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in TTY flow control?

Thank you,
Rahul Priolkar
