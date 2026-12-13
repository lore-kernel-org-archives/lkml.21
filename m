Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135460;
	b=sGLrG2tMeqUVk7kiZmgU2ZQFlc/tgXR57w+AQdKPqKsjj7Z0eE0mRTvzCL35Pt438JT7
	 TjSt+EkkNTuK0UyG/vG7UfZmwWol5Jn/1bH6sc48hFqa+nA9PpzJOxBEqBLusqdZyB/ce
	 j0+8rClrAf1pen49Umf6njbVtFqbkMnU+EXaZzuBpGzktV+EWbJiOv91lkPJcd+r+Ynpn
	 kLyNj+eeVPvRLg8uQhJl7o6GiZo4lWSU6ufeYdQP4EOwYY62Km3spb1LauKN0swjkmAbq
	 W/+1ddGr0iQmqZT/ybkqdYAounm+XSQ7huK5mpYL/19zuE9y5oek5dQURiVSEWbsHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135460;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KUjew1VB0ofZUoGRMaG7EEjHope7tM4GyNJYMCerDcI=;
	b=KNNkMMNk2ebLF323srklizUNynZUUBwoFqzcAcU6L8ILoz+sl9BKd0S/H8qVbTe1aL+V
	 RmguuGPWDfHuW+19VPkfB5EgU7SDQYGZF49fyF6FP+sZrQVioi04U3sFIfd1asv83o3TA
	 jNNbS6oIFfkPG8+/LFjdmRsJqPzAzFOp/6TvDTNMor8v/LASKA3VEUU/f0vnfjNBLfZHy
	 EWo80hLrT8jJmKHwSpiV85maU5eMkKuV/IhTsbONyFyQVRQewO4H8IBbOMKn8QoXPc8vl
	 a5MTmL/bxGttsCs7bWUbGu+kyJ9H8ijy8xS/BGEKN61l30ugQQYLLbEkIe+Rci6kIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JAgvek79;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lS4XcqsM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310EC606A6A3;
	Sun, 13 Dec 2026 04:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310EC606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JAgvek79;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lS4XcqsM
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KUjew1VB0ofZUoGRMaG7EEjHope7tM4GyNJYMCerDcI=;
	b=JAgvek79b/ENcMaJZrq70SNT+ZV6F5Dlw1SXx8L1V1ZkaFsE5/czfGDP8pAXwTzIa6ohxu
	pGWZeRnA7Y74N4mfdyvESRsLYP27+CA1q2nVE21ZLsPTsdSXQt6XFx4nqZ0p5C7Z6ZJQs2
	wy9+m2sFbHGQ+QTanvmRS9d/qGGDU/a3aayvcHnegY7IlLOUUo5Njz9WbAk0BLy/mAarPB
	w+CSkfaz7qc9/U7TpxjAMNlSZ3tUpZ6+5f/81WyXbTTPBn6kBsGIwFhZfIiTvq9hElJkEM
	W9rPU9uhBNV1dx3f/KRsSGTwPa9DP6U4g6ZdQhArdAxEJ4sIafo/PPp+Rldq2Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KUjew1VB0ofZUoGRMaG7EEjHope7tM4GyNJYMCerDcI=;
	b=lS4XcqsM3QSpND2Mh45Emev7xuzITmjNJ029tXcIDqbc96MN3BzNCzm8Yh8nFs5KQulXvG
	/ZPMprmP1U2tZfBA==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Gustavo Luiz Duarte <gustavold@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH printk v5 8/8] netconsole: Perform unsafe flushing on panic and emergency restart
Date: Sun, 13 Dec 2026 05:19:30 +0106
Message-ID: <20261213041727.551897-9-john.ogness@linutronix.de>
In-Reply-To: <20261213041727.551897-1-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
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

As a legacy console the netconsole would perform unsafe flushing
during panic and emergency restart. With commit 7eab73b18630
("netconsole: convert to NBCON console infrastructure") the netconsole
is now an NBCON console, however it uses the CON_NBCON_ATOMIC_UNSAFE
flag and this prevents unsafe flushing except for at the very end of
panic().

Enable default unsafe flushing policies to allow the netconsole to
perform unsafe flushing during panic and emergency restart.

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 drivers/net/netconsole.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 267254f046de9..77096bc7635ed 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -2695,6 +2695,7 @@ static void free_param_target(struct netconsole_target *nt)
 static struct console netconsole_ext = {
 	.name = "netcon_ext",
 	.flags = CON_ENABLED | CON_EXTENDED | CON_NBCON | CON_NBCON_ATOMIC_UNSAFE,
+	.unsafe_flush_policy = NBCON_UF_POLICY_PANIC_RESTART | NBCON_UF_POLICY_EMERGENCY_RESTART,
 	.write_thread = netconsole_write_ext,
 	.write_atomic = netconsole_write_ext,
 	.device_lock = netconsole_device_lock,
@@ -2704,6 +2705,7 @@ static struct console netconsole_ext = {
 static struct console netconsole = {
 	.name = "netcon",
 	.flags = CON_ENABLED | CON_NBCON | CON_NBCON_ATOMIC_UNSAFE,
+	.unsafe_flush_policy = NBCON_UF_POLICY_PANIC_RESTART | NBCON_UF_POLICY_EMERGENCY_RESTART,
 	.write_thread = netconsole_write_basic,
 	.write_atomic = netconsole_write_basic,
 	.device_lock = netconsole_device_lock,
-- 
2.47.3

