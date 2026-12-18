Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599351;
	b=f+wEQeisZRQ0TqKeQ4bPozzEPz/+Z+S+7VdDfbU4ux9/jtpuRLzIKLdQMLHfIYTR8uhX
	 CzWC6Znj6uzdQBoukeb/MIMT/lGh+5JnWCEuwnaal3AjlayS5e6LC+Or9hj4jb6705hNw
	 +Of7ZqlerZSnogiBnjQadpqpnq44r9MJ/R9xQIwCXkRwfbQvmCXwlybcH7NsKuReABOox
	 9WTssyk9pA/6+njpXIQidKnnlCWNLjgK8SIepdduJB71+jYK+W/+9O68kvqEMU9ipDo1S
	 or2eOwd7ks3/NzvepfKjbhBfdLW5oAxDL3Epjz56BR4jBb1WXQdp2H3+i6EIhnHeg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599351;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3qtKxb+YpkW/Z+xr+L7c1YI/WIkLlcRS/DuVbCQ1efc=;
	b=xjqq3OC7TcMzYs8O5ae/TCNc9bHCfE3kdKTBpCGvqfSDPmBopnqf+DrOfCEjJPKW0H3o
	 eTf5ZPsNUeKX5+MiaPkd+j+slYo8RNrP9GpUKmq28qvd66Qvm9tr5Bglpz7FVyACGtTol
	 hzvncqqKFkFK+zRcmKQlk6yaKz9crekMjw4xzWQF0lzGyLiUvrf1i0FpxrUHpN7/WWddj
	 oCybfaacC24ltbeIxjw3oLTd33FDO+gJ0dTRvNdK7GiUhtSWd5llOpl3rkCG6R6MMisrj
	 p2uM9m+9Sy+nGnJC402XTLyRMRH2cZT8vxfD9cVCJtAlvCGOo/T9yKQVzvndLxxs10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kqvQYrZK;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CB6E606A689;
	Fri, 18 Dec 2026 13:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB6E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=kqvQYrZK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=3qtKx
	b+YpkW/Z+xr+L7c1YI/WIkLlcRS/DuVbCQ1efc=; b=kqvQYrZKHnScrAaLK65wD
	MB1Xlsd34c1y1bj8+TFiSFuY4fPJqN3i78buZcx2pvUi+is+D8h5/xTrMnvAe076
	iK5CRaUtMXFFC5HbvZ1cWCbUva5XNZz/oU/njFJXZXyxJwYq0nsN7PLbvsaiOGW6
	EPutGF6P8k0MTRTg04g3b4=
Received: from jbt.. (unknown [59.66.217.140])
	by web2 (Coremail) with SMTP id yQQGZQAHN2tcMCVrzje_AQ--.60428S2;
	Fri, 18 Dec 2026 21:08:50 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Po Liu <Po.Liu@nxp.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net] net/sched: act_gate: check octet limit before updating counter
Date: Fri, 18 Dec 2026 21:08:44 +0800
Message-ID: <20261218130844.619751-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:yQQGZQAHN2tcMCVrzje_AQ--.60428S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1kKF4rAr4fZFyDWFy7trb_yoWrXw4fpF
	W2ga4Dtw48Xr4xZw4I9ay8ZryF9393Wa15W3s8Aw4Ivws8KFyfXa40gw1YkFy7Cr4rZayj
	qr90ga4qkFyUJaDanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPC14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAaw2AFwI0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAa
	Y2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4
	A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F
	5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw
	0_GFylc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4U
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7VUjQtxDUUUUU==
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgAFDGsk+x42cgACsn

When s32 current_max_octets >= 0, tcf_gate_act() adds qdisc_pkt_len(skb)
(unsigned int) to u32 current_entry_octets before checking the limit
without rolling it back on overlimit drops, allowing current_entry_octets
to overflow u32. Within a single open interval, continued overlimit drops
can wrap it modulo 2^32 back into [0, current_max_octets], allowing the
wrapping packet (and, when current_max_octets > 0, subsequent packets) to
bypass the limit.

