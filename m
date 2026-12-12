Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098337;
	b=i00+xAel0bHUPUI8S2q2xgFzEBGQDOOWI+0d1S7Ll5mqgNj69YFMQ2Q7hzLvdaiqd1Ag
	 neufxUq8tCm8OMuPJHxaHaOiBc6WAgtfE8Hu2V/EWcbeGdIQIbciywwd7iIm1OQEEQZXP
	 gTDuvrRmjeTjbUtfTpI6y1i/cG2p/KHS1DAC2s9D8SnI3rATg03p/2Jteutr2hs8XC5zO
	 7h9AVZCZIBaM/nFKPvA/1ktKrDx4h1Z3OWUw7vZXbWp7SXg/LTvL4eI3HLViMfwhIPxvF
	 PQYr7JRCpd+udGHeANfmY3gQRDo2AUMdbeMkQgKuYoF1eHnC8is8USusaJjQhT1t44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=186m6j07GEgo2qCxn+upgFX0TI0pkRJayDZSGsyP7M8=;
	b=TQwoK1aGy/4cxEaB0dZWb+zKdvbuCeGp4Y6ZHCy6w4+bVXTak+99i0l0ODV8KB3Nj5qO
	 GZaVouTGxH3qVBBFEJaNVJmNmjn4hfvK7w1qLLJ7UDNFDLvAycmFPEeWF/ug1YJrZjWe8
	 4IxK157SVQDibbTp8mqUQ3xLG4Lr+wuHgWIeZFaSZLpDbZLCHFuebYvv2LRDU+Z0DjLiS
	 R8SEi/KxQuxgKtImDrA6vpoa9NcvBvScgDA4X+IiYFxAH8Wq4Qwmdda8uzJi8TmmnNgdv
	 Bu+cyXEIDnKCpBo+N4OxlvO732tykibpBSNUtTP8pSxbv5Y5HviIwwtdZaW1V7Sz2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mL7C7ncP;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E01A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E01A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mL7C7ncP
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923e1902276so14549826d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797098336; x=1797703136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=186m6j07GEgo2qCxn+upgFX0TI0pkRJayDZSGsyP7M8=;
        b=mL7C7ncPSaFhg1FiWyneDiZUFcxU0Jxqt/OdBf66g41NoKZTIltIGOQJH5AmGjobGT
         5YO9gR55iACYPpIMdvFxPa3u86ef7xma0Yi2uZne8CJmrsjSIy+2T5G3Ks9eo8FRbLTh
         E/aD2WJqqvH+lDznnMwsT20XqM13a99W7vyIz9TlYK/3+wzzmHFAF9mYuqEoby9ZAbLV
         Y5ffRnPJupg/LqC/KDYtYC+4TBk65GEMYJX8LwXyy5gYF2pOU7dvMoEFfG+apuwxHnsR
         i/Lr1GG6kBQG0mcx3xNrycWJI7SZyucfCSlKDn4CDRweuKCmQe50zH2AThnScUbzVrc2
         iXMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098336; x=1797703136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=186m6j07GEgo2qCxn+upgFX0TI0pkRJayDZSGsyP7M8=;
        b=uH+ORDQk+TfI4htwvi6j5H5YHz4DzWvY8urrUZvOqpDdWq7hBRr98TSResvyfdXLr1
         1O06k6pkm4itubu8kvGgoZSa0xSjdQZgvQPII7S4zIugiSbVtyCB7fdwMppyzg9KG/pw
         fb94j05QITyPbrtUkgAS/S2YjU7h1/Jhgn6rB3fq6ekvFGdYt0b4bc+D5DvORLvc4jy2
         V4U5Ob839Mejxd9PS9zOE2mqNhctX3QZHIc7bLKhpk7zwS7NI3jVBHp2avG8ovlMSIEV
         JYoD0WP5LJ7OsTWgT1PR8SYG8sDh5SFDA8+7/CVowho+blVcyb2o88CyMtVwond4N1/f
         s+9A==
X-Forwarded-Encrypted: i=1; AL+hErFKmB29B5/Y9ZT2+5w/1n2s/gqdXUYa+3clsqPixirbkc5kMuUX62dG8G28K6AqHSLJzomvhUdNg80Pfw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZSkd9gWmeDMk3UDbx/P3toQGZjiPQzpIeQc65nnn3E52ly568
	0mGofU2Wlue74pAJ1JVeeBvI8LXj6dkasvY8BhpceP4ktfL8R4olv1AZawZRbChQFW0=
