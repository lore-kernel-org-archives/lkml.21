Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546220;
	b=iBJo1wu1tfI85ieEtx7cTpY7FINZfqQnVTw3PMqwmrJMWQo1GGLhWNDWcuH730ieypeG
	 QOZ2odiVFUAa5aJBtwn69z3AWvQqPNJUH/XvpjKv0ZLfJeSBDrND8ZxVWQ99dOUaKVWBX
	 8Bm4brI9Jj86fuofrUoeJwwaX1Q3e1eMCe/C4ApRoUJJII9ok4BNao4Hy7527+gf5tnch
	 uKbVdK+Don7NeMeIdbs9R45EmaSh65QohiYMW32svnc7v9czk3ionXOEEEKB8pPPYDL9T
	 yuzdMzrqDmOlhOj6WiJLA+vK04+cSi8uDlbUB3qBmCAWHE3glD8hNEomh85oScvdPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=WOU4+R+1ZFymShMh7rEOD4G5ac+xFW0xIfqMQTzSxag=;
	b=JRjH8zPAwEPqJee4wcabTMeCtmVnu/uVr/dj+Toof5oG8CI5ncYSiB9AfEEk40jalc3D
	 MvHkXNUijxrWUZvLZ1oCSxN1AxwswdtTHAfcCyrQdrOWSQk552hWdJWdRS5Uoiql0NDcD
	 X1e3URzE1uIVXK0S6Co9B+4w5kCgzJSgvHS1uBnhLTC/JGLV3L35DTFPEkihynyeGBb8V
	 WFa9u/wNvNIS9IPvGnA/adK2RNWtf6raW5/RDrs3XltLYnSW5VoeDR4mINE8ZHBp6JgrU
	 FSrk+Fi68tygIg1cCMudgm4NQCOCswe9WMGgky4MBpYYSqDkwjrMUGks3eka2pYH/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PKAVWyWM;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102BA606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102BA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PKAVWyWM
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfacfe8b8so191868eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546219; x=1798151019; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WOU4+R+1ZFymShMh7rEOD4G5ac+xFW0xIfqMQTzSxag=;
        b=PKAVWyWMzKmx4pieSHWpGBLIYgfLYX23uI5Ns8/2LOR7TyIvIk+GxVQpAMymRw4JCu
         vdGzAM1Fh3Auso/9/YlBpnhcOb30tFsbz//K9XfNQM6HH4Ye9jRKfWIH4M/4SlWiNOpo
         cnhyfi+WKE/SRzjB0OiyOoxcVdLgr0BmXEGhL8BF2C+l6grn5opF//9g+zMIttKow9yr
         PJnDnl9gxWGJX6KnMxiRbugo5ML1WjuV/m+AJsKDF8Ur5hCnuUa02vwmvKJmDRohNN/m
         cPspM28Ee6zR4nKS+nQ/geFSlMru/kwFTcSrAO0HJ9G1wOTtCGv/iZ7wnFfzPAHUS64a
         fOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546219; x=1798151019;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOU4+R+1ZFymShMh7rEOD4G5ac+xFW0xIfqMQTzSxag=;
        b=BTS5W145Y1/b4k4jpUlsGzTSTjUf/Odcrl+CHiHUiShqR60ayM/xFK20aguEK9Yrcl
         R3dhcD7HwKubmiRHwyrgwxJbanKkHx14q1fu9djpX1nCHPcRKrRSLiJMphZgFmwK9dSa
         BGWZAJnPoa2jEruSovM/o+sKBIpYkWFABlzEmQdZSzX/j4EMpNcZ2MwYbBpRdm3em6GF
         PRjjuLzMMlnhR6jLQv7Oy1BXKuxwZn6plN4BupSo1FlP5c7+AdUJ7cN8RtmZKj9hcB4X
         0p6Rydr12tEsmoxV0Ox+fUaatN7/+KRGtaSSlJZffBAtf4xvW6+U8lOFJvXXwq5JdoQa
         NakA==
X-Forwarded-Encrypted: i=1; AL+hErGXGQp02IYNhCJOzr/U/xTrOSzov0szsyn3ovUrM9rhX/TTA/yAaQAb7u+DdUJG/b9amw/o77Ao+mLetlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+R/epmDiS+NHb5DOVuWHSln9k3okyc34D2gV/ZmXqkndOvGk+
	hYkJpIQjWH/v+DmoIuMyiFadHkaGRDxXg86e9pQdk2WfgVRJtx78B4OCo7Xa+uBYLe69qHvkocz
	LOWh0scAHA1IrNpS2xYfEP+BLDQ==
X-Received: from iobk10.prod.google.com ([2002:a5d:97aa:0:b0:9eb:3cb3:3fa2])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dc6:b0:71c:6777:fab5 with SMTP id 006d021491bc7-723ab064aeemr3112837eaf.5.1797546218710;
 Thu, 17 Dec 2026 14:23:38 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-1-hramamurthy@google.com>
Subject: [PATCH net-next 0/6] gve: add infrastructure for mailbox control plane
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Following up on the previous series[1], this series adds
the infrastructure for a new control plane to the driver
using the mailbox queue. The mailbox queue is a new type
of control queue that newer versions of the device will
support.

The driver checks if the device is in mailbox queue mode through
a new device ID and sets the driver in 'mailbox_mode':
PCI_DEV_ID_GVNIC_MBX   0x0043

This device ID will be added to the driver as the last patch of
multiple series that add mailbox control plane support to
the driver. This series only focuses on adding the mailbox queue
infrastructure - which will be used by the following patchset to
communicate with the device. The patches have been broken up this
way to keep the series at a size that can be reviewed.

[1] https://lore.kernel.org/netdev/179124361227.1939764.8129284780606998603.git-patchwork-notify@kernel.org/

Harshitha Ramamurthy (6):
  gve: add mailbox mode helper and prep the reset path for mailbox mode
  gve: create and initialize mailbox queues
  gve: allocate mailbox receive buffers and post them
  gve: add logic to receive mbx messages
  gve: add the send routines for mailbox messages
  gve: set up a mailbox task to clean messages from the mbx queue

 drivers/net/ethernet/google/gve/Makefile      |   2 +-
 drivers/net/ethernet/google/gve/gve.h         |  15 +
 drivers/net/ethernet/google/gve/gve_adminq.c  |  18 +
 drivers/net/ethernet/google/gve/gve_adminq.h  |   1 +
 drivers/net/ethernet/google/gve/gve_mailbox.c | 684 ++++++++++++++++++
 drivers/net/ethernet/google/gve/gve_mailbox.h | 186 +++++
 drivers/net/ethernet/google/gve/gve_main.c    | 126 +++-
 7 files changed, 991 insertions(+), 41 deletions(-)
 create mode 100644 drivers/net/ethernet/google/gve/gve_mailbox.c
 create mode 100644 drivers/net/ethernet/google/gve/gve_mailbox.h

-- 
2.56.1.987.g2ec0ab4260-goog

