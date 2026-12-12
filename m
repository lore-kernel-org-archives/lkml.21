Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074474;
	b=LaVYp9czdKJrAPwIxuUZXCoaaIAaAcAvAJ78o2wxATcL8Zck3nKn7zhyMwVu8KtA1Lgf
	 SRKrZGzvb5gRyiSxDLStEixO2t8D1LzfhcCDML3+PmgkMheLKUUoN3cBzxBP4eJMdkEQl
	 BsnBYxnqBVlA5Q4ZKCuzLN7+8OU1CxCkmArOrOzywNtUECKWHZtx4OnVK+L9RLK4HNwri
	 i4RsK3sJougy0mL2gDb1edNNxSUWi1j7egSjO3oLEPlwnWHgcFLEO5Q6iAfuyqoIFpmmI
	 mVfBL0MwjbuRAhbeTodHNKnqDUkot1GKnjN5HxbjmrocuqKwZkskqkaRWqxmlaVU7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=28nYJitVv3Rq7so2pll4Yq/UXML5OBZW1lYAar5ywGw=;
	b=R2EKDRPL/j1eKGNHsJQb+rewiqeTuApJlZW6VvimFdF9N5vgH+MM+TCgy9cDlZIP/+v4
	 GRuLkgXEq3JNtiE2BeaEEP8/NoW/8f6z83PUmGodsbxp9WuqxwmTbMASYJ+kiUZnCoINN
	 /IfDl4u7bRhUc2VM/KrlVY7mXA/oyOYzuPtR+zA5NTRxvJ2SiGrdWT0ALLQXBZv73nM2l
	 zwlNX60CAAqUrHX7c0rNIH0H/9G8SDRsCheVbcSfPZif2O283pPw32YK0WcYv7dhCt7A+
	 Vjq/+q1/90ed/MyreLtD4NYdPsO0UO8jXIfLU5rb8rNJ4cC1DDNGZz274+b1RyF7dSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDHuN6O3;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26304606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26304606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDHuN6O3
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2398834c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074473; x=1797679273; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28nYJitVv3Rq7so2pll4Yq/UXML5OBZW1lYAar5ywGw=;
        b=hDHuN6O33eZWnRHBdsfzihwNwJAma2Ye8aowAM+rpre9TghGKmR6MT1eGUE7JFcJBW
         uTXioCKFezlwXXzsuTs8bcCXFNe6VG9T6jmGj6wWztHeDA32KQexEbXyGZfB+RtpC/NS
         im3rQvtRXL6RDHXrsaFsOtndX6N9Hbi8K6EQ+0BvUloNJeGvddjNzR2d0xF9qROzV7fA
         X64G3DohKeIQ04VnirWVUfztvbYCfuBSC0cgNlIZZI40kLkDrGy0kxYJkyqZsFP8NiK9
         FIwi5VDPiNclpuVLzKldIJjtAPfKNr7ZwhJ4r3c9TC18w50NF0YYWDYmPMEFC3kkWkj+
         1OJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074473; x=1797679273;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28nYJitVv3Rq7so2pll4Yq/UXML5OBZW1lYAar5ywGw=;
        b=FQudf4DrAybt6pJn9lULw84RhTV23rMK4mxJRBnaCTReKNeDITtS1rSA/Xls0BInf/
         HyC3pdmEnb3fiz5V2Aq8jOdmESzak2mYtm0q6nu+sVg2k2uXD2J86maBuIC6MbyiHm/C
         nKsB7UG3LLGyMvI+/8KOQ25C8MvuMndEAG+UnwDmO3CD0xVkPQrRy4XnNCKBbTQ5MUZt
         ql6WEJLec1Cg13WbWDTTqFVX/OxX/iiiy3FnGDnQo1j9aKVPBPaCIglxWfow9NA1LjCp
         62PEDVeFKpyXTFumc4U+Sa1BS44wYfkscTwyyH5k2CIPje1u1us9nP9aPa9SF0kLD4r9
         CJ+Q==
