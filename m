Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678828;
	b=XUytrL6/gvgEUilpx1WDPPxD+mhsZL15iuAPDNvGOE4t8tpSwd/CL7y46PmJ25B17eBw
	 oBOG64PifGVUiPzgb/5NkUmlLJQWN+TYm8c59ohGBCjMk3zFSkX5fecLrl6xU7/NOIuZZ
	 /O9UU0rtzEShrveqY9F/USvoSmZjBzSRDOOqgMZB5FTZ8iKe5rnfaaiKw9Uuxw0OLY730
	 2YDJDvpo7iOv6YOCjfZRUmMFBpnLKNLBk5CefKUz7lGifE5rt5vEJX/j07ESR5m+B4BNA
	 nccJ3s/nyZLQoxYU+XmjmQUSwyWX6zRqSkz8ajQc1J/sX0ljBjtpYTI04a9EautGumA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TLBuF6ndfiZXTte1Rsr1tbmcx9VP7uFFZXGrtFa2ALg=;
	b=QYEHm3ehzmzACIz4MiHZsyxErt835aAII3X1DPg68FbohOTDU/YPV/uNS68Tq2yb4RWA
	 8VRkSiTBikh8AsvP7oeGXjIjTbBsSymzJe93q7dyHAZEpKgL5Q8LrKPHL6Oy+pG1nVRuM
	 5jfZaV7dtxTgEaTbJ/uyTd/gs5s/pqgZ8ZPs124rQ8450QrQZfOR8I+hN3Z58GSH5vWil
	 AHqYj+LWMX9s+ONkfj6yQLuvoaGTjEULfKd7dmEZmfYXgPAwdTcgt0Muqa6i7iSJGCljj
	 pc15Cv/6JxDj0qaN/iEvHiPGcjhoupXbGBUdJwcO3x0QUHsh9itlfOTIbRSeUeTpabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcRmZhKP;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF18606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF18606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcRmZhKP
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924840cd8acso59934236d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678827; x=1799283627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLBuF6ndfiZXTte1Rsr1tbmcx9VP7uFFZXGrtFa2ALg=;
        b=YcRmZhKPqLhnGcVD60ktTzoOS4vqDOC1nHPxjgGMXPqBmLW1IRRnqxLn43sHYlNgJi
         TCTFyjtiqg8igW7zeoMDRlftXuBut/qLl3iE0pZNfcM36DcYb08xb+A1iwYNLVF9mzc3
         Yo1DDI76Jw0D0mffGlQiPv1VHnSBTtgzDWVDwP5eOjsb5KwsdrxJLjLe06gCDwEFbZRH
         b3WjUYbYdYzCVjFVk7e7fqTGAajZ27T4M9Jv5xxIQ6m8sYDC7EIXMQyOA+K5CEYgZDD1
         A8FWCNI2zMcKQw+DSf4QfEfcu6ilYzS/YwRdrcUZ3sanInp1Vlg7CoRNaEt+JPcrJMSl
         O8gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678827; x=1799283627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TLBuF6ndfiZXTte1Rsr1tbmcx9VP7uFFZXGrtFa2ALg=;
        b=r8Aks0x+f0guV0lXqmLGY2taimdLXs5FImOOoq3BX+ingtAye04cjNWr38q02Z112k
         wkVWcTlxFyVhon20YLaH6+xPOjPB3SaLezRSA63zPuLMVv4O5I3VnFc2SHoTJviurDbv
         KFb5etV5QQIw9mzwjrlz56XSyHmo7BdUOy3tku2G67wJlSyVhnfyvx79Lvj4d4/FDNAu
         qeWvFk+EJ42A5tHB/e1nxTW9+a7r1iuM2QpTy/mGxFn2WZV/QejAKYEVz234OBqTCneb
         gmJ98jhnm/eNJzPW5OtVfEHcd/Jar66p+8f1vc7R0HHKxncVboHuySNLj1sI3UBPYr5y
         2uTw==
X-Forwarded-Encrypted: i=1; AL+hErHPwkW1G6du+jnecoPki1lkoTOSPP+oPp4h1WOhqBa7DNZui/+kaiY7Y095jhYpGFtY8aw0FVM/aKhY89I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm15I6ngvNqvb9WMYYuT0SKu9eT1yDc/WYEk8l9rwqkYoSoFZB
	hcHsbKCCgJh96Hgwc3qsPcXwDtDOwkK8PpQzVFcFEtaIqIwE9Uw0zwiY
X-Gm-Gg: AZFdTZdH0bmT2T0Ii7rlBIRl/J5qjYaIh3aM+Tg20W341UzOJDJ7k3TSCpgJmQv1RTN
	eicv6qmxUSO7DVhTw7rLZYgdhUsmESLbmqO+IZXvGshhFipKiB+N6a4z95Sw5sEiIkGqw9VTtiH
	O7SlwjUGdwJJeO6KhSoE/RohfGFqgxkl7GNzaQ0BNxDgJDO0on0bsMKnIuG4sF3BAOpc0JlUywh
	qFNNa4NpIRlKNPhdbbUanJF15ZnyqKr29oQmx9sv/DKyTztUqTwt+qULJIkgYLhIPHL4gD2E0sq
	yf4XNED+8uRZ+/Ao/HhkSGqYBkGHCx4Stsw4q3gIPeGz59AIkSGBmuCGzsP2I1TnRGNDydhxluc
	IVflXI9SG4iPiRALD++phxe7GZ0YBVwPooGti8lGxXe8q9w5JXclzNIKjzA5R2cggIO0et3q+MO
	5w/wouLVqE1NQ09X2Ba5c34HALltxgf/VVteATThN9PPCCF+V5KG7D5Sv6Wk9+6PW14nqUY42jL
	HZ4lETkx2UrgByj1lK7jXULIP1IRwwKSZIRbhRhOjIDR/owc5+yFfzrYfHAGbBakXxoc8ex+VXC
	mIhN6N9oYNtIKBo/N7AfdV61+GW9sQeRy0vBW96G+/Htdv2qAxLri/S9rB44baH2JVgvgLCy+gk
	/XyGKmTeyL5OgA30FklWU+NbtXFZCt8vnq7n3KdnCXvMmaHA=
