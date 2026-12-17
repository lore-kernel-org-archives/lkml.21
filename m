Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479269;
	b=HG6Yki/X1IqDeph6zk8e6RPGgDo5ZHr/LkB+j4xCGFk4ddFFwdK2ngpWCmf91J1X8IQH
	 0KCPEOfRxk3mIvt2Ag6uhQpsYneB8bEXJKgq0UXenEluKLsuZ1oJjuXuh66IuPvlxm/Du
	 0q3NQ1HI326I1y0U2cvnpbWNqYR4C1LV2A0ZxiLtAUJdmhICMDG8lvBkl9t5EXsIy9yY7
	 e2N5fAY0y4QP6BM03rYZ2L/0OB8oaEbZO6S2hYcV2ADISrSiP9F9Be0mY/tZyYBzVezB8
	 OqxrNQC+pMo2e2pLvnIUvOoluWmuZ/1IvACXOt49ufV+UWxOMpKfNU3mA7X72Mn9a3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JK0ekGsii7SFVdNtp57zb9dJsoa7Md57Lrxyq6rTCkw=;
	b=fkl8QdbnCVGyhY3Kbe6V8gWFtv1EzxaZAXVbVCg/idmEn6NcaMBXP9dSoqC0k5vPSpdL
	 NaMFtJ6uZPiRRqRrwvOy0yz4+mcLXvEUXpC2w2gQ4bca7Yyes2pkXL/fXSaQBEoOkyhCL
	 hjYLdFhdpFNTOCHm+UbgHPJUJ/l04WD003CpbMCqpxjP9OEK8yj0+r36qmGMM1CuD3b+6
	 3USKLKCwylTog+jyp20HhktFi3v0gxQQ2oYmza1qenHPvJOC68HCwOfZ+R/9kAqUdXx6s
	 LzOFmXS4BHzTyIjtmzzinl5/KZ7CzIXrN8XO8P5K40j+B64K89pjmYaqH4X1NtLEjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plwOT466;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C69606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C69606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plwOT466
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so161455a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479268; x=1798084068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JK0ekGsii7SFVdNtp57zb9dJsoa7Md57Lrxyq6rTCkw=;
        b=plwOT466X4BdUONxnWBfvClX/deLv3WnBwvFWcVGCnNE6kV524GOCAQs4I9TuiJU0E
         1hYwmJLryGIx46/YQ72Svub7j6YMkooASNmiImc68XrJLvWHnFdiDAj+u3Vq6gY1Jt5Y
         F0gAWS3BgkVvZ4kXPuMr0MDhj/fzb/x+ITgWGwFrG5rrTWKiDrhnaMXGm8HHP9DoWT6S
         P87FArTdF29z/nuJUnRCJpzi0EuKKiv8/VQdAWaEXsXqstn/I+xHXUEPIqXsjFICPqLi
         Ct5SgzpNJWeGKBgelx8LNYBw197DL+O0DzpdDK0kSv2bKciSbu4O2ZTv9VsaM/oXQzyS
         tbFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479268; x=1798084068;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JK0ekGsii7SFVdNtp57zb9dJsoa7Md57Lrxyq6rTCkw=;
        b=BKrRF/TqH9gMB+k2o/sUSHmT7UoXEu6MiPvyu5GnUqhHB4bunhclEprEXd3zFXkTWv
         OQG9nvyeTmeZ3c7+S+VL/b4HUw/xQo2+sMxjn5vh8NaZFSUwI2rz2I0cHYVlUsjNf9cD
         YzH+Pr6mNWmPiJJiYoRtZTso4fiQ7W1tY0nryrxjjv3t6dgpHZqEG0rWjOk2vY0J16UB
         yvwf/9EdfvMhK4caQbnJJGoBeiwJUIA7tU7vc1BpKk4cpAlCVjdRMmjjYdnCI5JcVf7U
         xyRHBoMp5OV3m7QoJ3kOUcACcZ5mW6kckERi4QXtxILUQti/Mcg87W0FonjXeayJxTo7
         IROQ==
X-Forwarded-Encrypted: i=1; AL+hErFawOFQKeqWS2IUpCsk78XERANZGfD6CMuGlf5410+p8Mn2xo4/W/IswnD9GRWrMiy8S7m6qNMhakPoKv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB6F95BvHHVb4DC1CU59xwELTd5RlCA9VdnmILYQyjOidCrV7d
	OMfcRLNPSENXJBNqwIn/zCVNPKxznfzJQfdZO/+XlyPbMNlOmxwXiLo+