X-Forwarded-Encrypted: i=1; AL+hErHtlViQpH21hVFWPAOQCCbYQ02uEwoMBN1kNtJ8jy5FvWH/+IEMU0mxDqckzRdplOPFMSRBp7EX6VrKx5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9o64WrSOs/sCr5NYmZOxaZ90qAW20y2/M6BjQcC6WxaRFSWBn
	xdrESCYdKcc56F8xaOfyGwKa0FeAErvypzI+XUba/h2ticEB+CXatf7hqCFunMOM
X-Gm-Gg: AZFdTZeNuYN0pyjXpdvprvfC9dabVnBxMhMMual5P3b37pUmlNz0ZmPocWA1KnrpDoQ
	8nvfem5caKVBcyfnv49uUCbZXroXSXLirBGKLjW5fTeFPmqHG4q9pIQn5Mc49KLS9nbocWpiIuQ
	4vCwCPTO7a9gTXKKcPfWnXHMMd9SuJsKgg8JmlzTCQVob6wIuF/J47hsbbIb9dRJE/sUCceMK2h
	oQHjJgBElSIlPccgA5QZUcnrgaRLnc9PoywTarv9TTS8QWbWPobnhydhxuaEdlee/yceQw5XjNo
	v66gGRlXswOszARkZhQyz+Ywy6TZdizs2x8sPiQ1KANSjbrECABNFkRvN8JlKsz5H7/dAEl3KUK
	zwFc7Z7CJZj1WUJMVt+IYxNLJKCSB2nl1MDnXNBnWQ4yIE6KoAGSxQ+8nqvQZPxRU3UCaEthaqi
	3Nz55FHCgj/p6nPbJzOx7VnBeGb4BuIX31HWcRXXLzbzfRpb9+ioL/w3bw8UgodLigsJd8zT6co
	VhoPOEVyrcwbXGripladYf5LcTcBzKv5nRotZoJ+BJVk2JfOKgJAzue0JIcfKc2KftuM7d7fmB9
	Qi5PNRMplVn80T7JW2gZwUH7/T3L7Fm5VACn62WlAsroAGYqSxUTwE619KaHc7o/KwMrskYB5Sf
	XAlRz/w==
X-Received: by 2002:a05:7300:b599:b0:387:52b8:e54f with SMTP id 5a478bee46e88-389fc92dd87mr625217eec.10.1797074473027;
        Sat, 12 Dec 2026 03:21:13 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm6098077eec.9.2026.12.12.03.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:12 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH v4 0/2] usb: gadget: u_serial: Fix the console request's
 lifetime
Date: Sat, 12 Dec 2026 08:21:04 -0300
Message-Id: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NQQ6CMBQE0KuYrv2m/bSluPIexgWUj9YgVQpEQ
 7i7FBNjXBiXk8y8GVmg1lFg29XIWhpccL6Zg1yvmD3lzZHAlXNmyFHzDA30EBd5DdY3wdcEJd1
 66gmqLM14bsikVrN5fm2pcveF3h9eOfTFmWwXvdg4udD59rF8DyL2/rgZBAgopCy1UUbpBHfHS
 +7qjfUXFm8GfENCIP6AEDgY5FWilMGU9DeUfELqB5TMUCHTSpPkorTiE5qm6QmiBWJTZAEAAA=
 =
X-Change-ID: 20260928-u-serial-console-dequeue-f9790a8e87c6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
 Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797074469; l=4432;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=8t4mEoJFSgWuQlHas2EEEggPxAdNbR9yoSZe1uEdxqo=;
 b=hzrPiPjYM3wftdxPpPkJqsYnXC5YESKbvBiyx9tmPCeXrmeY5W7rjKJ18dBfyWSGnnXYSL9zo
 EWtIk4CP86yA2bBk5PRtooyQEMkNJOnyaZ2P29NsJ4kgxrd5cn7FX/o
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The console does not follow the gadget API's rule that a queued
request belongs to the controller until its completion runs: it reads
req->length while the request is queued, frees the request right after
an asynchronous usb_ep_dequeue(), and can free it while
__gs_console_push() is still queueing it. Patch 2 frees the request
only once it is back. This also removes the idle dequeue from
gserial_disconnect() that produced "request ... was not queued" at each
suspend, which v1 was about. Patch 2 relies on patch 1: the configfs
console attribute sets and clears port->console outside port_lock,
which connect and disconnect use to find the console.

