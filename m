Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872276;
	b=aAlYyo2qXhC3cf8q/hkY68F5Hbq6KjCXm80DolNrRQ8bJPkUp66ZgwawdZyoLQIivlL3
	 sXPEuhBug5IHMKaz5qcm8Fe7r2kjZOJiaGtohufkzUS2O1RW1kl23pX+B5/mUKUp/Lw1H
	 b/oUElSWzd1J0HnTMk+75vzCt64P9H4jr8t3hqBmRse/8UBBSyuGlnN/XChZ5m+eU1YMf
	 Lqy9137qyuMAv9WZWI5Kcd0JNM8iMmPHCdfj59C6RwXq/LoyOkaUgX2jqTCtoytBzbJ1l
	 OpxH6OrDuE4OBjRBeVBfHi+aDSyO6voOYA6/sSG/v5/i1cpCO4leRrB9KW2FoznTlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQPigDiIRBFAwYl7ddlEBdosoGDj5acivuuvUALMp1o=;
	b=5iDFV5y3up9QlEZwuCaRYXZcf2rWqPYCNb8s5RX/n8Y/HimI/DSsW4SGuYpvCLgPz92+
	 U8LJLMVm9EsAmtz5jE+I0vnnL+E+RFjDpV03sEZvsJEDBfqWThEl+dfgRreFxhaIJhqZG
	 KubJUkHcYHi80ut2b3an2PmDaNJt/x9h8dkxPebFbWZUwdcJkuVy873XsKasqau+hWWZe
	 xxcHQzgBju+Cc8EPuO0XHMSMIlP0b8j3gi1gVQuIK7WmZIuwskXP5AG0DYMADd8F9kdpZ
	 uUePLx+3OSEOIyEEFEF2UkP2hnRwHtLBwkGILWWhlaHZG1ziQvSUMS4SXVzzG0AvilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJ4z7qZj;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722A8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJ4z7qZj
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso12009165e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872275; x=1797477075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQPigDiIRBFAwYl7ddlEBdosoGDj5acivuuvUALMp1o=;
        b=VJ4z7qZjmzfjrWm8Y2ME1UzQpH5zhW9SnR1kq3tDcPciUARZRu0KZX4saNF60LDwto
         iMarM1G377+Kx5nmzlChBnMQro0weToZoygfRTolxUitOOZJYrwttg5kT236j+WiuZz8
         AeijZfEijP5KLonqNXC22F98oARKKgiTG9H0L6fd5G4TqdCJrgaa7lWHfKDh3yRfoQ6k
         7+IjUD/CCFeflIW5Rf3Aq/ITOnq0rNTlqNjZ/jQCm5TpLj9VsBSDs1R9XHFh9koPtu7w
         3snyMsyrvyxrkdMom9ix2/ZTJWWWHv4R9z5y+thdqvv5s+LNj8DOUz9YQ0YXECsyxtHo
         07pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872275; x=1797477075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQPigDiIRBFAwYl7ddlEBdosoGDj5acivuuvUALMp1o=;
        b=kkstz+YTeb7KLHg07m77YRI6zhLjZonnVqDyln94LaM3GjKwoMMw+IdgGLmGbsc6Pp
         CMDC1eGHjH6Xj25d+Is81fd7+1YXsivqvYkMOJyX7ZQXN5Vn6PmfzlJgkye/GfBj3Nt5
         crRjdHVhYrrBObmg5CmfmOAkIfqlmKElfpiuMVNDFRdOn2d0mecyBn8B6kHGLQVBvSLa
         323jgfZd6R1RBFTQ/dqGLMTfwrbgxB21HPPs/MjFJgQqJ5Q70apzlloQ3ZJhMyLINV0H
         /4UxY5v7ldY7srxDvh6TmLbJVumdYiSwA5X0DSIK48B701dr4yxKIySS+8pKp/S2ihCq
         njkg==
X-Forwarded-Encrypted: i=1; AL+hErGyUU6Yn9Z/fjLlU4JeR9XtA/RbZgCZGam8SFrk7bQOdqHwFgwe0cFzC7Cs92iO52SOdDDiuAiaTa6RuZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sbGg1PHgCA0UFc/8Uf54kWkzRqhAjG0Flvtg7vqYL1pDMwEz0
	6/Wua3Xxf7JGK1Uu159P0rf70VDua3/CpNztEuVVLCW6RErg79H2mniO
X-Gm-Gg: AZFdTZdKKVZzmh6H0LUPZt0jCco5VdTEJVnodeXDRy7N6JgzJrnw0dL3+TV8kAwwb8M
	PUXjJBqVqrTFY87Ca7nRHepswhZTYAy9Hc2ny1vyoxJ014OvpGX4dPjpZYDZCQFODwz/FJwAngZ
	BEAV/E7KvS8NwjKX6HhWY3hrqlY+CvzfFXwC0RAkm7HSplZoH6bcJIOXywsKscDkiDnt93Kb4sO
	fky6mt858LhAs0RrLpN/lg7qdvX8LCFfXHflxEfE9CK29duV4iQSM0wSLiko3EdkugDZIwB3Up5
	f/GRKvIjQfuaz2dmohP9Wds2jtSmiNNWBonNkuWMqbukXiXjsX0ZUiC6d/jGJXU7wUNebY+y7Fl
	9l0yKxvxSXuBO+e7nsjBYQTnEOcrAanl9CF4lLwS5wZQ37QrprHaklOj92E+kuvtjgEGGpjqUvc
	BT+RwEQrQcUthcEIORRCHytMktg4xXcm3HBTpvrWN0CCc3nN10zxJisLUT0swkC4wT0zvhvBgSm
	dYGnS4tN4pmSdqb1655v5CnPLMoroTNvqGJZwVyhqZR8yKQ6utYRdV8M8/pTzmiXtVlZTGQWoeM
	AH9zW6I0W8G9RBb9KqMDVLSetrHJVIHAhjRtZ6S6unHdgZ8lZN6F2/4zBY4g5expJHoYTDCAqyu
	RtkHfjhk3v8uh9MVxSybpeG4u3jI8uribbbajlvCTWnPxWjOwB5xaaGVtG7kMCnhoz48o3nfIob
	5ICDZfqZyyes8M
