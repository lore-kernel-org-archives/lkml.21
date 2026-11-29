Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943492;
	b=AOCybkBkK/3h9m0o8H7BsY8TNpQna3zECvGnK1g/s/dBGPQLBaIf4lM1n4H+0ERVFgTl
	 mdb6QMJGchoFsKpMAPHzRkOPklTrHWNMnkqjg3bEArB2a42D/+NkG6uvA5X2sPCrxL+Mh
	 Xevagn9/T84wPUOro5P5GTbhMffZok72mHxH4fxhFqKY0NpN+GbqQIhh3HX9PgTv3haP3
	 MPdkuHEZjX+qRDFpcAIBtUqIvh/jRSDri9MA9IBUTwautt8453genLkXI9DfWJ372gji/
	 q4a5HPwVxQTSOAiqjlx46LDmz9f7GOprwj2skS4kLNiKqKS1fHv0n5I3yunoAQCLeGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943492;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pKOHGH/K5rMm0RlGQ63I2Wc6Jc2V7IHxsWKdS+MQitk=;
	b=ZVNI946ssEW+oMpTn2oZIzL0cjDvkGN9FdeJTMZGQ1Xu/6VE43zTnLWZ+86+/oGvkFCL
	 1ICBw9K3/vRLPZFSyETFRbgTHza+nUmlqHoMBKfdIIjs/Cqb7s1jFzUDiFk1Yi3sIJz+l
	 BjpePtbmiYTvLpMa63AtVHkIYOQENdyomG3khzRHyK/5M0EOImA2OQLHFm3yQVnwuihdF
	 g9EIEwqvnoJ6mp26i1xtp+Ta7X/TsupdX/VyDkk310s0bdzRjr4XkMtLJvNkMXX2ncEZv
	 ufhO/yDBIju42rQEuIY3dUQnpVYX8wzKEjdoziZdc+SSEdPk6NlnrV8iHpBnSif3P9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tEeNOa4R;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 872A2606A32A;
	Sun, 29 Nov 2026 09:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872A2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tEeNOa4R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tEeNOa4RxAnGFNHkqQUDH/eI4eh34yHRhvAHOxaRa+ERs4jCe+c9jAQ/99CxPSkLcRTX5Us79EY6I
	 A6SiPjSKmpKL+9jeLoT/oErvMsa2KBjTffixj+eXSd80mOjT1xsZsVD2yl6JLx6bwXXQI0aI77KgTZ
	 sLOkslBbsBD/A1UA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b0bec3a2aa-10d9a;
	Sun, 29 Nov 2026 17:11:28 +0800 (CST)
X-RM-TRANSID:2ee46b0bec3a2aa-10d9a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b0bec3d7d4-5507b;
	Sun, 29 Nov 2026 17:11:28 +0800 (CST)
X-RM-TRANSID:2eea6b0bec3d7d4-5507b
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] wireguard: queueing: use READ_ONCE() and WRITE_ONCE() for the stored CPU
Date: Sun, 29 Nov 2026 17:11:26 +0800
Message-ID: <20261129091126.759-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

wg_cpumask_choose_online() reads and writes the per-peer serial_work_cpu
without annotation, while wg_cpumask_next_online() already uses
READ_ONCE() and WRITE_ONCE() for last_cpu.  Since both are called from
the crypto workers, KCSAN reports a data race on the field:

  BUG: KCSAN: data-race in wg_packet_encrypt_worker / wg_packet_encrypt_worker
  read to 0xffff88811ac90080 of 4 bytes by task 3410 on cpu 0:
   wg_cpumask_choose_online drivers/net/wireguard/queueing.h:107
   wg_queue_enqueue_per_peer_tx drivers/net/wireguard/queueing.h:183
  write to 0xffff88811ac90080 of 4 bytes by task 15243 on cpu 1:
   wg_cpumask_choose_online drivers/net/wireguard/queueing.h:110

The race is harmless, as the value is only a hint for queue_work_on(),
but it should not be left as a plain access.  Use READ_ONCE() and
WRITE_ONCE() like the sibling function does.

Reported-by: syzbot+75273239c9ffd7dc304f@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a859c89.f7a79266.2f965f.003e.GAE@google.com/
Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/net/wireguard/queueing.h | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireguard/queueing.h b/drivers/net/wireguard/queueing.h
index 663b19b78..875dc463c 100644
--- a/drivers/net/wireguard/queueing.h
+++ b/drivers/net/wireguard/queueing.h
@@ -106,10 +106,12 @@ static inline void wg_reset_packet(struct sk_buff *skb, bool encapsulating)
 
 static inline int wg_cpumask_choose_online(int *stored_cpu, unsigned int id)
 {
-	unsigned int cpu = *stored_cpu;
+	unsigned int cpu = READ_ONCE(*stored_cpu);
 
-	while (unlikely(cpu >= nr_cpu_ids || !cpu_online(cpu)))
-		cpu = *stored_cpu = cpumask_nth(id % num_online_cpus(), cpu_online_mask);
+	while (unlikely(cpu >= nr_cpu_ids || !cpu_online(cpu))) {
+		cpu = cpumask_nth(id % num_online_cpus(), cpu_online_mask);
+		WRITE_ONCE(*stored_cpu, cpu);
+	}
 
 	return cpu;
 }