---
Changes in v4:
- Patch 2, per Greg Kroah-Hartman's review: document struct gs_console
  in kernel-doc, with what each lock protects; move busy to the end of
  the structure, where it leaves no hole; take every lock of the console
  code with guard() or scoped_guard().
- Patch 1: unchanged.
- Link to v3: https://patch.msgid.link/20261125-u-serial-console-dequeue-v3-0-b47f6e401dc1@gmail.com

Changes in v3:
- Patch 2: queue the request under a new lock, cons->tx_lock, which the
  disconnect also takes, so that a disconnect waits for a queue in
  progress. In v2, a set_alt could disable and re-enable the endpoint
  while gs_console_work() was queueing, and the orphaned request was
  then queued on the new connection, out of reach of gs_console_exit(),
  as Sashiko found [2]. A failed queue no longer finds the request
  orphaned, so only the completion frees an orphaned request.
  gserial_disconnect() disconnects the console after dropping
  port_lock, since the controller may complete a tty write from inside
  usb_ep_queue(), and gs_write_complete() takes port_lock.
- Patch 1: unchanged.
- Link to v2: https://patch.msgid.link/20261122-u-serial-console-dequeue-v2-0-820f355827e6@gmail.com

Changes in v2:
- Rework, per Sashiko's review of v1 [1]: instead of skipping the
  dequeue of an idle request, free the request only once it is back.
  v1 kept the use-after-free, and could still dequeue a request after a
  failed queue.
- New patch 1, for a race the rework depends on.
- Link to v1: https://patch.msgid.link/20260928-u-serial-console-dequeue-v1-1-b44d68585632@gmail.com

Tested on a Motorola Moto X4 (XT1900-6, SDM630, dwc3) with linux-next's
u_serial.c plus this series, built in the sdm660-mainline 7.3.6 tree;
linux-next itself was only build-tested. With KASAN and the console on
ttyGS0, the control being the same file without the series:
- A host bus reset during console output: a slab-use-after-free in
  dwc3_gadget_giveback() at each of 3 resets without the series, none
  in 20 with it.
- The console turned off through configfs with its request queued and
  the host not reading: the request is cancelled and freed by its
  completion, with no KASAN report, over 5 rounds. Without the series,
  KASAN caught dwc3 giving it back after it was freed, in each round.
- The configfs write racing a host reset, with a delay added inside
  gs_console_init() and gs_console_exit(): one connect per console,
  and no request left on a released console. Without patch 1, a second
  connect or a request on the released console in 10 of 10 rounds.
- A host reset while gs_console_work() is queueing, with a delay
  added before usb_ep_queue(): with v2, the orphaned request was queued
  on the new connection in 5 of 5 rounds. With this series, in the 9
  rounds of 10 where the reset landed in the delay, the disconnect
  waited, the queue failed and the disconnect freed the idle request.
Without KASAN, with console=null so that ttyGS0 is not a console: no
"was not queued" over three suspends.

[1] https://sashiko.dev/#/patchset/20260928-u-serial-console-dequeue-v1-1-b44d68585632@gmail.com
[2] https://sashiko.dev/#/patchset/20261122-u-serial-console-dequeue-v2-0-820f355827e6@gmail.com

---
Fabricio Akio (2):
      usb: gadget: u_serial: Publish the console only under port_lock
      usb: gadget: u_serial: Free the console request only once it is back

 drivers/usb/gadget/function/u_serial.c | 261 +++++++++++++++++++++++----------
 1 file changed, 185 insertions(+), 76 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20260928-u-serial-console-dequeue-f9790a8e87c6

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