X-Gm-Gg: AZFdTZdpqPoPiSqGsnnjEchmhCXuKRpyzIaOEf/lbEw5wirAT0h8/qi0bdJs1s0+byB
	+l3DuPrMcPi176FpKmM3FQx93+Pj9CGb8oi8fuNdhHo+tBcNJM7UblGMANbXkURnO1HK+aJnIZ6
	sMm+fZ41fZvxxnV9/ILMQhA5eu7U2ElTun/q+kQ7Zklo5d2fgU1yg/rPMG0FwQlw95B45s3UCcZ
	Q1E2589RcsY1Yfc8oAV+9DZw5SqcLJTDPxgS4V4s5RM6lIV0D6UDN5Dnwo/h+FA5BAo8I3MA3pk
	nbOWp3yUws540ihfv8nPOFYeXhdqFyR9Z9nZOFO65iTeB4d59RyAIpXDz2zjInYWcA3jJK3XXct
	mBXLTfqoChk+uuXBYRErOnErSz1fU2JC6PilFfAwzwn/HFfneMIMCAzBkqYsVw2zUZpXNLx8Hud
	GT9m1IlXsxL9CPS8TUuvbNUE/0INKb0b1jiyDW+cWV83nCMgs5xj8sXCXjXwBNt6SYSYzg4vNfP
	zqpZ8B+dzXTb5rxvLdGbfTBGf5ushrYvGf7Lu7MiyJXm50PjRRniCEEinkHAS5mPJ/BxKfyeqPv
	3PNiuOEPSJuQ9V+M8SFzMLu/fQpyjjp9AZgjyBctUJhUQtm8s8j0+KotXnNsgqXuNv9qclC2bSr
	zBAlzZ6u/WA==
X-Received: by 2002:a05:6a20:a109:b0:425:6871:483f with SMTP id adf61e73a8af0-429e58fce80mr659571637.11.1797479267925;
        Wed, 16 Dec 2026 19:47:47 -0800 (PST)
Received: from jmaxwell-thinkpadp1gen4i.redhat.corp ([210.185.90.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf69568sm4207474a12.14.2026.12.16.19.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:47:47 -0800 (PST)
From: Jon Maxwell <jmaxwell37@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Jon Maxwell <jmaxwell37@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jian Johnston <jian.johnston@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
Date: Thu, 17 Dec 2026 14:47:30 +1100
Message-ID: <20261217034734.253531-1-jmaxwell37@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
TCPCB_LOST on every skb in the retransmit queue
(tcp_undo_cwnd_reduction(), unmark_loss=true) while leaving
TCPCB_SACKED_RETRANS set and the skb still accounted in
tp->retrans_out.

If such a skb is later declared lost again (e.g. by the next RTO via
tcp_enter_loss() -> tcp_timeout_mark_lost() -> tcp_mark_skb_lost()),
the function takes the "newly lost" branch, which does not clear
TCPCB_SACKED_RETRANS and does not decrement tp->retrans_out.  The
subsequent tcp_retransmit_skb() then increments tp->retrans_out for the
same segment a second time (and, since the previous retrans_stamp was
cleared after the prior RTO episode, records a new retrans_stamp).

When that retransmission is ACKed, tcp_clean_rtx_queue() removes only
one reference and frees the skb, so tp->retrans_out remains leaked and
forward progress continues.  On non-SACK (Reno) connections nothing
later clears TCPCB_SACKED_RETRANS or corrects the count (the only forced
reap in tcp_clean_rtx_queue() is gated on tcp_is_sack()).  Because
tcp_any_retrans_done() stays true, tcp_is_non_sack_preventing_reopen()
never zeroes tp->retrans_stamp, so retransmits_timed_out() keeps
measuring from that retransmission and reports a premature ETIMEDOUT.

Fix this by dropping the stale retransmit accounting in the "newly
lost" branch as well when TCPCB_SACKED_RETRANS is still set, so the
segment is counted exactly once across the undo/retransmit cycle.

Note that the reconciliation is deliberately not done in
tcp_undo_cwnd_reduction(): at undo time those retransmissions genuinely
are still in flight, so tp->retrans_out is correct there.  The missing
reconcile belongs at the point the segment is re-marked lost.

Before commit 686989700cab ("tcp: simplify tcp_mark_skb_lost") this
reconciliation was performed unconditionally, independent of whether
TCPCB_LOST was already set; that commit moved it inside the
"if (sacked & TCPCB_LOST)" branch and so lost the
SACKED_RETRANS-without-LOST case.

Thanks to Jian Johnston for diagnosing the leaked tp->retrans_out and 
testing and verifying this fix.

Fixes: 686989700cab ("tcp: simplify tcp_mark_skb_lost")
Cc: stable@vger.kernel.org
Tested-by: Jian Johnston <jian.johnston@gmail.com>
Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
---
 net/ipv4/tcp_input.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 61f42203dd29..92e2d2584d90 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1384,6 +1384,20 @@ void tcp_mark_skb_lost(struct sock *sk, struct sk_buff *skb)
 	} else {
 		tp->lost_out += tcp_skb_pcount(skb);
 		TCP_SKB_CB(skb)->sacked |= TCPCB_LOST;
+		if (sacked & TCPCB_SACKED_RETRANS) {
+			/* A (spurious) undo cleared TCPCB_LOST but left this
+			 * skb accounted in tp->retrans_out. Drop that stale
+			 * retransmit accounting before the skb is retransmitted
+			 * again, otherwise tcp_retransmit_skb() doubles
+			 * tp->retrans_out, the leak keeps
+			 * tcp_any_retrans_done() true and tp->retrans_stamp is
+			 * never cleared, causing a premature RTO timeout.
+			 */
+			TCP_SKB_CB(skb)->sacked &= ~TCPCB_SACKED_RETRANS;
+			tp->retrans_out -= tcp_skb_pcount(skb);
+			NET_ADD_STATS(sock_net(sk), LINUX_MIB_TCPLOSTRETRANSMIT,
+				      tcp_skb_pcount(skb));
+		}
 		tcp_notify_skb_loss_event(tp, skb);
 	}
 }

base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
-- 
2.56.1