X-Received: by 2002:a05:600c:6385:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bc0ece5bcbmr74002765e9.3.1796872274611;
        Wed, 09 Dec 2026 19:11:14 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:14 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Thu, 10 Dec 2026 06:11:01 +0300
Message-Id: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ntb_transport can stay link-down after both sides have loaded it. A
link-down's cleanup that runs after the next link-up's setup cancels or
tears down the new link, or clears the scratchpads the peer has just
written [1]. And the scratchpad handshake has no ack: if the peer
clears its scratchpads after it has read ours, for example on a
link-down it sees later than we do, it waits for our info and we never
write it again.

This series follows Dave Jiang's approach from the RFC thread [2].
Patches 1 and 2 are the first two patches of his ntb-linkup-poc branch
[3], unchanged and with him as author, as he offered:

1/3 handles link-up and link-down in one work item, so a teardown
always runs before the next setup, and clears the scratchpads on the
link-down event itself and at probe. On a link event while the link is
up, it reads back the VERSION we wrote into the peer's scratchpad and
sets the link up again if the peer has cleared it.

2/3 repeats that check once a second while the link is up, so a peer
that started a new handshake is noticed without a link event.

Koichiro Den had also thought about a single link worker [4].

3/3 is mine, on top of 2/3. 2/3 turns the check on or off at setup
from one read-back of VERSION, but a mismatch there can also be the
peer clearing its scratchpads at that moment. 3/3 retries the setup a
few times for each link before it goes on without the check, and keeps
the check on once a read-back has matched. It also arms the 1 s timer
only when the check is on and rounds it, as 2/3 suggests.

I left out the third patch of the branch, which stops link_work on the
probe error path after ntb_bus_init(). ntb_bus_init() always returns 0
today, so that path is not taken; the patch would matter if it could
fail.

Limits: the check needs a peer scratchpad read that returns what we
wrote. The in-tree drivers with scratchpads (amd, epf, intel, switchtec,
pci-epf-vntb) all implement peer_spad_read. Where the read-back does
not match, the link comes up without the check, and a side that missed
a link-down stays down until it sees a link-down event or ntb_transport
is reloaded. The check costs one peer scratchpad read per second while
the link is up.

Changes since the RFC [1]:
- The RFC's approach (ordering the cleanup and link works, keeping the
  scratchpads in a cleanup before the first link-up) is replaced by
  Dave's single link work and VERSION check, as discussed in [2].
- The RFC's retry on a zero peer MW size is dropped.

This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
ntb_transport: Miscellaneous fixes" [5].

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
[6]) with KASAN, lockdep and DEBUG_ATOMIC_SLEEP, not on NTB hardware.
The forced-order runs add the test-only test_cleanup_delay_ms patch
from Dave's branch, which delays the link-down teardown by 200 ms; it
is not part of this series. The link must come up within 10 s after
the second side loads:

                                       v4 series     + this series
  teardown delayed 200 ms              90 of 100     100 of 100
  same, device link dwell off          41 of 50       50 of 50

With one end's link-down events dropped by the device, that end has to
notice the peer's new handshake by the check:
- load/unload churn: 30 of 30 rounds;
- peer VM stopped under load and continued, no reload: the link was
  back in 10 of 10 rounds, within 100 ms of the peer going on.
That end logged "peer reset the link" once per round. The v4 series
passes these as well, by running the setup again on every link-up
event.

Also passed with this series:
- 4 busy CPUs while loading (100 rounds), device link dwell off (50);
- an old link info set in both ends' scratchpads before the peer's
  driver loads (10);
- a peer running the v4 series without this one (20);
- 5 minutes idle: the check ran once a second on each end and reset
  nothing.
And with a remote_rx_info fix that I am posting separately applied as
well: link state delayed 50 and 300 ms on one end, link events delayed
50 ms, use_dma=1, use_msi=1, ntb_perf run before each load, unbind and
peer VM stops under load, and the v4 series on the peer both ways.
With the check forced off, the forced-order runs still passed, and a
dropped link-down left that end down, as described above.

Tests of the read-back on NTB hardware would help a lot.

AI (Claude) was used to write 3/3, and to write and run the tests; I
reviewed the code and checked the results.

[1] https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/r/568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/log/?h=ntb-linkup-poc
[4] https://lore.kernel.org/r/i3b4kyeuwyjssav2kne5uhxmltwl2bmug2weyfaujxtrwlkuox@ms6ozb55tmz5/
[5] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
[6] https://github.com/oguzhankynk/qemu-ntb

Dave Jiang (2):
  NTB: ntb_transport: Handle link events in one work item
  NTB: ntb_transport: Check that the peer still holds our link info

Oguzhan KAYNAK (1):
  NTB: ntb_transport: Do not turn the peer check off on one mismatch

 drivers/ntb/ntb_transport.c | 141 +++++++++++++++++++++++++++++-------
 1 file changed, 113 insertions(+), 28 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
-- 
2.34.1