X-Received: by 2002:ad4:5d6a:0:b0:926:4a0a:95f6 with SMTP id 6a1803df08f44-9264a0a99d9mr509154366d6.37.1798678827114;
        Wed, 30 Dec 2026 17:00:27 -0800 (PST)
Received: from nagaette.mynetworksettings.com (pool-108-39-211-138.pitbpa.fios.verizon.net. [108.39.211.138])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm165107266d6.11.2026.12.30.17.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:00:26 -0800 (PST)
From: Zero_Chaos <sidhayn@gmail.com>
To: zzzccc427@gmail.com
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	jjzuming@gmail.com
Subject: Re: [PATCH v3] Bluetooth: MGMT: Serialize power-on with power-off completion
Date: Wed, 30 Dec 2026 20:00:27 -0500
Message-ID: <20261231010027.3572018-1-sidhayn@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <pm-bluetooth-objects-candidate-0063-v15-e728a3f8014489975c69@gmail.com>
References: <pm-bluetooth-objects-candidate-0063-v15-e728a3f8014489975c69@gmail.com>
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

Hi,

I hit this bug on real hardware, reproduced it in a VM with an emulated
controller, and tested v3 there. It fixes the bug, but with more than one
CPU it makes one mgmt-tester test time out. The CI did not see that, because
test-runner starts its VM with one CPU.

On real hardware, an MT7925 (btusb) with an unpatched 7.3.10: Set Powered
(on), sent right after the reply to Set Powered (off), is answered with
Success at once, without Powered in the settings. The controller stays off.
This was 1 of 1697 power cycles:

  @ MGMT Event: Command Complete  Set Powered      Success      51.474293
  @ MGMT Command: Set Powered     Enabled                       51.474601
  @ MGMT Event: Command Complete  Set Powered      Success      51.474627
  @ MGMT Command: Start Discovery                               51.475111
  @ MGMT Event: Command Complete  Start Discovery  Not Powered  51.475114

In the VM: for the race I used one CPU, hci_vhci and btvirt, on bluetooth-next
0c7c851510a2 with usleep_range(1000, 1100) added to vhci_close_dev() and
kmalloc-96 allocations between the two commands:

  without v3   209 of 10000 power cycles leave the controller off
  with v3        0 of 10000

3000 more cycles of v3 with KASAN, lockdep and kmemleak reported nothing.

The problem is mgmt-tester (BlueZ 5.88, 515 tests):

                       1 CPU     2 CPUs      4 CPUs
  without v3           passed    passed      passed
  with v3              passed    timed out   timed out
  with v3, changed     passed    passed      passed      (see below)

With v3 it is always "Remove Device - Success 3", and the run stops there. To
reproduce it: tools/test-runner -o -smp -o 4 -k bzImage -- tools/mgmt-tester

The test sends Add Device and then Set Powered (on) to a controller that is
already on. Add Device makes the kernel send Write Scan Enable. With more than
one CPU that request has already started when Set Powered arrives, and
set_powered() now waits for it to finish in hci_req_sync_lock():

  [<0>] set_powered+0x67/0xd0
  [<0>] hci_sock_sendmsg+0x5cd/0xae0
  [<0>] sock_write_iter+0x190/0x1a0

mgmt-tester is also the emulated controller, so it cannot answer Write Scan
Enable while it is blocked, and that command times out after 2 s:

  @ MGMT Command: Add Device                             36.464619
  @ MGMT Command: Set Powered                            36.464640
  < HCI Command: Write Scan Enable                       36.464640
  @ MGMT Event: Command Complete    Set Powered          38.481985

A real controller would answer, but the caller would still be blocked in
sendmsg() until the running request is done, even if the controller is
already on. bluetoothd sends its mgmt commands from its main loop.

I had written a fix before I found yours. It keeps a reference to the
command while set_powered_sync() works on it, so that nothing can be
allocated at its address, and returns -ECANCELED if the command was answered
meanwhile. No lock is needed in set_powered(). It does not cover a power off
that is still queued when something else closes the device, which your
dequeue and opcode check do.

So I also tested the two combined: v3 with that reference instead of the
hci_req_sync_lock() in set_powered(). 0 of 10000 power cycles fail, and
mgmt-tester passes, as in the table. KASAN, lockdep and kmemleak report
nothing for 3000 power cycles, nor do KASAN and lockdep for mgmt-tester.

So the bug is confirmed on real hardware, and the fixes in the VM only: I
have not yet run a patched kernel with the real adapter.

Would you like to use that combination for a v4? I can send the change on
top of v3, and the reproducer.

An AI assistant assisted me with the analysis, the tests and this mail. I
have read and reviewed all of it.

Thanks,
Zero_Chaos