In addition, leaving the increment in place after an overlimit drop
consumes the octet budget for the open interval, so subsequent smaller
packets that still fit within the remaining allowance are also dropped.
tc-gate(8) defines maxoctets as how many octets can pass in the time slot,
and IEEE 802.1Q-2022 section 8.6.10.8 (IntervalOctetsLeft, without
GateClosedDueToOctetsExceeded enabled) only deducts passing frames.

Compute the candidate total in a local u64 so the addition cannot wrap
regardless of qdisc_pkt_len(skb), compare it against current_max_octets
before mutating current_entry_octets, and only commit the counter when
the packet is within the limit. Since current_max_octets <= S32_MAX,
storing the checked value back into u32 current_entry_octets cannot
truncate, and dropped overlimit packets no longer consume the remaining
allowance.

The u32 wraparound was found by a formal verification tool under
development, and the overlimit-drop budget issue was identified by an AI
assistant during review. Both were reproduced in a QEMU/KVM guest without
kernel changes or error injection. For the u32 wraparound:

  ip netns add t
  ip -n t link add d0 type dummy
  ip -n t link set d0 up
  ip -n t addr add 10.10.10.10/24 dev d0
  tc -n t qdisc add dev d0 clsact
  tc -n t filter add dev d0 egress protocol ip matchall action gate \
    clockid CLOCK_REALTIME base-time $(($(date +%s%N) + 500000000))ns \
    sched-entry open 4000000000ns -1 1b
  sleep 0.6
  ip netns exec t python3 -c 'if 1:
    import errno, socket, struct
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("10.10.10.10", 0))
    c = [(socket.IPPROTO_UDP, 103, struct.pack("=H", 982))]
    for _ in range(65536):
        try: s.sendmsg([b"a" * (64 * 982)], c, 0, ("10.10.10.1", 9000))
        except OSError as e:
            if e.errno != errno.ENOBUFS: raise'
  tc -n t -s action ls action gate

With 42-byte Eth/IPv4/UDP headers per segment, each 64-segment
UDP_SEGMENT datagram has qdisc_pkt_len() = 64 * (982 + 42) = 65,536
bytes. Before the fix, the 65,536th datagram wraps current_entry_octets
to 0 and passes (dropped 65535, overlimits 65535); with the fix, all
65,536 are dropped. Replacing 1b with 1000b and sending two UDP payloads
of 1400 and 200 bytes (ignoring ENOBUFS) reproduces the overlimit-drop
budget issue (dropped 2 before the fix vs dropped 1 after it). Both cases
were also verified with local tdc tests along with the existing tdc gate
selftests.

Fixes: a51c328df310 ("net: qos: introduce a gate control flow action")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
AI tools also assisted with drafting the local tdc test and refining the
English changelog; I reviewed the fix and verified the reproducers above.

 net/sched/act_gate.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/sched/act_gate.c b/net/sched/act_gate.c
index 4835f65439..e0289d41ae 100644
--- a/net/sched/act_gate.c
+++ b/net/sched/act_gate.c
@@ -145,11 +145,14 @@ TC_INDIRECT_SCOPE int tcf_gate_act(struct sk_buff *skb,
 	}
 
 	if (gact->current_max_octets >= 0) {
-		gact->current_entry_octets += qdisc_pkt_len(skb);
-		if (gact->current_entry_octets > gact->current_max_octets) {
+		u64 octets = gact->current_entry_octets;
+
+		octets += qdisc_pkt_len(skb);
+		if (octets > gact->current_max_octets) {
 			spin_unlock(&gact->tcf_lock);
 			goto overlimit;
 		}
+		gact->current_entry_octets = octets;
 	}
 	spin_unlock(&gact->tcf_lock);
 
-- 
2.43.0