X-Gm-Gg: AZFdTZdpQjKfA50w0v/Ur4QWmD1p2MMeqnNAE74gc9nnh5KpLYE4mg4/35qlp/Rg2Ms
	OV3cQ5uNE2DOOBzVUSeOStmKgHS62AUhCXW2reJgC0DfnznjUfI4lkGX+8ayFTIvB5Ij4cpnByY
	uVqBlOzzssiNjGzkp57o0sI+eBCU4pTlhCGfCp7lSlTO8jsElCGSFdhADpUM4MKqm0VLe/XGFgu
	AlKrqy2a0rgElEnY4H5Wpgpuww/T7wWe3XphuqoLz53IvPdbOWfu/1eKTuQPRb7SmDUxmX9ZLeQ
	J6z6sx9mnRmU7DNFKavH8chQwVZFGEJ6Wkdk803lurlgJ/6NSha9yqeaatgUMdwc9jNyiUxhKVm
	aozXkbEvUFH7wHBbFIcnxGqwLgJnG5oTU7i0yhSIFQWn7lq1lOeaSLTtd1mT570cAdT/3IHwsoI
	uhcbK2o77P2jcfbVGaSOUzyjZfWDA25XLdcbcpu3K75Zmd8wSngSpFtqBBKuGUmW8oq5NEp7Vxv
	cOtEWYnVL5sajedRa2l62Rs0qCeemA36d6xsFSjhEFiiqR8Rs2O9YgxyEu3rm93SbuqlptEAxZn
	61qOjJFJGceEQmbKC5bCThvREBgdFxCkuz98EpkV+MFkRs1Qf8gYPumLQa80ccTAY43olTIxtjZ
	ornw=
X-Received: by 2002:a05:6214:4012:b0:921:d088:1380 with SMTP id 6a1803df08f44-923f5e051b0mr37361696d6.17.1797098336006;
        Sat, 12 Dec 2026 09:58:56 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee27d6sm48943346d6.31.2026.12.12.09.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 09:58:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet: reject TCP ports with TREQ required and no TLS
Date: Sat, 12 Dec 2026 12:58:54 -0500
Message-ID: <20261212175854.36801-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

It's possible for a TCP port's configuration to have TREQ set to
required and SECTYPE set to none. nvmet_enable_port() accepts this
configuration, leaving the port accepting plaintext connections even
though discovery tells hosts that they need to use TLS. Have
nvmet_enable_port() return -EINVAL if a TCP port requires TLS but
doesn't have TLS 1.3 configured.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: eb398812bd04 ("nvmet: Set 'TREQ' to 'required' when TLS is enabled")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Move the check after the request_module() block so a concurrent
addr_trtype write can't get past it (reported by Sashiko AI review).
v1: https://lore.kernel.org/all/20261212032433.8960-1-bugs@stellman-greene.com/

Tested on nvme-7.5 23d20e47c809: with a private 3-second delay, a
concurrent addr_trtype write got past v1's check; v2 refused the link.

A reproducer is available on request.

 Documentation/ABI/stable/configfs-nvmet | 3 ++-
 drivers/nvme/target/core.c              | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/stable/configfs-nvmet b/Documentation/ABI/stable/configfs-nvmet
index 36b587404ee7..6c2aeebbb9c3 100644
--- a/Documentation/ABI/stable/configfs-nvmet
+++ b/Documentation/ABI/stable/configfs-nvmet
@@ -26,7 +26,8 @@ Description:
 		addr_treq: Shows or sets the transport security requirements.
 		Accepted values: "not specified", "required",
 		"not required". For TCP with TLS1.3, "not specified" is
-		rejected.
+		rejected. A TCP port with "required" needs TLS1.3 to be
+		enabled.
 
 		All attributes require the port to be disabled before
 		modification.
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index 4a8c1b989f5b..69f9037adea0 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -336,6 +336,13 @@ int nvmet_enable_port(struct nvmet_port *port)
 		}
 	}
 
+	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
+	    nvmet_port_secure_channel_required(port) &&
+	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
+		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
+		return -EINVAL;
+	}
+
 	if (!try_module_get(ops->owner))
 		return -EINVAL;
 
-- 
2.53.0

