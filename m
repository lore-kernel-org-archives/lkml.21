Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980759;
	b=SsfXsXfESS6SqK7p0rF9QcBuss5/K2L9IG1yt2VobAufgWetprQL13yi87L7YozkyPuB
	 mglzA0Q50vARtg8IedsYUW5PnlQb5VaS3Iu4RmSlPEuPc1M5n1CLwq7Tok7UFc7Rgwt8T
	 H9ABPsBGI77bkWjvyRw0YoRI1NLm+GXIpDwgFSa2PpT6GcdU5JWp3HelYaaA8BlUUJaUq
	 7qjATLprFrAddTOA+rD0wZWrQB6eAYQ2HgXLuBKEAsRf41pV9mxLH6e7mqW5vMHC/NyKs
	 0GMy2+AKMnA+GOb6YRdT113Xo/SHqHjN+9nwxDUBgJocQRHT2HzfU1RIeSRfZyjZVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
	b=u8dKAvFLS7ugJX0WVmcB+sIlCLnG0M/q00kuUFCLZe2Kt9vlUu9cs08i1Cg6FAYwgJdR
	 Fb7kmdHeMQmBp58GsdTJriOu3duHu8phhfWoXNCDrPNcVuCL30nLBzRcdenTrrMCBhsHQ
	 GYwuYE2ngh5dXSNYeFJoH/77gHpLSoWuoesZBXtEnbwLDhs3+NY1mvWWDAWIErCF5szRw
	 esXFnCdyYq1hUSm1pV+DcqoD7ZbZOLUS3l7Nh3ieXCf5kTZ2Oh08njTv7WoftNGRt3fH/
	 yOKDW7YyL9+TlB6a9X1qtrkwzFaDP0H4SU29WAsDVvKbzX+ad9e8xN7VrJquk8wDJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2cAyRLt;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530C2606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530C2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2cAyRLt
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55d67e5a29so67416166b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980758; x=1797585558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
        b=H2cAyRLtaQtvMSkCSrjvnusCTLDaOt/BA5MlIYESTubLh1P4xMLm1uoCoKi3XoEl/L
         2sXUXD0h+0vqZpgUQI7Rm0EnSBuVd4s7V7zk6crZd51fLGYawZ3Pl849BhUN0mmFhZZt
         ThIsdHwZgtyDkI59Zs7xuiF/o+CUwA5bRVP0z7kmdxcv1Yzb1lxAFhZxNl9ADyiS35VF
         iOjisMwl8FAD7tUvT0wwtHNGmoL/J6P3yXIjW5lUNKy/M45+d2PUH2ao+UEHKd1eGftL
         5brPPGeoOzsYfBfDNwx5x7l+tLM5JdYD6gyNFtPhXzA3EL5KX/QiZ8QKdO8ieexxR8D9
         Gp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980758; x=1797585558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
        b=looRihPV4VsRPZT3PEGqlaNmAIA/Wfad/5FtNhai1cZcwtMn7YN7Yn94GJm8AXRMC4
         AlrlGqcl9Bzj0X7Ws9qh1WZ5lUWwfYzJekm2YxxLxwVpNdQFO67mnXL5tCOY5llTCymK
         wq70v67m2wwfGeLV69jwjtwLht47Sn7JtfO38jXjqSL17irXMwojP1n1i1MOA/t7irvD
         oO9mOZWMtIdI/q9qdV7VQi0xsAt1/ECtQ0AH/bPZQhMcCFiD1XQ88aYOpLGdTkD8UXZ1
         nJ6FB9m2ph+ZzpBG+Y/pBkJWFg12/+XoVYwcmmjpNpcHjK1p5g9m84sjtoyQWppLhp2G
         sazg==
X-Forwarded-Encrypted: i=1; AL+hErGaarq68sdHIivgzKSfyEEfW2d9s7iTSCQo4SclOHvwiMVzt/FLdx08tuF9RB8RSo4CD8oIKE/X/w9grDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt3w4ORcOAR+Q+lJadbEoJp8j3aCuGJ2lt8WeYXDBzLW8S85Xw
	xFjFQqUQGqoRAxlj5pdmyM3pJARWOSJR/nyDy9gzx2fpiRS2yLNFwa5+
