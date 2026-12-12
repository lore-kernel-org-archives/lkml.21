Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045876;
	b=fBGDUrYrB21XdzqEhzKcnMmVOFfQG7FfYyEKX8wMh8TDO7+wDAW9ytQV520sBTbw8Trj
	 NpmgC1fmlS5XeMpxHdMqG9/yTJsBcCaU4IUplaLzAmlzFjNfj9QcJWy5cTxe0jh9jpEUn
	 rXh4xrKWv60rPxwAK3iONgD21SV7riM2JCHk7ONTzKXC5oHjNyCTlZmoY3HaGSdN5wJbd
	 f4KmJykOwBo7t7o9TwBdB/tTrrVWXrSk3MhYuDp3ge8n6ciNYAjigH8ml5u5qZgkgzO07
	 52oWFMJmIoNH3OLuKQRh6EvlwgFKrohELKGm5qEpAccY9EKx9Sn5WrRF+NBLlTu8MhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rUTMp2VPyXZcC4HsHcL3idf76GVwr1ERpCx4OKIEbAk=;
	b=esNr0b/uvXHKZEwGb9w4cm+uLkTcF2OWCIHLJRLFiS007dtx0HfYBV9G3nBIIUaD4A3/
	 6Uqx8JR3/zpbs86cmam2wvDQTFawoXDalwxZqxO8x7ucTNK552jmoana1b1sYDXex4uOl
	 XEfsCj0T68jMTkHdIeDIABaTJCwN37X2rr8HhLl30qQQbS9DOvqKtbmfaVYjWnp9IeRPE
	 9ghN7UHQChmcn1Ay5FH8556ddUJGVpbs+4IpDW4P5AB+b2wFd+NjEvmcLmbNkW/isqPWo
	 yBkelDRRBi9FD9dp2dMdGfy3JNMYdwiU/UujAglU31u3R+xLl8jMVZKaWKs0tU3uClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q+G4Llfn;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29F9606A336
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q+G4Llfn
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5365d26ccbdso16368681cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045875; x=1797650675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUTMp2VPyXZcC4HsHcL3idf76GVwr1ERpCx4OKIEbAk=;
        b=q+G4LlfnYiAmPx/B/fNfFRZ/USvi9YtW4jCem4NCUWNQwJz4RgbaPK+pUWAKq8d7D6
         ICUixtO3iPTS45ia+BxVfCiufGxwNR5EvczQfBi/Ly+nArwFjWMNNJ6ZVgA9vme5QoyZ
         5rO3PagPtBABOwwdM4YpGTW4fRe0QLtiTfyW/ZRaGdDzHaDatF/XgpLgXf6gj8Q0/IA6
         8gPLaSEVzEK4ts0xaTQet6gxeggzZUuNgoh7diyTcU6a/6mv0Pte3GzHGRoRgyLk+hkG
         srDCOjEGgRHNfYi6miAwZ8RPSmCg9IqqOtgdcLEAAxRWWG6kpRnpXfYi/1J6q2O105ye
         8oQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045875; x=1797650675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUTMp2VPyXZcC4HsHcL3idf76GVwr1ERpCx4OKIEbAk=;
        b=ko0zhxyzHzLCjrOAPeW1JTbSntspmOXwBaVo5+ndHkxZvTHv680hobgvgSW7wgYFpv
         fnD4cW9tiENOyOnyCjdkb3/jUAk/pBOeuYO0upF4lpNNp8iW3QgxAlwUs7cMDnRimTyG
         diElryfeN0Bh+G3you5X7aylBFCG5W1SK/iujghGVWFUNhXeHj/ZyRtuXzcDO3tWTSAf
         ssB6O/eA5qQBlRwMpTIDNRBFQcIISMwBjRJHMbO7UZizXizDSxCuPUi4DXEik027lvLf
         6Cew3ZZIc9ahgU5HREV93naJ1GwZ77Bdyhmmn/RlIjE2y5qKd45U//disLIpVObuG4tF
         Bmpg==
X-Forwarded-Encrypted: i=1; AL+hErFyoanxjyULzK2Xu69iFObvB/wRIKGBNICjP6E+d/63CwTHAlDblEAgbqvvNKa/qrRe/0wDeC1E3bWgYg0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WFJjEbrz0VJMSKzyCer4lsKF/zEftCh6RLP/ZIJrC/2t5utz7
	TntoLhTwVW0dGmY8Q7hHPK238LiBw9M9pLbXDUGEKfmO+f4xFj9Ou2NFscETrdVrEuMjrHsiEoN
	VH1Bhih4=
X-Gm-Gg: AZFdTZdDH5Txf7cd6Hdk1dgkmGDevVId+7hDcrRc5QqsfCdIqBP3viK6i/BZiC8Z1EU
	Z3r2EOS1iQ5tEQzMsYwNpIT7Jq/kZ07e2njT1Woca6aD7PDhFGmDMtkbc6WNQ3U+hk5r0hYx/nO
	OrpnxjH7R5/siJZDSucUPWTO8ZbQRqarmEw+Smc4RzoEyJ1+S57FQCM2bLdeQL0WvEUcr1zGDYO
	S/932Qlr7D/Vtw1gjEa/0GSCI+2jUjJRRXUVC6dPdTDkFra6DUQ0aWvt3bK+eVGfrLDXIfaDMfM
	WN/o2hLzJSH8p2yZoci8us6psXd9oQoKH15Vg8UVj3YzyzJ47Y103ecXCXTvNqzsLxVdM8y7Dhe
	wqlSn1StN0OcmLafiftFK40DLXV3yWlva7b7zk4O48sRprqyN81yk+qZzTob4a25usiBTSu18Tc
	SKvoeHca+1ObVzKIdH3/klVDO5XmirLmu1Fjt2Cqis9WD8LLZ0Gdue/qaQPZzRIRpnCdjgELK5f
	Hix+65JvTHssWdmnNWzQEVo3nrpIIu7tj4fn6DQ3c+Df1PIvAvGETya4x79dhcX2+9aRFApoAKz
	LAyyUbKUvrFqgu2doszm0Z9cIxViH4HP6SnsOKZAol3SGszn9oE0RLvr00ID96fUW3Z1Qk3q1Mm
	aDg==
X-Received: by 2002:ac8:598d:0:b0:55e:2a9b:1f3c with SMTP id d75a77b69052e-55ea9d722a3mr4305561cf.23.1797045874924;
        Fri, 11 Dec 2026 19:24:34 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a776d2esm29725191cf.20.2026.12.11.19.24.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:34 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
Date: Fri, 11 Dec 2026 22:24:33 -0500
Message-ID: <20261212032433.8960-1-bugs@stellman-greene.com>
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
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: the port
answered plaintext before the fix; linking failed with EINVAL after.

A reproducer is available on request.

 Documentation/ABI/stable/configfs-nvmet | 3 ++-
 drivers/nvme/target/core.c              | 6 ++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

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
index e31d65228c11..88c032f85248 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -322,6 +322,12 @@ int nvmet_enable_port(struct nvmet_port *port)
 
 	if (port->disc_addr.trtype == NVMF_TRTYPE_MAX)
 		return -EINVAL;
+	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
+	    nvmet_port_secure_channel_required(port) &&
+	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
+		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
+		return -EINVAL;
+	}
 
 	ops = nvmet_transports[port->disc_addr.trtype];
 	if (!ops) {
-- 
2.53.0