X-Gm-Gg: AZFdTZc7d9thfA5Zc1IzNXcrxW9/Ujz9AwE+ttkgF3f5F+QM6v7G52i8vhEdv+nnfXm
	AMdpaWWKCMPk+/Q7zIhdxKymssgxm8QOeAUi66RA3uDhcj1KL+jPW/PYQ3NvTYqIBDIXimpxaKK
	JIs2Ds9QJIbuVT3UFPngUXE+ZD1xGrCZCFKSQw86ddSsGdOPgqzRWG2clJVbm149piwl7wPhe3x
	ZiQOWXgcqc/3lQLpRJz5MYrd3GbJ8J9OjFI2x3xVOcNtMTgLiqrwUCkNtP1ZD5XXOaFTqkrmzsb
	9bVPs3wE7xDQjSx79sr4AxAXFSwcWuQZT32bE7gm4L5EtAgM4++Q1r99QwTdeAWMlu0yhdwD9Xj
	L8xfusNKmwUu9kUbX4uNYaqXlT9rahPL0+I5O6WA8FryYixVFgER3hzKUNguTOwrpx3hfvkg4du
	uEeZTUFPTZy5CGrzpjk9BFfOyA+1KMGRygKUpYzwIriqjl2sHXHQsQ4oTxPWlHm5W23gOZkWTRS
	nmI7SBlaCfJyEZVHnU+G/WcjyX5SCkY70xnuIDc/gk5o8APUAMg50wbL2B60garPBByO0/zrHZZ
	tJ9xVJ07muFwJAPsJ4oY66H4o+swzvni2h14RDgF7Dyr5fvIHdSRMqLjEh0jr4jd75G6Ig==
X-Received: by 2002:a17:907:1caa:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55d11792e9mr130401366b.33.1796980757543;
        Fri, 11 Dec 2026 01:19:17 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:17 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 2/3] wireguard: peer: wait for transmit_packet_work on removal
Date: Fri, 11 Dec 2026 11:19:13 +0200
Message-ID: <20261211091914.20358-3-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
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

peer_remove_after_dead() flushes packet_crypt_wq twice, the second time
to wait for the peer's transmit_packet_work. That does not always cover
it. All peers share one encrypt ring, so an encrypt worker that was
queued for another peer after the first flush began can take a packet of
the peer being removed. The second flush waits for that worker, but the
transmit_packet_work it queues is queued after the second flush began,
and nothing waits for that.

wg_packet_tx_worker() can then still be running when
peer_remove_after_dead() drops its reference. The worker's
wg_peer_put() for the last entry on tx_queue is then the final one, and
the loop goes on to peek peer->tx_queue. If a grace period ends in
between, for instance across the cond_resched() in the loop,
rcu_release() has zeroed and freed the peer by then.

Flush transmit_packet_work after the second workqueue flush. By then no
encrypt worker holds a packet of this peer, so the work cannot be queued
again, and tx_queue is empty when the flush returns.

Pointed out by the Sashiko review of v3 of the previous patch. I have
not reproduced it; the change follows from reading the code.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Link: https://lore.kernel.org/netdev/179586151692.3135.13303430947283381708@kernel.org/
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index a1eb33b07..42bcc33df 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -130,6 +130,14 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	flush_workqueue(peer->device->packet_crypt_wq);
 	/* b.1) For send (but not receive, since that's napi). */
 	flush_workqueue(peer->device->packet_crypt_wq);
+	/* The encrypt workers share one ring, so a worker queued for another
+	 * peer after the first flush began can take a packet of this peer and
+	 * queue transmit_packet_work after the second flush began, which then
+	 * does not wait for it. wg_packet_tx_worker() reads peer->tx_queue
+	 * after its last wg_peer_put(), so it must be done before we drop our
+	 * reference below.
+	 */
+	flush_work(&peer->transmit_packet_work);
 	/* b.2.1) For receive (but not send, since that's wq). */
 	napi_disable(&peer->napi);
 	/* b.2.1) It's now safe to remove the napi struct, which must be done
-- 
2.43.0

